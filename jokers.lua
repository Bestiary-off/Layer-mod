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

---------------------------------------------------------------------------
-- Версия 0.2
---------------------------------------------------------------------------

-- 9. Одинокий джокер: +10 слоя; когда шкала слоя заполнена -> Радостный джокер
--    (превращение делается в layer.lua после руки)
SMODS.Joker {
    key = 'lonely', atlas = 'jokers', pos = { x = 8, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = true,
    config = { extra = { layer = 10 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_layer_joyful
        return { vars = { card.ability.extra.layer } }
    end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main then
            LAYER.add(card.ability.extra.layer)
            return layer_msg(card.ability.extra.layer)
        end
    end,
}

-- 10. Радостный джокер: только из превращения. +50 фишек, +5 множителя;
--     когда набран счёт фишек -> обратно в Одинокого
SMODS.Joker {
    key = 'joyful', atlas = 'jokers', pos = { x = 9, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = true,
    config = { extra = { chips = 50, mult = 5 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.chips, card.ability.extra.mult } } end,
    in_pool = function(self, args) return false end,
    calculate = function(self, card, context)
        if context.joker_main then
            return { chips = card.ability.extra.chips, mult = card.ability.extra.mult }
        end
    end,
}

-- 11. Бум джокер: +30 слоя, после каждого срабатывания на 5 меньше; на 0 взрывается
SMODS.Joker {
    key = 'boom', atlas = 'jokers', pos = { x = 10, y = 0 },
    rarity = 1, cost = 4, blueprint_compat = true,
    config = { extra = { layer = 30, dec = 5 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.layer, card.ability.extra.dec } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.joker_main and card.ability.extra.layer > 0 then
            local n = card.ability.extra.layer
            LAYER.add(n)
            if not context.blueprint then
                card.ability.extra.layer = n - card.ability.extra.dec
                if card.ability.extra.layer <= 0 then
                    -- взрыв: показываем картинку «после» (слот 15 в атласе), потом карта исчезает
                    G.E_MANAGER:add_event(Event({ func = function()
                        card.children.center:set_sprite_pos({ x = 15, y = 0 })
                        card:juice_up(0.8, 0.8)
                        play_sound('slice1', 0.8)
                        return true
                    end }))
                    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.8, func = function()
                        SMODS.destroy_cards(card, true)
                        return true
                    end }))
                    return { message = '+' .. n .. ' ' .. localize('k_layer'), colour = G.C.PURPLE,
                        extra = { message = localize('k_layer_boom'), colour = G.C.RED } }
                end
            end
            return layer_msg(n)
        end
    end,
}

-- 12. Мерзкий джокер: когда джокер повторяет действие другого джокера,
--     действие повторяется ещё раз, а повторённый джокер отключается на следующую руку
--     (логика в layer.lua: LAYER.mean_repeat)
SMODS.Joker {
    key = 'mean', atlas = 'jokers', pos = { x = 11, y = 0 },
    rarity = 3, cost = 9, blueprint_compat = false,
    in_pool = function(self, args) return LAYER.in_pool() end,
}

-- 13. Сберегательный счёт: +$1 за каждые 25% переполнения слоя (не больше 200% = $8)
SMODS.Joker {
    key = 'savings', atlas = 'jokers', pos = { x = 12, y = 0 },
    rarity = 2, cost = 6, blueprint_compat = false,
    config = { extra = { step = 25, cap = 200 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.step, card.ability.extra.cap } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calc_dollar_bonus = function(self, card)
        local d = LAYER.overflow_dollars(card.ability.extra.step, card.ability.extra.cap)
        if d > 0 then return d end
    end,
}

-- 14. Выживший джокер: если слоя не хватает не больше 30%, уничтожается
--     и пропускает дальше (логика в LAYER.layer_ok)
SMODS.Joker {
    key = 'survivor', atlas = 'jokers', pos = { x = 13, y = 0 },
    rarity = 1, cost = 5, blueprint_compat = false, eternal_compat = false,
    config = { extra = { pct = 30 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.pct } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
}

-- Картинка Ярости по заряду: 0 пустая ... 4 почти полная, 5 светится (готова)
local RAGE_POS = { [0] = 14, 16, 17, 18, 20, 19 }
function LAYER.rage_sprite(card)
    local e = card.ability and card.ability.extra
    if not e or not card.children or not card.children.center then return end
    local x = RAGE_POS[math.min(e.charge or 0, 5)] or 14
    card.children.center:set_sprite_pos({ x = x, y = 0 })
end

-- 15. Ярость: каждый повтор заряжает её (+1, до 5). Заряженная Ярость
--     даёт следующей засчитанной карте ещё один повтор и обнуляется.
--     (заряд копится в LAYER.on_repeat)
SMODS.Joker {
    key = 'rage', atlas = 'jokers', pos = { x = 14, y = 0 },
    set_sprites = function(self, card, front)
        if card.ability and card.ability.extra then LAYER.rage_sprite(card) end
    end,
    rarity = 2, cost = 6, blueprint_compat = false,
    config = { extra = { charge = 0, need = 5 } },
    loc_vars = function(self, info_queue, card) return { vars = { card.ability.extra.need, card.ability.extra.charge } } end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and not context.blueprint
            and card.ability.extra.charge >= card.ability.extra.need then
            card.ability.extra.charge = 0
            G.E_MANAGER:add_event(Event({ func = function() LAYER.rage_sprite(card); return true end }))
            return { repetitions = 1, message = localize('k_again_ex'), colour = G.C.RED }
        end
    end,
}
