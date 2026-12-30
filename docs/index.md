---
title: Animated Doors
date created: 2026-12-24, 20:35:31
---

# Animated Doors: User Guide

[Changelog](CHANGELOG.md) · [Export](#1-export-functionality-and-options) · [Wall segments](#wall-segment-optimization) · [Doors and menus](#2-working-with-animated-doors-and-the-right-click-menu) · [Settings](#3-animated-doors-settings) · [Levels](#4-level-export-and-foundry-v13-import)

Animated Doors lets you mark Dungeondraft objects and freestanding portals as animated doors, configure their movement, preview them, and export their artwork and settings in a Universal VTT (`.dd2vtt`) file.

This guide covers version **1.0.10**. Control names below use the English interface; the mod also supports German. `_Lib` and Unofficial Patch are optional. Without them, Animated Doors provides its own settings and right-click menu.

To install, extract the `AnimatedDoors` folder into your Dungeondraft mods directory, enable the mod, and reopen your map. The resulting path should be `mods/AnimatedDoors/mod.ddmod`. Save your map normally to retain door assignments and map-specific settings.

Saving, including automatic backups, stops any running artwork preview and
restores the original door artwork. Pending door and map settings are written
before the save. No additional setting is required.

With `_Lib`, open **Mod Versions** to see your installed Animated Doors
version and the latest public GitHub release. When a newer release is
available, the download button opens its release page in your browser.

**Using Foundry v13?** The [separate v13 importer](#import-into-foundry-v13) version 1.1.2 can preserve exported wall segments. Updating the Dungeondraft mod alone leaves your installed importer unchanged. Multi-level imports also require **Levels** and **Wall Height**.

## 1. Export functionality and options

### Choose the output

Open Dungeondraft's **Export** window. With the compact export integration enabled, choose one of these formats:

| Format | Use it for |
| --- | --- |
| PNG | A lossless map image. |
| JPEG | A compressed map image, with quality controls. |
| WEBP | A compressed map image in WebP format. |
| Universal VTT | A `.dd2vtt` file containing map data and, when enabled, the map image and separate animated-door data. Requires a compatible importer for use in a VTT. |

Raster exports produce an image, not interactive doors. Universal VTT is the option for transferring door settings and separate artwork to a compatible importer.

### Animated Doors export controls

| Control | What it does |
| --- | --- |
| **Multi file / Mehrere Dateien** | Directly below the output-format dropdown. ON writes each enabled level as a separate UVTT/PNG/JPG/WebP file, using the chosen filename prefix and sanitized level names in the chosen directory. UVTT files share `multi_file`, `map_name`, and `export_timestamp` under `Levels` and contain only their own map. |
| **Include map image** | Universal VTT only. ON includes the background image. OFF exports walls, lights, portals and separate animated-door data directly, without rendering or allocating a map image. Works with or without declared animated doors and respects the current crop. Defaults to ON. |
| **Export mode** | Selects the Universal VTT background format: PNG, JPG or WebP. This is independent of the separate door-image format. Disabled when the map image is omitted. |
| **Include animated doors in map image** | ON bakes declared door artwork into the map image. OFF removes declared door artwork and its separate shadow sprites from that image so it can be supplied separately. Defaults to OFF. In raster exports, this decides whether the declared doors appear in the image. |
| **Embed door assets in UVTT (Base64)** | With baking OFF, ON includes the required door-image files inside the `.dd2vtt` file. OFF writes asset references and hashes instead; the receiving application must obtain the matching images separately. Defaults to OFF. |
| **Door asset format** | Chooses Original format, PNG or WebP for separate door images. Does not change the map background format. Disabled for baked UVTT and hidden for raster exports. |
| **Optimize wall segments** | Universal VTT only. ON by default. Open **Options...** to control circles, ellipses, curved paths and polygons. See [examples and settings](#wall-segment-optimization). |
| **Export levels** | Includes the selected levels in one UVTT file. Defaults to OFF. See section 4 for ordering, selection and Foundry v13 import. |

The chosen save filename is a prefix: `Test_.dd2vtt` with levels `Ground` and
`Dach` writes `Test_Ground.dd2vtt` and `Test_Dach.dd2vtt` to that directory.
No separator is inserted automatically; include an underscore, space or dash
in your chosen prefix when desired. The full name is sanitized and collisions
receive numeric suffixes. This also applies to PNG/JPG/WebP batches.

Set the mod's **Language** to English, Deutsch, or Dungeondraft (automatic) in
global settings. **Export defaults / Exportvorgaben** is a separate settings
section; **Additional export defaults / Weitere Export-Standardeinstellungen**
opens defaults for currently available host/module controls, even with Export
closed. Missing module defaults remain saved and can be used after reloading.

Use the regular **Export** button with the separate-file switch enabled; the
redundant second export button has been removed. If any level files already
exist, a confirmation dialog lists them before rendering begins. Cancel leaves
existing files intact. To always overwrite, enable **Overwrite existing level
files without asking** in global Export defaults (OFF by default). After exporting
multiple files, the completion report lists every saved file and full path.

**Baking changes the result:** when **Include animated doors in map image** is ON, UVTT contains the doors as part of the background and does not contain separate animation records or door assets. Asset embedding is therefore disabled. Baking is also disabled when **Include map image** is OFF.

Typical UVTT choices are:

| Intended result | Include map image | Include animated doors in map image | Embed door assets |
| --- | --- | --- | --- |
| Background plus separately embedded animated doors | ON | OFF | ON |
| Background plus door references for an external asset workflow | ON | OFF | OFF |
| Background with doors permanently painted into it | ON | ON | Disabled |
| Map data and embedded doors, without a background image | OFF | Disabled | ON |

For **Door asset format**, Original format keeps eligible PNG/WebP originals when no image changes are needed. Cropping and other image changes may require re-encoding. Unsupported original formats, including JPEG, use PNG for the separate door image. Choose PNG for lossless output; re-encoded WebP can be lossy.

### Prepare and run an export

1. Save the map and open **Export**.
2. For a single-level export, select the level currently being edited as **Source Level**. Set **Overlay Level** to None and turn off level comparison.
3. Choose the format and Animated Doors options above.
4. Choose a full-map export or a rectangular crop. Use a resolution of **1–300 pixels per grid**; fixed 1080p output is unsupported by this export workflow.
5. Click **Export**, choose the filename and destination in the native OS save dialog, and wait for the saved-file confirmation. The extension follows the selected format. Cancelling the save dialog starts no export.

The native grid, lighting, camera-filter, crop and resolution controls still determine the map image. Additional controls supplied by other mods retain their own functions.

All declared, visible supported doors on the source level are considered, regardless of the Animated Doors list filter. Turning editing or the overview off does not exclude doors from export. Hidden artwork is not exported as a visible animated door. Maps without declared doors can also be exported.

When a map image is included, editing overlays are hidden and the artwork is temporarily prepared for capture. The mod restores the artwork and selection afterwards. To cancel an active capture, choose **Cancel export / Export abbrechen** and allow native rendering to finish. This button label is not an error message. With **Include map image** OFF, the mod exports the data directly and skips capture entirely.

A combined UVTT destination is replaced only after all levels succeed. In separate-file mode, files already saved remain if a later level fails or is cancelled. Existing destinations are preserved when the batch overwrite prompt is cancelled.

Animated Doors checks the selected crop or full map at the chosen grid PPI before you pick a filename. WebP allows up to 16,383 pixels per side, including WebP backgrounds in Universal VTT. For a 65-square side, reduce 256 PPI to 252 PPI or less. You can also crop the map or change the format. The non-Windows renderer limits images to 16,384 pixels per side.

On Windows, PNG/JPG backgrounds above 16,384 pixels per side are checked using their original encoded dimensions instead of loading them into Godot. Native rendering and JSON assembly still require enough memory. If you only need walls, lights and doors, turn **Include map image** OFF to avoid rendering the background.

### Wall segment optimization

A VTT represents a curved wall as a series of straight segments. More segments follow the artwork more closely, but each one becomes another wall to manage. Animated Doors can reduce that number without changing your Dungeondraft map, door assignments or background image.

#### Try it on one level

1. Open **Export** and choose **Universal VTT**. The wall controls appear only for UVTT. In the [fallback dialog](#if-the-compact-export-controls-are-unavailable), choose an Animated Doors UVTT entry.
2. Set **Grid PPI** to the resolution you plan to use. It determines how much detail the automatic circle and curve settings retain, even when **Include map image** is OFF.
3. Leave **Optimize wall segments** (**Wandsegmente optimieren**) ON and click **Options...** (**Optionen...**). Start with the defaults in the tables below. Close the popup by clicking outside it.
4. For a quick geometry check, turn **Include map image** OFF and export to a new file. Import it into a test scene and inspect the wall endpoints around tight bends, doorways and junctions. A missing-background warning is expected for this test.
5. Turn **Include map image** back ON if you want the finished file to include the artwork. Use the same grid PPI and wall settings for the final export.

The settings apply to every included level, whether you export a single file or separate files, with or without baked doors. You can [save your preferred defaults](#wall-segment-optimization-defaults) for future maps.

#### Choose the result you want

| Goal | What to change |
| --- | --- |
| Make a small round tower look smoother | Keep **Automatic** and raise **Minimum segments** from 12 to 24. This affects all recognized circles in the export. |
| Give every circular room exactly 16 walls | Choose **Fixed count** and set **Fixed segments** to 16. The closing edge counts as one of the 16. |
| Keep Dungeondraft's circle points but simplify winding paths | Choose **No circle optimization** and leave **Optimize ellipses and curves** ON. |
| Follow a tight bend more closely | Reduce **Curve accuracy** from 1 to 0.5. Leave **Preferred minimum length** at 0. |
| Reduce the wall count on a long winding path | Try **Curve accuracy** of 2. Inspect sharp bends before increasing it further. |
| Only remove duplicates and redundant straight sections | Choose **No circle optimization** and turn off both **Optimize ellipses and curves** and **Derive polygons from map objects**. |
| Keep every original point | Turn **Optimize wall segments** OFF. This disables **Options...** and keeps repeated points too. See [import settings](#keep-the-exported-walls-in-foundry) to prevent a second simplification. |

#### Circles

**Circle segments** applies to recognized circular paths with full smoothing. The exporter spaces the vertices evenly around the circle and closes the last edge at the starting point. Ellipses have their own [curve controls](#ellipses-and-curved-paths).

| Control | Default | How it works |
| --- | --- | --- |
| **Circle segments** | Automatic | **Automatic** chooses a count based on radius and grid PPI. **Fixed count** uses the same count for every circle. **No circle optimization** keeps the original circle points, even when curve optimization is on. |
| **Minimum segments / Maximum segments** | 12 / 64 | Automatic mode rounds the calculated count up to a multiple of four, then applies these limits. Both accept 12 to 256. The maximum cannot be lower than the minimum. |
| **Circle accuracy (export px)** | 1 | Target gap between the circular arc and a straight wall, in export pixels. Range 0.1 to 32. Lower values give smoother results. If a large circle still looks angular, raise **Maximum segments** first. The cap takes priority over accuracy. |
| **Fixed segments** | 16 | Choose 12 to 256 segments. Only available in **Fixed count** mode. Automatic limits and accuracy do not affect this count. |

#### Ellipses and curved paths

**Optimize ellipses and curves** is ON by default. It keeps more points on tight bends and removes more on gentle bends. It works on the points Dungeondraft supplies for smoothed, light-blocking paths, including open curves and closed ellipses. Turning it OFF leaves straight-line cleanup available. The [circle mode](#circles) always takes precedence for recognized circles.

| Control | Default | How it works |
| --- | --- | --- |
| **Curve accuracy (export px)** | 1 | Maximum distance from an original sampled point to the replacement wall. Range 0.1 to 32. At 200 PPI, 1 pixel is 1/200 of a grid square. The bound applies to the samples Dungeondraft exports. |
| **Preferred minimum length (px)** | 0 | Zero means no preference. A value up to 128 export pixels favors longer segments. Shorter segments can remain to preserve detail, endpoints, junctions and closure. |

For example, one winding path had 129 segments after straight-line cleanup at 256 PPI. With curve optimization enabled, the same path used 59 segments at the default settings. A second export with **Curve accuracy** set to 0.5 and **Preferred minimum length** set to 3 used 89 segments. Your result depends on the shape and resolution.

Closed curves retain at least 12 segments when enough distinct samples are available.

#### Polygons and door openings

**Derive polygons from map objects** is ON by default. For a closed polygon path with zero smoothing, Animated Doors checks the original editing points. It uses the corners of rectangles, pentagons and stars, including the inward corners of a star. Turn this option OFF to keep only straight-line cleanup for polygons.

**Guide tolerance (map px)** controls how far a helper point may lie from its polygon edge. The default is **0.05** and the range is **0.001 to 2**. These are Dungeondraft map pixels, with 256 per square regardless of export PPI. Increase the value cautiously if a straight polygon edge still has extra segments. This setting has no effect on circle or curve accuracy.

The exporter only rebuilds a shape when it can match the sight line to a light-blocking path. Shared points prevent circle and polygon reconstruction. Curve simplification preserves shared points, sharp reversals and open endpoints. Unmatched lines receive only duplicate and straight-line cleanup.

**Leave a gap for doors drawn over paths.** The exporter keeps existing wall openings and never joins separate paths. Placing door artwork over a continuous path leaves a blocking wall beneath it.

#### Keep the exported walls in Foundry

In the separate **Foundry v13 importer 1.1.2**, leave **Respect pre-optimized geometry** (**Optimierte Geometrie übernehmen**) checked. This is the default. It skips Fidelity and wall offset for rebuilt shapes, simplified curves and lines reduced to a single segment. Other lines still use your import settings. Clear the checkbox to apply normal import processing to every line.

If circles look angular or have several points clustered on one side after import, check whether your importer supports this option. For a comparison, set **Fidelity** to **6** and **wall offset** to **0**. These settings preserve even unmarked points and may increase the wall count on caves. To keep the original Dungeondraft geometry throughout, also turn **Optimize wall segments** OFF before export.

### If the compact export controls are unavailable

The fallback adds formats such as **Universal VTT (Animated Doors)**, its JPG/WebP and asset-reference variants, and **PNG / JPG / WebP (without Animated Doors)** to the native format list. Use the shared switches to set the desired image, baking, embedding and level options, then click **Export Animated Doors**.

The raster format names describe their default purpose; the baking switch determines whether declared door artwork is included. Formats added by other mods keep their own export handling.

Save image and level options in [Export defaults](#export-defaults). Save geometry choices separately in [Wall segment optimization](#wall-segment-optimization-defaults).

## 2. Working with animated doors and the right-click menu

### Create your first animated door

1. Place an asset using the **Object tool** or place a **freestanding portal**. Wall-attached portals and nonsprite shapes are not supported.
2. Open **Settings > Animated Doors** and enable **Enable animated door editing**.
3. Select the asset with Dungeondraft's **Select tool**.
4. Right-click near the selection and choose **Declare Animated Door**. Alternatively, use **Declared animated door** in the Animated Doors panel.
5. Choose the hinge, movement direction, axis, animation type and other properties below.
6. Use the guides or the **Play animation** icon button to check the result, then save the map.

Keep fixed frames or surrounding trim as separate assets. Transparent padding in an image affects its image-edge hinge positions; use offsets to crop unwanted padding when needed.

### Selected-door options

These controls edit the selected doors. They do not change the defaults used for future declarations.

| Option | How to use it |
| --- | --- |
| **Declared animated door** | Assign or remove Animated Doors behavior. Removing the assignment returns the asset to ordinary export behavior. Redeclaring it uses the current declaration defaults. |
| **Hinge A / Hinge B** | Choose the effective hinge endpoint. A is shown as a triangle and B as a circle. For the width axis, A starts at the left edge and B at the right; for the height axis, A starts at the top and B at the bottom of the unrotated image. |
| **Swing left / Swing right** | Set the movement direction. Check the guide or artwork preview after changing the hinge, rotation or mirroring. |
| **Door axis: image width / image height** | Choose which image axis defines the door's length and endpoints. The axis follows the placed artwork when moved, rotated, scaled or mirrored. |
| **Door / Secret door / Window** | Set the exported door type. The right-click menu calls the secret-door choice **Hidden door**. |
| **Animation type** | Choose swing, slide, swivel, ascend or descend. See the movement descriptions below. |
| **Closed / Open / Locked** | Set the exported starting state. Locked also means closed. This does not permanently move the original map artwork into an open pose. |
| **Double door** | Mark the asset for two-leaf animation. Use the preview to inspect the split. |
| **Door extension** | Set movement strength from **0 to 180**; **90** is normal strength. Its meaning depends on the animation type, so it is not always a rotation angle. The **90** button resets it. |
| **Hinge A offset / Hinge B offset** | Crop inward from the two ends to adjust the effective door artwork and hinge positions. Values are map pixels at 256 pixels per grid; fractions are allowed. Use small changes and inspect the preview. A crop that removes all image content cannot be exported. |

Movement choices:

| Type | Preview behavior |
| --- | --- |
| **swing** | Rotates the artwork around the selected hinge. |
| **slide** | Retracts toward the selected hinge; double-door leaves move outward. |
| **swivel** | Rotates around the centre. |
| **ascend** | Previews vertical movement by fading the artwork into a dark shadow. |
| **descend** | Previews the reverse vertical movement, fading from shadow into artwork. |

The editor preview helps configure the exported motion. Its vertical effects are symbolic, and final VTT behavior depends on importer and animation support.

Offset changes remember the last valid crop for that asset and axis for future declarations. **Reset crop template** removes that reusable crop default without changing existing doors. Undo restores instance edits, but does not undo the reusable crop-template library.

### Use the right-click menu

With editing enabled, select one or more eligible assets and right-click near them. If a compatible Unofficial Patch menu is available, Animated Doors adds its commands there. Otherwise, it opens its own fallback menu.

| Command | Action |
| --- | --- |
| **Declare Animated Door** | Assign the selected eligible assets as animated doors using the current defaults. |
| **Remove Animated Door assignment** | Remove their assignments. |
| **Toggle Hinge** | Swap A and B on each selected declared door. |
| **Toggle Swing** | Swap left and right on each selected declared door. |
| **Animated Doors** | Access explicit hinge, direction and axis choices, animation type, door type, door state, double-door mode, extension, the movement-guide toggle and **Play animation**. |

The submenu includes **Swing Type**, **Door Type** and **Door State** groups and **Play animation**. The fallback arranges some groups directly in its menu and places **Play animation** under **Animated Doors**. Playback requires declared selected doors and uses that selection, even when a different selection is highlighted in the panel. Hinge, direction and axis commands require the selected eligible assets to be declared first. Crop offsets are edited in the panel.

An **(a)** marker identifies an active menu choice. Mixed selections may show no active marker. Multi-selection lets you edit several doors together; normal undo/redo is supported.

If commands are missing, check that editing and the global right-click-menu setting are enabled, the Select tool has an eligible selection, and the entry's **Menu order** has not been set to 0.

### Door list and selection

The panel can show **Declared doors**, **All objects and portals**, or **Undeclared objects and portals**. Declared list entries are yellow; unassigned entries are blue. Choose a layer to narrow the list.

**The layer selector only filters the list.** It does not declare an entire layer, restrict the overview, or exclude declared doors from export.

| List action | Result |
| --- | --- |
| Single-click, or select several rows | Highlight the corresponding artwork without switching tools. |
| Double-click | Switch to the native Select tool and select that asset. |
| Right-click a row | Toggle its declaration while editing is enabled. |
| Shift + right-click a row | Toggle its hinge A/B; requires a declared door. |
| Ctrl + right-click a row | Toggle its swing direction; requires a declared door. |

Right-click list gestures affect only the clicked row, even when several rows are selected. Use **Apply defaults to selected doors** to deliberately replace selected declared doors' settings with the current defaults in one undo step.

The asset browser reads the current level when you open the panel or switch
the level or list filter. While the panel is open, it updates individual
entries when assets are added, removed or assigned as animated doors.
Updates for **All objects and portals** and **Undeclared objects and portals**
wait for the map view to stop moving.
If another mod changes an unselected asset without recording it in Dungeondraft's
history, reopen the panel to refresh that entry.

### Guides, overview and artwork preview

Horizontal lines separate the preview controls from the door settings and asset browser. The play button sits at the right end of the **Preview swing** row, above **Preview duration (ms)**.

| Control or shortcut | Purpose |
| --- | --- |
| **Preview swing** | Show or hide movement guides for the selection. This does not itself animate the artwork. |
| **Play animation** icon button, **Animated Doors > Play animation**, or **Ctrl+Shift+D** | Play selected visible declared doors once, opening and returning without changing their saved state. Locked doors can also be previewed. |
| **Preview duration (ms)** | Set the artwork preview's base duration, saved with the map. The initial value is 750 ms. Ascend/descend scale their duration with the extension value. This is not an exported VTT animation-duration setting. |
| **Show all animated doors** or **Shift+D** | Show outlines and guides for declared visible doors on the current level, independently of the list filters and editing mode. |

The artwork preview stops and restores the map on Escape, selection or level changes, saving, export, or changes to the artwork. It does not loop. With `_Lib`, the two shortcuts can be changed or unbound in shortcut settings.

## 3. Animated Doors settings

### Where settings apply

| Scope | Where to change it | Effect |
| --- | --- | --- |
| **Global settings** | `_Lib`'s mod settings, or **Global settings** in the Animated Doors panel when `_Lib` is unavailable | Language, startup behavior, export defaults, colors, menu order and declaration defaults. Save/confirm the settings to retain changes. |
| **Defaults when declaring a door** | The defaults foldout in the Animated Doors panel | Values copied to newly declared doors on this map. Existing doors change only if you explicitly apply the defaults. |
| **Selected-door settings** | The selection controls or right-click menu | Change the selected declared doors, with undo/redo. |

Save the map to retain its door assignments, door properties, declaration defaults, preview duration and level settings. Both `_Lib` and standalone operation support this. Changing a declaration default does not silently rewrite existing doors.

### General settings

| Setting | What it is used for |
| --- | --- |
| **Language** | Choose Dungeondraft (automatic), English or Deutsch. Automatic follows supported host languages, with English fallback. |
| **Enable animated door editing on startup** | Set the initial editing-checkbox state when a map opens. Toggling the panel checkbox changes the current session. Disabling editing does not remove assignments or disable export. |
| **Enable Animated Doors right-click menu** | Enable the shared-menu integration or automatic fallback. OFF removes Animated Doors menu commands; the panel and independent shortcuts remain available. |
| **Export dialog compatibility** | Enter the exact Dungeondraft product version to use the compact native export integration. An empty or different value uses the fallback export entries. This is the Dungeondraft version, not the Godot engine version. |
| **Shortcuts**, when available through `_Lib` | Change or unbind Show all animated doors and Play animated door preview. |

### Export defaults

This group stores the initial choices for **Include map image**, **Include animated doors in map image**, **Embed door assets in UVTT (Base64)**, **Export levels**, the UVTT background format, and the separate door-asset format. Their effects are described in section 1. You can adjust the choices in the export dialog for the export you are preparing.

### Wall segment optimization defaults

1. With `_Lib`, open the mod settings and select **Animated Doors**. Without `_Lib`, open the Animated Doors panel and choose **Global settings**.
2. Expand **Wall segment optimization** (**Optimierung der Wandsegmente**). This is a separate group next to **Export defaults**.
3. Choose your [wall settings](#wall-segment-optimization) and save or confirm the settings dialog. For example, set **Minimum segments** to 24 and **Curve accuracy** to 0.5 if you prefer smoother outlines on future maps.

Changing options in the UVTT export popup leaves these saved defaults unchanged. Saving the map also leaves your global preferences unchanged.

### Panel defaults and automatic axes

**Panel defaults** provides the same hinge, swing, type, state, double-door, extension and offset options described in section 2, plus automatic axis choices. Changing these global defaults updates the current map's declaration defaults and supplies starting values for new maps. It does not change existing declared doors.

| Default axis choice | How it is chosen |
| --- | --- |
| **Image width** | Always use the image's local width axis. |
| **Image height** | Always use its local height axis. |
| **The longer side** | Use the longer placed image dimension, taking nonuniform scaling into account. |
| **The shorter side** | Use the shorter placed image dimension. |
| **Visible artwork** | Examine nontransparent artwork to choose the axis, useful for images with transparent padding. |
| **Axis fallback: image width / image height** | Choose the fallback when automatic detection cannot determine an unambiguous axis. |

Automatic choices are resolved for each asset when it is declared or when defaults are applied. The result is saved as width or height; later resizing does not automatically switch an existing door's axis.

The global default-axis preference initializes the panel's Default axis each time a map opens, including an existing map. You can then choose another declaration axis for the current session. Other saved map defaults are retained on reload.

### Overlay colors

These settings change editor guides and highlights, not the exported door artwork:

| Color settings | What they identify |
| --- | --- |
| **Triangle color**, **Circle color**, **Square color** | Endpoint and motion symbols. |
| **Door axis line color** | The door's selected image axis. |
| **Swing graphics color** | Movement guides. |
| **Locked door preview color**, **Open door preview color** | State-specific guides; initially red for Locked and white for Open. |
| **Hinge offset line color**, **Hinge marker color** | Crop/offset guides and effective hinges. |
| **Central pivot color** | The swivel pivot. |
| **Selected door highlight color** | Artwork highlighted from the door list. |
| **Door outline color**, **Secret door outline color**, **Window outline color** | Type-specific outlines in the overview. |

Enter a color as `#RRGGBB` or `#AARRGGBB`, or use **Choose color...** and **Apply**. Save the global settings to retain it. Transparency is supported.

### Menu order

The **Menu order** group controls individual commands and submenu groups. Lower numbers appear earlier within the same menu; **0 hides an entry**. Hiding a submenu also hides its children. Negative values are allowed. Playback defaults to order **2240** under **Animated Doors**. These settings change ordering within the command's existing menu group; they do not move it to a different submenu.

### Diagnostics

Use **Write diagnostic report** in the panel when reporting an issue. It writes a report and displays its location. The report contains settings, selected asset IDs and geometry information, but no embedded images. Review it before sharing it.

## 4. Level export and Foundry v13 import

Import all levels from one combined file or add individual files in floor order. Start with a test scene and check what a token can see on each floor. Automated tests cover the data conversion. Live rendering and token vision still need verification in Foundry.

### Select which levels to export

Open Dungeondraft's **Level Settings** panel. Each level has two lines:

- The **first line** contains the level name and buttons, including an Animated Doors **export checkbox**. Checked means included in a multi-level UVTT export; unchecked means skipped. New and existing levels initially default to included.
- The **second line** contains the lower elevation beside the **down-layer icon** and upper elevation beside the **up-layer icon**.

The export checkbox is separate from **Switch to this level**, which changes the level you are editing. SoftShadows' **Enable/Disable** button controls shadows, not export inclusion.

Then open **Export**, choose **Universal VTT**, and turn **Export levels** ON. The mod exports only checked levels. Turning **Export levels** OFF exports just the current source level, regardless of that level's checkbox.

Export-checkbox changes support undo/redo and save with the map. They remain attached to the level when it is renamed or rearranged. If every level is excluded, the exporter asks you to include at least one and does not write an export.

### Export order and skipped levels

Levels are exported **from the bottom of the displayed list upward**. The lowest included level becomes the main UVTT document, outside the `Levels` section. Higher included levels follow with consecutive numbers starting at 1.

| Dungeondraft display, top to bottom | Export location when all are included |
| --- | --- |
| Level 3 | `Levels/2` |
| Level 2 | `Levels/1` |
| Level 1 | Main document, outside `Levels` |

If Level 2 is excluded, Level 1 remains the main document and Level 3 becomes `Levels/1`. Excluded levels leave no gaps. If Level 1 is also excluded, Level 3 becomes the main document.

Drag a level header to reorder it. Its elevation line moves with it, and insertion markers appear between complete two-line level groups. Changing the display order also changes the next multi-level export order.

### Names and elevation bounds

| Field | Meaning |
| --- | --- |
| **Level name** | The name exported for that level. |
| **Bottom**, down-layer icon | The lower elevation value; defaults to 0. |
| **Top**, up-layer icon | The upper elevation value; defaults to 0. |

Bottom and Top accept signed integers. Bottom must be less than or equal to Top before exporting. Use the elevation units expected by your receiving workflow; the controls do not select a unit or automatically calculate the next level's height.

An existing level name ending in a numeric pair, such as `Upper floor [30,40]`, can initialize Bottom to 30 and Top to 40 when its settings are first created. The exported name is then `Upper floor`; the editor name is not rewritten. Explicitly editing the fields takes precedence over that initial suffix.

Elevation values support undo/redo, follow their level through renaming/reordering, and save with the map. Export temporarily locks the level controls.

Each included level exports its own name, bounds, geometry, lighting and door data, plus its image if requested. The export dialog's image, baking, embedding and door-format choices apply to all included levels. After export, the original editor/source level is restored. The combined destination is written only after every included level succeeds.

### Import into Foundry v13

The **Animated Doors Universal VTT Importer for Foundry v13** is a separate module. If you have the 1.1.2 ZIP, extract it into the `modules` directory of your test Foundry User Data folder. Check that the manifest is at `modules/dd-import-ad-v13/module.json`. Restart Foundry and enable the module in your world. For multiple floors, also enable **Levels** and **Wall Height**.

1. For separate interactive doors, turn baking OFF and **Embed door assets in
   UVTT (Base64)** ON before exporting. The initial door-embedding default is OFF,
   so change it explicitly unless the finished assets already exist in Foundry.
2. In Foundry's Scenes sidebar, open **AD Universal Battlemap Import**. Choose a
   writable upload path and **Levels (bottom to top)** as Import Layout.
3. Select one combined UVTT, or enable **Allow multiple files** and use **Add another
   file** to choose each separate floor in order: bottom first, highest last.
4. Leave [Respect pre-optimized geometry](#keep-the-exported-walls-in-foundry) checked to keep the wall detail chosen at export.
5. Submit the form. Each submission creates one new scene. Select floors using
   the Levels UI and test with a token at the corresponding elevation.

Combined UVTT uses the root map followed by numbered Levels entries. Exported
Bottom/Top values are retained when configured; if all levels still use 0/0,
**Starting elevation** (default 0) and **Level height** (default 10) generate
0–9, 10–19, 20–29, etc. Separate files always use their displayed import order
and these controls, overriding stored elevation values. Starting elevation is a
signed integer; height must be an integer of at least 2. Combined ranges must
ascend without overlap and each stacked floor must have Top greater than Bottom.
Do not mix a combined file with additional files in one import.

Every level gets its own floor image, walls, doors and lights. Different crop
origins align in a shared scene. Empty, omitted or null background images produce a warning and import without floor artwork. Configure
stairs, holes, roofs and elevation-changing actions manually; UVTT does not
provide enough information to infer them. Further imports create new scenes
rather than appending to existing ones.

**Convert to WebP** initially defaults ON; disable it for very large backgrounds
to upload original PNG/JPG/WebP bytes without a large browser canvas. For exports
below 50 pixels per grid, enable **Set Custom Grid PPI** and choose at least 50.
Door asset images retain their prepared thickness and are not processed again.

Reference-only doors require exact finished images already registered in the
world or available under their exported filenames in the configured door asset
folder. Missing door images produce warnings: affected doors import without artwork
or animation while retaining geometry, type and open/locked state. Other doors
keep their available artwork. Mismatched hashes still stop the import. Prefer
embedding for a first import. Sheared doors and older custom Animated Doors schemas are rejected
with an error; re-export old files. Uploads can remain if a later step fails.

The importer README contains full controls, installation and validation details.
