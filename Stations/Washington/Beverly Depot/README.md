# Beverly, Wash. - Milwaukee Road depot (Coast Division)

The depot at Beverly stood on the east bank of the Columbia River, at the east end of the Beverly bridge, at the foot of the Saddle Mountain grade. Westbound trains picked up helpers here for the climb to Kittitas. It was a Chicago, Milwaukee & Puget Sound standard **20 x 60 ft "Lombard Type" passenger and freight depot**, drawing WA 228 of 2 Aug 1909, the same plan as Kittitas (which survives) and Doty. A long, low gable wing was later added on the east end; it is already in a 1964 photo. The line closed in March 1980 and the depot was torn down in the late 1990s or early 2000s. Folder made 9 Dec 2026 (item 5 of Candidate_Structures_4.md).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Beverly depot, ERA 1 (1909 as built) | Kit parts for G, O and HO (one extra part) | MPL drawing WA 228, fully dimensioned, with an "Arrangement at Beverly" inset |
| Beverly depot, ERA 2 (1964-1980, with the east wing) | Kit parts for G, O and HO | WA 228 for the depot; the wing is scaled from photos, 1964-1989 |

ERA 2 is the default: white body, dark blue-gray wainscot, bay skirt and doors, green asphalt roof, tall stovepipe on the chimney and a train-order semaphore in front of the bay. These come from the 1971 colour photo. ERA 1 uses the RSW standard light gray body with dark gray trim (an estimate) and has no wing, so the waiting-room end shows its two windows, its brackets and its BEVERLY board.

**Beverly was built reversed.** The inset on WA 228 shows waiting room, ticket office, freight room from left to right, the mirror of the standard sheet. The photos confirm it: the depot stood south of the main line, the freight room was at the WEST end (the "high window 4 lts 15 x 24 for Beverly" shows in the 1979 west-end view), and the wing joined the EAST, waiting-room end.

## Interior
INTERIOR = 1 draws the interior from the WA 228 plan:
- Freight room, 26 ft (west end): plank floor, platform scale, crates and barrels.
- Vestibule, 6 x 15 ft, entered by the track-side door at 29 ft, closed off from the ticket office by a lattice partition of 2x4 studs and square pickets.
- Ticket office, 12 ft: telegraph table across the bay, 6 ft desk on the lattice, counter under the ticket window, safe, shelves.
- Waiting room, 16 ft (east end): benches round the walls, a stove piped to the 12 x 12 flue on the partition, the ticket window with grille.
- Wing (ERA 2): a storage / freight annex with one cross partition, a stove and crates. ESTIMATE: no photo of the inside was found.

CUT = 1 takes both roofs and the chimney off; CUT = 2 also cuts every wall at 7.5 ft above the floor for a look inside. Kit parts "interior" and "wing_interior" replace "floor" and "wing_floor".

## Files
- OpenSCAD / Beverly_Depot.scad: master model; uses Stations / _common / rsw_depot.scad. SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Beverly_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in). Remake them with OpenSCAD / make_kit.py after any change to the master.
- STL / G, O, HO: one STL per kit part, ERA 2, plus end_east_1909 (ERA 1 east end). Every piece of a part sits side by side; the pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: the build guide for all three scales. Notes / Beverly_Depot_review.jpg: OpenSCAD views of both eras and the interior.
- Blender / render_beverly_depot.py and "Render Beverly depot.bat": review renders (both eras, interior with the roof off, walls cut). The pictures go to Renders.
- Reference: the downloads from Shops (MPL 8510, 8511, 8512, 8615 drawings, the Bill Edgar 1979 and PNRA photos, the Flickr photos, Esri and Google Earth site views, Sources.txt, Flickr_hits.txt, MPL_hits.txt), plus readable crops of WA 228 (WA228_crop_*.jpg). The photos belong to their owners: for reference only, do not republish.

## Model sizes (depot body 60 x 20 ft; roof 71 x 31 ft over the rakes and eaves; wing 50 x 20 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 631 x 210 mm | 381 x 127 mm | 210 x 70 mm |
| Depot ridge height (above grade) | 198 mm | 119 mm | 66 mm |
| Depot roof (one slope, print 2) | 746 x 183 mm | 451 x 110 mm | 249 x 61 mm |
| Wing body (ERA 2) | 526 x 210 mm | 318 x 127 mm | 175 x 70 mm |
| Wing ridge height | 178 mm | 107 mm | 59 mm |
| Track platform (ERA 2) | 1303 x 201 mm | 787 x 122 mm | 434 x 67 mm |
| Depot + wing, end to end | 1157 mm | 699 mm | 385 mm |

## Known (from WA 228)
- 60'-0" x 20'-0". 6 in bevel siding over V-board wainscot up to the sills, 3'-0" above the floor. 11'-0" clear ceiling. 1/4 pitch (6 in 12) shingle roof, "every 6th course laid double", 5'-6" eaves and gable overhang on 3'-6" x 4'-0" knee brackets.
- Gables: 1x10 boards with 1x4 battens and pointed feet, and an open truss at the barge (4x6 king post, struts and collar tie).
- Windows: 4 lights, 14 x 36 in glass (2 over 2). Passenger doors 2'-10" x 7'-6" with 3-light transoms; the vestibule door has 24 x 40 in glass. Freight doors 6'-0" x 8'-0", panelled, with 4-light 16 x 18 in transoms, one on each side.
- Measured from the freight end. Track side: freight door at 13'-0", vestibule door at 29'-0", bay 9'-0" x 3'-0" from 33'-6" to 42'-6", window at 47'-4", waiting-room door at 52'-0", window at 56'-8". Town side: freight door at 13'-0", windows at 38'-0", 48'-6" and 55'-6". Waiting-room end: two windows. Freight end, Beverly only: a high window of 4 lights, 15 x 24 in, 7'-6" above the floor.
- Rooms: freight room 26'-0", vestibule 6'-0" x 15'-0", ticket office 12'-0", waiting room 16'-0". Flue 12 x 12 in on the office / waiting room partition. Ticket window with 24 x 30 in glass.
- Track centre 22'-0" from the track wall; plank platform 17'-9" wide, its top about 12 in below the floor, sloping 1/4 in per foot toward the track.
- A pencil note on the sheet: "Shelter shed on freight platform WB-1178, 10-19-22" (not modelled; drawing not found).

## Known (from photos, 1964-1989)
- The depot stood south of the main line and the passing siding, with catenary on both tracks. A train-order semaphore on a tall pole with a side ladder stood in front of the bay.
- 1971 colours (Bruce Black): white body and trim, dark blue-gray wainscot and bay skirt, green roof, BEVERLY boards. By 1979 the paint was worn, and the west-end wainscot showed red-brown.
- A tall stovepipe stood on the brick chimney. Both open gable trusses were still in place; the east one shows above the wing roof.
- The east wing had a lower gable roof with short eaves and siding to the ground, with no wainscot. Track side, from the east: window, window, door, window, window. East gable: a door toward the town side and a long, boarded high opening; BEVERLY board.
- 1984: abandoned among trees, rails gone. 1989: still standing (brownlg34).

## Estimates in the model (to check)
- Floor 1'-9" and wall plate 13'-3" above grade (scaled from the end elevation and section; the sheet gives 13'-4" studs and 11'-0" clear).
- Bracket spacing along the eaves, bay roof detail, chimney height.
- **The whole east wing**: 50 x 20 ft, in line with the depot walls, floor 1'-3", plate 10'-6" above grade, 7 in 12 pitch, 1'-3" eaves. Opening places are scaled from the 1971 and 1979 photos; the town-side windows and the door from the waiting room into the wing are guesses, and so is the interior. When it was added is not known (it is there in 1964).
- Semaphore pole height (30 ft) and blades.
- All colours for ERA 1; the 1970s colours come from one colour photo.

## Sources
- Milwaukee Public Library, Milwaukee Road collection: MilwRoad 8510 (WA 228, "20' x 60' Passenger & Freight Depot, Lombard Type", 2 Aug 1909, J.J. Harding; compound item 8513), 8511 (office enlargement), 8512 (partitions), 8615 (WA 272, 24 x 26 Agent's Dwelling "to be used at Kittitas, Beverly"). https://content.mpl.org/digital/collection/MilwRoad/id/8510
- RailPictures.Net, Bill Edgar, Nov 1979: 725807 (track side), 752437 (west end), 752436 (east end).
- Flickr: Bruce Black 1971 via Flight Idle (26808512138); Tom Gildersleeve Nov 1964 (53909455080); brownlg34 / milwest_vistas 1976 (5283018089), 1984 (5283628602), sketch (22622744841), 1989 collage (31750330640); The Weed Route Aug 1980 (14105371017); Blair Kooistra Oct 1979 (34439486076).
- Pacific Northwest Railroad Archive, Cascade Rail Foundation Ainsworth Collection: WWA-0385 (depot platform, c.1975), WWA-0393, WWA-0376.
- Wikipedia, "Beverly, Washington" (depot remodelled in WWII; demolished late 1990s / early 2000s, uncited).
- Esri World Imagery and Google Earth (imagery 17 Apr 2026): the site, south of the Palouse to Cascades Trail at about 46.8369 N, 119.9302 W, now an empty lot with trees.
- Twin: Kittitas depot, WA State Parks preservation drawings EW-C6619 (2024); see Stations / Washington / Kittitas.
