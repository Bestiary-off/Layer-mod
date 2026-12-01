-- Джокеры слоя. Редкости по ответу автора:
-- «редкий» = обычный (1), «сверхредкий» = редкий (3), «эпический» = редкий (3).
-- Немой и Накопительный по решению автора: необычные (2).

local function layer_msg(n)
    return { message = '+' .. n .. ' ' .. localize('k_layer'), colour = G.C.PURPLE }
end

-- 1. Джокер судьбы: +5 слоя и +75 фишек каждую руку
SMODS.Joker {
    key = 'fate', atlas = 'jokers', pos = { x = 0, y = 0 },
    rarity = 1, cost = 5, blueprint_compat = true,
    config = { extra = { layer = 5, chips = 75 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.layer, card.ability.extra.chips } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main then
            LAYER.add(card.ability.extra.layer)
            return { chips = card.ability.extra.chips, extra = layer_msg(card.ability.extra.layer) }
        end
    end,
}

-- 2. Немой джокер: каждый повтор даёт ещё +3 очко слоя (логика в layer.lua)
SMODS.Joker {
    key = 'mute', atlas = 'jokers', pos = { x = 1, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = false,
    in_pool = function(self, args) return LAYER.in_pool() end,
}

-- 3. Накопительный джокер: карта/джокер сработали 4 раза за руку -> +50 слоя (логика в layer.lua)
SMODS.Joker {
    key = 'accum', atlas = 'jokers', pos = { x = 2, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = false,
    in_pool = function(self, args) return LAYER.in_pool() end,
}

-- 4. Быстрый джокер: Фулл хаус -> +15 слоя
SMODS.Joker {
    key = 'fast', atlas = 'jokers', pos = { x = 3, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = true,
    config = { extra = { layer = 15 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.layer } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main and context.poker_hands and next(context.poker_hands['Full House']) then
            LAYER.add(card.ability.extra.layer)
            return layer_msg(card.ability.extra.layer)
        end
    end,
}

-- 5. Торт: каждая сработавшая карта пик -> x1.25 к слою за руку
SMODS.Joker {
    key = 'cake', atlas = 'jokers', pos = { x = 4, y = 0 },
    rarity = 3, cost = 10, blueprint_compat = true,
    config = { extra = { x = 1.25 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.x } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit('Spades') then
            LAYER.mult(card.ability.extra.x)
            return { message = 'X' .. card.ability.extra.x .. ' ' .. localize('k_layer'), colour = G.C.PURPLE }
        end
    end,
}

-- 6. Адский джокер: каждый повтор +10 слоя и -10 фишек этой руки
--    (+10 слоя считается в layer.lua, штраф к фишкам снимается здесь)
SMODS.Joker {
    key = 'hell', atlas = 'jokers', pos = { x = 5, y = 0 },
    rarity = 1, cost = 5, blueprint_compat = false,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main and LAYER.hand and LAYER.hand.hell_penalty > 0 then
            local pen = LAYER.hand.hell_penalty
            LAYER.hand.hell_penalty = 0
            -- фишки руки не уходят ниже нуля
            if type(hand_chips) == 'number' then pen = math.min(pen, hand_chips) end
            if pen > 0 then return { chips = -pen } end
        end
    end,
}

-- 7. Могучий джокер: если в сыгранной руке есть туз -> x1.5 к слою (один раз за руку)
SMODS.Joker {
    key = 'mighty', atlas = 'jokers', pos = { x = 6, y = 0 },
    rarity = 3, cost = 10, blueprint_compat = true,
    config = { extra = { x = 1.5 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.x } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main and LAYER.hand then
            for _, c in ipairs(context.full_hand or {}) do
                if c:get_id() == 14 then
                    LAYER.mult(card.ability.extra.x)
                    return { message = 'X' .. card.ability.extra.x .. ' ' .. localize('k_layer'), colour = G.C.PURPLE }
                end
            end
        end
    end,
}

-- 8. Толстый джокер: если в руке есть Сет -> +5 множителя и +2 слоя за каждый повтор в этой руке
--    (+2 за повтор считается в layer.lua через LAYER.hand.fat)
SMODS.Joker {
    key = 'fat', atlas = 'jokers', pos = { x = 7, y = 0 },
    rarity = 1, cost = 5, blueprint_compat = true,
    config = { extra = { mult = 5, layer = 2 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.mult, card.ability.extra.layer } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.before and LAYER.hand and context.poker_hands and next(context.poker_hands['Three of a Kind']) then
            LAYER.hand.fat = (LAYER.hand.fat or 0) + card.ability.extra.layer
        end
        if context.joker_main and context.poker_hands and next(context.poker_hands['Three of a Kind']) then
            return { mult = card.ability.extra.mult }
        end
    end,
}
