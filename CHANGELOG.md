# TrinketTracker changelog

## 2.1.7 - unreleased
> Bug-fix release. Hidden trinkets stay hidden, removed defaults stay removed, and the Edit Mode box fits the trinket size.

### Retail & Forever
- **[Heads up]** Clickable trinkets are gone. The old setting is cleared from your saved settings automatically.
- **[Fixed]** Logic issues in code that had been neglected
- **[Fixed]** Blacklisted, passive and out-of-combat trinkets not always being hidden
- **[Fixed]** Default blacklisted trinkets coming back after being removed (new defaults in future updates are still added once)
- **[Fixed]** Edit Mode box not matching the trinket icons, in both layouts and at any icon size or padding
- **[Fixed]** Fixed a bug with the glow after a cooldown should hide it and it didn't
- **[Fixed]** Fixed a bug in which the IF a person have the test glow up and a trinket comes of Cooldown it cancels out the testglow.
- **[Changed]** Edit Mode box keeps the size of both icons when nothing is shown, so it can still be placed
- **[Changed]** Trinket icons sit within the edges of the frame
- **[Changed]** Addon Icon
- **[Removed]** Clickable trinkets, as they blocked some future ideas
- **[Removed]** Leftover unused code

## 2.1.6 - 2026-12-03
> LibEditMode is now bundled privately, so other addons can't break TrinketTracker's Edit Mode.

### Retail & Forever
- **[Heads up]** The trinket frame is now called TrinketTrackerFrame. Update anything that anchors to it by name.
- **[Fixed]** Glow options that didn't behave as intended
- **[Changed]** LibEditMode is now namespaced, so other addons' copies can't interfere
- **[Changed]** Trinket frame renamed to TrinketTrackerFrame

## 2.1.5 - 2026-11-27

### Retail
- **[Updated]** TOC for patch 12.1.7

## 2.1.4 - 2026-11-24

### Retail & Forever
- **[Changed]** New directory layout to support Forever, which runs on the same APIs as Retail

---

*Before 2.1.4, TrinketTracker was Retail only.*

## 2.1.3 - 2026-10-19

- **[Added]** Checkbox to hide the tooltip when hovering over a trinket

## 2.1.2 - 2026-10-18

- **[Fixed]** Issues with the blacklist when adding trinkets

## 2.1.1 - 2026-10-14

- **[Fixed]** API change from patch 12.1.5

## 2.1.0 - 2026-10-08
> Experimental clickable trinkets, and patch 12.1.5 support.

- **[Added]** Another nil-guard for LibEditMode layouts
- **[Added]** Option to make the trinkets clickable (very experimental)
- **[Added]** Layout and size guards against ADDON_ACTION_BLOCKED caused by clickable trinkets
- **[Changed]** Smaller Edit Mode frame
- **[Changed]** Options panel strata, so it sits in front of other elements
- **[Updated]** TOC for patch 12.1.5

## 2.0.9 - 2026-09-20

- **[Added]** Nil-guard for LibEditMode layouts as a precaution for patch 12.1.5
- **[Fixed]** Glow settings window being too small for its sliders

## 2.0.8 - 2026-08-29

- **[Fixed]** LibCustomGlow (merged a fix from a PR)

## 2.0.7 - 2026-08-23

- **[Fixed]** Color swatch not working for the glow

## 2.0.6 - 2026-07-29

- **[Added]** Tooltip on hover (hidden in combat, but shown if you're already hovering when combat starts)

## 2.0.5 - 2026-07-23

- **[Added]** Ruby Whelp Shell to the default blacklist
- **[Updated]** TOC for patch 12.1.0

## 2.0.4 - 2026-07-08

- **[Changed]** Options panel rebuilt
- **[Changed]** Glow panel and blacklist moved into their own files

## 2.0.3 - 2026-06-13
> Patch 12.0.7 support and a fresh coat of paint.

- **[Changed]** Options panel color
- **[Changed]** Edit Mode container size
- **[Updated]** TOC for patch 12.0.7

## 2.0.2 - 2026-05-05

- **[Fixed]** Glow size not following trinket size

## 2.0.1 - 2026-05-02

- **[Fixed]** Glow hide timer accidentally removed in 2.0.0

## 2.0.0 - 2026-05-02
> Glow options and a standalone options panel.

- **[Added]** Glow options panel
- **[Added]** Tabs in the options panel
- **[Changed]** Options panel reworked to feel more standalone

## 1.9.1 - 2026-04-29

- **[Fixed]** Gap edge cases missed during testing

## 1.9.0 - 2026-04-28

- **[Added]** Slider to control the gap between icons
- **[Added]** Glow when a trinket comes off cooldown, lasting 3 seconds

## 1.8.1 - 2026-04-19
> Patch 12.0.5 support and an updated default blacklist.

- **[Heads up]** Settings are no longer saved per character.
- **[Updated]** Default blacklist for current expansion trinkets
- **[Updated]** TOC for patch 12.0.5
- **[Removed]** SavedVariablesPerCharacter

## 1.8.0 - 2026-04-05
> Restructure under the hood, and fewer blacklist resets.

- **[Added]** Shared function/name table for structure and future-proofing
- **[Added]** So'leah's Secret Technique back to the default blacklist
- **[Changed]** Default blacklist force-updates on every reload
- **[Changed]** DB structure no longer uses an `_initialized` block, to avoid blacklist resets
- **[Removed]** Redundant code and structural debt

## 1.7.0 - 2026-04-04
> Blacklist update and a cooldown display fix.

- **[Added]** Drum of Renewed Bonds to the default blacklist
- **[Fixed]** Cooldown swipe and numbers broken by the 1.6.0 size fix
- **[Removed]** So'leah's Secret Technique from the default blacklist

## 1.6.0 - 2026-04-03

- **[Fixed]** Trinket size not persisting after a reload or relog

## 1.5.0 - 2026-03-15
> Masque support.

- **[Added]** Masque support
- **[Changed]** Size slider range adjusted to work better with Masque
- **[Removed]** Bloated code
