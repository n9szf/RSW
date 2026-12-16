# Morton, Wash. - Milwaukee Road depot (Tacoma Eastern branch)

Two-storey wood combination depot built in 1910 on the Tacoma Eastern line (Milwaukee Road from 1918), in Lewis County: freight room, agent's office with an operator's bay and a waiting room downstairs, and the agent's living rooms upstairs. Passenger service ended in 1930; the building then handled freight. The Cowlitz River Valley Historical Society bought it, and in 2005 it was moved from the Tubafor mill site to Fairhart Way and restored. It still stands. Folder made 9 Dec 2026 (item 2 of Candidate_Structures_2.md).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Morton depot, as drawn in 1921 | Kit parts for G, O and HO | MPL drawing WB-1098 (plans, section, track elevation, 1921), 2000 and restored photos, Google Earth |

ERA 2 (default) = restored, 2005 on: red lap siding, dark red shingles, white trim (from photos). ERA 1 = railroad era: Milwaukee Road standard light gray with dark gray trim. The ERA 1 colours are an estimate; the 2000 photo shows faded whitewashed gray.

## Files
- OpenSCAD / Morton_Depot.scad: the master model, uses Stations / _common / rsw_depot.scad. SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Morton_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in, no BOSL2). Remake them from the master after any change.
- STL / G, O, HO: one STL per kit part, ERA 2. Every piece of a part sits side by side; pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: build guide for all three scales.
- Notes / Morton_Depot_review.jpg: four OpenSCAD views (both eras).
- Reference: Google Earth Jul 2026 view of the site; Flickr photos (Dan Haneckow 21 May 2000; Mark Knoke, restored). These are other people's photos: for reference only, do not republish.
- Blender renders: RSW / Blender / render_morton.py and "Render Morton.bat" (own script). Pictures go to RSW / Blender / Renders / Morton.

## Model sizes (body 52'-6" x 24', bay 11 x 3 ft, roof 60'-6" over the rakes)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 552 x 252 mm | 333 x 152 mm | 184 x 84 mm |
| Ridge height | 320 mm | 193 mm | 107 mm |
| Track platform | 782 x 127 mm | 473 x 77 mm | 261 x 42 mm |
| Pieces to print | about 30 | about 16 | about 14 |

## Known (from the 1921 drawing, MPL MilwRoad 6318)
"Morton Depot, Morton Wash. T.E. Branch, Plans, Section & Elevation", C.M.&St.P. Ry. Puget Sound Lines, Seattle, 25 Feb 1921, drawing WB-1098. It was drawn from notes from Anson's office, so it records the building as built. The drawing is in copyright: use it as a reference only and do not republish it.
- Outside size 24'-0" x 52'-6".
- 1st floor: freight room 26'-9" long with a 2" plank floor and 6'-0" x 6'-9" sliding doors; office 11'-0" with a squared bay 11'-0" wide on the track side; waiting room 13'-11"; stair up between the freight room and the office.
- 2nd floor over the whole building: store room, hall, kitchen, dining room, sitting room, bed room.
- Section A-A: 10'-0" 1st storey ceiling, 8'-5" 2nd storey ceiling, ridge 26'-2" above the floor, 2x6 rafters at 2'-0". Eaves 4'-6", rakes 4'-0".
- 1st storey 1/2 x 3-1/2 lap siding; 2nd storey and gables shingles; a 1x8 belt between them.
- 1st floor windows 8 lights 14x16; 2nd floor windows 4 lights 14x28; transoms over the doors; 16 x 18 in. brick chimney at the office / waiting room wall.
- Freight platform 10'-0" x 24'-0" across the freight end.
- The 2000 photo shows the bay running up both storeys under the main eave, with three big windows with transoms below and three shorter windows above.
- Google Earth (Jul 2026) shows a building about 16 x 7.5 m at the depot site, which matches 52'-6" x 24'.

## Estimates in the model (to check)
- Floor 1'-9" above grade; wall plate 21.6 ft; pitch 8.2 in 12. These were scaled from section A-A.
- Every window and door centre was scaled from the plan and elevation, to about 1 ft. Window and door sizes, bay depth (3 ft) and gable windows are also estimates.
- Hoods over the freight doors, the track-side platform (12 ft wide), steps, the MORTON boards on the end walls, and the chimney top.
- All railroad-era colours.
- Not modelled: the balcony and upper door that the restoration added on one end wall.

## Sources
- Milwaukee Public Library, Milwaukee Road Drawings Collection: MilwRoad 6318 (Album of Depot Plans, 1921). Viewed through the Shops browser.
- City of Morton, "Historic Morton Depot" (visitmorton.com); Discover Lewis County, "Morton Depot"; The Daily Chronicle, "Morton Depot reaches new home", 17 Oct 2005.
- Flickr: Dan Haneckow, "Former Milwaukee Road depot, Morton Washington. May 21 2000."; Mark Knoke (sotosoroto), "Morton Depot"; Flight Idle, "Morton Depot 1998" and "Milwaukee depot in Morton, Wa 2012" (not seen: Flickr rate-limited).
- Google Earth, July 2026 imagery.

## Interior (added 2026-12-16, nightly buildings backfill)
INTERIOR = true (default) in OpenSCAD / Morton_Depot.scad, drawn in PART "all" only (kit parts unchanged). Ground floor rooms from WB-1098: freight room 0-26'-9", office 26'-9"-37'-9" at the bay, waiting room to the east end; plaster partitions with doorways, plank floor, stair up in the freight room by the office wall (place ESTIMATE), shared-builder fittings (scale, crates, desk, ticket counter, safe, benches, stove). Upstairs floor and partitions for store room, hall, kitchen, dining, sitting and bed room (places ESTIMATE). DEPOT_ROOF = false leaves off the roof and the upstairs floor so the ground floor shows from above. Windows are glazed on the face, not cut through, so the outside looks the same.
