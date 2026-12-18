### Version 1.3.2 [261218a]

- **Fixed a bug** that caused ambushes during the Bukhara's escort quest to be non-hostile towards the player.
- **Fixed a bug** that prevented the cutscene of Mansur's escape from triggering during the battle at the Madmen's base.
- **Added randomized vehicle selection** for the first battle on the Zarmek map. **Possible prototypes:** Ural, Hunter, Tank.
- **Added randomized vehicle selection** for ambushes during the Bukhara's escort quest. **Possible prototypes:** Lorry, Hunter, Tank, Ural, Belaz.

### Version 1.3.1 [260402a]

- Race quest hotfix

### Version 1.3.1 [260315a]

- #### Bugfixes:
    - Fixed a bug where ambushes in the Buhara's evacuation quest had the Madmen's belong
    - Fixed a bug where the second and third ambushes could fail to spawn in the Buhara's evacuation quest
    - Fixed a bug where skin generation for Oilburg attackers and defenders in the Madmen's invasion quest was triggered twice
- #### Autosaves added:
    - After the first battle and after the racing quest
    - Before the battle at the Madmen's base in Zarmek
    - After each city in the Madmen's invasion quest
    - After completing the Madmen's invasion quest
    - After finding Sergo and returning to the Desert of Death from the Krai
- #### Madmen's invasion quest difficulty increase:
    - A random pool of enemy vehicle prototypes has been added for each city:
        - The pool includes: Tank, Hunter, Belaz, Ural, Peacekeeper
    - The number of vehicles in Neftegrad has been increased to four
    - One of the enemy vehicles in Neftegrad no longer explodes via script
- #### Minor changes:
    - Added mod language error handling, used during autosaves and narrator text display in the good ending
    - Added a script that prevents custom music playback from being interrupted during the Madmen's invasion quest after loading a save or leaving a gas station

### Version 1.3 [251230a]

- Reworked the cutscene after the first battle with the madmen: now Mansur drives up to the gas station at the moment of the repair dialogue
- Added a new book and entry in "History" that delve deeper into Hamza's past
- Updated the ailment system in the Krai: added a fourth stage that deals 20 HP damage per second when moving toward the villages
- In the main menu, game time is now set based on the computer's system time (thanks to OverLine for inspiration)
- Reduced the size of graves in Glukhoe
- Reworked the cutscene on the main menu map
- Fixed a bug where Rainmetall at the start of the game could appear with a burned skin
- Rewrote dialogues with bartenders in the fourth region
- Rewrote the dialogue with scientist Vasily
- Changed the racing quest. Now the decision is made in Kazif, and to start you need to drive up to the race track
- Fixed an error where dynamic enemies could spawn in the first Zarmek cutscene
- Hamza's radio lines have been rewritten
- Changed the first saucer inspection cutscene
- Performed equalization of music for the racing quest
- Changed the quest to escort the Bukharians to the port. Now Alfaran ambushes will be waiting along the route
- Fixed an error where the Foreigner in the Krai would not drive toward Vatherland when skipping the cutscene
- Changed the cutscene of Mansur's escape from the madmen's base in Zarmek
- Added dynamic enemy spawning at the madmen's base in Zarmek. Becomes active after the quest battle
- Some bug and English localization fixes

### Version 1.2 [250930a]

- Race music changed. The previously AI-generated track has been replaced with an original composition
- Quest "Visit the Oracle" updated. Now in the Krai, the main character has a short dialogue with the Foreigner regarding his past
- Fixed a bug where, in the final cutscene of one ending, caravans could block the player's vehicle
- Added a cursed version of "battle02" for the quest in the Krai

### Version 1.1.3 [250731a]

**Vahat**

- Fixed an issue where Hamza could say an incorrect line during the ending dialogue with his father
- Removed the warning before the first transition to the Desert of Death

**Desert of Death**

- Added 3 lootboxes
- Reworked the road to one of Sergo’s possible locations
- Removed an unnecessary "invisible wall" near the lighthouse
- Hornet and Specter removed from the possible loot drops
- Reduced map visibility

**Zarmek**

- Fixed an issue where the Foreigner could approach the saucer despite not being present on the map
- Fixed missing Foreigner’s scream in the dead-end ending (English localization)

### Version 1.1.2 [250624a]

- Fixed a bug where the race quest did not complete
- "Crazy Soldiers" renamed to "Madmen" (Russian localization)
- Names added for the city defenders vehicles
- From enemies, in addition to Electronics and Books, there is now a chance to drop Work Equipment and Tobacco
- When transitioning to Zarmek and the Desert of Death, the player's vehicle movement is blocked (unlocked after transition)
- Fixed a bug where the Foreigner had no background during dialogue in Zarmek
- Fixed a bug with missing destination point in Zarmek when returning to Vahat
- Text correction in Russian localization
- Fixed a bug in the English version where the "Find Mansur" quest did not complete

### Version 1.1.1 [250621b]

- Fixed a bug that caused the game to softlock when failing the story race
- Added a dialog with Adrenalinist in case of failing the race
- The racing Ural now uses the player's current car skin
- Added additional lines to the cutscene after the race that play if the race is failed
- Improved handling of the racing Ural
- Mansur's car now drives away slower at the end of the cutscene following the first encounter with the Madmen
- Updated screenshots for the English localization in ComMod

### Version 1.1 [250617a]

- English localization added **(thanks to Seel for narrator voiceover; to nEmPoBu4 and Varisane for proofreading)**
- Restored the dead-end ending from the original game in Zarmek
- Reverted the difficulty nerf for "Professional" to original values
- Reintroduced the "Master" difficulty with a minor nerf
- Reworked the "Visit Mansur" quest at the beginning of the game: added a dialogue with Musiba; Mansur is now located outside the city instead of in the bar
- Fixed a bug where the script triggered by Mansur’s vehicle death during the "Defense of Gadad" and "Rescue the Bukharans" quests didn’t activate due to an incorrect technical vehicle name
- Fixed a bug where enemies in the Bukhara defense quest became friendly to the player after loading an autosave
- Added a modified female NPC face mask from the first region for Musiba
- Added a book and a lore entry received after speaking with Musiba
- The minimum number of coins awarded at the beginning of the game has been increased from 800 to 1000
- Reduced enemy spawn rate in Vahat and Desert of Death
- During narrator cutscenes in Vahat and Zarmek, speech volume is set 5 units higher than music volume *(if music volume is 100, speech volume is also 100)*
- Adjusted the length of cutscene phrases in Zarmek
- Mars in the Foreigner's vehicle has been replaced with Zeus
- Fixed the issue with the missing background for the Foreigner during the dialogue in the Scientist's Village
- Vahat towns defender car has been changed from Bug to Ural
- Various debug information has been removed
- Minor bugfixes

### Version 1.0.1 [250505a]

- Fixed a bug where the first lore entry was added twice in the "History" tab
- Minor dialogue fixes
- Fixed object placement in Oilburg
- Added autosave during the "Madmen Invasion" quest
- Added autosave during the Bukhara defense quest
- Added a dialogue with Akil after the oil delivery
- Fixed a bug where the thief’s car prototype differed between the cutscene and the actual battle
- Added a dialogue line with the Adrenalinist where the player can incorrectly explain the race rules

### Version 1.0 [250430a] (hotfix)

- Fixed a 100% crash after rescuing the Bukharas
- Fixed a bug allowing players to pick up medical supplies in Krai