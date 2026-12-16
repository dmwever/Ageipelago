> Update the apworld, unzip the new age 2 files over your user folder, then run `/install`. Existing
> seeds keep working. **Update both together:** the new age 2 files do not compile against a 0.3.0
> apworld.

> Many item and location names have changed (see below). Any yaml option that names an item or location
must use the new names, or generation fails: `start_inventory`, `start_inventory_from_pool`, `plando_items`,
`exclude_locations`, `priority_locations`, `local_items`, `non_local_items`, `start_hints`, `start_location_hints`
and item links.

## What's Changed

### New Setting: Spies Behavior

- **Requires Techsanity Generic or All.** When Spies/Treason's effect is applied, independently of
  Tech Behavior.

 1. _Must Research:_ you research Spies/Treason as usual, and its effect lands once the item has arrived.
 2. _Instant:_ the item applies the effect immediately, for free.

- Every other technology still follows Tech Behavior.
- A 0.3.0 seed has no Spies Behavior, so Spies/Treason follows Tech Behavior there, as before.

### New Feature: Item and Location Groups

- Hint, plando or exclude whole groups at once by name. Each group exists for both items and locations:

 1. _Campaign:_ "Attila the Hun", "Joan of Arc", "Genghis Khan".
 2. _Scenario:_ by number ("Attila 1" ... "Genghis 6") or by title ("A Barbarian Betrothal").
 3. _Kind:_ "Tech", "Unit", "Building".
 4. _Age:_ "Feudal Age Unlocks", "Castle Age Unlocks", "Imperial Age Unlocks".
 5. _Civilization:_ "Huns", "Franks", "Mongols".

### Changed: Item and Location Names

- Scenario items, mercenaries and scenario locations no longer carry their campaign and scenario:
  "Attila, The Scourge of God: Bleda's Camp" is now "Bleda's Camp". A name shared by two scenarios
  keeps its scenario title, e.g. "An Unlikely Messiah: Transport Ships", "The Maid of Orleans: Dock",
  and every "\<Scenario\>: Victory".
- Unit upgrade items are now tagged. "Horse" is now "Horse (Unit Upgrade)".
- `/mercenaries` still lists each mercenary with its scenario, e.g. "The Scourge of God: Scythian Mangudai".
- **On a 0.3.0 seed**, the server and its hints keep the old names, while `/explain` and `/mercenaries`
  in the 0.3.1 client show the new ones.

### Bugfixes

- Attila 1: A starting TC, such as in Bleda's Camp, no longer brings Own Hunnic Horse into logic.
- Attila 5: the Deathmatch Resources can no longer be paid out twice.

**Full Changelog**: <https://github.com/dmwever/Ageipelago/compare/v0.3.0...0.3.1>
