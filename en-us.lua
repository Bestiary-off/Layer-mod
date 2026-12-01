return {
    descriptions = {
        Joker = {
            j_layer_fate   = { name = 'Joker of Fate', text = { '{C:purple}+#1#{} Layer and', '{C:chips}+#2#{} Chips' } },
            j_layer_mute   = { name = 'Mute Joker', text = { 'Each {C:attention}retrigger{} gives', '{C:purple}+3{} extra Layer' } },
            j_layer_accum  = { name = 'Hoarding Joker', text = { 'If a card or Joker triggers', '{C:attention}4{} times in one hand,', '{C:purple}+50{} Layer' } },
            j_layer_fast   = { name = 'Quick Joker', text = { 'If hand contains a', '{C:attention}Full House{}, {C:purple}+#1#{} Layer' } },
            j_layer_cake   = { name = 'Cake', text = { 'Each triggered {C:spades}Spade{}', 'gives {X:purple,C:white}X#1#{} Layer this hand' } },
            j_layer_hell   = { name = 'Hell Joker', text = { 'Each {C:attention}retrigger{} gives {C:purple}+10{} Layer', 'and {C:chips}-10{} Chips this hand' } },
            j_layer_mighty = { name = 'Mighty Joker', text = { 'If played hand contains', 'an {C:attention}Ace{}, {X:purple,C:white}X#1#{} Layer', 'this hand' } },
            j_layer_fat    = { name = 'Fat Joker', text = { 'If hand contains {C:attention}Three of a Kind{}:', '{C:mult}+#1#{} Mult and', '{C:purple}+#2#{} Layer per {C:attention}retrigger{}' } },
        },
        Tarot = {
            c_layer_traveler = { name = 'The Traveler', text = { 'Adds a random {C:attention}Seal{}', 'to {C:attention}1{} selected card' } },
        },
        Spectral = {
            c_layer_plague  = { name = 'Plague', text = { 'Adds a {C:purple}Layered Seal{}', 'to {C:attention}1{} selected card' } },
            c_layer_glimpse = { name = 'Glimpse', text = { 'All cards {C:attention}in hand{} get', 'a random {C:attention}Seal{}', '{C:red}-1{} discard permanently' } },
        },
        Back = {
            b_layer_fate   = { name = 'Deck of Fate', text = { 'Only {C:attention}face cards{} and {C:attention}Aces{},', 'all with a {C:red}Red Seal{}', '{C:purple}Layer{} mechanic' } },
            b_layer_arcana = { name = 'Enlightened Deck', text = { 'After each {C:attention}Ante{}, a free', '{C:tarot}Mega Arcana Pack{}', 'No {C:attention}consumable{} slots',
                'Start with {C:attention}1{} Negative Eternal', '{C:attention}Hanging Chad{}', '{C:purple}Layer{} mechanic' } },
            b_layer_chaos  = { name = 'Repeat Deck', text = { 'Random cards', 'with random {C:attention}Seals{}', '{C:red}-1{} Joker slot', '{C:purple}Layer{} mechanic' } },
        },
        Other = {
            layer_layered_seal = { name = 'Layered Seal', text = { 'Retrigger this card {C:attention}once{}', 'On the retrigger its chips', 'go to {C:purple}Layer{} instead of score' } },
        },
    },
    misc = {
        labels = { layer_layered_seal = 'Layered Seal' },
        dictionary = { k_layer = 'Layer' },
    },
}
