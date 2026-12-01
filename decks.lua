-- Общая логика колод слоя
local function back_calculate(self, back, context)
    -- Просвещённая колода: после победы над боссом бесплатный Мега-набор таро (через тег «Амулет»)
    if self.layer_arcana and context.end_of_round and (context.beat_boss or (G.GAME.blind and G.GAME.blind.boss)) and not context.game_over then
        local L = G.GAME.layer
        if L and L.arcana_ante ~= G.GAME.round_resets.ante then
            L.arcana_ante = G.GAME.round_resets.ante
            G.E_MANAGER:add_event(Event({ func = function() add_tag(Tag('tag_charm')); return true end }))
        end
    end
end

local function calc_dollar_bonus(self, back)
    local d = LAYER.dollar_bonus()
    if d > 0 then return d end
end

-- 1. Колода судьбы: только лицевые карты и тузы, все с Красной печатью
SMODS.Back {
    key = 'fate', atlas = 'backs', pos = { x = 0, y = 0 },
    apply = function(self, back)
        LAYER.init_run()
        G.E_MANAGER:add_event(Event({
            func = function()
                for i = #G.playing_cards, 1, -1 do
                    local c = G.playing_cards[i]
                    local id = c:get_id()
                    if id >= 11 and id <= 14 then
                        c:set_seal('Red', true, true)
                    else
                        c:remove()
                    end
                end
                G.GAME.starting_deck_size = #G.playing_cards
                return true
            end
        }))
    end,
    calculate = back_calculate,
    calc_dollar_bonus = calc_dollar_bonus,
}

-- 2. Просвещённая колода: нет слотов расходников,
--    после каждого анте бесплатный Мега-набор таро
SMODS.Back {
    key = 'arcana', atlas = 'backs', pos = { x = 1, y = 0 },
    config = { consumable_slot = -2 },
    layer_arcana = true,
    apply = function(self, back)
        LAYER.init_run()
        -- Старт: 1 негативный вечный «Бюллетеня» (Hanging Chad), чтобы было чем делать повторы
        G.E_MANAGER:add_event(Event({
            func = function()
                for _ = 1, 1 do
                    local c = SMODS.add_card({ key = 'j_hanging_chad', area = G.jokers, edition = 'e_negative', skip_materialize = true })
                    if c then c:set_eternal(true) end
                end
                return true
            end
        }))
    end,
    calculate = back_calculate,
    calc_dollar_bonus = calc_dollar_bonus,
}

-- 3. Повторная колода: случайные карты со случайной печатью, -1 слот джокера
SMODS.Back {
    key = 'chaos', atlas = 'backs', pos = { x = 2, y = 0 },
    config = { joker_slot = -1 },
    apply = function(self, back)
        LAYER.init_run()
        G.E_MANAGER:add_event(Event({
            func = function()
                -- Не меняем ранг у существующих карт (из-за этого картинка карты
                -- расходилась с её настоящим рангом), а создаём колоду заново.
                local suits = { 'Spades', 'Hearts', 'Clubs', 'Diamonds' }
                local ranks = { '2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King', 'Ace' }
                local n = #G.playing_cards
                for i = #G.playing_cards, 1, -1 do
                    G.playing_cards[i]:remove()
                end
                for _ = 1, n do
                    local suit = SMODS.Suits[pseudorandom_element(suits, pseudoseed('layer_chaos_suit'))]
                    local rank = SMODS.Ranks[pseudorandom_element(ranks, pseudoseed('layer_chaos_rank'))]
                    local front = G.P_CARDS[suit.card_key .. '_' .. rank.card_key]
                    local c = create_playing_card({ front = front, center = G.P_CENTERS.c_base }, G.deck, true, true)
                    c:set_seal(SMODS.poll_seal({ guaranteed = true, key = 'layer_chaos_seal' }), true, true)
                end
                G.GAME.starting_deck_size = #G.playing_cards
                return true
            end
        }))
    end,
    calculate = back_calculate,
    calc_dollar_bonus = calc_dollar_bonus,
}
