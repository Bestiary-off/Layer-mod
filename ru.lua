return {
    descriptions = {
        Joker = {
            j_layer_fate   = { name = 'Джокер судьбы', text = { '{C:purple}+#1#{} слоя и', '{C:chips}+#2#{} фишек' } },
            j_layer_mute   = { name = 'Немой джокер', text = { 'Каждый {C:attention}повтор{} даёт', 'ещё {C:purple}+3{} слоя' } },
            j_layer_accum  = { name = 'Накопительный джокер', text = { 'Если карта или джокер', 'сработали {C:attention}4{} раза за руку,', '{C:purple}+50{} слоя' } },
            j_layer_fast   = { name = 'Быстрый джокер', text = { 'Если рука содержит', '{C:attention}Фулл хаус{}, {C:purple}+#1#{} слоя' } },
            j_layer_cake   = { name = 'Торт', text = { 'Каждая сработавшая карта', '{C:spades}пик{} даёт {X:purple,C:white}X#1#{} к слою', 'этой руки' } },
            j_layer_hell   = { name = 'Адский джокер', text = { 'Каждый {C:attention}повтор{} даёт {C:purple}+10{} слоя', 'и {C:chips}-10{} фишек этой руки' } },
            j_layer_mighty = { name = 'Могучий джокер', text = { 'Если в сыгранной руке', 'есть {C:attention}туз{}, {X:purple,C:white}X#1#{} к слою', 'этой руки' } },
            j_layer_fat    = { name = 'Толстый джокер', text = { 'Если рука содержит {C:attention}Сет{}:', '{C:mult}+#1#{} множителя и', '{C:purple}+#2#{} слоя за каждый {C:attention}повтор{}' } },
            j_layer_lonely   = { name = 'Одинокий джокер', text = { '{C:purple}+#1#{} слоя', 'Когда шкала {C:purple}слоя{} заполнена,', 'становится {C:attention}Радостным джокером{}' } },
            j_layer_joyful   = { name = 'Радостный джокер', text = { '{C:chips}+#1#{} фишек, {C:mult}+#2#{} множителя', 'Когда набран {C:attention}счёт фишек{},', 'снова становится {C:attention}Одиноким{}' } },
            j_layer_boom     = { name = 'Бум джокер', text = { '{C:purple}+#1#{} слоя', 'После каждого срабатывания', 'на {C:red}#2#{} меньше', 'На нуле {C:red}взрывается{}' } },
            j_layer_mean     = { name = 'Мерзкий джокер', text = { 'Когда джокер {C:attention}повторяет{}', 'действие другого джокера,', 'оно повторяется {C:attention}ещё раз{},', 'а тот джокер {C:red}отключается{}', 'на следующую руку' } },
            j_layer_savings  = { name = 'Сберегательный счёт', text = { '{C:money}$1{} за каждые {C:attention}#1#%{}', 'переполнения шкалы {C:purple}слоя{}', 'в конце раунда', '{C:inactive}(максимум #2#%){}' } },
            j_layer_survivor = { name = 'Выживший джокер', text = { 'Если {C:purple}слоя{} не хватает', 'не больше {C:attention}#1#%{}, уничтожается', 'и блайнд всё равно пройден' } },
            j_layer_rage     = { name = 'Ярость', text = { 'Каждый {C:attention}повтор{} заряжает её', 'Заряжена ({C:attention}#1#{}) - следующая', 'карта срабатывает {C:attention}ещё раз{}', '{C:inactive}(заряд: #2#/#1#){}' } },
        },
        Tag = {
            tag_layer_layered = { name = 'Слоёный тег', text = { 'Следующий блайнд', 'не требует {C:purple}слоя{},', 'но забирает {C:money}половину{} денег' } },
        },
        Planet = {
            c_layer_sun = { name = 'Солнце', text = { '{S:0.8}({S:0.8,V:1}ур.#1#{S:0.8}){} Улучшает', '{C:attention}#2#', '{C:mult}+#3#{} множ. и', '{C:chips}+#4#{} фишек' } },
            c_layer_nova = { name = 'Нова', text = { '{S:0.8}({S:0.8,V:1}ур.#1#{S:0.8}){} Улучшает', '{C:attention}#2#', '{C:mult}+#3#{} множ. и', '{C:chips}+#4#{} фишек' } },
        },
        Tarot = {
            c_layer_traveler = { name = 'Путешественник', text = { 'Даёт {C:attention}1{} выбранной карте', 'случайную {C:attention}печать{}' } },
        },
        Spectral = {
            c_layer_plague  = { name = 'Чума', text = { 'Даёт {C:attention}1{} выбранной карте', '{C:purple}Слоёную печать{}' } },
            c_layer_glimpse = { name = 'Просвета', text = { 'Всем картам {C:attention}в руке{}', 'случайная {C:attention}печать{}', '{C:red}-1{} сброс навсегда' } },
        },
        Back = {
            b_layer_fate   = { name = 'Колода судьбы', text = { 'Только {C:attention}лицевые карты{} и {C:attention}тузы{},', 'все с {C:red}Красной печатью{}', 'Механика {C:purple}Слой{}' } },
            b_layer_arcana = { name = 'Просвещённая колода', text = { 'После каждого {C:attention}анте{}', 'бесплатный {C:tarot}Мега-набор таро{}', 'Нет слотов {C:attention}расходников{}',
                'Старт: {C:attention}1{} негативный вечный', '{C:attention}Бюллетень{}', 'Механика {C:purple}Слой{}' } },
            b_layer_chaos  = { name = 'Повторная колода', text = { 'Случайные карты', 'со случайной {C:attention}печатью{}', '{C:red}-1{} слот джокера', 'Механика {C:purple}Слой{}' } },
        },
        Blind = {
            bl_layer_slime    = { name = 'Слайм', text = { 'Нужно в {C:attention}2{} раза', 'больше {C:purple}слоя{}' } },
            bl_layer_splitter = { name = 'Распределитель', text = { '{C:purple}Слой{} каждой руки', 'уменьшен на {C:attention}50%{}' } },
            bl_layer_greedy   = { name = 'Жадный', text = { 'Каждый {C:attention}повтор{}', 'забирает {C:money}$1{}' } },
        },
        Other = {
            layer_countdown = { name = 'Отсчёт', text = { 'Уничтожится через', '{C:attention}#1#{} использований', '{C:inactive}(из #2#){}' } },
            layer_layered_seal = { name = 'Слоёная печать', text = { 'Карта срабатывает {C:attention}ещё раз{}', 'На повторе её фишки', 'уходят в {C:purple}слой{}, а не в очки' } },
        },
    },
    misc = {
        labels = { layer_countdown = 'Отсчёт', layer_layered_seal = 'Слоёная печать' },
        dictionary = { k_layer_boom = 'Бум!', k_layer = 'Слой' },
        v_dictionary = { a_layer_uses_left = 'Осталось: #1#' },
        poker_hands = { layer_skip_straight_flush = 'Чрезстрит-флеш', layer_skip_straight = 'Чрезстрит' },
        poker_hand_descriptions = { layer_skip_straight_flush = { 'Чрезстрит из карт', 'одной масти' }, layer_skip_straight = { '5 карт по порядку через одну', '(например 10 8 6 4 2 или 9 7 5 3 A)' } },
        challenge_names = { c_layer_first = 'Первый слой', c_layer_countdown = 'Обратный отсчёт', c_layer_pure = 'Чистый слой' },
        v_text = {
            ch_c_layer_enabled = { 'Механика {C:purple}Слой{}' },
            ch_c_layer_common_only = { 'Только {C:blue}обычные{} джокеры' },
            ch_c_layer_target_pct = { 'Цель {C:purple}слоя{}: только {C:attention}#1#%{} от обычной' },
            ch_c_layer_countdown = { 'Карты и джокеры живут {C:attention}#1#{} использований' },
            ch_c_layer_pure = { 'Нужен только {C:purple}слой{}, фишки не нужны. Только джокеры мода' },
            ch_c_layer_target_add = { 'Цель {C:purple}слоя{} больше на {C:attention}#1#{}' },
            ch_c_layer_pure_seal = { 'Все карты со {C:purple}Слоёной печатью{}, новые тоже' },
        },
    },
}
