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
    local v = LAYER.hand_value(h)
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
    LAYER.release_blocks(true)
end

-- Вызывается из патча lovely.toml
-- Уникальный id текущего блайнда (анте + какой блайнд)
function LAYER.blind_id()
    return tostring(G.GAME.round_resets.ante) .. '_' .. tostring(G.GAME.blind_on_deck)
end

-- Слоёный тег: этот блайнд без слоя
function LAYER.is_free()
    local L = G.GAME.layer
    return L and L.free_id ~= nil and L.free_id == LAYER.blind_id()
end

function LAYER.layer_ok()
    if not LAYER.enabled() then return true end
    local L = G.GAME.layer
    if L.points >= LAYER.target() then return true end
    if L.survived_id == LAYER.blind_id() then return true end
    -- Выживший джокер: не хватает не больше 30% -> он погибает, блайнд пройден
    local surv = SMODS.find_card('j_layer_survivor')
    -- срабатывает только когда руки закончились, иначе сгорел бы зря
    local hands_left = G.GAME.current_round and G.GAME.current_round.hands_left or 0
    if surv[1] and hands_left <= 0 and L.points * 10 >= LAYER.target() * 7 then
        L.survived_id = LAYER.blind_id()
        local card = surv[1]
        G.E_MANAGER:add_event(Event({ func = function()
            card_eval_status_text(card, 'extra', nil, nil, nil, { message = localize('k_saved_ex'), colour = G.C.RED })
            SMODS.destroy_cards(card, true)
            return true
        end }))
        return true
    end
    return false
end

-- Активен ли босс-блайнд с этим ключом (и не отключён Чико/Лучадором)
function LAYER.boss_active(key)
    local b = G.GAME and G.GAME.blind
    return b and b.config and b.config.blind and b.config.blind.key == key and not b.disabled
end

-- Текущая цель слоя (Слайм удваивает)
-- Цель с учётом правил испытаний и Слайма
function LAYER.apply_target_mods(t, slime)
    local mods = G.GAME.modifiers or {}
    if mods.layer_target_add then t = t + mods.layer_target_add end   -- «Чистый слой»: +N
    if slime then t = t * 2 end
    if mods.layer_target_pct then t = math.max(1, math.ceil(t * mods.layer_target_pct / 100)) end -- «Первый слой»
    return t
end

function LAYER.target()
    if LAYER.is_free() then return 0 end
    return LAYER.apply_target_mods(G.GAME.layer.target, LAYER.boss_active('bl_layer_slime'))
end

-- Цель для экрана выбора блайнда (type = 'Small' / 'Big' / 'Boss')
function LAYER.preview_target(type)
    local idx = BLIND_INDEX[type] or 0
    local key = G.GAME.round_resets.blind_choices and G.GAME.round_resets.blind_choices[type]
    return LAYER.apply_target_mods(LAYER.target_for(G.GAME.round_resets.ante, idx), key == 'bl_layer_slime')
end

-- Сколько слоя даёт рука (Распределитель срезает половину)
function LAYER.hand_value(h)
    local v = math.floor(h.add * h.x)
    if LAYER.boss_active('bl_layer_splitter') then v = math.floor(v * 0.5) end
    return v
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
        used = {},        -- джокеры, которые хоть раз сработали (испытание «Обратный отсчёт»)
        blocked = {},     -- джокеры, которых Мерзкий отключит на следующую руку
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
    -- Ярость: каждый повтор заряжает её
    for _, r in ipairs(SMODS.find_card('j_layer_rage')) do
        local e = r.ability.extra
        if e.charge < e.need then
            e.charge = e.charge + 1
            G.E_MANAGER:add_event(Event({ func = function() LAYER.rage_sprite(r); return true end }))
            if e.charge == e.need then
                G.E_MANAGER:add_event(Event({ func = function() r:juice_up(0.6, 0.6); return true end }))
            end
        end
    end
    -- Жадный: каждый повтор забирает $1
    if LAYER.boss_active('bl_layer_greedy') then
        ease_dollars(-1)
        G.GAME.blind.triggered = true
        G.E_MANAGER:add_event(Event({ func = function() G.GAME.blind:wiggle(); return true end }))
    end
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
    local gained = LAYER.hand_value(h)
    L.points = L.points + gained
    if not L.filled and L.points >= LAYER.target() then
        L.filled = true
        L.hands_to_fill = L.hands or 1
    end
    LAYER.after_hand(h)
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
        if has_effect and card.ability and card.ability.set == 'Joker' then LAYER.hand.used[card] = true end
        if context.main_scoring then
            -- Игральная карта сработала (в игре или в руке)
            LAYER.on_trigger(card)
            if card.repetition_trigger then LAYER.on_repeat() end
        elseif context.retrigger_joker and has_effect then
            -- Джокер повторил свою способность
            LAYER.on_repeat()
            LAYER.on_trigger(card)
            LAYER.mean_repeat(card, function()
                local r = eval_card_ref(card, context)
                return type(r) == 'table' and (r.jokers or r) or nil
            end)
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
        if ret and LAYER.hand and not context.repetition then
            LAYER.on_repeat()
            LAYER.mean_repeat(copied_card, function() return blueprint_ref(copier, copied_card, context) end)
        end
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
    -- в магазине блайнд точно кончился: сбрасываем «бесплатный» блайнд и Выжившего
    -- (иначе ваучер, отнимающий анте, мог бы повторить тот же id блайнда)
    if LAYER.enabled() and G.STATE == G.STATES.SHOP then
        G.GAME.layer.free_id = nil
        G.GAME.layer.survived_id = nil
    end
    if LAYER.update_ui then LAYER.update_ui(dt) end
end

-- Деньги за слой: заполнил за 1 руку -> $4, за 2 -> $3, за 3 -> $2, за 4 -> $1
function LAYER.dollar_bonus()
    if not LAYER.enabled() then return 0 end
    local L = G.GAME.layer
    if not L.filled or not L.hands_to_fill or LAYER.is_free() then return 0 end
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
    Joker = { 'j_layer_fate', 'j_layer_mute', 'j_layer_accum', 'j_layer_fast', 'j_layer_cake', 'j_layer_hell', 'j_layer_mighty', 'j_layer_fat',
        'j_layer_lonely', 'j_layer_boom', 'j_layer_mean', 'j_layer_savings', 'j_layer_survivor', 'j_layer_rage' },
    Tarot = { 'c_layer_traveler' },
}
local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    local mods = G.GAME and G.GAME.modifiers or {}
    -- «Чистый слой»: любая планета (синяя печать, магазин, наборы) заменяется на таро
    if mods.layer_pure then
        local planet = _type == 'Planet' or (forced_key and G.P_CENTERS[forced_key] and G.P_CENTERS[forced_key].set == 'Planet')
        if planet then _type = 'Tarot'; forced_key = nil end
    end
    if _type == 'Joker' and not forced_key and not legendary then
        if mods.layer_pure then
            -- «Чистый слой»: только джокеры мода
            -- редкость как у обычного джокера: Призрак даёт редкого, тег «Необычный» необычного и т.д.
            forced_key = LAYER.random_mod_joker(LAYER.want_rarity(_rarity, true))
        elseif mods.layer_common_only then
            -- «Первый слой»: только обычные джокеры
            _rarity = 0
        end
    end
    if LAYER.enabled() and not forced_key and not legendary and LAYER.BOOST_KEYS[_type]
        and pseudorandom('layer_boost') < LAYER.BOOST_CHANCE then
        local options = {}
        for _, k in ipairs(LAYER.BOOST_KEYS[_type]) do
            if G.P_CENTERS[k] and (_type ~= 'Joker' or not next(SMODS.find_card(k, true)))
                and not (mods.layer_common_only and _type == 'Joker' and G.P_CENTERS[k].rarity ~= 1)
                -- если редкость задана (Призрак, Ворон, теги), подменяем только джокером той же редкости
                and not (_type == 'Joker' and LAYER.want_rarity(_rarity) and G.P_CENTERS[k].rarity ~= LAYER.want_rarity(_rarity)) then
                options[#options + 1] = k
            end
        end
        if #options > 0 then
            forced_key = pseudorandom_element(options, pseudoseed('layer_boost_key'))
        end
    end
    return create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
end

---------------------------------------------------------------------------
-- Версия 0.2
---------------------------------------------------------------------------

-- Случайный джокер мода, которого ещё нет у игрока
-- Какую редкость просили (1 обычный, 2 необычный, 3 редкий).
-- roll = true: если не просили, бросаем как игра (70% / 25% / 5%)
function LAYER.want_rarity(r, roll)
    if type(r) == 'number' then return (r > 0.95 and 3) or (r > 0.7 and 2) or 1 end
    if type(r) == 'string' then return ({ Common = 1, Uncommon = 2, Rare = 3 })[r] end
    if roll then
        local x = pseudorandom('layer_pure_rarity')
        return (x > 0.95 and 3) or (x > 0.7 and 2) or 1
    end
    return nil
end

function LAYER.random_mod_joker(rarity)
    local function collect(rar)
        local t = {}
        for _, k in ipairs(LAYER.BOOST_KEYS.Joker) do
            local c = G.P_CENTERS[k]
            if c and not next(SMODS.find_card(k, true)) and (not rar or c.rarity == rar) then
                t[#t + 1] = k
            end
        end
        return t
    end
    local options = collect(rarity)
    if #options == 0 then options = collect(nil) end -- все такой редкости уже есть: берём любого
    if #options == 0 then return nil end
    return pseudorandom_element(options, pseudoseed('layer_mod_joker'))
end

-- Сберегательный счёт: $1 за каждые step% переполнения, не больше cap%
function LAYER.overflow_dollars(step, cap)
    if not LAYER.enabled() then return 0 end
    local L = G.GAME.layer
    local t = LAYER.target()
    if t <= 0 or L.points <= t then return 0 end
    local pct = math.min((L.points - t) / t * 100, cap)
    return math.floor(pct / step + 1e-9)
end

-- Мерзкий джокер: повторить действие повторённого джокера ещё раз
-- и отключить этого джокера на следующую руку
-- rerun() заново вызывает способность (вместе с её очками слоя) и возвращает эффект
function LAYER.mean_repeat(card, rerun)
    local h = LAYER.hand
    if not h or LAYER.mean_lock then return end
    local n = #SMODS.find_card('j_layer_mean')
    if n == 0 or not card or not card.ability or card.ability.set ~= 'Joker' or card.debuff then return end
    LAYER.mean_lock = true
    for _ = 1, n do
        local effect = rerun()
        -- повторы карт (Бюллетень и т.п.) так не повторить: пропускаем
        if type(effect) == 'table' and next(effect) and not effect.repetitions then
            SMODS.calculate_effect(effect, card)
            LAYER.on_repeat()
        end
    end
    LAYER.mean_lock = nil
    h.blocked[card] = true
end

-- Снять блок Мерзкого (all = снять со всех, например на новом блайнде)
function LAYER.release_blocks(all)
    if not G.jokers then return end
    local cur = G.GAME.layer and G.GAME.layer.hands or 0
    for _, j in ipairs(G.jokers.cards) do
        local u = j.ability.layer_blocked_until
        if u and (all or cur >= u) then
            j.ability.layer_blocked_until = nil
            SMODS.debuff_card(j, nil, 'layer_mean')
        end
    end
end

-- Всё, что происходит сразу после подсчёта руки
function LAYER.after_hand(h)
    local L = G.GAME.layer
    -- Мерзкий: снять блок, отслуживший свою руку, и поставить новые
    LAYER.release_blocks(false)
    for card in pairs(h.blocked) do
        if card.ability and not card.removed then
            card.ability.layer_blocked_until = (L.hands or 0) + 1
            SMODS.debuff_card(card, true, 'layer_mean')
        end
    end
    -- Одинокий <-> Радостный: проверяем после того, как счёт руки досчитан
    G.E_MANAGER:add_event(Event({ func = function()
        if not G.jokers then return true end
        local chips_ok = G.GAME.blind and G.GAME.chips >= G.GAME.blind.chips
        for _, j in ipairs(G.jokers.cards) do
            local key = j.config.center.key
            local to
            if key == 'j_layer_lonely' and L.filled then to = 'j_layer_joyful'
            elseif key == 'j_layer_joyful' and chips_ok then to = 'j_layer_lonely' end
            if to then
                j:set_ability(G.P_CENTERS[to])
                j:juice_up(0.5, 0.5)
                play_sound('tarot1')
            end
        end
        return true
    end }))
end

-- «Чистый слой»: фишки для победы не нужны
function LAYER.chips_free()
    return G.GAME and G.GAME.modifiers and G.GAME.modifiers.layer_pure and true or false
end
