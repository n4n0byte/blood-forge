# Caesar, Legion's Emperor — Mardu Aristocrats, Token-Sacrifice & Graveyard Value

## Commander Choice
- **Commander**: `Caesar, Legion's Emperor` (`1 R W B`, 4/4, Identity: `RWB`)
- **Why Caesar**: Bridges both halves of the archetype directly from the command zone. Whenever *any* creature you control attacks (even the turn Caesar enters), Caesar serves as a zero-mana sacrifice outlet for either tokens or recursive graveyard creatures, converting a single expendable body into two 1/1 red-and-white attacking Soldier tokens plus either card draw or direct noncombat burn scaled to your entire token board. In Forge 2.0.16, Forge's AI reliably triggers Caesar, selects expendable fodder (`Bloodghast`, `Stitcher's Supplier`, tokens), and chooses optimal modes (including direct burn when token count climbs).

## Core Synergy Packages
1. **Mana Base & Ramp (35 Pure Lands + 3 MDFC Lands = 38 Mana Sources; 9 Ramp/Treasure Engines)**:
   - Duals (`Badlands`, `Plateau`, `Scrubland`), Shocks (`Blood Crypt`, `Godless Shrine`, `Sacred Foundry`), 6 Fetches (`Arid Mesa`, `Bloodstained Mire`, `Marsh Flats`, `Polluted Delta`, `Verdant Catacombs`, `Windswept Heath`), 3 Surveil lands (`Shadowy Backstreet`, `Raucous Theater`, `Elegant Parlor` — fetchable graveyard fillers), 3 Bond lands, Rainbow lands (`Command Tower`, `Mana Confluence`, `City of Brass`, `Exotic Orchard`, `Starting Town`), and high-synergy utility lands (`High Market`, `Spymaster's Vault`, `Dalkovan Encampment`, `Takenuma, Abandoned Mire`, `Bojuka Bog`) plus 3 untapped-capable MDFCs (`Agadeem's Awakening`, `Fell the Profane`, `Witch Enchanter`).
   - Ramp/Treasure engine: `Sol Ring`, `Arcane Signet`, all 3 Talismans (`Hierarchy`, `Indulgence`, `Conviction`), `Lotho, Corrupt Shirriff`, `Black Market Connections`, `Pitiless Plunderer`, `Smothering Tithe`.
2. **Token & Mobilize Fodder Engine**:
   - Passive/evasive upkeep & planeswalker token engines that never stall into blockers: `Bitterblossom`, `Ophiomancer`, `Black Market Connections`, `Tevesh Szat, Doom of Fools`, `Liliana, Dreadhorde General`, `Elspeth, Storm Slayer` (doubles all tokens + grants team Flying/+1/+1), `Elspeth, Sun's Champion` (+1 for 3 Soldiers; -3 sweeps power >= 4 threats while sparing our tokens).
   - Graveyard/Mobilize/Recursive bodies: `Bloodghast`, `Forsaken Miner`, `Stitcher's Supplier`, `Zurgo Stormrender`, `Avenger of the Fallen` (Mobilize X = creatures in graveyard), `Marionette Apprentice`, `Bastion of Remembrance`.
3. **Sacrifice Outlets & Aristocrats Board Control**:
   - Free repeatable outlets (0 `AI:RemoveDeck` warnings): `Umbral Collar Zealot` (sac + Surveil 1), `Warren Soultrader` (sac -> Treasure), `Yawgmoth, Thran Physician` (sac -> -1/-1 counters + draw), plus `Caesar, Legion's Emperor`, `Sephiroth, Fabled SOLDIER`, `Tevesh Szat, Doom of Fools`, `High Market`, `Deadly Dispute`, `Victimize`, `Accursed Marauder`, `Plaguecrafter`.
   - Edict & board-wipe suite that doubles as aristocrats burn: `Grave Pact`, `Dictate of Erebos`, `Crackling Doom`, `Damn`, `The Meathook Massacre`, `Vanquish the Horde`, `Blasphemous Act`, `Elspeth, Sun's Champion`, `Ruinous Ultimatum`, `Swords to Plowshares`, `Deadly Rollick`.
4. **Aristocrats Drain & Card Advantage**:
   - Drainers & multipliers: `Blood Artist`, `Zulaport Cutthroat`, `Marionette Apprentice`, `Bastion of Remembrance`, `The Meathook Massacre`, `Sephiroth, Fabled SOLDIER` (flips at 4 deaths in a turn into an unremovable Blood Artist emblem), `Mirkwood Bats`, `Zurgo Stormrender`, `Vein Ripper`, `Teysa Karlov`, `Vito, Thorn of the Dusk Rose`, `Enduring Tenacity`, `Exquisite Blood`, `Bloodthirsty Conqueror`.
   - Passive & recurring draw engines: `Esper Sentinel`, `Enduring Innocence` (returns as enchantment after wipes), `Morbid Opportunist`, `Liliana, Dreadhorde General`, `The One Ring`, `Trouble in Pairs`, `Black Market Connections`, `Tevesh Szat`, `Yawgmoth`, `Sephiroth`, `Deadly Dispute`.
5. **Graveyard Reanimation & Recursion**:
   - `Reanimate`, `Animate Dead`, `Necromancy`, `Victimize`, `Agadeem's Awakening`, `Karmic Guide`, `Reveillark`, `Carmen, Cruel Skymarcher`, `Sheoldred, Whispering One`, `Takenuma, Abandoned Mire`, `Spymaster's Vault`, `Bloodghast`, `Forsaken Miner`, `Stitcher's Supplier`.

## Deterministic Combo & Win Lines
1. **`Karmic Guide` + `Reveillark` + Free Sac Outlet (`Umbral Collar Zealot` / `Warren Soultrader` / `Yawgmoth`) + Drainer (`Sephiroth` / `Blood Artist` / `Zulaport` / `Vein Ripper` / `Bastion` / `Marionette Apprentice`)**: Infinite sacrifice/reanimation loop draining the entire table (and transforming `Sephiroth, Fabled SOLDIER` into `Sephiroth, One-Winged Angel` after 4 deaths).
2. **`Warren Soultrader` + `Forsaken Miner` + Targeted Crime Drainer (`Blood Artist` / `Sephiroth` / `Vein Ripper`)**: Sacrificing `Forsaken Miner` makes a Treasure; the targeted drain commits a crime and offsets the 1 life paid; cracking the Treasure for `{B}` returns `Forsaken Miner` infinitely for lethal noncombat drain through blockers.
3. **Aristocrats Lifedrain Infinite (`Bloodthirsty Conqueror` or `Exquisite Blood` + `Vito, Thorn of the Dusk Rose` or `Enduring Tenacity`)**: Any single aristocrats drain trigger (or combat damage) starts an automatic infinite lifegain/lifeloss chain that eliminates the table immediately; every piece is independently strong in Mardu Aristocrats and creature halves are reanimatable.
4. **Graveyard-to-Tokens Mobilize & Board-Wipe Drain**: `Avenger of the Fallen` (Mobilize X = creatures in graveyard) + `Elspeth, Storm Slayer` + `Mirkwood Bats` / `Zurgo Stormrender` / `Zulaport Cutthroat` / `Caesar` burn mode, or wiping wide pod boards with `Blasphemous Act` / `Vanquish the Horde` / `The Meathook Massacre` / `Ruinous Ultimatum` under `Blood Artist`, `Bastion of Remembrance`, `Vein Ripper`, and `Dictate of Erebos`.

## Validation & Proof Suite Results
- **Deck Validation (`decks/variants/neon_extra/validation.json`)**:
  - `valid: true` — **100 cards** (1 Commander + 99 Main), legal `RWB` color identity, **0 errors**, **0 warnings**, **0 `AI:RemoveDeck` flags**.
  - Avg Nonland CMC: `3.45` | Power <= 2 Creatures: `21` | Types: 35 Lands (+3 MDFCs = 38 mana sources), 32 Creatures, 5 Instants, 7 Sorceries, 7 Artifacts, 13 Enchantments, 4 Planeswalkers.
- **Mechanic Proof Suite (`decks/variants/neon_extra/scenarios.json`)**: **6/6 passed (100%)** under full MTG rules (100% of featured cards appear in `deck.dck`):
  1. `caesar_carmen_zurgo_mirkwood_engine` — PASS (`OppLife 40->17`, Sac=2, Reanim=1, Triggers=13)
  2. `karmic_guide_reveillark_sephiroth_infinite_loop` — PASS (`OppLife 40->36`, Sac=4, Reanim=4, Triggers=9, flips `Sephiroth, One-Winged Angel`)
  3. `warren_soultrader_forsaken_miner_crime_loop_lethal` — PASS (`OppLife 3->0`, Sac=5, Reanim=3, Triggers=6, lethal win through 3 Walls of Denial)
  4. `avenger_of_the_fallen_elspeth_graveyard_surge` — PASS (`OppLife 40->8`, Sac=6, Triggers=20)
  5. `victimize_sac_double_reanimation_engine` — PASS (`OppLife 40->38`, Sac=1, Reanim=2, Triggers=3)
  6. `bloodthirsty_conqueror_enduring_tenacity_aristocrats_kill` — PASS (`OppLife 40->0`, Sac=1, Triggers=80, lethal win from 40 life through 3 Walls of Denial)

## Iterative Tuning & Simulation Telemetry
- **Engine Bug Caught via Scenarios**: `Chthonian Nightmare` fizzled on resolution in Forge 2.0.16 (`xPaid` lost when bounced as part of cost) — immediately replaced with `Carmen, Cruel Skymarcher`.
- **v1 -> v2 Tuning (Pod 0% -> 25%)**: v1 relied too heavily on ground-only attack triggers (`Isshin`, `Adeline`, `Ainok Strike Leader`, `Voice of Victory`) that stalled against 5/5+ Dragons/Atraxa in 4-player pods, while `Braids, Arisen Nightmare` and `Living Death` hurt our own board and `Skullclamp` rarely equipped in AI hands. Swapped in passive/evasive token engines (`Bitterblossom`, `Tevesh Szat`, `Elspeth, Sun's Champion`), sweepers/edicts (`Blasphemous Act`, `Ruinous Ultimatum`, `Dictate of Erebos`, `Crackling Doom`, `Accursed Marauder`, `Plaguecrafter`, `Sheoldred, Whispering One`), and aristocrats closers (`Vein Ripper`, `Bastion of Remembrance`, `Bloodthirsty Conqueror`, `Enduring Tenacity`, `Vito`).
- **v2 -> v3 Tuning (Pod 25% -> 50%, Goldfish 8.75 -> 8.25 rounds)**: v2 pod logs revealed mid-game card draw starvation (only 7–11 spells in 12–15 round games). Added passive/recurring aristocrats draw (`Liliana, Dreadhorde General`, `Enduring Innocence`, `Morbid Opportunist`, `Esper Sentinel`, `The One Ring`, `Trouble in Pairs`) plus `Exquisite Blood` and `Vanquish the Horde`.

### Final v3 Simulation Benchmarks
- **Goldfish (`--games 4 --workers 2 --seed 2001`, `runs/goldfish/`)**:
  - **Win Rate**: `100.0% (4/4)` | **Winning Round**: min `8`, median `8.0`, mean `8.25`, max `9`
  - **Commander Cast Rate**: `100.0%` | **Avg 1st Commander Turn**: `4.5`
  - **Mana Reliability**: Avg lands T3=`3.0`, T5=`4.5`, T7=`6.0` (Total `6.75`, Mulligans/G=`0.25`)
  - **Damage & Engine**: Combat/G=`44.0`, NonCombat Dmg+Drain/G=`46.0`, Triggers/G=`11.75`
- **4-Player Pod (`--games 4 --workers 2 --seed 3001`, `runs/pod/` vs `Plunder the Graves`, `Breed Lethality`, `Draconic Domination`)**:
  - **Win Rate**: `50.0% (2/4 — #1 at table)` vs Plunder `0%`, Breed Lethality `25%`, Draconic Domination `25%` | **Winning Round**: min `11`, mean `12.0`, max `13`
  - **Commander Cast Rate**: `100.0%` | **Avg 1st Commander Turn**: `5.75` | **Avg Spells/G**: `14.75`
  - **Mana Reliability**: Avg lands T3=`2.75`, T5=`4.25`, T7=`5.0` (Total `7.75`, Mulligans/G=`0.25`)
  - **Graveyard & Sacrifice Throughput**: Sacrifices/G=`10.5` (highest at table, ~2x Meren), Deaths/G=`22.25`, Mills/G=`10.25`, **Reanimations (GY->BF)/G=`3.75`** (7.5x Meren), Tokens/G=`7.0`
  - **Damage & Triggers**: Combat/G=`40.25`, **NonCombat Dmg+Drain/G=`76.75`** (#1 at table), **Triggers/G=`76.75`**
