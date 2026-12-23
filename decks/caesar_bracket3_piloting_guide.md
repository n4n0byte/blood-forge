# Piloting Guide — Caesar, Legion's Emperor (Mardu Aristocrats & Graveyard, Bracket 3)

**Decklist:** [`decks/caesar_bracket3.dck`](caesar_bracket3.dck)
**Bracket 3 Verification:**
- **1 Official Game Changer** (`Smothering Tithe`) — well under the Bracket 3 cap of 3; **0 Permanent Fast Mana**
- **0 Two-Card Infinite Combos** (verified via Commander Spellbook API — only multi-card Bracket-3-legal loops remain)
- **0 Mass Land Denial**, **0 Extra Turns**, **0 Tutors**
- **Avg Nonland CMC:** `3.11` | **35 Lands + 3 MDFCs = 38 Mana Sources** | **100/100 Forge Valid (0 warnings)**

### Changes Made to Drop from Bracket 4 → Bracket 3
- **Cut (4):** `Exquisite Blood`, `Bloodthirsty Conqueror`, `Vito, Thorn of the Dusk Rose`, `Enduring Tenacity` *(removes all 4 early 2-card infinite lifedrain pairings)*
- **Added (4):**
  - `Anguished Unmaking` — instant-speed exile for `Rest in Peace`, `Grafdigger's Cage`, `Leyline of the Void`, or indestructible threats
  - `Loran of the Third Path` — power-2 artifact/enchantment hate removal that `Reveillark`, `Karmic Guide`, `Carmen`, and `Victimize` can recur
  - `Mayhem Devil` — punishes *every* sacrifice at the table (fetchlands, Treasures, edicts, `Grave Pact`), kills utility creatures, and still deals damage under `Rest in Peace`
  - `Deflecting Swat` — free stack protection for Caesar, key engines, or redirecting a `Bojuka Bog` / spot removal spell
- **Also Swapped:** `The One Ring` → `Skullclamp` (1-mana sacrifice outlet + massive draw engine on 1/1 Soldiers, `Ophiomancer` Snakes, `Bitterblossom` Faeries, and `Bloodghast`; saves ~$96 and drops to 1 Game Changer).
- **Early-Token Upgrade (v2, 5-for-5):**
  - **In:** `Voice of Victory`, `Jadar, Ghoulcaller of Nephalia`, `Ainok Strike Leader`, `Anim Pakal, Thousandth Moon`, `Adeline, Resplendent Cathar` *(pushes T1–3 token/fodder from 9 → 14 and drops avg CMC to `3.11`)*
  - **Out:** `Sheoldred, Whispering One`, `Elspeth, Sun's Champion`, `Tevesh Szat, Doom of Fools`, `Dictate of Erebos`, `Avenger of the Fallen`

---

## 1. Core Identity & How the Deck Wins

This is a **resilient Mardu aristocrats-graveyard engine**, not a fragile glass-cannon combo deck and not a Voltron deck. You want a steady flow of disposable bodies (tokens + recursive creatures), a sacrifice outlet (starting with `Caesar, Legion's Emperor` in the command zone), and payoffs that convert deaths and sacrifices into cards, mana, enemy board wipes, and noncombat table drain.

**Golden Rule of Caesar:** Caesar triggers whenever **any** creature you control attacks — *Caesar himself does not need to attack*. Drop Caesar on Turn 4 when you already have a 1-drop or token (`Stitcher's Supplier`, `Forsaken Miner`, `Bloodghast`, `Bitterblossom`, `Ophiomancer`), swing with *anything* (even an expendable token), sacrifice a creature to Caesar's trigger, and immediately get value the turn he lands.

---

## 2. Mulligan Guide

You have **38 mana sources** (35 lands + `Agadeem's Awakening`, `Fell the Profane`, `Witch Enchanter`) and zero tutors, so opening-hand quality matters.

**Snap Keep:**
- 3 lands (at least 2 colors, or a fetchland) **or** 2 lands + a 2-mana rock (`Sol Ring`, `Arcane Signet`, any Talisman, `Lotho`), **PLUS**
- At least **one early fodder/engine piece** (`Esper Sentinel`, `Stitcher's Supplier`, `Forsaken Miner`, `Bloodghast`, `Bitterblossom`, `Ophiomancer`, `Black Market Connections`, `Umbral Collar Zealot`, `Warren Soultrader`), **PLUS**
- Either card draw or a mid-game payoff (`Skullclamp`, `Morbid Opportunist`, `Enduring Innocence`, `Zurgo Stormrender`, `Mayhem Devil`, `Sephiroth`, `Trouble in Pairs`).

**Ship It:**
- 2-land hands with no ramp and only 4+ drops (Caesar costs 4 and needs all three colors).
- Hands that are *only* payoffs (`Teysa Karlov`, `Dictate of Erebos`, `Mirkwood Bats`) with zero fodder or early creatures to trigger Caesar on Turn 4.
- Hands with only tapped lands and no Turn 1–2 play unless you're holding `Sol Ring` or `The One Ring` + `Smothering Tithe`.

**Fetchland Pro-Tip (Turns 1–2):** Fetch your three Surveil lands (`Shadowy Backstreet`, `Raucous Theater`, `Elegant Parlor`) on Turn 1 or at an opponent's end step when you don't need the mana that turn. Binning `Bloodghast`, `Forsaken Miner`, `Karmic Guide`, `Reveillark`, or `Sheoldred` on Turn 1 sets up Turn 2 `Reanimate` / `Animate Dead` or Turn 3 `Victimize` for free.

---

## 3. Turn-by-Turn Game Plan

### Turns 1–3: Seed Fodder, Mana, & Graveyard
- **Turn 1:** Play a Surveil land (via fetch), `Sol Ring`, `Esper Sentinel`, `Stitcher's Supplier`, or `Forsaken Miner`. Hold `Bojuka Bog` if another graveyard deck is at the table unless you desperately need black mana.
- **Turn 2:** Ramp (`Arcane Signet`, Talismans, `Lotho`), deploy passive token engines (`Bitterblossom`, `Bloodghast`), or stick an early engine (`Umbral Collar Zealot`, `Blood Artist`, `Zulaport Cutthroat`, `Marionette Apprentice`).
- **Turn 3:** Set up card draw or high-leverage engines (`Ophiomancer`, `Black Market Connections`, `Warren Soultrader`, `Enduring Innocence`, `Morbid Opportunist`, `Zurgo Stormrender`, `Mayhem Devil`, `Sephiroth, Fabled SOLDIER`, `Loran of the Third Path`, `Bastion of Remembrance`).
- **Graveyard priority:** If you have `Reanimate` / `Animate Dead` / `Necromancy` and milled a bomb (`Sheoldred`, `Vein Ripper`, `Carmen`, `Avenger of the Fallen`, `Karmic Guide`) or an opponent milled something huge, reanimate early before graveyard hate lands.

### Turns 4–6: Deploy Caesar & Snowball Value
- **Turn 4:** Cast `Caesar, Legion's Emperor` *only when you have an attacker AND a creature you're happy sacrificing* (a token, `Stitcher's Supplier`, `Bloodghast`, `Forsaken Miner`, a `Jadar` Zombie, or a fresh attack-trigger token). **Attack-Trigger Stacking Trick:** When you attack with `Voice of Victory`, `Adeline, Resplendent Cathar`, `Ainok Strike Leader`, `Anim Pakal, Thousandth Moon`, or `Zurgo Stormrender` alongside `Caesar`, put `Caesar`'s trigger on the stack **first** and the token maker's trigger **above** it — the new token(s) enter *first*, so you can immediately sacrifice one of them to `Caesar`!
- **Choosing Caesar's 2 Modes:**
  - **Default (Turns 4–6): Mode 1 (2 attacking Soldiers) + Mode 2 (Draw 1, lose 1 life).** This grows your board *and* keeps your hand full so you never miss land drops or run out of interaction.
  - **Closing / Low Life Opponent (Turns 6+): Mode 1 (2 attacking Soldiers) + Mode 3 (Deal X damage = total tokens you control).** Notice the ordering on Caesar's text: **Mode 1 resolves BEFORE Mode 3**, so the 2 new Soldiers *count toward X*! With `Elspeth, Storm Slayer` out, you get 4 Soldiers first and immediately add +4 to Mode 3's burn!
  - **Empty Board / Need Cards & Reach: Mode 2 + Mode 3** only if you already have a huge Treasure/Soldier board (e.g., `Smothering Tithe` / `Pitiless Plunderer` Treasures count as **creature tokens? No — Caesar's Mode 3 counts *creature tokens* only!** Keep that rule straight: Soldiers, Warriors, Snakes, Faeries, Thrulls, Zombies, Servos, Clerics, Phyrexian Mites count; Treasures do NOT!).
- **Protect your engine, not your life total:** Life is a resource (`Black Market Connections`, `Bitterblossom`, `The One Ring`, `Reanimate`, `Caesar` draw). `Blood Artist`, `Zulaport Cutthroat`, `Bastion`, `Sephiroth`, `Carmen`, and `Vein Ripper` will rapidly gain it back.

### Turns 7+: Lock the Board & Close the Table
You don't need combat to win once the table gums up. Look for whichever closing line your hand/board naturally points toward:

---

## 4. The 4 Main Win Lines & Exact Sequencing

### Line A — Board-Wipe Aristocrats Burn (Most Common Fair Win)
- Stack 2+ death/sacrifice payoffs (`Blood Artist`, `Zulaport Cutthroat`, `Bastion of Remembrance`, `Marionette Apprentice`, `Vein Ripper`, `Sephiroth`, `Mayhem Devil`, `Mirkwood Bats`, `The Meathook Massacre`, `Teysa Karlov`).
- Cast `Blasphemous Act`, `Vanquish the Horde`, `Damn`, `The Meathook Massacre`, or `Ruinous Ultimatum` onto a crowded 4-player board.
- **Rules reminder:** Every creature dies simultaneously, so `Blood Artist`, `Vein Ripper`, `Sephiroth`, `The Meathook Massacre`, and `Zulaport Cutthroat` see **every single dying creature** before leaving the battlefield. Even a modest 15-creature table wipe with `Vein Ripper` + `Blood Artist` drains the table for 30+ life on the spot.
- **One-sided sweepers:** `Ruinous Ultimatum` spares all your permanents; `Elspeth, Sun's Champion` (`-3`) wipes power ≥ 4 threats (Dragons, Atraxa, Voltron) while sparing Caesar's tokens and almost all your aristocrats!

### Line B — `Warren Soultrader` + `Forsaken Miner` + Targeted Crime Drainer (3-Card Infinite)
- **Requires:** `Warren Soultrader` + `Forsaken Miner` + any **targeted** opponent-draining death trigger that gains 1+ life (`Blood Artist`, `Vein Ripper`, or `Sephiroth, Fabled SOLDIER`). *(Note: `Zulaport Cutthroat` and `Bastion of Remembrance` do **not** target, so they do NOT commit a crime for `Forsaken Miner`! `Mayhem Devil` commits a crime, so `Mayhem Devil` + `Zulaport`/`Bastion` also works!)*
- **Sequence:**
  1. Pay 1 life, sacrifice `Forsaken Miner` to `Warren Soultrader` → creates 1 Treasure token.
  2. `Blood Artist` / `Vein Ripper` / `Sephiroth` triggers targeting an opponent → **commits a crime**, draining 1+ life and refunding your 1 life!
  3. `Forsaken Miner`'s graveyard trigger goes on the stack → crack the Treasure for `{B}` to return `Forsaken Miner` to the battlefield.
  4. Repeat infinitely to drain all three opponents through any blockers.

### Line C — `Karmic Guide` + `Reveillark` + Free Sac Outlet + Payoff (4-Card Late-Game Infinite)
- **Requires:** `Karmic Guide` + `Reveillark` + (`Umbral Collar Zealot` / `Warren Soultrader` / `Yawgmoth, Thran Physician`) + any drain payoff (or `Sephiroth` / `Mirkwood Bats` / `Mayhem Devil`).
- **Sequence:**
  1. With `Karmic Guide` on the battlefield (or in graveyard) and `Reveillark` on the battlefield, sacrifice `Karmic Guide` first (if on board), then sacrifice `Reveillark`.
  2. `Reveillark`'s leaves-the-battlefield trigger returns `Karmic Guide` (power 2 ≤ 2) plus up to one other power-≤-2 creature (`Blood Artist`, `Loran`, `Stitcher's Supplier`, `Marionette Apprentice`, etc.).
  3. `Karmic Guide`'s ETB trigger returns `Reveillark` to the battlefield.
  4. Repeat infinitely. *(With `Umbral Collar Zealot` you also Surveil your entire deck to find a missing payoff; with `Sephiroth`, 4 deaths immediately flip him into an **unremovable Blood Artist emblem**!)*

### Line D — Graveyard-to-Tokens Surge (`Avenger of the Fallen` / `Elspeth, Storm Slayer` / `Mirkwood Bats`)
- Stock 4–6 creatures in your graveyard, swing with `Avenger of the Fallen` (Mobilize X = creatures in your graveyard) alongside `Elspeth, Storm Slayer` (doubles all tokens + gives Flying/+1/+1), `Zurgo Stormrender`, and `Mirkwood Bats`.
- `Mirkwood Bats` drains **1 when each token enters** AND **1 when each Mobilize token is sacrificed at end step** (and triggers on Treasures too!). With `Teysa Karlov`, the end-step sacrifice triggers double again.

---

## 5. Navigating Disruption & Hate Cards

| Threat | How to Play Around / Answer It |
|---|---|
| **`Rest in Peace`** *(shuts off graveyard AND death triggers — highest priority threat)* | Answer immediately with `Anguished Unmaking`, `Loran of the Third Path`, `Witch Enchanter`, or `Ruinous Ultimatum`. While it's in play, lean on your **RIP-proof damage sources**: `Caesar` Mode 3 burn, `Mayhem Devil` (triggers on *sacrifice*, not death!), `Mirkwood Bats` (token ETB + sacrifice), `Elspeth, Storm Slayer` flying Soldier swarm, and `The One Ring` + `Trouble in Pairs` to dig for answers. |
| **`Leyline of the Void` / `Dauthi Voidwalker`** | Remember the rules loophole: both exile **cards**, NOT **tokens**! Your token sacrifices (`Bitterblossom`, `Ophiomancer`, `Caesar`, `Elspeth`, `Zurgo`, `Avenger`) still trigger `Blood Artist`, `Sephiroth`, `Grave Pact`, and `Dictate of Erebos` normally. Kill `Dauthi Voidwalker` with `Swords`, `Deadly Rollick`, `Mayhem Devil`, `Yawgmoth`, or any edict/sweeper. |
| **`Bojuka Bog` / Instant GY Exile** | `Deflecting Swat` can redirect `Bojuka Bog`'s ETB trigger to another opponent! You can also respond with instant-speed `Necromancy` to rescue your best creature before exile resolves. |
| **Commander Removal on Caesar** | Don't panic — Caesar is a value engine, not your sole wincon. If Caesar gets killed twice (8 mana), pivot to `Yawgmoth`, `Tevesh Szat`, `Liliana, Dreadhorde General`, `Sephiroth`, `Carmen`, or `Elspeth` and keep grinding. Hold `Deflecting Swat` for lethal stack moments rather than wasting it on a minor trigger. |
| **Tall / Indestructible / Hexproof Threats** | Use `Crackling Doom` (hits highest power, ignores hexproof/indestructible), `Accursed Marauder` (forces nontoken sacrifice), `Plaguecrafter`, `Grave Pact` / `Dictate of Erebos`, `Sheoldred`, `Liliana` (`-4`), `The Meathook Massacre`, `Swords to Plowshares`, `Deadly Rollick`, `Anguished Unmaking`, or `Elspeth, Sun's Champion` (`-3`). |

---

## 6. High-Value Rules & Sequencing Tricks

1. **Flip `Sephiroth, Fabled SOLDIER` Early:** If 4 creatures die in a single turn (even across a wipe or `Accursed Marauder` + 1 sacrifice!), Sephiroth transforms and gives you an **emblem** with *"Whenever a creature dies, target opponent loses 1 life and you gain 1 life."* Once you have that emblem, opponents can never remove your aristocrats drain again.
2. **Instant-Speed `Necromancy`:** Cast `Necromancy` on an opponent's end step (or in response to combat/graveyard hate) to flash in `Accursed Marauder`, `Plaguecrafter`, `Loran of the Third Path`, or `Karmic Guide` — even if it sacrifices itself at end step, you get the ETB + death triggers!
3. **`Enduring Innocence` Survives Creature Wipes:** When `Enduring Innocence` dies during your own `Blasphemous Act` / `Vanquish the Horde`, it returns immediately as a pure Enchantment and keeps drawing you a card on *every* turn a power-≤-2 token enters (`Ophiomancer` creates a Snake on **each** player's upkeep → up to **4 cards per turn cycle**!).
4. **`Carmen, Cruel Skymarcher` Watches Everyone:** Carmen gets a +1/+1 counter and gains you 1 life whenever **any** player sacrifices a permanent — fetchlands, Treasures, Clues, Food, and your `Grave Pact` / `Accursed Marauder` edicts all pump Carmen fast, letting her reanimate huge permanents (`The One Ring`, `Smothering Tithe`, `Grave Pact`, `Bitterblossom`, `Vein Ripper`) when she attacks.
5. **`Mayhem Devil` + `Grave Pact` / `Dictate of Erebos` Chain:** Sacrificing one creature triggers `Mayhem Devil` (1 damage) + forces all 3 opponents to sacrifice a creature → triggering `Mayhem Devil` **3 more times** to snipe utility creatures or burn face, and if any of those die to the pings, `Grave Pact` chains again!
6. **`Ophiomancer` Free Sacrifice Every Turn:** Ophiomancer checks at the beginning of **every** upkeep (yours and each opponent's). With any instant-speed outlet (`Umbral Collar Zealot`, `Warren Soultrader`, `Yawgmoth`, `High Market`), sacrifice the 1/1 Deathtouch Snake on each opponent's turn *before* the next upkeep to generate 4 death/sacrifice triggers per turn cycle for zero mana.
