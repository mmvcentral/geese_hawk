# Geese Howard (geese_hawk)

A M.U.G.E.N character based on **Geese Howard** from the Fatal Fury and King of Fighters series, edited by **Yo_Hawk** from the original creation by **Jin Kazama**.

---

## Character Introduction

### Character Name
**Geese Howard** (Display: Geese Howard.HWK)

### Original Creator
- **Jin Kazama** — Original M.U.G.E.N character author
- **Yo_Hawk** — geese_hawk edition author

### Character Storyline

Geese Howard is the most powerful and feared man in Southtown. He built a monopoly over the city through dirty business, buying the law and imposing fear on all who dare challenge him. A man with an evil heart and a treacherous mind, Geese will do anything to reaffirm his position as the strongest in the world.

Geese learned the arts of Hakkyokuseiken (Eight Extremes Fist) under Tung Fu Rue. Among the students, Geese Howard and Jeff Bogard stood out. While Jeff trained to become a true warrior, Geese only wanted power to crush the world. Master Tung, seeing Geese's ambition and Jeff's dedication, taught the style's secrets to Jeff instead of Geese. Infuriated, Geese vowed to kill both. He murdered Jeff in cold blood and returned to his tower to expand his reign of terror.

Out of boredom, Geese created the King of Fighters tournament. With his bodyguard Billy Kane, he eliminated threats. When Terry, Andy Bogard, and Joe Higashi advanced far in the tournament, Billy was defeated. Geese faced Terry—who had youth and the enjoyment of fighting that Geese lacked. Terry's never-before-seen techniques sent Geese flying through the window of his tower to his apparent doom.

Geese later resurfaced in 1996 as "the immortal Geese," teaming with Wolfgang Krauser and Mr. Big. He sought the Orochi power and remained a passive figure until the final matches. He continues to seek eternal power—the scrolls of immortality and the Orochi power—always undercover until he surfaces again.

**Fighting Style:** Kobojutsu / Hakkyokuseiken (Eight Extremes Fist)

### Version Information
- **Version Date:** November 9, 2003
- **M.U.G.E.N Version:** 04,14,2001 (compatible with 6.27.00 or later)
- **Default Palette:** 1

---

## Documentation Index

| Document | Description |
|---------|-------------|
| [docs/TRANSLATION.md](docs/TRANSLATION.md) | Japanese-to-English translation table for all comment lines in CNS, CMD, DEF, and AIR files |
| [docs/log.md](docs/log.md) | Creator history, development logs, release notes, and feature journals |
| [readme.TXT](readme.TXT) | Original full documentation (usage, move list, character profile) |

---

## System Architecture Analysis

### Character Fight Mode Overview

The character uses a standard M.U.G.E.N state machine with the following structure:

- **State Type S (Standing):** Ground standing states
- **State Type C (Crouching):** Crouching states
- **State Type A (Air):** Jump and air states
- **State Type L (Lying):** Knockdown and recovery states

### File Structure

| File | Purpose |
|------|---------|
| `geese_hawk.def` | Character definition, metadata, file references |
| `geese.cns` | Main state controller (st), base states, normals, movement, specials, DMs |
| `Geese_AI.cns` | AI logic (st2), landing detection, enemy size/position detection |
| `Helper.cns` | Helper states (st3) — power bar, counter display |
| `Config.cns` | Configuration (st4) — AI level, response time |
| `geese.cmd` | Command input definitions, state entries |
| `geese.air` | Animation definitions and collision boxes |
| `geese.sff` | Sprite graphics (referenced) |
| `geese.snd` | Sound effects (referenced) |

### Skills and Special Moves Architecture

#### Projectile Specials
| Move | State | Command | Description |
|------|-------|---------|-------------|
| Reppuken '96 | 1005 | QCF + X | Single close-range projectile wave |
| Double Reppuken '96 | 1025 | QCF + Y | Double projectile wave |
| Shin Reppuken | — | Hold B, F + X | Charged projectile |
| Shin Double Reppuken | — | Hold B, F + Y | Double charged projectile |
| Shippuken | 1050 | QCF + X/Y (air) | Aerial projectile |

#### Rush / Melee Specials
| Move | State | Command | Description |
|------|-------|---------|-------------|
| Jaeiken | 1100 (weak) / 1105 (strong) | HCB + X/Y | Rushing combo attack |
| Hishou Nichirin Zan | 1300 (weak) / 1350 (strong) | F, D, DF + X/Y | Aerial dive kick |

#### Reversal / Counter Specials (Atemi Nage)
| Move | State | Command | Description |
|------|-------|---------|-------------|
| Joudan Atemi Nage | 1200 | HCB + X+Y | Reverses air attacks |
| Chuudan Atemi Nage | 1201 | HCB + Y | Reverses mid attacks |
| Gedan Atemi Nage | 1202 | HCB + X | Reverses low attacks |

#### Desperation Moves (DM)
| Move | State | Command | Power | Description |
|------|-------|---------|-------|-------------|
| Raging Storm | 2000 | QCF×2 + X/Y | 1000 | Full-screen rage pillars |
| Deadly Rave | 2100 | HCB, F + X/Y | 1000 | Beat-down combo |
| Rashoumon | 2200 | QCF×2 + X/Y | 1000 | Super throw (close range) |

#### Super Desperation Moves (SDM) — requires Advance Mode
| Move | State | Command | Power | Description |
|------|-------|---------|-------|-------------|
| Raging Storm SDM | 2050 | QCF×2 + X/Y | 1000 | Enhanced Raging Storm |
| Deadly Rave SDM | 2150 | HCB, F + X/Y | 1000 | Enhanced Deadly Rave |
| Rashoumon SDM | 2250 | QCF×2 + X/Y | 1000 | Enhanced Rashoumon |
| Raging Storm '96 SDM | 2300 | ~D, DB, B, D, DF, F + X+Y | 3000 | KOF '96-style pillar |

### Normal Moves Architecture

#### Standing Normals
| State | Move | Notes |
|-------|------|-------|
| 200 | Stand Light Punch (far) | Chain from 201 |
| 201 | Close Stand Light Punch | Combo starter |
| 210 | Linkable Attack (6P) | F + X, chain combo |
| 215 | Close Stand Strong Punch | |
| 220 | Stand Light Kick (far) | |
| 225 | Close Stand Light Kick | |
| 230 | Stand Strong Kick (far) | |
| 235 | Close Stand Strong Kick | |
| 250 | Hard Knockdown (Y+B/C) | Power hit |
| 255 | Stand Strong Punch (far) | Poke |

#### Crouching Normals
| State | Move |
|-------|------|
| 400 | Crouch Light Punch |
| 410 | Crouch Strong Punch |
| 420 | Crouch Light Kick |
| 430 | Crouch Strong Kick |

#### Jump Normals
| State | Move | Notes |
|-------|------|-------|
| 600 | Jump Light Punch (vertical) | |
| 601 | Jump Light Punch (horizontal) | From SVCC |
| 605 | Jump Strong Punch (vertical) | |
| 610 | Jump Strong Punch | |
| 620 | Jump Light Kick (horizontal) | |
| 621 | Jump Light Kick (vertical) | |
| 630 | Jump Strong Kick | |
| 650 | Jump Hard Knockdown | Y+B/C in air |

#### Throws
| State | Move | Command |
|-------|------|---------|
| 264 | Tate Katate Nage (Punch throw) | F/B + Y (close) |
| 274 | Shinkuu Nage (Kick throw) | F/B + B (close) |

### Animation and Counter Party Mapping

#### Key Animation IDs (geese.air)
- **0–50:** Idle, turn, crouch, walk, jump start
- **100–107:** Run forward, stop, guard cancel dash, hop back
- **120–155:** Guard states (stand, crouch, air)
- **170–195:** Lose, win poses, taunt, intro
- **200–255:** Standing normals
- **400–430:** Crouching normals
- **600–650:** Jump normals
- **770–790:** Emergency evasion (recovery, dodge)
- **800–880:** Reppuken, Shippuken, Jaeiken, reversals
- **850–870:** Raging Storm, Deadly Rave
- **1000–1025:** Shin Reppuken variants
- **1200–1255:** Advance Mode
- **2000–2100:** Rashoumon, Deadly Rave DM
- **5000–5210:** Hit states, fall, recover
- **5300:** Dizzy
- **7500–7526:** Shadow, effects

#### Counter Party States
- **5050:** Air fall
- **5120/5210:** Get up, air recover
- **5200:** Fall recovery near ground

### Variable Usage
- **Var(4):** Short jump flag
- **Var(5):** Long jump / run-jump flag
- **Var(13):** Rashoumon damage code
- **Var(15):** Advance Mode timer
- **Var(19):** Dodge limit
- **Var(25):** Enemy size detector (0–4)
- **Var(28):** "In enemy's back" detector
- **Var(30)/Var(31):** Atemi Nage optimizer
- **Var(52):** AI guard detector
- **Var(53):** AI randomizer
- **Var(56):** AI response time (1–10)
- **Var(57):** AI level (1–8)
- **Var(58):** Target enemy ID
- **Var(59):** Main AI flag

### Advance Mode System
- **State 1250:** Advance Mode activation (Z+C with 1000+ power)
- **State 1252:** Advance Mode cancel (during hit, 2000+ power)
- **State 1253:** Advance charge (X+Y to build power)
- Enables SDM cancels and enhanced specials

---

## License

This character is an edition/adaptation of the original work by **Jin Kazama**. It is released under the **Creative Circle License** as a derivative from the original author.

---

*For Japanese comment translations, see [docs/TRANSLATION.md](docs/TRANSLATION.md).*
