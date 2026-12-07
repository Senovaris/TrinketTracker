## [2.1.7] - 2026-12-XX

### Fixed
- Fixed some logic issues with the code that has been neglected.
- Blacklisted, passive and out-of-combat trinkets are now properly hidden in all cases.
- Default blacklisted trinkets no longer come back after you remove them. New default trinkets in future updates will still be added once.
- The Edit Mode box now matches the size of the trinket icons, in both vertical and horizontal layout and at any icon size or padding.
- When nothing is shown, the Edit Mode box keeps the size of both icons so you can still place it properly.

### Changed
- Trinket icons now sit with the edges of the frame (removed the small 3px offset).

### Removed
- Removed the clickable trinkets function due to it blocking future updates with some ideas I have.
- Removed some leftover unused code.

---

## [2.1.6] - 2026-12-03

### Fixed
- Cleaned up some glow options that behaved not the way I wanted.

### Changed
- Changed how the LibEditMode is incorporated into the AddOn with namespaced.
- Changed the name of the Trinket frame to TrinketTrackerFrame

---

## [2.1.5] - 2026-11-27

### Added
- Support for 12.1.7

---

## [2.1.4] - 2026-11-24

### Changed
- Changed directory layout to accomodate for Forever too since they run on the same APIs as retail

---

## [2.1.3] - 2026-10-19

### Added
- Added a checkbox to hide the Tooltip when hovering over a trinket

---

## [2.1.2] - 2026-10-18

### Fixed
- Fixed some issues with the blacklist when adding Trinkets and the functions.

---

## [2.1.1] - 2026-10-14

### Fixed
- Fixed an API change from patch 12.1.5 

---

## [2.1.0] - 2026-10-08

### Added
- Another nil-guard for LibEditMode layouts.
- An option to make the trinkets clickable. Very Experimental.
- Layout & Size guards for ADDON_ACTION_BLOCKED due to the clickable trinkets.
- Support for 12.1.5

### Changed
- Size of the frame in Edit mode have been made smaller.
- Changed the strata of the options panel to be in front of other elements

---

## [2.0.9] - 2026-09-20

### Added
- Nil-guard for the LibEditMode layouts as a precuation for patch 12.1.5

### Fixed
- Made the Glow settings window bigger to match the sliders properly.

---

## [2.0.8] - 2026-08-29

### Fixed
- Merged LibCustomGlow fix from PR.

---

## [2.0.7] - 2026-08-23

### Fixed
- Fixed the colorswatch not working for the glow

---

## [2.0.6] - 2026-07-29

### Added
- Tooltip on hover - Hides in combat but shows if you hover over it when entering combat.

---

## [2.0.5] - 2026-07-23

### Added
- Support for patch 12.1.0
- Added Ruby Whelp Shell to default blacklist

---

## [2.0.4] - 2026-07-08

### Changed
- Rebuilt the Options panel properly
- Moved glow panel and blacklist to new files

---

## [2.0.3] - 2026-06-13

### Added
- Support for patch 12.0.7

### Changed
- Options panel color
- Edit Mode container size

---

## [2.0.2] - 2026-05-05

### Fixed
- Glow size not following trinket size correctly

---

## [2.0.1] - 2026-05-02

### Fixed
- Glow hide timer accidentally removed in 2.0.0

---

## [2.0.0] - 2026-05-02

### Added
- Glow options panel
- Tab structure to the options panel

### Changed
- Reworked options panel to feel more standalone

---

## [1.9.1] - 2026-04-29

### Fixed
- Gap feature edge cases missed during testing

---

## [1.9.0] - 2026-04-28

### Added
- Slider to control gap between icons
- Glow on cooldown expiry, lasting 3 seconds

---

## [1.8.1] - 2026-04-19

### Changed
- TOC updated for patch 12.0.5
- Default blacklist updated to current expansion trinkets

### Removed
- SavedVariablesPerCharacter

---

## [1.8.0] - 2026-04-05

### Added
- Global function/name table for structure and future-proofing
- So'leah's Secret Technique re-added to default blacklist
- Default blacklist now force-updates on every reload

### Changed
- DB structure no longer uses `_initialized` block to avoid blacklist resets

### Removed
- Redundant code and structural debt

---

## [1.7.0] - 2026-04-04

### Added
- Drum of Renewed Bonds added to default blacklist

### Fixed
- Cooldown swipe and numbers broken by the 1.6.0 size fix

### Removed
- So'leah's Secret Technique removed from default blacklist

---

## [1.6.0] - 2026-04-03

### Fixed
- Trinket size not persisting correctly after reload or relog

---

## [1.5.0] - 2026-03-15

### Added
- Masque support
- Adjusted size slider range to work better with Masque

### Removed
- Bloated code
