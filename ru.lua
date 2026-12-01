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
        Other = {
            layer_layered_seal = { name = 'Слоёная печать', text = { 'Карта срабатывает {C:attention}ещё раз{}', 'На повторе её фишки', 'уходят в {C:purple}слой{}, а не в очки' } },
        },
    },
    misc = {
        labels = { layer_layered_seal = 'Слоёная печать' },
        dictionary = { k_layer = 'Слой' },
    },
}
