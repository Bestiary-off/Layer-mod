-- Ядро механики «Слой».
-- Состояние забега хранится в G.GAME.layer (сохраняется вместе с забегом).
-- Состояние текущей руки хранится в LAYER.hand (живёт только пока считается рука).

LAYER.ui = { label = '', points = '0', target = '0', hand = '' }
-- То, что видно на экране. Меняется событиями в очереди игры,
-- поэтому счёт идёт синхронно с анимацией подсчёта, как у фишек.
LAYER.disp = { points = 0, hand = 0, round = -1 }

-- Поставить в очередь обновление «+N за руку» (в момент, когда сработала карта)
function LAYER.push_display()
    local h = LAYER.hand
    if not h then return end
    local v = math.floor(h.add * h.x)
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
            if LAYER.disp.hand ~= v then
                LAYER.disp.hand = v
                LAYER.flash = 1
            end
            return true
        end
    }))
end

-- Включён ли слой в этом забеге (его включают только колоды мода)
function LAYER.enabled()
    return G.GAME and G.GAME.layer ~= nil
end

function LAYER.init_run()
    G.GAME.layer = {
        points = 0,       -- очки слоя на текущем блайнде
        target = 3,       -- цель слоя на текущем блайнде
        filled = false,   -- цель достигнута
        hands_to_fill = nil, -- за сколько рук заполнили (для денег)
        round = -1,       -- номер раунда, для которого посчитана цель
    }
end

-- Цель слоя: первый блайнд 3, дальше +2 за блайнд, на новом анте цель босса x2.
-- Анте 1: 3 / 5 / 7. Анте 2: 14 / 16 / 18. Анте 3: 36 / 38 / 40. Анте 4: 80 / 82 / 84.
-- Цель всегда считается от ТЕКУЩЕГО анте, поэтому ваучеры, отнимающие анте
-- (Иероглиф, Петроглиф), снижают и цель слоя. Анте 1 и ниже = 3 / 5 / 7.
function LAYER.target_for(ante, blind_index)
    local base = 3
    for _ = 2, (ante or 1) do
        base = (base + 4) * 2
    end
    return base + 2 * (blind_index or 0)
end

local BLIND_INDEX = { Small = 0, Big = 1, Boss = 2 }

function LAYER.start_blind()
    local L = G.GAME.layer
    local idx = BLIND_INDEX[G.GAME.blind_on_deck] or 0
    L.points = 0
    L.target = LAYER.target_for(G.GAME.round_resets.ante, idx)
    L.filled = false
    L.hands_to_fill = nil
    L.hands = 0
    L.round = G.GAME.round
    LAYER.disp.points = 0
    LAYER.disp.hand = 0
    LAYER.disp.round = L.round
end

-- Вызывается из патча lovely.toml
function LAYER.layer_ok()
    if not LAYER.enabled() then return true end
    local L = G.GAME.layer
    return L.points >= L.target
end

---------------------------------------------------------------------------
-- Подсчёт внутри одной руки
---------------------------------------------------------------------------

function LAYER.begin_hand()
    -- считаем руки сами: G.GAME.current_round.hands_played растёт только после подсчёта
    G.GAME.layer.hands = (G.GAME.layer.hands or 0) + 1
    LAYER.hand = {
        add = 0,          -- очки слоя за руку (сумма)
        x = 1,            -- множитель слоя за руку (джокеры «×»)
        repeats = 0,      -- сколько повторов было в руке
        hell_penalty = 0, -- штраф Адского джокера к фишкам
        triggers = {},    -- сколько раз сработала каждая карта/джокер
    }
end

function LAYER.add(n)
    if LAYER.hand then
        LAYER.hand.add = LAYER.hand.add + n
        LAYER.push_display()
    end
end

function LAYER.mult(x)
    if LAYER.hand then
        LAYER.hand.x = LAYER.hand.x * x
        LAYER.push_display()
    end
end

local function count_jokers(key)
    return #SMODS.find_card(key)
end

-- Каждый повтор способности карты или джокера = +1 очко слоя
function LAYER.on_repeat()
    local h = LAYER.hand
    if not h then return end
    h.repeats = h.repeats + 1
    local add = 1
    add = add + 3 * count_jokers('j_layer_mute')         -- Немой джокер: +3 за повтор
    local hell = count_jokers('j_layer_hell')            -- Адский джокер: +10 слоя, -10 фишек
    add = add + 10 * hell
    h.hell_penalty = h.hell_penalty + 10 * hell
    add = add + (h.fat or 0)                             -- Толстый джокер (при Сете)
    h.add = h.add + add
    LAYER.push_display()
end

-- Каждое срабатывание карты/джокера (для Накопительного и Могучего)
function LAYER.on_trigger(card)
    local h = LAYER.hand
    if not h then return end
    local n = (h.triggers[card] or 0) + 1
    h.triggers[card] = n
    if n == 4 then
        -- Накопительный джокер: карта или джокер сработали 4 раза за руку -> +50 слоя
        LAYER.add(50 * count_jokers('j_layer_accum'))
    end
end

function LAYER.finish_hand()
    local h = LAYER.hand
    LAYER.hand = nil
    if not h or not LAYER.enabled() then return end
    local L = G.GAME.layer
    local gained = math.floor(h.add * h.x)
    L.points = L.points + gained
    if not L.filled and L.points >= L.target then
        L.filled = true
        L.hands_to_fill = L.hands or 1
    end
    -- После подсчёта руки «+N» перетекает в шкалу, как фишки в счёт раунда
    local new_points = L.points
    if gained > 0 then
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                LAYER.disp.hand = gained
                play_sound('chips2', 1.2, 0.6)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'ease', blocking = false,
            ref_table = LAYER.disp, ref_value = 'points',
            ease_to = new_points, delay = 0.5,
            func = function(t) return math.floor(t) end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'ease', blocking = false,
            ref_table = LAYER.disp, ref_value = 'hand',
            ease_to = 0, delay = 0.5,
            func = function(t) return math.floor(t) end
        }))
    end
    G.E_MANAGER:add_event(Event({
        trigger = 'after', delay = 0.6,
        func = function()
            LAYER.disp.points = new_points
            LAYER.disp.hand = 0
            LAYER.flash = 1
            return true
        end
    }))
end

---------------------------------------------------------------------------
-- Хуки в игру
---------------------------------------------------------------------------

-- Оборачиваем подсчёт руки: начало и конец
local evaluate_play_ref = G.FUNCS.evaluate_play
G.FUNCS.evaluate_play = function(e)
    if LAYER.enabled() then LAYER.begin_hand() end
    local ret = evaluate_play_ref(e)
    if LAYER.enabled() then LAYER.finish_hand() end
    return ret
end

-- Ловим повторы карт и джокеров
local eval_card_ref = eval_card
function eval_card(card, context)
    local ret, post = eval_card_ref(card, context)
    if LAYER.hand and card and context then
        local has_effect = type(ret) == 'table' and next(ret) ~= nil
        if context.main_scoring then
            -- Игральная карта сработала (в игре или в руке)
            LAYER.on_trigger(card)
            if card.repetition_trigger then LAYER.on_repeat() end
        elseif context.retrigger_joker and has_effect then
            -- Джокер повторил свою способность
            LAYER.on_repeat()
            LAYER.on_trigger(card)
        elseif card.ability and card.ability.set == 'Joker' and has_effect
            and (context.joker_main or context.individual or context.other_joker) then
            LAYER.on_trigger(card)
        end
    end
    return ret, post
end

-- Blueprint / Brainstorm: копирование способности тоже считается повтором
if SMODS.blueprint_effect then
    local blueprint_ref = SMODS.blueprint_effect
    SMODS.blueprint_effect = function(copier, copied_card, context)
        local ret = blueprint_ref(copier, copied_card, context)
        -- копия повтора (например, Blueprint + Бюллетень) не считается дважды:
        -- сам повтор карты и так даст +1
        if ret and LAYER.hand and not context.repetition then LAYER.on_repeat() end
        return ret
    end
end

-- Каждый кадр: начинаем новый блайнд, обновляем текст шкалы
local game_update_ref = Game.update
function Game:update(dt)
    game_update_ref(self, dt)
    if LAYER.enabled() and G.GAME.blind and G.GAME.blind.in_blind then
        if G.GAME.layer.round ~= G.GAME.round then LAYER.start_blind() end
    end
    if LAYER.update_ui then LAYER.update_ui(dt) end
end

-- Деньги за слой: заполнил за 1 руку -> $4, за 2 -> $3, за 3 -> $2, за 4 -> $1
function LAYER.dollar_bonus()
    if not LAYER.enabled() then return 0 end
    local L = G.GAME.layer
    if not L.filled or not L.hands_to_fill then return 0 end
    return math.max(0, 5 - L.hands_to_fill)
end

-- Общие для всех новых карт условия появления: только на колодах слоя
function LAYER.in_pool()
    return LAYER.enabled()
end

-- Чуть повышенный шанс новых джокеров и таро (только на колодах слоя):
-- с шансом 10% обычный джокер/таро в магазине и наборах заменяется на карту мода.
LAYER.BOOST_CHANCE = 0.1
LAYER.BOOST_KEYS = {
    Joker = { 'j_layer_fate', 'j_layer_mute', 'j_layer_accum', 'j_layer_fast', 'j_layer_cake', 'j_layer_hell', 'j_layer_mighty', 'j_layer_fat' },
    Tarot = { 'c_layer_traveler' },
}
local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    if LAYER.enabled() and not forced_key and not legendary and LAYER.BOOST_KEYS[_type]
        and pseudorandom('layer_boost') < LAYER.BOOST_CHANCE then
        local options = {}
        for _, k in ipairs(LAYER.BOOST_KEYS[_type]) do
            if G.P_CENTERS[k] and (_type ~= 'Joker' or not next(SMODS.find_card(k, true))) then
                options[#options + 1] = k
            end
        end
        if #options > 0 then
            forced_key = pseudorandom_element(options, pseudoseed('layer_boost_key'))
        end
    end
    return create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
end
