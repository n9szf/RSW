# Stoughton, Wis. passenger station (Milwaukee Road, 1913)

**HAND-BUILT 26 Nov 2026 - do not let the album generator overwrite Stoughton_Depot.scad.** Rev 2 (10 Dec 2026): print parts for G, O and HO. Rev 3 (10 Dec 2026): interior from the floor plan. Best guess where the sheet is silent; not test-printed yet.

Milwaukee Road (C.M.&St.P.) depot at 532 E. Main St., Stoughton. Built 1913, remodelled 1923 and 1945, closed in the 1970s, restored 1990, sold by the city to the Smet Foundation in 2025. Tracks on the east side, pavilion at the south (Main St.) end.
Model era: **1913 as built**.

Source drawing: Album of Depot Plans 1919, sheet 106 (built 1913, drawn Apr 11 1919). Private reference (in copyright): Research Library / RSW / Stations / Standard depots.

## From the drawing
129 ft 5 in incl. 27 ft 5 in pavilion; 27 ft 6 in wide; general waiting 26 x 36 ft 6, ticket office 18 ft 6 x 17, smoking 20 x 26, baggage 23 ft 6 x 26; cement plaster, brick base and corners, shingle-tile roof, composition-roof pavilion. Heights scaled off the sheet: plate 13.5 ft, ridge 24.5 ft, cross gable 22 ft.

## Files
- OpenSCAD / Stoughton_Depot.scad: hand-built, 1913. Shared depot builder plus Stoughton details, in colour via PAINTS so make_glb.py makes a coloured .glb. Open Stoughton_Depot_G.scad (1:29), _O.scad (1:48) or _HO.scad (1:87).
- print_parts.json: the print list for MR Print Files. In the .scad: SHOW = "all" or a part name, LIST = true lists parts and section counts, PRINTER = "P1S" or "GIGA", TILE = section number.

## Print parts (Rev 2)
| Part | What it is | HO P1S / Giga | O P1S / Giga | G P1S / Giga |
|---|---|---|---|---|
| building_walls | open ring of 2.4 mm walls up to the plate, with the ticket bay, bands and trim | 2 / 1 | 3 / 1 | 10 / 2 |
| building_roof | lifts off: both slopes, gable ends, track-side cross gable, chimneys, ridge vents | 2 / 1 | 3 / 1 | 10 / 2 |
| pavilion_piers | four brick-and-cream piers with caps | 1 / 1 | 1 / 1 | 4 / 1 |
| pavilion_roof | low hip roof with beams and brackets, sits on the pier caps | 1 / 1 | 1 / 1 | 4 / 1 |
| platform | track-side platform | 3 / 1 | 4 / 2 | 7 / 2 |

Sections are straight cuts to fit the bed; glue them end to end. Each section comes out in the real hand (track side as on the sheet).
- Notes / Stoughton_research_2026-11-26.md: history, measurements, photo findings, sources.
- Notes / Stoughton_Depot_review.png: track side, town side, both ends.
- Blender / GLB / stations / Stoughton_Depot.glb: 3D file, made by Processed / 'Stoughton photos and GLB.bat' (or 'Make station GLBs.bat').
- Web photos: RSW / reference / Station photos web / Stoughton / (index.csv lists the source and view of each). Private reference.

## Estimates in the model
Town-side (west) openings (only the plan shows that wall), eave overhangs, pavilion roof pitch, bracket spacing, exact colours.

## Colours (photos 2007-2024; restoration said to match the original)
Cream stucco #D6CBB4, maroon-brown trim / base band / belt #6E4547, brown brick #6E4A3A, reddish-brown roof #5E4038.

## Differences from today (kept as the 1913 sheet)
South end under the pavilion has a door now (sheet: triple window). North end has a large door now (sheet: two small windows).

## Interior (Rev 3, 10 Dec 2026)
`Stoughton_Depot.scad` has `SHOW_INTERIOR` (off by default, so prints are unchanged), `SHOW_CEILING` and `SHOW_ROOF`.
`OpenSCAD/Stoughton_Depot_inside.scad` turns the interior on with the roof and ceiling off (G scale) for the 3D viewer: `Blender/GLB/stations/Stoughton_Depot_inside.glb` (Processed / 'Make Stoughton GLBs.bat').
- From the sheet-106 floor plan: general waiting room (four double benches, wall benches on both long walls); women's and men's toilets and the passage on the town side; ticket office behind the passage with the bay and a ticket window onto the passage; smoking room (two double benches, a wall bench); coal bin; baggage room with the platform scale and stove (pipe to the north chimney); doors between rooms where the plan shows them.
- ESTIMATE: ceiling height 12.5 ft, ticket-office door, operator's desk, ticket case and safe, toilet fittings, lamps, all colours (wood floors, cream plaster, oak). No interior photos found.
- The plan shows no outside door on the town side of the waiting room or toilets, so Rev 3 removed the estimated town-side door at 64 ft (it fell on the toilets) and moved the town-side baggage door to the plan's place (115 ft).
- Review pictures: `Notes/Review interior - roof off.jpg`, `Notes/Review interior - plan.jpg`.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
