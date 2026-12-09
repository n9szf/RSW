# Othello, Wash. - Milwaukee Road icehouse and car-icing platform

Rib Side Works, 9 Dec 2026. Item 12 of `Candidate_Structures_3.md`. **First-shape model, grade C sources: almost every size is an ESTIMATE.**

## What it is
A large wood icehouse with a raised elevator head house on the roof, a lower shed on the west end, and a timber car-icing platform along the icing track. Othello was the east end of the Coast Division electrification and a division point; ice for westbound and eastbound reefers (Yakima/Columbia Basin produce) was loaded here. Era about 1912-1950s (it was gone by the 1970s photos). Pairs with the Othello depot (`../`) and the roundhouse being modelled in another thread.

## Sources
| Source | What it gives |
|---|---|
| PNR Archive WWA-0397 "Milwaukee Road depot and icehouse at Othello, Washington, undated" (Cascade Rail Foundation, Ainsworth collection). Copy in `Reference/`. Reference only, all rights reserved. | The only view of the icehouse: down the yard, behind the coal crane, about 1915-1925 (steam and catenary). A tall plain board-sided box, low-pitch gable roof, small raised head house on the roof, lower gabled sheds in front. |
| PNR WWAMP2455 "Milwaukee Road facilities at Othello circa 1920". Copy in `Reference/`. | An elevated timber deck on X-braced bents with a plank railing at about car-roof height. Used here for the platform style. It may be a coal or cinder ramp: **not confirmed**. |
| PNR WWA-0398 (about 1958) | View from the depot platform: no icehouse in frame. |
| HistoryLink essay 22988 | Othello had "ice and coal houses". |
| MPL CONTENTdm search (titles, subjects, descriptions: ice, icehouse, ice house, icing, Othello, refrigerator) | No Othello ice item. Only ice house is 7338 Galewood Yards (Chicago) 1919 (copy in `Reference/`, reference only). |
| Flickr search (5 queries, results in `Reference/Flickr_search.txt`) | Nothing of the Othello icehouse; 1975 Othello photos show no icehouse. |
| Google Earth (Shops, 9 Dec 2026, imagery 25 Feb 2026; screenshot in `Reference/`) | The old yard is the strip between the irrigation canal (west) and town (east), southwest of Main Street. It is empty ground with a few tracks and potato warehouses on its east edge; no trace of the icehouse. |

## Sizes used (feet) - ALL ESTIMATED unless noted
- House 40 x 100, 28 to the eaves, roof 4/12, 1.5 eave and rake overhang. Four ice rooms, each with a 5 x 7 door at deck level on the track side.
- Head house 12 x 16, 9 ft walls, roof 6/12, at the east end of the ridge; three ridge ventilators.
- West shed (ice scoring / tool room) 20 x 24, 12 ft walls.
- Icing platform 10 wide x 200 long, deck top 14.5 above grade (about 13.5 above the rail), bents every 12 ft, X-braced; railing on the house side; folding iron icing aprons on the track side; icing track centre 6 ft from the deck edge.
- Colours: box-car red body, cream trim, dark roof, weathered timber platform (the photo is black and white).

## Files
- `OpenSCAD/Othello_Icehouse.scad` - master (SCALE, PART, SECTION, BED, PAINT).
- `OpenSCAD/Kit/Othello_Icehouse_G.scad`, `_O.scad`, `_HO.scad` - stand-alone kit files.
- `STL/G`, `STL/O`, `STL/HO` - one STL per kit part, pieces side by side (each piece fits a 240 mm bed except G bents - see instructions).
- `Notes/Building_Instructions.md`, `Notes/Othello_Icehouse_review.jpg` (OpenSCAD preview).
- Renders: `RSW/Blender/render_othello_icehouse.py` + `Render Othello icehouse.bat` -> `RSW/Blender/Renders/Othello Icehouse`.

## Model size
| Scale | House | Platform | Height to ridge top of head house |
|---|---|---|---|
| G 1:29 | 1051 x 420 mm | 2102 mm | about 520 mm |
| O 1:48 | 635 x 254 mm | 1270 mm | about 314 mm |
| HO 1:87 | 350 x 140 mm | 701 mm | about 173 mm |

## Interior (added 9 Dec 2026) - ALL ESTIMATED
No inside photo or plan exists. Laid out like a natural-ice house of the period: sawdust-filled double walls (inner lining), three insulated cross walls making four ice rooms (25 ft each), ice cakes 32 x 22 x 12 in stacked in courses (fill 24 / 17 / 10 / 4 ft, west to east; the two fuller rooms under a sawdust blanket), a 4 ft runway at deck level along the track wall to slide cakes out through the ice doors, a boxed vertical elevator at the east end rising into the head house, a filling conveyor along the tie beams, and king-post roof trusses every 12.5 ft. Switches in the .scad: INTERIOR, ROOF (false = roof off) and OPEN (true = track wall off). Kit parts: partitions, ice, runway, trusses, elevator. Cutaway renders: "cutaway from above, ice rooms" and "cutaway, ice rooms from the track side".

## Open questions
1. Where in the yard the icehouse stood (photo puts it on the yard side, west of the depot, near the coal dock); a 1950s aerial would settle it.
2. Real size and number of ice rooms; whether the platform ran along one or both sides.
3. Whether the WWAMP2455 deck is the icing platform.
4. Colour (likely Milwaukee freight-house colours).
