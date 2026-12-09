# Cedar Falls, Wash. - Milwaukee Road Substation No. 26

Coast Division substation on the west slope of Snoqualmie Pass, at the east end of the Cedar Falls yard (King County, near Rattlesnake Lake). It took 100,000 V AC from the transmission line and turned it into 3,000 V DC for the trolley, with motor-generator sets. It opened with the Coast Division electrification in 1920. It was the last substation that Rob Ketcherside's great-grandfather installed for the railroad. It was torn down in summer 1979, and only the concrete foundation is left. Folder made 8 Dec 2026, as item 8 of Tom's list of 15 Washington structures.

## The model
| Part (PART=) | What it is | Status |
|---|---|---|
| mg | Motor-generator room, 98 x 46 ft, 7 bays, parapet 31 ft, spur doors in the north wall, DC feeder frame on the west end | First shape |
| ht | High-tension block at the east end, 40 x 46 ft, parapet 43 ft, tall paired upper windows | First shape |
| annex | One-storey entrance annex on the south (main line) side of the HT block | First shape |
| roof | Roof slabs, roof vents, the 100 kV entrance frame and roof bushings | First shape |
| tower | 66 ft lattice steel transmission tower at the east end, with footings and insulator strings | First shape |
| yard | Foundation pad and the spur rails into the north doors | First shape |
| interior | Inside (added 9 Dec 2026 from the 1920 photos): two MG sets on concrete bases, cable rack, slate switchboard and operator's desk, roof trusses, crane runway and bridge in the MG room; five transformers under a steel bus frame, floor rails and oil switch cells in the HT room. Walls are whitewashed inside over a dark 7 ft dado. Machine sizes and counts are estimates. `INTERIOR=false` leaves it out; `ROOF_SLABS=false` lifts the roofs off for a cutaway. | First shape |

The operator houses at Cedar Falls were three bungalows, the same kind as the South Cle Elum operator's bungalow kit (see the 1922 Hamilton photo). That kit can be used here.

## Files
- OpenSCAD / Cedar_Falls_Substation.scad: one file, built with the shared helpers in `Stations / _common / rsw_depot.scad`. `SCALE` 29 = G (default), 48 = O, 87 = HO. `PART` picks a piece, `CUT = [x0, x1]` (feet from the west end) keeps one length for a print section, and `PAINT` picks one colour.
- Cedar_Falls_Substation_HO.stl: the whole model in HO, for a look.
- Notes / Cedar_Falls_Substation_Instructions.md: build guide for HO, O and G.
- Notes / Cedar_Falls_Substation_review.png: two OpenSCAD views of the first shape.
- Reference photos (1920, 1922, 1973) saved in `RSW / reference / Stations / Cedar Falls`.
- Blender: `RSW / Blender / render_cedar_falls.py` and "Render Cedar Falls Substation.bat" (4 stills to `RSW / Blender / Renders / Cedar Falls`). It has its own script, so it leaves render_cle_elum.py alone.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Building with annex | 1450 x 589 mm | 876 x 356 mm | 483 x 196 mm |
| Building and tower in a line | 1776 mm long | 1073 mm | 592 mm |
| Tower height | 694 mm | 419 mm | 231 mm |

## Known (from photos and written sources)
- Brick, with flat roofs behind parapets. The building has a long, lower MG room and a taller HT block at the east end, where the 100 kV line comes in from a steel tower. There are entrance bushings along the HT roof.
- The walls have recessed panels between brick pilasters. Each panel has a tall steel multi-pane window low down and a shorter one high up, with a concrete belt course between them. The walls also have a concrete water table and a corbelled top band with coping.
- Big wooden spur doors are in the north wall, in the MG bay next to the HT block (1973). A DC feeder frame is high on the west end. A one-storey flat-roofed annex is on the south side at the foot of the HT block (1920).
- It stood between the Everett branch (north, now the Snoqualmie Valley Trail) and the main line (south, now the Palouse to Cascades Trail), just east of Cedar Falls Road SE.

## Estimates (to check)
- All plan sizes and heights were scaled from photos, using people at about 5 ft 8 in. The bay count on the south wall and the HT block windows were also estimated.
- The sizes of the annex and the spur doors, and the low roof behind the MG parapet.
- The tower's height, place and crossarms.
- The brick colour comes from a December 1973 colour slide.

## Sources
- Rob Ketcherside, "Milwaukee RR Substation 26, Cedar Falls, Washington, 1973" (Flickr, north side in colour): https://www.flickr.com/photos/tigerzombie/8065725766
- Washington State Historical Society photo of officials at the substation at the opening of Coast Division electric service, about 1920 (south-west corner, tower, annex), posted at https://www.insulators.info/pictures/?id=179018079
- Milwaukee Road Archives, Hamilton photos of 10 March 1922: 25-V13 "Test cars at Cedar Falls" (corner detail of the bays) and 26-V16 "Bungalows at Cedar Falls Substation": https://milwaukeeroadarchives.com/Electrification/HamiltonPhotos/HamiltonPhotosTripsontheCM&StP.htm
- Craig Magnuson, Cedar Falls history (substation No. 26, place, torn down 1979): http://www.craigmagnuson.com/cdrfalls.htm
- Cascade Rail Foundation, Cedar Falls virtual tour (brick substation, three operator bungalows): https://www.milwelectric.org/?p=1295
- Interior: the two 1920 photos (high-tension room, MG room) from the Electric Railway Journal article below, saved with the whole article in the reference folder. MPL MRB_01584 (Steinheimer, March 1967) is a close-up of the operator, in copyright, kept for reference only.
- "New Power Supply for the St. Paul", Electric Railway Journal, 6 March 1920 (has photos of the Cedar Falls high-tension room and MG room): https://milwaukeeroadarchives.com/Electrification/1920%20March%206%20New%20Power%20Supply%20for%20the%20St%20Paul,%20Elec%20Ry%20J.pdf
- MPL Milwaukee Road Archives: one photo, "Substation Operator at Cedar Falls, WA" (interior): https://content.mpl.org/digital/collection/MilwRoad/id/8276. No drawings of the substation are online at MPL (searched 8 Dec 2026).
- Worthpoint slide listing, "MILW SUBSTATION at Cedar Falls WA 1976" (north-west view).
- Google Earth (8 Dec 2026, imagery 5/5/2025): the site lies along the trail south-west of the Cedar River Watershed Education Center (47.427 N, 121.774 W). The ground is under tree cover, so the foundation cannot be seen from the air.

## Leads for exact sizes
- The 1927 ICC valuation drawings, or Milwaukee Road electrification drawings for the Coast Division substations (ask MPL / Greg through the request queue).
- The concrete foundation is still there. Measuring it on the ground would fix the plan.
- The Cascade Rail Foundation research archive (research.milwelectric.org).

## Depot
The Cedar Falls depot (c. 1910, two eras) is modelled in this folder too: see README_Depot.md.
