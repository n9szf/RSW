# Ellensburg, Wash. - Milwaukee Road passenger depot (1909)

Item 12 on Tom's Washington list. Folder made 8 Dec 2026. Same layout as South Cle Elum (plus print kits, like Othello): one OpenSCAD file built with the shared `Stations / _common / rsw_depot.scad`, coloured through PAINTS, SCALE 29 = G (default), 48 = O, 87 = HO.

## What it was
- Built June to August 1909 for the Milwaukee's Pacific Coast extension, on W 14th Ave near N Water St, then the west edge of town.
- Built from a **reversed** set of the Morton Grove, Ill. plans: drawing A-7517, 1 June 1906, architect J. A. Lindstrand = **1919 Album sheet 59** (MPL MilwRoad id 6232, now saved in RSW / reference / Stations / Ellensburg and in the Album folder).
- 112 ft overall: baggage room 24 x 20 (lower hip roof), main block 66 x 24 (smoking room 20, passage and office with track-side bay 16, general waiting room 30), toilet annex on the town side, open pavilion 22 x 20 on paired columns (lower hip roof). Ridge 21'-4". Red-stained shingles, lap siding over a V-joint board wainscot, pilasters on pedestals.
- The c.1909 photo of Ellensburg (CRF Norton-007) matches the plan: pavilion with paired columns on pedestals, "ELLENSBURG" board on the pavilion beam, stepped hip roofs, two chimneys.
- Today: the depot is gone (streets, houses and Kiwanis Park, about 47.0057, -120.5504). The large freight house east of it still stands as the CWU Surplus Property warehouse (about 47.0049, -120.5466). The small freight depot to the west is said to be a private garage; not found in the aerials.

## Files
| File | What |
|---|---|
| OpenSCAD / Ellensburg_Depot.scad | Model. PART = "all" (assembled) or a kit part (body, baggage, pavilion, roof_main, roof_baggage, roof_pavilion, brackets, platform); SECTION picks one piece; BED 240 mm |
| OpenSCAD / Kit / Ellensburg_Depot_HO/_O/_G.scad | Stand-alone kit files (builder copied in), made 9 Dec 2026 |
| STL / HO, O, G | Kit STLs, one per part per scale (24 files) |
| Ellensburg_Depot_HO.stl | HO export of the assembled model (for viewing, not for printing) |
| Renders / Ellensburg_renders_contact.jpg | Blender review stills (8 Dec 2026) |
| Notes / Ellensburg_Depot_Building_Instructions.md | Draft build guide for G, O and HO |
| Notes / Ellensburg_Depot_review.jpg | OpenSCAD views for review |
| RSW / Blender / render_ellensburg.py + "Render Ellensburg.bat" | 4 review stills to RSW / Blender / Renders / Ellensburg (own script; render_cle_elum.py untouched) |
| RSW / reference / Stations / Ellensburg | Album sheet 59, Ellensburg and Morton Grove photos, Google Earth shots and notes, MPL and Flickr notes |

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Building with eaves (121 x 34 ft) | 1272 x 357 mm | 769 x 216 mm | 424 x 119 mm |
| On its platform (134 x 48 ft) | 1408 x 505 mm | 851 x 305 mm | 470 x 168 mm |
| Height to chimney cap (24.5 ft) | 257 mm | 155 mm | 86 mm |

## Estimates (to check)
- Plan sizes are from sheet 59 and are good. Heights, roof pitch (6.2/12) and eave overhangs (5 ft main, 4.5 ft wings) are scaled off the elevation.
- Window, door and pilaster places are scaled off the front elevation; the town side and ends are only on the plan, so their windows are placed from it.
- Floor height (1.5 ft) and platform: Ellensburg's platform was a plank deck nearly at floor level in the photo.
- Colours: Tom accepted the model colours on 9 Dec 2026 (no test print needed). The Ellensburg photo is black and white (dark body, light trim and columns, dark wainscot and pedestals). Body red-brown and cream trim are guesses; roof follows the drawing's "red stained shingles".
- Which compass end had the pavilion is not known; seen from the track it was on the left (the mirror of Morton Grove).

## Sources
- Album of Depot Plans 1919, sheet 59 "Passenger Depot at Morton Grove, Ill." (MPL): https://content.mpl.org/digital/collection/MilwRoad/id/6232 (private reference)
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour - Ellensburg: https://www.milwelectric.org/?p=1336 (photo Norton-007; all rights reserved; private copy)
- Flickr, Lee Hastman (sooline502a): Morton Grove depot 1973 and 1963 (private copies; links in reference / flickr_notes.txt)
- Google Earth / Maps views, 8 Dec 2026 (reference / google_earth_notes.txt)
- MPL also holds 1909 drawings of the Kittitas depot (id 8513) and agent's dwelling (id 8615), not downloaded.
