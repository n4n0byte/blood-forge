# Last Laugh

**Alesha, Who Laughs at Fate** costs 1BR and can return a creature without spending mana or discarding a card. Any attacker enables raid, even on the turn Alesha enters. Attack with Alesha herself to reach three power before the end step. That brings back Warren Soultrader, Imperial Recruiter or Fleshbag Marauder. Sacrifice the Marauder to its own trigger to repeat the edict on later turns.

## Game plan

- Keep early black mana, a path to red by turn three and a cheap attacker or graveyard setup. All seven fetchlands can find Badlands, Blood Crypt or Raucous Theater. Use Theater to surveil when the tempo cost is low.
- Buried Alive can stock the graveyard with Soultrader, Reassembling Skeleton and Zulaport Cutthroat. Victimize can return Soultrader and Cutthroat together. Entomb plus Reanimate also enables an early Archon of Cruelty or Razaketh.
- With Soultrader, Pitiless Plunderer and Cutthroat, pay one life to sacrifice Skeleton. Cutthroat refunds the life and drains each opponent. Spend both Treasures on Skeleton's return and repeat. Start above one life. Ashnod's Altar plus Plunderer can instead pay for Skeleton and net one colorless mana each cycle.
- With another Zombie such as Carrion Feeder, sacrifice Gravecrawler to Phyrexian Altar for black, then recast it. Repeat with a death payoff. Living Death and repeated Gray Merchant entries provide alternate multiplayer finishes.

## Forge checks

The final list has 36 lands and a mean nonland mana value of 2.59. Commander validation found no errors, unsupported cards or AI warnings. Four one-turn fixtures passed. Raid returned a three-drop and rejected a four-drop. The zero-land Soultrader fixture drained three through blockers with seven sacrifices including four Treasures. The Carrion Feeder fixture drained four from two Skeleton deaths. These prove finite sequences. The scripted controller did not recast Gravecrawler in an exploratory test, so that line remains unverified in Forge.

The 34-land baseline won 4/4 goldfish games but averaged 2.5 lands by turn three and lost all four pods despite 12.25 sacrifices and 4.25 graveyard returns per game. I replaced Grave Titan and Opposition Agent with Mount Doom and Gemstone Mine to improve early access to both colors while retaining the combo pieces.

| Final batch | Wins | Mean rounds | Lands by T3 | Alesha cast | Mean first cast | Sacrifices/game | Graveyard to battlefield/game |
|---|---:|---:|---:|---:|---:|---:|---:|
| Goldfish, seed 2001 | 4/4 | 6.75 | 3 | 75% | 4 | 7.75 | 2 |
| Four-player pod, seed 3001 | 0/4 | 11.25 | 3 | 100% | 4.5 | 9.5 | 2.5 |

Both batches used two workers with no draws or timeouts. Sacrifices include fetchlands and Treasures. The tuned list won goldfish games in rounds 6–7, but the AI sacrificed Alesha six times across four pods and generated only five Alesha triggers. Breed Lethality and Draconic Domination split the wins. The small batches demonstrate good early mana and an unresolved multiplayer weakness. In manual play, protect Alesha through the end step and sacrifice recurring bodies first.
