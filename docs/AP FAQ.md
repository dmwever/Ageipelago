# AP FAQ

## Setup

Do this in this order. The client remembers the folder from step 3, so a later seed starts at
step 4.

Get everything from the latest release,
<https://github.com/dmwever/Ageipelago/releases/latest>.

1. **Install the Ageipelago files** into your Age of Empires II: DE user folder — the one at
   `C:\Users\<you>\Games\Age of Empires 2 DE\<a long string of numbers>\`. You should end up with a
   `resources\_common\` containing `scenario` and `xs` folders alongside the `profile`
   folder that is already there, and a `mods\local\Ageipelago` folder beside them.
2. **Enable the Ageipelago mod** in the game's Mod Centre, under Local. It carries the names and
   pictures for the mercenary buttons in the pavilion. **Restart AoE2 after enabling it**.
3. **Start the Age of Empires II: DE client** from the Archipelago launcher and set your user
   folder. The first time, the client opens a folder picker for you. Otherwise run
   **`/set_user_folder`**: either type the folder after it, quotes optional:
   `/set_user_folder C:\Users\<you>\Games\Age of Empires 2 DE\<long string of numbers>`, or run
   `/set_user_folder` on its own to pick the folder in a window. It is the `<long string of numbers>`
   folder: not `resources`, not `profile`, the one that contains `profile`. The client saves it, so
   this is once per machine, not once per seed.
4. **Connect to your multiworld.**
5. **`/install`** — this sets your install up for *this* seed.
   `Installed slot <n>, seed tag <tag>.`
6. **Play the campaign named with your own name and seed tag**, e.g.
   `AP Joan of Arc_<name>_b435aa86`. `/install` builds it from the shipped `AP_*` scenarios; opening
   one of those directly will not talk to the client.

`/install` only writes the campaigns your yaml enabled, and it only reads the shipped `AP_*`
scenarios, never changes them — so re-running it is safe, and installing a second seed leaves the
first one's files in place.

### Updating to a newer version

1. **Delete the old apworld.** Remove every `age2de.apworld` from Archipelago's `custom_worlds`
   folder, including renamed copies such as `age2de (1).apworld`. Do not just add the new one
   beside the old: Archipelago may keep loading the old one.
2. **Add the new apworld** to `custom_worlds`.
3. **Close the Archipelago launcher and every client completely**, then reopen them. A running
   launcher keeps the apworld it loaded at start-up.
4. **Install the new Ageipelago files** over the old ones, as in step 1 of Setup.
5. **Restart AoE2**, so it loads the new mod files.
6. **Connect and run `/install full`.** Plain `/install` skips every campaign already installed
   for the seed, so it would leave you playing the old release's copy. `/install full` rebuilds
   each one with the new apworld.

### Cleaning up old files

Everything below is safe to delete. All paths are inside your user folder (Setup step 3).

- **The old base campaigns**, from releases before `/install` (0.2.3 and earlier):
  `resources\_common\campaign\AP Attila the Hun.aoe2campaign` and
  `resources\_common\campaign\AP Joan of Arc.aoe2campaign`. Play the campaign `/install`
  builds instead.
- **Campaigns from seeds you are done with**: in `resources\_common\campaign\`, each
  `AP <campaign>_<name>_<tag>.aoe2campaign` whose tag is not your current seed's.
- **Game data from seeds you are done with**: in `profile\`, each `.xsdat` file whose name starts
  with `AP` and ends in another seed's tag, such as `AP Joan of Arc_<name>_<tag>.xsdat`. While
  these are there the client warns `Found Age2 scenarios tagged ...`. Leave the untagged ones,
  such as `AP.xsdat`, alone.
- **Client state from seeds you are done with**: in `APData\`, each `state_<name>_<tag>.json`
  with another seed's tag.

**Never delete the shipped `AP_*.aoe2scenario` files** in `resources\_common\scenario\` (the ones
without a tag, such as `AP_Joan_1.aoe2scenario`). `/install` builds every campaign from them, and
fails with `Could not find AP_Joan_1.aoe2scenario, ...` without them. If you deleted them,
install the Ageipelago files again.

### Troubleshooting

| Symptom | What to do |
|---|---|
| The game shows an XS error such as `ProfessionRow is not a valid operator` when a scenario starts | The game files and the apworld that ran `/install` are from different releases. Follow *Updating to a newer version* from the top |
| The error is still there after updating | An old apworld is still being loaded. Check `custom_worlds` for any other `age2de` apworld, and `lib\worlds` for an `age2de` folder, remove it, restart the launcher and run `/install full` |

### Things the client may tell you

| Message | What it means |
|---|---|
| `No Age2 user folder is set yet. Run /set_user_folder to choose it; ...` | Step 3 has not been done. The client stays connected and starts talking to the game once you run `/set_user_folder` |
| `Your saved Age2 user folder <folder> does not exist.` or `... has no profile folder inside it.` | The folder saved in step 3 was moved, renamed or is the wrong one. Run `/set_user_folder` again |
| `<folder> has no profile folder inside it. ... Your user folder was not changed.` | `/set_user_folder` was given the wrong folder. Pick the one that contains `profile`; the previous folder is kept |
| `<folder> does not exist.` or `<folder> is not an absolute path.`, then `Your user folder was not changed.` | The typed path has a typo or does not start at the drive (`C:\...`). The previous folder is kept |
| `Set your Age2 user folder first with /set_user_folder.` | `/install` needs the folder from step 3 |
| `The Age2 profile folder <folder> is gone, so the client cannot talk to the game. ...` | The `profile` folder was moved, renamed or deleted while the client was running. Run `/set_user_folder` again |
| `Connect to your multiworld first, so the install knows your seed and slot.` | `/install` needs your slot number and seed name, which only arrive once connected |
| `Could not find AP_Joan_1.aoe2scenario, ... in ...` | Step 1 is missing or the folder from step 3 is wrong |
| `This seed was generated with Age2 X but this client is Y.` followed by `Nothing was written.` | Your apworld and the seed disagree. Update the apworld or regenerate the seed; nothing was changed |
| `This slot has no campaigns to install.` | Your yaml enabled no campaigns |
| `Your name "<name>" contains characters that cannot be used in a file name.` | Harmless. Your campaigns are installed under the cleaned-up name the message gives, so look for that one in the campaign list |
| `Found Age2 scenarios tagged <other>; this slot expects <mine>.` | Another seed's files are installed. Connect to the seed you actually want and run `/install full`; to stop the warning, delete the other seed's files (see *Cleaning up old files*) |

### Things the game may tell you

| Message | What it means |
|---|---|
| `Waiting for Client Connection` | Normal. The scenario is up and looking for the client |
| `This install has no Archipelago slot. Connect the client and run /install.` | You opened a shipped `AP_*` scenario directly instead of your tagged campaign, or step 5 was never done |
| `Unexpected Age2 version from Client` | The installed files and the client are different versions. Reinstall |
| `These scenarios belong to a different seed or player slot.` | You are playing another seed's campaign. Launch the one matching your tag |
| `AP Client disconnected.` | The client stopped pinging. Locations and items will not move until it is back |

## Universal Tracker

Universal Tracker (UT) shows which of your locations are in logic right now.

### Setting it up

Put your yaml in Archipelago's `Players` folder, then connect UT to your slot. UT rebuilds your
world from that yaml, so with no yaml there it shows an empty tracker page.

### Asking why: `/explain`

Type these in UT. Ageipelago answers them itself. A location name may be a little off, but not
too far: a name it cannot match goes on to UT's own `/explain`, and a name after a scope that
matches nothing answers `No location here matches "<name>".`

1. **`/explain <location>`** — what a location needs, and how far each scenario is from it.
   In a seed with building locations, `/explain Build Watch Tower` starts
   `Build Watch Tower -> True` (or `False`), then lists each way to build one and where every
   scenario in your seed stands on it. A scenario's own location goes straight to that
   scenario: `/explain The Scourge of God: Victory`.
2. **`/explain <scope> <location>`** — the same, for one campaign or one scenario. A scope is a
   campaign's full name or first word (`Attila the Hun`, `Attila`), or a scenario's name or the
   campaign's first word and the chapter (`The Great Ride`, `Attila 2`). Inside a scenario its
   own locations need no prefix: `/explain Attila 1 Victory` starts
   `Victory in The Scourge of God (Attila the Hun 1)`. `/explain Attila Build Watch Tower` starts
   `Build Watch Tower in Attila the Hun` and walks each chapter. A scope your seed left out says
   so: in a seed with Attila the Hun but without its second scenario,
   `/explain Attila 2 Victory` answers `The Great Ride isn't in this seed.`; in a seed without
   Attila the Hun at all it answers `Attila the Hun isn't in this seed.`
3. **`/explain [scope] easy wood|food|gold|stone`** — whether you have an easy source of that
   resource (adding `source` at the end also works). `/explain easy wood` lists
   `Easy Wood Source`, then each campaign's item and every chapter, `True` where it has one.
   With a scenario scope it goes straight to that scenario: `/explain Joan 2 easy food`.
4. **`/explain Complete <scenario>`** — why the next scenario is or is not open yet:
   `/explain Complete The Scourge of God`. See *The next scenario* below for what it answers.
5. **`/explain_more N`** — opens the part of the last answer marked `[/explain_more N]`. If
   `/explain Attila 1 Victory` shows a line ending `[/explain_more 1]`, `/explain_more 1`
   breaks that line down. `/explain_more` with no number lists every marker the last answer had.

### The next scenario

A scenario's locations come into logic only once the scenario before it is **won in game**, on
top of whatever item opens it. A checked Victory location does not count, such as Victory being released via collect.

`/explain Complete <scenario>` shows where the sceanrio stands.

This works unless UT's `enforce_deferred_connections` setting is `off`.

## Global

- Victory must be received at the AP Victory Pavilion, which can be researched once that mission's vanilla-equivalent task has been achieved.
- Many triggers contain an extra condition that requires their AP item to be found. for example, Bleda's camp, normally unlocked when beating Bleda, now addiitonally requires the Bleda's Camp item. Items can be received after meeting all other conditions.
- Most units that can be found in a map now have items. These items unlock those units in their native scenario, and eventually will be able to be spwaned in in any scenario once.

### Techs

- **Tech Behavior: Instant.** A shuffled generic tech applies the moment its item arrives, for free,
  whatever comes before it in its chain and even if your civilization's tech tree lacks it. So
  Franks can end up with Bracer. The tech's own research still sends its check.
- **Unit-line upgrades are always Must Research**, whatever Tech Behavior says.
- **Spies/Treason** in the future, there will be a special carve-out for spies/treason. there is always
a possiblity of early spies on an instant seed.

### Unit items

- **Upgrade tokens** (Unitsanity Items: Upgrades). Items such as Shield, Sword, Horse and Bow are
  equipment. A unit can be trained once you hold every piece it is known for: an
  Archer needs only a Bow, a Knight needs a Sword, a Shield and a Horse, a Man-at-Arms needs a
  Club, a Sword and a Shield.
- **Siegeworks** unlocks siege: battering rams, mangonels, scorpions, trebuchets and siege
  towers all need it, on top of their own piece (Stone for mangonels and trebuchets, Bolt for
  scorpions). Bombard cannons need Gunpowder and Cannon instead.

### Economy

- **Villager jobs are separate items** (Shuffle Villager: Include Professions). Gold Miner, Stone
  Miner, Lumberjack, Farmer and the rest each unlock one job.
- **Market Trade** counts for all resources once with a steady supply of wood to sell. It does not cover
trade carts or trade cogs; those fall under Partner Trade.

### Military

- **Siege Can Counter** decides whether logic may expect mangonels, bombard cannons and rocket
  carts to counter units other than siege. Off, they only count against siege. It does not affect
  scorpions.

## Attila

### Attila 1: The Scourge of God

- "Attila's Camp" and "Bleda's Camp" items must be found before the player can receive their respective camp after beating/blowing off Bleda.
- Attila's Camp is not given when the player receives Bleda's Camp.
- 10 horses can be brought to the Scythian flags even if defeated or an enemy.
- "Capture Bleda's Horses" needs the Bleda's Camp item. The other herds don't.
- Roman Villagers and the Scythian Mangudai are now mercenary items that need to be unlocked.

### Attila 2: The Great Ride

- "Attila: The Great Ride: Villagers" item must be found before the player can obtain villagers from destroying Purple's houses.
- Destroying Cyan's Town Center and Castle frees the Tarkans and awards that location.
- Defeat Rome check be given without needing a TC.

### Attila 3: The Walls of Constantinople

- Looting no longer sends gold, but instead "AP Gold", which enables victory once 10,000 has been accumulated.
- The exception is that destroying the Red and Green Town Centers gives 3,000 gold each, but the "Red Gold" and "Green Gold" items must first be found, respectively.

### Attila 4: A Barbarian Betrothal

- The player may build a Castle in Burugndy's base at any time for a check, even after Burgundy is defeated (UNIMPLEMENTED)

### Attila 6: The Fall of Rome

- Defeating a player also gives checks for each wonder they would have otherwise built. In theory, defeating Purple before they placed either wonder gives three checks.

## Joan of Arc

### Joan of Arc 1: An Unlikely Messiah
- To receive reinforcements, the player must have unlocked their respective item from the AP world, and then must bring Joan of Arc to those units.
- Most small camps of enemies have been turned into items. Just explore the main paths to find them all.
- You need to unlock Joan of Arc: An Unlikely Messiah: Transports to cross the river.
- Spoiler: Bertrand wants some venison. There are deer located just south of the Burgundian Village.

### Joan of Arc 2: The Maid of Orleans
- To complete this scenario, the player needs to first unlock Orleans and then defeat one castle.
- There are two ways to cross the river: receive the "Joan of Arc, The Maid of Orleans: Trade Carts" item and beat the bridge guards, or receive the "Joan of Arc, The Maid of Orleans: Dock" item and find the hidden dock.
- To unlock Orleans, the player needs "Joan of Arc, The Maid of Orleans: Orleans". Bring Joan of Arc outside the main gate by the bridge to receive the city.

### Joan of Arc 3: The Cleansing of the Loire
- To cross the river, the player needs either the Dock item and houses or "Joan of Arc, The Cleansing of the Loire: Transport Ships".

### Joan of Arc 5: The Siege of Paris
- Each refugee has its own item and location. To receive a refugee, it needs to be visible and the player needs to have that refugee's item.
- You can build some stuff because I am lazy. Have fun.

## Genghis Khan

### Genghis Khan 1: Crucible
- Recruiting a tribe sends its check, but its units only join you if you hold its item ("Genghis Khan,
  Crucible: Kereyid Tribe"). The Uighurs' also give the player Chemistry with the Uighur Tribe item.
- **Monk:** the player's monks come from the Kereyids (Blue), with the Kereyid Tribe item. In caveman mode you
  also need the Monk item. Logic expects a monk for the relics, for recruiting the Ungirrads and for
  victory.
- In caveman mode, logic expects the Kereyid Tribe before the Uighurs, because the Kereyids slay Ornlu.
- With Scenario Branching: All, "Recruit the Tayichi'uds" and "Recruit the Naiman" can't come from the
  same run: each tribe demands the other's destruction.

### Genghis Khan 2: A Life of Revenge
- The Tayichi'ud village requires the "Genghis Khan, A Life of Revenge: Tayichi'ud Base" item.

### Genghis Khan 3: Into China
- The Transport Ship, the Engineers and the Bombard Cannons each only join you with their respective item:
e.g. "Genghis Khan, Into China: Transport Ship".

### Genghis Khan 4: The Horde Rides West
- The Kipchaks' camp only becomes yours with "Genghis Khan, The Horde Rides West: Kipchak Camp".

### Genghis Khan 5: The Promise\
- The monk, Leitis and Monastery require the "Genghis Khan, The Promise: Hermit Monks" item.

### Genghis Khan 6: Pax Mongolica
- "Subotai Arrives" is sent when Subotai's timer ends or Hungary (Purple) is defeated.
