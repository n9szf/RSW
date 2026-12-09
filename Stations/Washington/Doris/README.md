# Doris, Wash. - Milwaukee Road Substation (No. 22) (1919)

This was the middle substation of the Coast Division's Columbia River section, between Taunton (No. 21) and Kittitas (No. 23). It stood at the lonely Doris siding on the climb from the Columbia River bridge at Beverly up Boylston Hill, in Kittitas County. The site is about 46.8669 N, 120.0100 W, on the Palouse to Cascades Trail. The building is gone; Google Earth (2024 imagery) shows its slab and two bungalow pads. The folder was made on 9 Dec 2026 as item 13 of Tom's second list of Washington structures.

| Model | Status | Basis |
|---|---|---|
| Substation No. 22 | First shape, kits cut for HO, O and G | ERJ 22 Jun 1918 (equipment same as Kittitas, 3 units ultimate). Journal of Electricity 1 Apr 1919 (50 x 84 ft HT room, 40 x 60 ft MG room, brick, flat roofs). Plan, heights and details from brownlg34's 1976 photos on Flickr |

## Files
- `OpenSCAD/Doris_Substation.scad` is the model (stand-alone, no includes). Set SCALE to 29 (G), 48 (O) or 87 (HO). `PART="list"` echoes the print pieces.
- `OpenSCAD/Kit/Doris_Substation_HO.scad`, `_O.scad` and `_G.scad` are the same file with SCALE already set.
- `STL/HO` holds every HO print piece (20). The O (42) and G (78) pieces are in `STL/Doris_Substation_O_kit_STL.zip` and `STL/Doris_Substation_G_kit_STL.zip`.
- `Notes/Doris_Substation_Building_Instructions.md` covers the prototype, print list, assembly, painting and placing.
- `Notes/Doris_Substation_review.jpg` shows four OpenSCAD views.
- `Reference/` has screen grabs of the 1976 Flickr photos and the Google Earth view. These are for reference only: brownlg34's photos are "All rights reserved", so don't republish them.
- Blender: `RSW/Blender/render_doris.py` and `Render Doris substation.bat` write 5 stills to `RSW/Blender/Renders/Doris`, including a winter shot.

## Model sizes (building, without the yard)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Footprint (110 x 96 ft) | 1156 x 1009 mm | 698 x 610 mm | 385 x 336 mm |
| Height (HT room, 44 ft) | 462 mm | 279 mm | 154 mm |

## What the photos show (brownlg34, Flickr, 1976)
- 11673229345, "looking railroad west": the east end. The tall HT room is on the left, with a big lower window and two small high windows. The lower MG wing is on the right, with big double doors and a window.
- 11480563565 (contact sheet) and 5598695429: the long side, a frontage of about five bays, and the low control room at the east end.
- 5599276352 and 11674007566: the control room with its stone tablet and the steel trolley feeder frame, and the air gap in the trolley overhead.
- 11480931043 and 25411529040: siding and main line on a gentle curve, wood catenary poles, planted trees beside the building.

## Estimates in the model (to check)
These are also flagged in the .scad header:
- The plan arrangement (HT room at the railroad-west end, wing flush with the track side). It fits every photo seen, but no drawing confirms it.
- The number 22, inferred from the series 21 Taunton to 28 Tacoma Junction.
- All heights: HT 44 ft, MG 32 ft, control room 15 ft.
- Bay counts and every window and door.
- The control room size and place, and the feeder frame shape.
- Roof steel, arresters, the transformer yard, and the brick colour.
- Track distances and the curve radius in the site scenery.

## Leads for exact dimensions
- The MPL digital collection has nothing for Doris (search 8 Dec 2026). Ask Greg through the MPL request queue for Coast Division substation drawings or ICC valuation sheets (Taunton, Doris and Kittitas were the Westinghouse stations).
- brownlg34's album "MILWAUKEEScape - THE SUBSTATIONS" has about 25 Doris photos. More angles, especially of the back side and the west end, would firm up the window counts.
- The Cascade Rail Foundation (milwelectric.org) Boylston tour page has a family memory of the Doris operator (Hutchinson) and the bungalow next door.
