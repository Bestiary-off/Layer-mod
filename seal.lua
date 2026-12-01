-- Слоёная печать: карта срабатывает ещё раз, но на повторе её фишки
-- уходят не в очки, а в слой (на повторе король даёт -10 фишек и +10 слоя).
local seal = SMODS.Seal {
    key = 'layered',
    atlas = 'seal',
    pos = { x = 0, y = 0 },
    badge_colour = HEX('9B59B6'),
    in_pool = function(self, args) return LAYER.in_pool() end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            return { repetitions = 1 }
        end
        if context.main_scoring and context.cardarea == G.play and card.repetition_trigger then
            local value = card:get_chip_bonus()
            LAYER.add(value)
            -- повтор и так даёт +value фишек, поэтому снимаем 2*value: итог -value
            return {
                chips = -2 * value,
                message = '+' .. value .. ' ' .. localize('k_layer'),
                colour = G.C.PURPLE,
            }
        end
    end,
}
LAYER.SEAL_KEY = seal.key
