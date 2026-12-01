# Слой / Layer — Balatro mod (alpha 0.1.0)

**RU** · [EN below](#english)

Новая механика «Слой»: чтобы пройти блайнд, нужно заполнить **две шкалы** — обычный счёт фишек и шкалу Слоя. Слой копится за **повторы**: каждый ретриггер карты, каждое копирование способности джокера (Чертёж, Мозговой штурм и т. п.) даёт +1 очко Слоя.

- Цель Слоя: 3 на первом блайнде, +2 за каждый следующий; на новом анте цель босса ×2 (анте 1: 3/5/7, анте 2: 14/16/18, анте 3: 36/38/40). Ваучеры, снижающие анте, снижают и цель.
- Деньги за быстрое заполнение: за 1 руку $4, за 2 — $3, за 3 — $2, за 4 — $1.
- Механика и новые карты работают **только на трёх новых колодах**.

### Колоды
- **Колода судьбы** — только картинки и тузы, все с красной печатью.
- **Просвещённая колода** — 0 слотов расходников; после победы над боссом бесплатный мега-набор Таро; на старте негативный вечный «Бюллетень».
- **Повторная колода** — случайные карты со случайными печатями, −1 слот джокера.

### Джокеры (8)
| Джокер | Редкость | Эффект |
|---|---|---|
| Джокер судьбы | Обычный | +5 Слоя и +75 фишек за руку |
| Немой | Необычный | +3 Слоя за каждый повтор |
| Накопительный | Необычный | +50 Слоя, если карта/джокер сработали 4 раза за руку |
| Быстрый | Необычный | +15 Слоя за Фулл-хаус |
| Торт | Редкий | ×1.25 Слоя руки за каждую разыгранную пику |
| Адский | Обычный | +10 Слоя и −10 фишек за каждый повтор |
| Могучий | Редкий | ×1.5 Слоя, если в руке есть туз |
| Толстый | Обычный | При Сете: +5 множ. и +2 Слоя за каждый повтор |

### Карты
- **Путешественник** (Таро) — случайная печать на 1 карту.
- **Чума** (Спектральная) — Слоёная печать на 1 карту.
- **Просвета** (Спектральная) — случайные печати на все карты в руке, −1 сброс.
- **Слоёная печать** — карта срабатывает ещё раз; на повторе её фишки уходят в Слой, а не в счёт.

### Установка
Нужны [Lovely](https://github.com/ethangreen-dev/lovely-injector) и [Steamodded](https://github.com/Steamodded/smods) 1.0+.
Распакуйте папку `LayerMod` в папку модов (`%AppData%\Balatro\Mods\` на Windows, `~/Library/Application Support/Balatro/Mods/` на macOS). Через r2modman / Thunderstore Mod Manager ставится в один клик.

Это альфа: возможны баги и правки баланса. Отзывы очень приветствуются!

---

## English

A new **Layer** mechanic: to beat a blind you must fill **two meters** — the usual chip score and the Layer meter. Layer is earned through **repeats**: every card retrigger and every copied joker ability (Blueprint, Brainstorm, etc.) gives +1 Layer.

- Layer target: 3 on the first blind, +2 per blind; the boss target doubles each new ante (ante 1: 3/5/7, ante 2: 14/16/18, ante 3: 36/38/40). Ante-lowering vouchers lower it too.
- Fill it fast for money: 1 hand = $4, 2 = $3, 3 = $2, 4 = $1.
- The mechanic and new cards only appear on the **three new decks**.

**Decks:** Deck of Fate (face cards and Aces only, all with Red Seals) · Enlightened Deck (0 consumable slots, free Mega Arcana Pack after each boss, starts with a Negative Eternal Hanging Chad) · Repeat Deck (random cards with random seals, −1 joker slot).

**Jokers:** Joker of Fate (+5 Layer, +75 chips) · Mute Joker (+3 Layer per repeat) · Hoarding Joker (+50 Layer when a card/joker triggers 4 times) · Quick Joker (+15 Layer on Full House) · Cake (×1.25 Layer per scored Spade) · Hell Joker (+10 Layer, −10 chips per repeat) · Mighty Joker (×1.5 Layer with an Ace) · Fat Joker (Three of a Kind: +5 Mult, +2 Layer per repeat).

**Cards:** The Traveler (Tarot, random seal on 1 card) · Plague (Spectral, Layered Seal on 1 card) · Glimpse (Spectral, random seals on the whole hand, −1 discard) · **Layered Seal** (retriggers the card; the repeat's chips go into Layer instead of score).

**Install:** requires [Lovely](https://github.com/ethangreen-dev/lovely-injector) and [Steamodded](https://github.com/Steamodded/smods) 1.0+. Drop the `LayerMod` folder into your `Mods` folder, or install with r2modman / Thunderstore Mod Manager.

This is an alpha — expect bugs and balance changes. Feedback welcome!
