# Dungeon-Escape-Game
# link for the demo 
https://youtu.be/cSL3PTercHM
# Dungeon Escape Project 1
A text-based dungeon RPG written in 68000 Assembly. Fight your way through a dungeon, spend gold at the shop between battles, and defeat the Necromancer to escape.

# Overview
You wake up trapped inside a dungeon with no way out but forward. You must choose a class between three options Warrior, Mage and Assasin. You explore the cav deeper and will encounter four increasingly dangerous enemies that include a slime, skeleton, corrupted knight and a necromancer who guards the exit of the dungeon. Between fights you will loot and visit the shop where you can buy hp, energy restores or increased damage.

# Features 
-Three playable character classes: Warrior, Mage, and Assassin, each with their own named attack set

Four main enemies with scaling difficulty: Slime, Skeleton, Corrupted Knight, and Necromancer

Random enemy modifiers: each enemy can spawn Enraged which includes extra damage or Weakened  which includes reduced HP, keeping every run unpredictable

Critical hit system: enemies have a 1 in 3 chance to land a critical hit dealing double damage each turn

Approach mechanic: before every fight you choose to sneak attack or charge in, each dealing different prefight damage

Hidden optional fight: a crack in the wall after the corrupted knight hides a secret Enraged Skeleton mini-boss with bonus rewards

Shop system: spend gold between fights on HP potions, energy restores, and permanent damage buffs

Gold reward system: gold earned scales with enemy max HP, rewarding harder fights with more to spend

Replay or quit: after winning or dying you can restart with a full stat reset or exit the game

# Gameplay
Charachter Classes at the beggining you choose from one of three classes. All classes share the same attack values and energy costs, but each has uniquely named moves to fit their style.

Character Classes:      Attack 1:   Attack 2:   Attack 3:
Warrior:                Strike      Slash       Shield Bash
Mage:                   Strike      Fireball    Tsunami
Assassin:               Strike      Stab        Poison

Combat You begin with 100hp, each turn you choose an attack. Attacks cost energy, if you run out and the enemy is still alive, you die of exhaustion. Energy can be max 150.

Attack                  Damage       Energy Cost
Strike                  25           10
Mid                     40           30
Heavy                   45           60

Enemies
Enemy                   HP           DAMAGE
slime                   60           10
skeleton                100          15
corrupted knight        120          18
enraged skeleton        130          25
necromancer             150          20


The Shop
Item                    Effect        Cost
HP potion               +50           40 gold
energy restore s        +50           20 gold
energy restore m        +100          50 gold
full energy             +150          80 gold
damage buff             +5            60 gold

The Hidden Crack
After the Corrupted Knight fight a crack appears in the wall. You can squeeze through to face a secret Enraged Skeleton for 65 bonus gold and a full HP restore or press on and find a weapon in the corridor that permanently grants +5 damage instead.