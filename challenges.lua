-- Испытания со слоем

local function enable_layer(self)
    LAYER.init_run()
    -- на всякий случай сами выставляем правила в G.GAME.modifiers
    for _, r in ipairs(self.rules and self.rules.custom or {}) do
        if G.GAME.modifiers[r.id] == nil then G.GAME.modifiers[r.id] = (r.value == nil) and true or r.value end
    end
end

local function layer_dollars(self)
    local d = LAYER.dollar_bonus()
    if d > 0 then return d end
end

-- 1. Первый слой: механика слоя, только обычные джокеры, цель слоя 25% от обычной
SMODS.Challenge {
    key = 'first',
    rules = { custom = { { id = 'layer_enabled' }, { id = 'layer_common_only' }, { id = 'layer_target_pct', value = 25 } } },
    jokers = { { id = 'j_layer_fate', eternal = true, edition = 'negative' } },
    restrictions = { banned_cards = { { id = 'c_soul' }, { id = 'c_wraith' } } },
    apply = enable_layer,
    calc_dollar_bonus = layer_dollars,
}

-- 2. Обратный отсчёт: каждая карта и каждый джокер живут 5 использований
--    (карта: розыгрыш; джокер: рука, в которой он сработал)
local USES = 5
local function use_up(card)
    card.ability.layer_uses = (card.ability.layer_uses or 0) + 1
    return USES - card.ability.layer_uses
end

-- Наклейка «Отсчёт»: выглядит как «Портящийся» с Оранжевой ставки,
-- в подсказке видно, сколько использований осталось
SMODS.Sticker {
    key = 'countdown',
    -- атлас не указываем: по умолчанию это игровой 'stickers' (с ним SMODS не добавляет префикс мода)
    pos = { x = 0, y = 2 },                        -- картинка «Портящегося»
    badge_colour = HEX('4F5DA1'),
    should_apply = false,                          -- сама не выпадает, вешаем вручную
    loc_vars = function(self, info_queue, card)
        return { vars = { math.max(0, USES - (card.ability.layer_uses or 0)), USES } }
    end,
}
local STICKER = 'layer_countdown'

-- раз в полсекунды вешаем наклейку на все новые карты и джокеров
local sticker_timer = 0
function LAYER.countdown_stickers(dt)
    if not (G.GAME and G.GAME.modifiers and G.GAME.modifiers.layer_countdown) then return end
    sticker_timer = sticker_timer + (dt or 0)
    if sticker_timer < 0.5 then return end
    sticker_timer = 0
    local function tag(list)
        for _, c in ipairs(list or {}) do
            if c.ability and not c.ability[STICKER] and not c.ability.layer_no_countdown and c.add_sticker then c:add_sticker(STICKER, true) end
        end
    end
    tag(G.jokers and G.jokers.cards)
    tag(G.playing_cards)
end
local update_ref = Game.update
function Game:update(dt)
    update_ref(self, dt)
    LAYER.countdown_stickers(dt)
end

SMODS.Challenge {
    key = 'countdown',
    rules = { custom = { { id = 'layer_enabled' }, { id = 'layer_countdown', value = USES } } },
    -- 2 стартовых Бюллетеня, тоже с отсчётом
    jokers = { { id = 'j_hanging_chad' }, { id = 'j_hanging_chad' } },
    apply = enable_layer,
    calc_dollar_bonus = layer_dollars,
    calculate = function(self, context)
        if context.before and context.full_hand then
            for _, c in ipairs(context.full_hand) do use_up(c) end
        end
        -- несыгравшие карты руки приходят с cardarea = 'unscored'
        if context.destroy_card and (context.cardarea == G.play or context.cardarea == 'unscored')
            and (context.destroy_card.ability.layer_uses or 0) >= USES then
            return { remove = true }
        end
        if context.after and LAYER.hand then
            for _, j in ipairs(G.jokers.cards) do
                if LAYER.hand.used[j] and not j.ability.layer_no_countdown then
                    local left = use_up(j)
                    if left <= 0 then
                        G.E_MANAGER:add_event(Event({ func = function()
                            SMODS.destroy_cards(j, true)
                            return true
                        end }))
                    else
                        card_eval_status_text(j, 'extra', nil, nil, nil,
                            { message = localize { type = 'variable', key = 'a_layer_uses_left', vars = { left } }, colour = G.C.FILTER })
                    end
                end
            end
        end
    end,
}

-- 3. Чистый слой: нужен только слой, фишки не нужны; только карты мода;
--    все карты со Слоёной печатью
local seal = LAYER.SEAL_KEY
SMODS.Challenge {
    key = 'pure',
    rules = { custom = { { id = 'layer_enabled' }, { id = 'layer_pure' }, { id = 'layer_pure_seal' }, { id = 'layer_target_add', value = 5 } } },
    deck = { type = 'Challenge Deck', seal = seal },
    restrictions = {
        banned_cards = {
            -- таро и спектралки на множитель и фишки
            { id = 'c_magician' }, { id = 'c_empress' }, { id = 'c_heirophant' },
            { id = 'c_chariot' }, { id = 'c_justice' }, { id = 'c_tower' }, { id = 'c_aura' },
            -- меняют печать (сняли бы Слоёную)
            { id = 'c_talisman' }, { id = 'c_deja_vu' }, { id = 'c_trance' }, { id = 'c_medium' },
            { id = 'c_layer_traveler' }, { id = 'c_layer_glimpse' },
            -- легендарные джокеры не из мода
            { id = 'c_soul' },
            -- планеты и всё, что с ними связано (фишки и множитель тут не нужны)
            { id = 'c_mercury' }, { id = 'c_venus' }, { id = 'c_earth' }, { id = 'c_mars' },
            { id = 'c_jupiter' }, { id = 'c_saturn' }, { id = 'c_uranus' }, { id = 'c_neptune' },
            { id = 'c_pluto' }, { id = 'c_planet_x' }, { id = 'c_ceres' }, { id = 'c_eris' },
            { id = 'c_black_hole' }, { id = 'c_layer_sun' }, { id = 'c_layer_nova' },
            { id = 'p_celestial_normal_1', ids = { 'p_celestial_normal_1', 'p_celestial_normal_2',
                'p_celestial_normal_3', 'p_celestial_normal_4', 'p_celestial_jumbo_1', 'p_celestial_jumbo_2',
                'p_celestial_mega_1', 'p_celestial_mega_2' } },
            { id = 'v_planet_merchant' }, { id = 'v_planet_tycoon' },
            { id = 'v_telescope' }, { id = 'v_observatory' },
        },
        banned_tags = { { id = 'tag_meteor' }, { id = 'tag_orbital' } },
        banned_other = {
            -- боссы про фишки
            { id = 'bl_wall', type = 'blind' }, { id = 'bl_final_vessel', type = 'blind' }, { id = 'bl_flint', type = 'blind' },
        },
    },
    apply = function(self)
        enable_layer(self)
        -- планет в магазине нет вообще (бан карт не убирает сам слот планеты:
        -- при пустом пуле игра подставляла Плутон)
        G.GAME.planet_rate = 0
    end,
    calc_dollar_bonus = layer_dollars,
    calculate = function(self, context)
        -- новые карты в колоде тоже получают Слоёную печать
        if context.playing_card_added and context.cards then
            for _, c in ipairs(context.cards) do
                if type(c) == 'table' and c.set_seal then c:set_seal(seal, true, true) end
            end
        end
    end,
}

-- «Чистый слой»: блайнд требует 0 фишек, побеждает только слой
local set_blind_ref = Blind.set_blind
function Blind:set_blind(blind, reset, silent)
    set_blind_ref(self, blind, reset, silent)
    if G.GAME.modifiers.layer_pure then
        self.chips = 0
        self.chip_text = number_format(0)
    end
end
