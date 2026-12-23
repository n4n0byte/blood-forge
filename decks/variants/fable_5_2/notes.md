# Terra Mardu Reanimator-Aristocrats (fable_5_2)

## Commander: Terra, Herald of Hope ({R}{W}{B}, 3/3)

Chosen after a head-to-head test of three commanders on the same 99 (12 goldfish + 12 pod games each, seed 500):

| Commander | Goldfish mean win round | Pod reanimations/G | Notes |
|---|---:|---:|---|
| **Terra, Herald of Hope** | **8.83** | **4.08** | Mills 2 every combat (self-fuelling graveyard), flies, returns power <= 3 for {2} |
| Alesha, Who Smiles at Death | 9.50 | 2.33 | No self-mill; only power <= 2; needs {W/B}{W/B} |
| Celes, Rune Knight | 9.83 | 3.50 | 4 mana, cast rate 91.7% |

Kroxa and Kunoros was ruled out without a sim: its Forge script has `NeedsToPlayVar` so the AI will not cast it until the graveyard already holds 6+ cards including a creature, and it costs 6.

## Deck structure (100 cards, 38 lands, avg nonland CMC 3.26)

- **Sacrifice outlets**: Woe Strider, Yahenni, Priest of Forgotten Gods, Ashnod's Altar, Phyrexian Altar, Skullclamp.
- **Death payoffs**: Blood Artist, Zulaport Cutthroat, Cruel Celebrant, Elas il-Kor, Mayhem Devil, Judith, Syr Konrad, Pitiless Plunderer, Bastion of Remembrance, plus Gray Merchant and Kokusho drains.
- **Recursion**: Terra, Karmic Guide, Reveillark, Sun Titan, Mikaeus, Sheoldred (Whispering One), Reassembling Skeleton, Reanimate, Animate Dead, Necromancy, Victimize, Unearth, Living Death.
- **Reanimation targets / finishers**: Archon of Cruelty, Elesh Norn (Grand Cenobite), Massacre Wurm, Grave Titan, Kokusho, Gray Merchant, Triskelion.
- **Graveyard fill**: Terra's Trance (about 10 cards milled per game), Stitcher's Supplier.
- **Card draw**: Night's Whisper, Sign in Blood, Read the Bones, Painful Truths, Deadly Dispute, Midnight Reaper, Grim Haruspex, Morbid Opportunist, Skullclamp.
- **Interaction**: Swords, Path, Anguished Unmaking, Vindicate, Mortify, Ravenous Chupacabra, Skyclave Apparition, Massacre Wurm.
- **Mana**: 38 lands (34 of them multicolour), 6 two-mana rocks + Sol Ring, Solemn Simulacrum. Lightning Greaves and Anger give Terra haste.

## Combo / win lines (all proven in `scenarios.json`, 7/7 pass)

1. **Karmic Guide + Reveillark + Woe Strider + Blood Artist/Zulaport** — infinite death loop, drains the table.
2. **Mikaeus + Triskelion** — infinite damage, no outlet needed. Triskelion is base power 1, so Terra can return it.
3. **Reassembling Skeleton + Pitiless Plunderer + outlet** — repeatable sacrifice engine; goes infinite with Ashnod's Altar (Altar gives {C}{C}, the Treasure gives {B}). The scenario proves the Woe Strider version as a lethal grind, because the harness cannot script mana abilities.
4. **Terra -> Gray Merchant / Karmic Guide** — Terra returns Karmic Guide, which returns any fatty.
5. **Reanimate on Archon of Cruelty** and **Living Death** mass reanimation with Gray Merchant drain.
6. Negative proof: Terra cannot target a power > 3 creature (Grave Titan stays in the graveyard).

## Validation

`valid: true`, 100 cards, identity RWB, 0 errors, **0 `AI:RemoveDeck` warnings**.

## Simulation results (final list)

| Run | Games | Result |
|---|---:|---|
| Goldfish, seed 2001 (required) | 4 | 4/4 wins, win round min 7 / mean 8.0 / max 9; commander cast 100%, first cast T4; lands T3/T5/T7 = 2.75 / 4.25 / 5.5; 9.5 mills, 1.5 reanimations, 43.75 drain per game |
| Pod, seed 3001 (required) | 4 | 0/4 wins (Breed Lethality 3, one timeout draw); commander cast 100%, first cast T5; lands 3 / 5 / 6; 15.75 mills, 1.5 reanimations per game |
| Goldfish, seed 900 | 24 | 24/24 wins, win round min 6 / mean 8.17 / max 10; commander cast 95.8%, first cast T4.04; lands 2.88 / 4.42 / 5.46 |
| Pod, seed 700 | 24 | **29.2% win rate (7 wins)** vs 8.3% / 20.8% / 37.5% for the three precons; commander cast 95.8%; 5.12 sacrifices, 4.67 reanimations, 10.75 mills, 43.4 drain per game |

The 4-game pod is too small to read: the same list wins 29% over 24 games (parity in a 4-player pod is 25%). The pre-tuning draft won 8.3% over 12 pod games.

## Tuning findings

- **Land drops were the main problem.** The first draft (35 lands, 3 fetchlands, Entomb, Buried Alive, Demonic and Vampiric Tutor) averaged 3.5 lands by T5 and had several games stuck on 2 lands. Going to 38 lands improved the goldfish mean win round from 8.88 to 8.08 over 24 games; 40 lands was no better (8.54), and 30 lands was worse (9.08).
- **Forge's AI rigs its own shuffles.** `AiController.cheatShuffle` places 7 lands at fixed library positions (5, 6, 8, 9, 10, 12, 15) on every shuffle. I confirmed this in the bytecode. I did not fully confirm what happens to the remaining lands, and a probe deck showed more lands arriving than that pattern alone predicts, so treat the mechanism as partly understood. In practice early shuffle effects (fetchlands, one- and two-mana tutors) coincided with the worst land-screw games, so I cut them. This is a simulator artefact: a paper version of this deck would want Entomb, Buried Alive, the tutors and the fetchlands back.
- **Cards the AI never played were cut**: Viscera Seer, Goblin Bombardment, Faithless Looting, Vampiric Tutor, Toxic Deluge (all flagged `AI:RemoveDeck` and cast zero times in 12 pod games), plus Blasphemous Act, Village Rites, Luminous Broodmoth and Phyrexian Arena (unflagged but never cast).
- **Added** AI-friendly reanimation targets (Archon of Cruelty, Elesh Norn, Massacre Wurm, Kokusho) and more draw; pod drain per game went from 25 to about 50.
- **Still weak**: sacrifice throughput in goldfish is low (about 1 per game) because the AI rarely activates outlets without pressure; the AI never assembles the infinite loops on purpose, so sim wins come from Terra's recursion, drain creatures and reanimated fatties. Colourless-only Exotic Orchard is dead in goldfish (the dummy has only Wastes) but fine in pods.
