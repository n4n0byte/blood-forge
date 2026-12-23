# blood-forge

A pure-safe **Blood** (`v0.0.19`, zero `unsafe`, zero C FFI) rewrite of the **MTG Forge 2.0.16 fast-engine**, porting its core acceleration architecture (`TraitIndex`, `CombatMemo`, `AiCache`, `AiCardMemory`, `PerfFlags`, and `--verify` / `--verify-memo` invariant gates), full 7-layer continuous effects, CR 614 replacement effects, trigger/attachment/SBA rules, and inline synchronous Forge + Aristocrats AI.

Compiles to a standalone **1.3 MiB native binary** with zero JVM, zero GC, and lock-free multi-core simulation via `std.tasks.PoolTasks`.

## Architecture ([blood_forge/](blood_forge/))

| Module | Role |
|---|---|
| `trait_index.blood` | Epoch-indexed (`traits_epoch`) cache of active statics, replacements, and pre-sorted trigger buckets + `--verify` (`-Dopus.verify=true` equivalent) |
| `combat_memo.blood` | Dense `(traits_epoch, combat_epoch)` 2-bit pair memoization (`CombatMemo`) + `evaluateCreature` + `AiAttackController` + 4-pass `AiBlockController` + `--verify-memo` |
| `ai_cache.blood` | `AiCache`, `AiCardMemory`, and general script-driven `SpellAbilityAi` (removal, sweepers, draw/dig, ramp/fetchlands, equipment, counterspells, Amass, tokens) |
| `layers.blood` | 7-layer continuous effects (`Continuous`, `CantBlock`, `CantAttack`, `MustAttack`, `Panharmonicon`, `ReduceCost`/`RaiseCost`, `MayPlay`) + SVar evaluator |
| `replacement.blood` | CR 614 replacement effects (`AddCounter`, `CreateToken`, `ETBReplacement` with CR 614.12 lookahead, `etbCounter`, `BeginPhase` skip, `Untap` cant-happen, `Transform` Emblem) |
| `triggers.blood` | 15+ indexed trigger modes (`ChangesZone`, `Phase`, `Attacks` + `Mobilize`, `AttackersDeclared`, `DamageDone`, `Sacrificed`, `TokenCreated`, `LifeLost`, `LifeGained`, `CommitCrime`, `Discarded`, `SpellCast`, `Drawn`, `DelayedTrigger`, `Undying`, `Fabricate`) |
| `effects.blood` | 45+ Forge `AB$`/`DB$`/`SP$` effect APIs, target fizzle validation (CR 608.2b), and `SubAbility$` chains |
| `engine.blood` | Zones, `CardInst` (counters, attachments, phasing, transform, LKI), `ManaPool` + hybrid/Treasure/Gold auto-tap, SBAs (CR 704.5m / 400.7) |
| `ai.blood` | `ScriptedPlayerController`, `AristocratsAiController` (loops 1–5 + finite lethal sac burst + tutor/reanimation scoring), and full phase loop |
| `card_script.blood` & `zip_reader.blood` | Pure Blood ZIP/Deflate reader + Forge 2.0.16 script parser across all 34,495 entries in `cardsfolder.zip` (UTF-8 Latin-1 accent folding, DFC `ALTERNATE` faces, compound `CostSpec`) |
| `fast_hooks.blood` | Deck prescan guards (`PerfFlags` / `ForgeFastHooks`) and O(1) `fast_card_has_property` / `ValidCard` matcher |
| `random.blood` | Bit-exact 48-bit `java.util.Random` LCG + `Collections.shuffle` |
| `deck.blood`, `scenario.blood`, `simulate.blood`, `main.blood` | `.dck` validator, scenario runner, parallel batch simulator, and CLI |

## Quickstart

Requires **Blood v0.0.19+** and Forge 2.0.16 card/token/format data in `.tools/forge/`:

```bash
# 1. Fetch Forge 2.0.16 card scripts, tokenscripts, and Commander banlist (~15 MB)
chmod +x scripts/setup_forge_data.sh
./scripts/setup_forge_data.sh

# 2. Check, test, lint, and build native binary
cd blood_forge
blood check
blood test --release
blood lint
blood build --opt 3 --lto thin -o ../target_blood_forge
cd ..
```

## CLI Usage

```bash
# Validate a Commander deck (0-diff equivalence vs Forge 2.0.16)
./target_blood_forge validate --deck decks/caesar_bracket3.dck

# Run a proof/regression scenario suite with full TraitIndex + CombatMemo verification
./target_blood_forge scenario --suite scenarios/mardu_sac_mechanics.json --verify --verify-memo

# Simulate a 4-player Commander pod
./target_blood_forge simulate --format Commander --games 8 --seed 2000 --max-turns 20 \
  --decks decks/caesar_bracket3.dck decks/variants/astra_6_3/deck.dck \
          decks/variants/fable_5_2/deck.dck decks/variants/neon_extra/deck.dck

# Run full benchmark (DB load, validate, scenarios, 1T/4T sims, hot-path kernels)
./target_blood_forge bench --iters 50 --games 12 --seed 1000 --max-turns 25
# Optional flags: --verify, --verify-memo, --no-fast-index
```

## Verification & Benchmarks (4-core x86_64 Linux)

- **Proof & Regression Scenarios:** **37 / 37 passed** with `--verify --verify-memo` (all 34 official repo proof & regression scenarios including `opus_bug1`, `opus_bug1b`, `opus_bug2`, `astra_bug1`, `graveyard_attachment_leaves`, `attach_remembered_player`, plus 3 extended scenarios).
- **Deck Validation Equivalence:** **15 / 15 exact 0-diff** against Forge 2.0.16 (local decks, `edhplay_*` decks including accented cards, and WotC precons).
- **Invariant Checks (`--verify --verify-memo`):** **13,658 live checks / 0 mismatches** across 4-player Mardu and `edhplay_*` pods.
- **Performance (Blood `--opt 3 --lto thin` vs Java `fast-engine` C1 vs Patched Ref Java):**
  - Full 34.5k-card DB load: **284 ms** (vs 6,838 ms / 6,740 ms)
  - All 34 official scenarios (warm): **5.26 ms**
  - 12-game Goldfish Commander (4T): **19.3 ms** (vs 1,707 ms / 8,216 ms)
  - 8-game 4-player Mardu Pod (4T): **74.1 ms** (vs 30,824 ms / 173,104 ms)
  - 8-game 4-player `edhplay_*` Pod (4T): **54.3 ms**
  - Peak RSS (full DB + bench): **148 MiB** (vs 784 MiB / 993 MiB)

## License

GPLv3 (matching MTG Forge 2.0.16). See [LICENSE](LICENSE).
