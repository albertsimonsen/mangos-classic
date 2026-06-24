# Special Loot Upgrade System

Working note for upgrading low-level and mid-level rare mob "special loot" from green uncommon items into blue rare items.

Goal: rare mob special loot should feel like open-world dungeon-blue sidegrades for the same level bracket. These items should be worth hunting, but should not consistently beat dungeon end-boss loot.

## Core Rules

For each selected special loot item:

1. Set `Quality` from `2` uncommon/green to `3` rare/blue.
2. Keep `ItemLevel` unless there is a specific reason to change it.
3. Scale armor, weapon damage, and stats according to level bracket.
4. Use additive stat upgrades at low levels because `+1` stats do not scale cleanly by percentage.
5. Use archetypes to vary stat distribution. Do not add stamina by default.
6. Reduce upgrades for items that already have strong on-use, on-equip, or proc spells.
7. Generate reviewable proposals before applying SQL updates.

## Upgrade Targets

```text
ItemLevel 1-9:
  stats: +2 to +4 total stats
  armor: x1.25
  weapon damage: x1.20 to x1.25

ItemLevel 10-19:
  stats: +3 to +5 total stats
  armor: x1.25
  weapon damage: x1.25

ItemLevel 20-29:
  stats: +5 to +7 total stats
  armor: x1.22
  weapon damage: x1.25

ItemLevel 30-39:
  stats: x1.65, minimum +6 total stats
  armor: x1.18
  weapon damage: x1.22

ItemLevel 40-49:
  stats: x1.60, minimum +7 total stats
  armor: x1.16
  weapon damage: x1.20

ItemLevel 50-60:
  stats: x1.50, minimum +8 total stats
  armor: x1.12
  weapon damage: x1.15 to x1.18
```

## Spell And Proc Modifier

If an item already has a spell effect in `spellid_1` through `spellid_5`, reduce its stat and damage increase.

```text
has_spell:
  stats bonus *= 0.70
  weapon damage bonus *= 0.85
```

This keeps proc weapons from receiving full damage, full stats, and their original proc at the same time.

## Stat Archetypes

Use item type, existing stats, and item name to choose an archetype. Stamina is only used when the archetype calls for it.

```text
Brutal / Warrior:
  Strength
  Strength + Stamina
  Strength + Agility

Feral / Rogue / Hunter:
  Agility
  Agility + Strength
  Agility + Stamina

Caster:
  Intellect
  Intellect + Spirit
  Intellect + Stamina

Healer / Mystic:
  Spirit
  Spirit + Intellect
  Spirit + Stamina

Survivor:
  Stamina
  Stamina + Spirit
  Stamina + Strength

Balanced:
  Two or three small stats
```

## Weighted Archetype Hints

```text
Leather melee:
  45% Agility
  25% Agility + Strength
  20% Agility + Stamina
  10% Strength + Stamina

Mail/plate melee:
  45% Strength
  25% Strength + Agility
  20% Strength + Stamina
  10% Stamina-heavy

Cloth:
  40% Intellect + Spirit
  25% Intellect
  20% Spirit-heavy
  15% Intellect + Stamina

Cloak/ring/neck:
  30% Agility/Strength
  30% Intellect/Spirit
  25% balanced
  15% Stamina/survivor
```

## Example Upgrades

### Brood Mother Carapace

Current:

```text
ilvl 10 leather chest
55 armor
+1 stamina
```

Predator-style blue:

```text
68 armor
+3 agility
+2 strength
```

Defensive blue:

```text
70 armor
+4 stamina
+1 strength
```

### Giant Tarantula Fang

Current:

```text
ilvl 15 dagger
7-14 damage
1.40 speed
+1 stamina
```

Rogue blue:

```text
10-20 damage
1.40 speed
+4 agility
```

Glass-cannon blue:

```text
11-21 damage
1.40 speed
+2 agility
+2 strength
```

### Timberland Armguards

Current:

```text
ilvl 18 cloth wrist
14 armor
+2 spirit
+2 stamina
```

Caster blue:

```text
18 armor
+4 intellect
+4 spirit
```

Defensive caster blue:

```text
18 armor
+5 spirit
+3 stamina
```

### Timberland Cape

Current:

```text
ilvl 18 cloak
16 armor
+3 spirit
```

Healer blue:

```text
21 armor
+7 spirit
```

Caster blue:

```text
21 armor
+4 intellect
+3 spirit
```

### Hide of Lupos

Current:

```text
ilvl 23 cloak
18 armor
+3 agility
+2 stamina
```

Predator blue:

```text
24 armor
+7 agility
+2 strength
```

Survivor blue:

```text
24 armor
+5 agility
+4 stamina
```

### Naraxis' Fang

Current:

```text
ilvl 27 dagger
15-29 damage
1.60 speed
proc spell
no fixed stats
```

Assassin blue:

```text
20-38 damage
1.60 speed
+5 agility
proc unchanged
```

Venom brute blue:

```text
20-37 damage
1.60 speed
+3 agility
+3 strength
proc unchanged
```

## Review Output

The eventual automation should generate a review file before applying SQL.

```text
entry
name
old_quality
new_quality
old_stats
new_stats
old_armor
new_armor
old_damage
new_damage
archetype
reason
```

## Notes

- Green random-suffix items may use `RandomProperty`, so their visible stats might not be fully represented in `item_template.stat_value*`.
- Low-level items need additive handling because rounding dominates the budget.
- Avoid same-zone repetition where every item receives the same stat profile.
- Prefer dungeon-blue sidegrade power, not automatic best-in-slot power.
