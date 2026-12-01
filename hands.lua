-- Покерная рука «Чрезстрит»: 5 карт с шагом 2 (10 8 6 4 2, 9 7 5 3 A, A Q 10 8 6).
-- Туз может быть и 1, и 14. «Четыре пальца» разрешают 4 карты.
-- Только на колодах слоя. Если все карты одной масти, побеждает Флеш (рука стоит ниже Флеша).

function LAYER.get_skip_straight(hand, n)
    local by_val = {}
    for _, c in ipairs(hand) do
        if not SMODS.has_no_rank(c) then
            local id = c:get_id()
            if id >= 2 and id <= 14 then
                by_val[id] = by_val[id] or c
                if id == 14 then by_val[1] = by_val[1] or c end
            end
        end
    end
    -- ищем самую длинную цепочку (до 5), но не короче n:
    -- с «Четырьмя пальцами» 10 8 6 4 2 засчитывает все 5 карт, а не 4
    for len = 5, n, -1 do
        for start = 14, 1, -1 do
            local run = {}
            for k = 0, len - 1 do
                local c = by_val[start - 2 * k]
                if not c then run = nil break end
                run[#run + 1] = c
            end
            if run then return run end
        end
    end
    return nil
end

SMODS.PokerHand {
    key = 'skip_straight',
    chips = 40, mult = 4, l_chips = 30, l_mult = 3,
    above_hand = 'Straight',
    visible = false,
    example = {
        { 'S_T', true }, { 'H_8', true }, { 'C_6', true }, { 'D_4', true }, { 'S_2', true },
    },
    evaluate = function(parts, hand)
        if not LAYER.enabled() then return {} end
        local run = LAYER.get_skip_straight(hand, SMODS.four_fingers('straight'))
        if run then return { run } end
        return {}
    end,
}

-- «Чрезстрит-флеш»: Чрезстрит одной масти. Числа как у Стрит-флеша (100×8, +40/+4),
-- но чуть выше, так же как Чрезстрит чуть выше Стрита. Содержит и Флеш, и Чрезстрит.
SMODS.PokerHand {
    key = 'skip_straight_flush',
    chips = 110, mult = 8, l_chips = 40, l_mult = 4,
    above_hand = 'Straight Flush',
    visible = false,
    example = {
        { 'H_J', true }, { 'H_9', true }, { 'H_7', true }, { 'H_5', true }, { 'H_3', true },
    },
    evaluate = function(parts, hand)
        if not LAYER.enabled() or not next(parts._flush) then return {} end
        local run = LAYER.get_skip_straight(hand, SMODS.four_fingers('straight'))
        if run then return { SMODS.merge_lists({ run }, parts._flush) } end
        return {}
    end,
}

-- Планета «Солнце»: улучшает Чрезстрит
local function planet(key, x, hand)
    SMODS.Consumable {
        key = key, set = 'Planet', atlas = 'consumables', pos = { x = x, y = 0 },
        cost = 3,
        config = { hand_type = hand },
        loc_vars = function(self, info_queue, card)
            local h = G.GAME.hands[hand]
            local lvl = h and h.level or 1
            return { vars = {
                lvl, localize(hand, 'poker_hands'),
                h and h.l_mult or 0, h and h.l_chips or 0,
                colours = { (lvl == 1 and G.C.UI.TEXT_DARK or G.C.HAND_LEVELS[math.min(7, lvl)]) },
            } }
        end,
        -- как Планета X: появляется, только когда рука уже сыграна
        in_pool = function(self, args)
            local h = G.GAME.hands[hand]
            return LAYER.in_pool() and h and h.played > 0
        end,
    }
end

planet('sun', 3, 'layer_skip_straight')        -- Солнце -> Чрезстрит
planet('nova', 4, 'layer_skip_straight_flush') -- Нова -> Чрезстрит-флеш
