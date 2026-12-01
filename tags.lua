-- Слоёный тег: следующий блайнд не требует слоя, но забирает половину денег
SMODS.Tag {
    key = 'layered', atlas = 'tags', pos = { x = 0, y = 0 },
    config = { type = 'round_start_bonus' },
    in_pool = function(self, args) return LAYER.enabled() end,
    apply = function(self, tag, context)
        if context.type == 'round_start_bonus' and LAYER.enabled() then
            G.GAME.layer.free_id = LAYER.blind_id()
            local lose = math.floor(math.max(0, G.GAME.dollars) / 2)
            tag:yep('+', G.C.PURPLE, function() return true end)
            if lose > 0 then ease_dollars(-lose) end
            tag.triggered = true
            return true
        end
    end,
}
