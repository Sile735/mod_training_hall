# Training Hall

A **Battle Brothers** mod that adds four new lessons to the training hall of towns. Each one gives a brother a **perk tree that cannot be found anywhere else**, for good.

| Lesson | Perk tree | Perk | Price |
|---|---|---|---|
| **Shield Sparring** | Defensive | Shield Expert at tier 3 | 750 crowns |
| **Circle of Blades** | Aware | Underdog at tier 5 | 1300 crowns |
| **Pain Training** | Stoic | Indomitable at tier 7 | 1800 crowns |
| **Master of Arms** (needs Reforged) | Versatile | Weapon Master at tier 7 | 3000 crowns |

- The icon of each lesson is the icon of its perk. Hover it for the details.
- The perk is added to the brother's perk tree. He still picks it with a perk point, once he has reached its tier.
- A brother who already has the perk in one of his perk trees cannot take the lesson: it is greyed out, and its tooltip says why. The same goes for a lesson he has already learned.
- Weapon Master keeps its own requirements: at least 2 weapon perk groups, and one weapon perk already picked.
- Every brother can take these lessons, also those the base game turns away (level 11 and above, or already training). The base game's lessons work as before.

## Requirements

- Modern Hooks
- Modding Standards and Utilities (MSU)
- Dynamic Perks

Made and tested with Reforged (perk names in the tooltips can then be hovered); it should also work without it, minus the Master of Arms lesson.

## Installation

Download the zip from the latest [release](../../releases) and put it (unextracted) into the game's `data` folder.
Safe to add to an existing savegame. If you remove it, the perks already learned stay in the perk trees.

## Changelog

**0.2.0**
- New lesson: Master of Arms (Weapon Master at tier 7, 3000 crowns)
- The list of lessons starts higher in the window, so all of them fit

**0.1.0**
- First version: Shield Sparring, Circle of Blades and Pain Training
