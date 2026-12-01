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
            j_layer_lonely   = { name = 'Lonely Joker', text = { '{C:purple}+#1#{} Layer', 'When the {C:purple}Layer{} meter is full,', 'becomes {C:attention}Joyful Joker{}' } },
            j_layer_joyful   = { name = 'Joyful Joker', text = { '{C:chips}+#1#{} Chips, {C:mult}+#2#{} Mult', 'When the {C:attention}chip score{} is reached,', 'becomes {C:attention}Lonely{} again' } },
            j_layer_boom     = { name = 'Boom Joker', text = { '{C:purple}+#1#{} Layer', 'Loses {C:red}#2#{} after each trigger', '{C:red}Explodes{} at zero' } },
            j_layer_mean     = { name = 'Mean Joker', text = { 'When a Joker {C:attention}repeats{}', "another Joker's ability,", 'it repeats {C:attention}once more{}', 'and that Joker is {C:red}disabled{}', 'for the next hand' } },
            j_layer_savings  = { name = 'Savings Account', text = { 'Earn {C:money}$1{} for every {C:attention}#1#%{}', '{C:purple}Layer{} overflow', 'at end of round', '{C:inactive}(max #2#%){}' } },
            j_layer_survivor = { name = 'Survivor Joker', text = { 'If {C:purple}Layer{} is short by', 'at most {C:attention}#1#%{}, destroy this', 'and beat the blind anyway' } },
            j_layer_rage     = { name = 'Rage', text = { 'Each {C:attention}retrigger{} charges it', 'When charged ({C:attention}#1#{}), the next', 'card {C:attention}retriggers{} once more', '{C:inactive}(charge: #2#/#1#){}' } },
        },
        Tag = {
            tag_layer_layered = { name = 'Layered Tag', text = { 'Next blind needs', 'no {C:purple}Layer{},', 'but takes {C:money}half{} your money' } },
        },
        Planet = {
            c_layer_sun = { name = 'The Sun', text = { '{S:0.8}({S:0.8,V:1}lvl.#1#{S:0.8}){} Level up', '{C:attention}#2#', '{C:mult}+#3#{} Mult and', '{C:chips}+#4#{} chips' } },
            c_layer_nova = { name = 'Nova', text = { '{S:0.8}({S:0.8,V:1}lvl.#1#{S:0.8}){} Level up', '{C:attention}#2#', '{C:mult}+#3#{} Mult and', '{C:chips}+#4#{} chips' } },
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
        Blind = {
            bl_layer_slime    = { name = 'The Slime', text = { 'Requires {C:attention}2X{}', '{C:purple}Layer{}' } },
            bl_layer_splitter = { name = 'The Splitter', text = { '{C:purple}Layer{} from each hand', 'is reduced by {C:attention}50%{}' } },
            bl_layer_greedy   = { name = 'The Greedy', text = { 'Each {C:attention}retrigger{}', 'costs {C:money}$1{}' } },
        },
        Other = {
            layer_countdown = { name = 'Countdown', text = { 'Destroyed after', '{C:attention}#1#{} more uses', '{C:inactive}(of #2#){}' } },
            layer_layered_seal = { name = 'Layered Seal', text = { 'Retrigger this card {C:attention}once{}', 'On the retrigger its chips', 'go to {C:purple}Layer{} instead of score' } },
        },
    },
    misc = {
        labels = { layer_countdown = 'Countdown', layer_layered_seal = 'Layered Seal' },
        dictionary = { k_layer_boom = 'Boom!', k_layer = 'Layer' },
        v_dictionary = { a_layer_uses_left = '#1# left' },
        poker_hands = { layer_skip_straight_flush = 'Skip Straight Flush', layer_skip_straight = 'Skip Straight' },
        poker_hand_descriptions = { layer_skip_straight_flush = { 'Skip Straight with all', 'cards of the same suit' }, layer_skip_straight = { '5 cards in a row, skipping every', 'other rank (e.g. 10 8 6 4 2 or 9 7 5 3 A)' } },
        challenge_names = { c_layer_first = 'First Layer', c_layer_countdown = 'Countdown', c_layer_pure = 'Pure Layer' },
        v_text = {
            ch_c_layer_enabled = { '{C:purple}Layer{} mechanic' },
            ch_c_layer_common_only = { 'Only {C:blue}Common{} Jokers' },
            ch_c_layer_target_pct = { '{C:purple}Layer{} target is only {C:attention}#1#%{} of normal' },
            ch_c_layer_countdown = { 'Cards and Jokers last {C:attention}#1#{} uses' },
            ch_c_layer_pure = { 'Only {C:purple}Layer{} matters, no chips needed. Only mod Jokers' },
            ch_c_layer_target_add = { '{C:purple}Layer{} target {C:attention}+#1#{}' },
            ch_c_layer_pure_seal = { 'All cards have a {C:purple}Layered Seal{}, new ones too' },
        },
    },
}
