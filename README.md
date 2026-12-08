# Слой / Layer — мод для Balatro (альфа 0.3.0)

**RU** · [English below](#english)

GitHub: https://github.com/Bestiary-off/Layer-mod

## Что это

Мод добавляет в Balatro вторую шкалу — **Слой**. Чтобы пройти блайнд, теперь нужно заполнить **обе шкалы**: обычный счёт фишек и шкалу Слоя.

**Как набирать Слой:** каждый **повтор** даёт +1 очко Слоя. Повтор — это любое повторное срабатывание: ретриггер карты (Красная печать, Бюллетень и т. п.) или копия способности джокера (Чертёж, Мозговой штурм).

**Сколько нужно:**
- Анте 1: 3 / 5 / 7 (малый / большой / босс).
- Анте 2: 14 / 16 / 18. Анте 3: 36 / 38 / 40. Дальше цель продолжает расти.
- Ваучеры, которые снижают анте, снижают и цель Слоя.
- Нужное количество видно заранее, на экране выбора блайнда.

**Награда за скорость:** заполнил Слой за 1 руку — $4, за 2 — $3, за 3 — $2, за 4 — $1.

**Где работает:** механика Слоя и все новые карты появляются **только** на трёх колодах мода и в трёх испытаниях мода. Обычные колоды не меняются.

## Колоды

| Колода | Особенность |
|---|---|
| Колода судьбы | Только картинки и тузы, у всех Красная печать |
| Просвещённая колода | Нет слотов расходников; после каждого босса бесплатный Мега-набор таро; на старте негативный вечный Бюллетень |
| Повторная колода | Случайные карты со случайными печатями; −1 слот джокера |

## Джокеры (21)

| Джокер | Редкость | Что делает |
|---|---|---|
| Джокер судьбы | Обычный | +5 Слоя и +75 фишек за руку |
| Немой | Необычный | +3 Слоя за каждый повтор |
| Накопительный | Необычный | +50 Слоя, если карта или джокер сработали 4 раза за руку |
| Быстрый | Необычный | +15 Слоя за Фулл-хаус |
| Торт | Редкий | ×1.25 к Слою руки за каждую сыгранную пику |
| Адский | Обычный | +10 Слоя и −10 фишек за каждый повтор |
| Могучий | Редкий | ×1.5 к Слою руки, если в ней есть туз |
| Толстый | Обычный | При Сете: +5 множителя и +2 Слоя за каждый повтор |
| Одинокий | Необычный | +10 Слоя. Когда Слой заполнен — превращается в Радостного |
| Радостный | (только превращением) | +50 фишек и +5 множителя. Когда набран счёт фишек — снова Одинокий |
| Бум | Обычный | +30 Слоя, с каждым разом на 5 меньше. На нуле взрывается |
| Мерзкий | Редкий | Когда джокер повторяет другого, тот срабатывает ещё раз, но отключается на следующую руку |
| Сберегательный счёт | Необычный | $1 за каждые 25% переполнения Слоя (максимум 200%) |
| Выживший | Обычный | Если в последней руке Слоя не хватило не больше 30% — погибает и засчитывает блайнд |
| Ярость | Необычный | Каждый повтор заряжает её. На 5 зарядах следующая карта срабатывает ещё раз |
| Кривой | Необычный | Когда карта повторяется, она срабатывает ещё раз, но даёт только Слой (столько, сколько у неё фишек) |
| Странный | Обычный | +1 Слоя |
| Грубый | Обычный | +3 Слоя за каждого джокера, который повторил действие или был скопирован |
| Эскиз | Редкий | Копирует джокера справа, после срабатывания — слева, и так по очереди. Открывается победой на Просвещённой колоде |
| Рыцарь | Редкий | ×1.45 к Слою руки за каждого валета в руке. Открывается победой на Повторной колоде |
| Счётчик | Необычный | Последняя засчитанная карта срабатывает ещё раз. Открывается победой на Колоде судьбы |

## Карты, улучшение, печати и тег

- **Путешественник** (Таро) — случайная печать на 1 карту.
- **Чума** (Спектральная) — Слоёная печать на 1 карту.
- **Просвета** (Спектральная) — случайные печати на все карты в руке, −1 сброс навсегда.
- **Слоёная печать** — карта срабатывает ещё раз; на повторе её фишки идут в Слой, а не в счёт.
- **Судьбы** (Таро, очень редкое, только в наборах таро) — делает 1 карту Слоёной.
- **Слоёная карта** (улучшение) — даёт N фишек и N Слоя (N = ранг, максимум 11), потом срабатывает ещё раз с N−1, N−2… до 1.
- **Преслой** (печать) — $3, когда карта сыграна, плюс всё от Слоёной печати.
- **Космослой** (печать) — планета последней руки, если карта осталась в руке в конце раунда, плюс всё от Слоёной печати.
- **Слоёный тег** — следующий блайнд не требует Слоя, но забирает половину ваших денег.

## Новые покерные руки

- **Чрезстрит** — 5 карт подряд через одну: 10 8 6 4 2, 9 7 5 3 A. Улучшается планетой **Солнце**.
- **Чрезстрит-флеш** — то же, но одной масти. Улучшается планетой **Нова**.

## Боссы

- **Слайм** — Слоя нужно в 2 раза больше.
- **Распределитель** — каждая рука даёт на 50% меньше Слоя.
- **Жадный** — каждый повтор забирает $1.

## Испытания

- **Первый слой** — только обычные джокеры; цель Слоя всего 25%; на старте вечный негативный Джокер судьбы.
- **Обратный отсчёт** — каждая карта и каждый джокер живут 5 использований; на старте 2 Бюллетеня.
- **Чистый слой** — фишки не нужны, только Слой; в магазине только джокеры мода; все карты со Слоёной печатью; цель Слоя +5.

## Установка

1. Установите [Lovely](https://github.com/ethangreen-dev/lovely-injector) и [Steamodded](https://github.com/Steamodded/smods).
2. Распакуйте папку `LayerMod` в папку модов:
   - Windows: `%AppData%\Balatro\Mods\`
   - macOS: `~/Library/Application Support/Balatro/Mods/`
3. Запустите игру и выберите одну из колод мода или испытание.

Через r2modman / Thunderstore Mod Manager мод ставится в один клик вместе со Steamodded.

## Об авторстве

Идея, весь арт, баланс и тестирование — мои (**Bestiary**). Нейросетью написан только код.

## Что дальше

### Что нового в 0.3.0

- 6 новых джокеров: Кривой, Странный, Грубый, Эскиз, Рыцарь, Счётчик. Эскиз, Рыцарь и Счётчик открываются победой на колодах мода.
- Новое улучшение карт — **Слоёная карта** — и новая карта Таро **Судьбы** (очень редкая).
- Две новые печати: **Преслой** и **Космослой**.
- Иконка мода.
- Исправления: Слоёная печать теперь работает как в описании (первое срабатывание даёт фишки, повтор — Слой); штраф Адского джокера учитывает все повторы руки; Бум джокер не может быть вечным; повторы джокеров засчитываются и без других модов; проверка победы надёжнее работает вместе с Talisman.
- JokerDisplay показывает значения и у новых джокеров.

### Роадмап

Планы могут меняться.

- **0.4:** 8 новых джокеров, новая ставка, 7 испытаний, правки баланса, новые теги, улучшения механики Слоя, новое издание.
- **0.5:** 10 новых джокеров, новые спектральная карта и карта Таро, новый тег, новые боссы, новые испытания, возможно секретное добавление.

После 0.5 — только если моду будет интересен игрокам.

Это альфа-версия: возможны баги и правки баланса. Буду рад отзывам и найденным ошибкам!

---

## English

GitHub: https://github.com/Bestiary-off/Layer-mod

## What is it

This mod adds a second meter to Balatro: **Layer**. To beat a blind you now have to fill **both meters**: the usual chip score and the Layer meter.

**How to earn Layer:** every **repeat** gives +1 Layer. A repeat is any extra trigger: a card retrigger (Red Seal, Hanging Chad, etc.) or a copied joker ability (Blueprint, Brainstorm).

**How much you need:**
- Ante 1: 3 / 5 / 7 (small / big / boss).
- Ante 2: 14 / 16 / 18. Ante 3: 36 / 38 / 40. It keeps growing after that.
- Vouchers that lower the ante lower the Layer target too.
- The required Layer is shown on the blind select screen.

**Speed bonus:** fill the Layer in 1 hand for $4, in 2 for $3, in 3 for $2, in 4 for $1.

**Where it applies:** the Layer mechanic and all new cards appear **only** on the mod's three decks and three challenges. Vanilla decks are unchanged.

## Decks

| Deck | Feature |
|---|---|
| Deck of Fate | Face cards and Aces only, all with Red Seals |
| Enlightened Deck | No consumable slots; free Mega Arcana Pack after each boss; starts with a Negative Eternal Hanging Chad |
| Repeat Deck | Random cards with random seals; −1 joker slot |

## Jokers (21)

| Joker | Rarity | Effect |
|---|---|---|
| Joker of Fate | Common | +5 Layer and +75 chips per hand |
| Mute Joker | Uncommon | +3 Layer per repeat |
| Hoarding Joker | Uncommon | +50 Layer if a card or joker triggers 4 times in one hand |
| Quick Joker | Uncommon | +15 Layer on a Full House |
| Cake | Rare | ×1.25 hand Layer per scored Spade |
| Hell Joker | Common | +10 Layer and −10 chips per repeat |
| Mighty Joker | Rare | ×1.5 hand Layer if the hand contains an Ace |
| Fat Joker | Common | With Three of a Kind: +5 Mult and +2 Layer per repeat |
| Lonely Joker | Uncommon | +10 Layer. Becomes Joyful Joker once the Layer is full |
| Joyful Joker | (transform only) | +50 chips and +5 Mult. Turns back into Lonely once the chip score is reached |
| Boom Joker | Common | +30 Layer, 5 less each time. Explodes at zero |
| Mean Joker | Rare | When a joker repeats another, that joker triggers once more but is disabled next hand |
| Savings Account | Uncommon | $1 for every 25% of Layer overflow (up to 200%) |
| Survivor Joker | Common | If the last hand leaves you at most 30% short on Layer, it dies and the blind counts as beaten |
| Rage | Uncommon | Each repeat charges it. At 5 charges the next card retriggers once more |
| Crooked Joker | Uncommon | When a card retriggers, it triggers once more giving only Layer (equal to its chips) |
| Strange Joker | Common | +1 Layer |
| Rude Joker | Common | +3 Layer for each joker that retriggered or was copied |
| Sketch | Rare | Copies the joker to the right, then the left after it triggers, alternating. Unlocked by winning with the Enlightened Deck |
| Knight Joker | Rare | ×1.45 hand Layer for each Jack held in hand. Unlocked by winning with the Repeat Deck |
| Counter | Uncommon | Retriggers the last scored card. Unlocked by winning with the Deck of Fate |

## Cards, enhancement, seals and tag

- **The Traveler** (Tarot) — random seal on 1 card.
- **Plague** (Spectral) — Layered Seal on 1 card.
- **Glimpse** (Spectral) — random seals on every card in hand, −1 discard permanently.
- **Layered Seal** — the card retriggers; the repeat's chips go to Layer instead of score.
- **Destiny** (Tarot, very rare, Arcana packs only) — turns 1 card into a Flaky Card.
- **Flaky Card** (enhancement) — scores N chips and N Layer (N = rank, max 11), then retriggers with N−1, N−2… down to 1.
- **Gold Layer Seal** — $3 when the card is played, plus everything from the Layered Seal.
- **Cosmo Layer Seal** — Planet for the last hand if held in hand at end of round, plus everything from the Layered Seal.
- **Layered Tag** — the next blind needs no Layer, but takes half your money.

## New poker hands

- **Skip Straight** — 5 cards in a row, skipping every other rank: 10 8 6 4 2, 9 7 5 3 A. Leveled by the planet **The Sun**.
- **Skip Straight Flush** — the same, all one suit. Leveled by the planet **Nova**.

## Bosses

- **The Slime** — needs 2× Layer.
- **The Splitter** — every hand gives 50% less Layer.
- **The Greedy** — every repeat costs $1.

## Challenges

- **First Layer** — Common jokers only; Layer target only 25%; start with an Eternal Negative Joker of Fate.
- **Countdown** — every card and joker lasts 5 uses; start with 2 Hanging Chads.
- **Pure Layer** — no chips needed, only Layer; only mod jokers in the shop; every card has a Layered Seal; Layer target +5.

## Install

1. Install [Lovely](https://github.com/ethangreen-dev/lovely-injector) and [Steamodded](https://github.com/Steamodded/smods).
2. Put the `LayerMod` folder into your Mods folder:
   - Windows: `%AppData%\Balatro\Mods\`
   - macOS: `~/Library/Application Support/Balatro/Mods/`
3. Start the game and pick one of the mod's decks or challenges.

With r2modman / Thunderstore Mod Manager it installs in one click together with Steamodded.

## Credits

The idea, all the art, the balance and the testing are mine (**Bestiary**). Only the code was written by AI.

## What's next

### What's new in 0.3.0

- 6 new jokers: Crooked, Strange, Rude, Sketch, Knight, Counter. Sketch, Knight and Counter are unlocked by winning with the mod's decks.
- A new card enhancement, the **Flaky Card**, and a new Tarot card, **Destiny** (very rare).
- Two new seals: **Gold Layer Seal** and **Cosmo Layer Seal**.
- Mod icon.
- Fixes: the Layered Seal now works as described (first trigger gives chips, the repeat gives Layer); Hell Joker's penalty counts every repeat in the hand; Boom Joker can't be Eternal; joker retriggers count without other mods; the win check works more reliably with Talisman.
- JokerDisplay shows values for the new jokers too.

### Roadmap

Plans may change.

- **0.4:** 8 new jokers, a new stake, 7 challenges, balance changes, new tags, Layer mechanic improvements, a new edition.
- **0.5:** 10 new jokers, a new Spectral and a new Tarot card, a new tag, new bosses, new challenges, possible secret addition.

Beyond 0.5 only if players are interested.

This is an alpha: expect bugs and balance changes. Feedback and bug reports are very welcome!
