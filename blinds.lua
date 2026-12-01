-- Босс-блайнды слоя (только на колодах мода)

local function boss(key, y, colour)
    SMODS.Blind {
        key = key,
        atlas = 'blinds',
        pos = { x = 0, y = y },
        boss = { min = 1 },
        mult = 2,
        dollars = 5,
        boss_colour = HEX(colour),
        in_pool = function() return LAYER.enabled() end,
    }
end

boss('slime',    0, '6BBF59') -- Слайм: цель слоя ×2
boss('splitter', 1, '4A90C2') -- Распределитель: слой руки −50%
boss('greedy',   2, '2E7D32') -- Жадный: каждый повтор −$1
