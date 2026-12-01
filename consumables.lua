local function random_seal(seed)
    return SMODS.poll_seal({ guaranteed = true, key = seed })
end

local function seal_card(c, seal)
    G.E_MANAGER:add_event(Event({
        trigger = 'after', delay = 0.1,
        func = function()
            c:set_seal(seal, nil, true)
            c:juice_up(0.3, 0.5)
            return true
        end
    }))
end

-- Путешественник: 1 выбранной карте случайная печать
SMODS.Consumable {
    key = 'traveler', set = 'Tarot', atlas = 'consumables', pos = { x = 0, y = 0 },
    cost = 3, config = { max_highlighted = 1 },
    in_pool = function(self, args) return LAYER.in_pool() end,
    can_use = function(self, card) return G.hand and #G.hand.highlighted == 1 end,
    use = function(self, card, area, copier)
        seal_card(G.hand.highlighted[1], random_seal('layer_traveler'))
        delay(0.5)
        G.E_MANAGER:add_event(Event({ func = function() G.hand:unhighlight_all(); return true end }))
    end,
}

-- Чума (спектральная): 1 выбранной карте Слоёная печать
SMODS.Consumable {
    key = 'plague', set = 'Spectral', atlas = 'consumables', pos = { x = 1, y = 0 },
    cost = 4, config = { max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[LAYER.SEAL_KEY]
        return {}
    end,
    in_pool = function(self, args) return LAYER.in_pool() end,
    can_use = function(self, card) return G.hand and #G.hand.highlighted == 1 end,
    use = function(self, card, area, copier)
        seal_card(G.hand.highlighted[1], LAYER.SEAL_KEY)
        delay(0.5)
        G.E_MANAGER:add_event(Event({ func = function() G.hand:unhighlight_all(); return true end }))
    end,
}

-- Просвета (спектральная): всем картам в руке случайная печать, -1 сброс навсегда
SMODS.Consumable {
    key = 'glimpse', set = 'Spectral', atlas = 'consumables', pos = { x = 2, y = 0 },
    cost = 4,
    in_pool = function(self, args) return LAYER.in_pool() end,
    can_use = function(self, card) return G.hand and #G.hand.cards > 0 end,
    use = function(self, card, area, copier)
        for i, c in ipairs(G.hand.cards) do
            seal_card(c, random_seal('layer_glimpse'))
        end
        if G.GAME.round_resets.discards > 0 then
            G.GAME.round_resets.discards = G.GAME.round_resets.discards - 1
        end
        if G.GAME.current_round.discards_left > 0 then ease_discard(-1) end
    end,
}
