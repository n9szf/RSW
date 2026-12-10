# Ione, Wash. - Milwaukee Road depot (Metaline Falls branch, ex Idaho & Washington Northern)

Storey-and-a-half wood combination depot on the Newport - Metaline Falls branch: freight room, agent's office and waiting room on the ground floor, the agent's rooms in the roof, lit by two windows in each gable. Its mark is the deep "hooded" gable: the rake stands about 3 ft off the gable wall on a collar beam with knee braces. The Idaho & Washington Northern (F. A. Blackwell) reached Ione on 31 Oct 1909 and built the depot about then. The Milwaukee Road ran the line from 1914 and owned it from 1916 until the Port of Pend Oreille's Pend Oreille Valley Railroad took over on 1 Oct 1979. The depot was moved 50-80 ft east across Railroad Avenue and is a private house at Railroad Ave and Main St. It survives. Folder made 9 Dec 2026 (item 11 of Candidate_Structures_4.md).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Ione depot | Kit parts for G, O and HO, interior with lift-out upper floor | 2014 and 2004 photos (photo-scaled), Google satellite roof measure |

No drawing was found: the MPL Milwaukee Road collection has no Ione, Metaline or I&WN structure item (searched through Shops, 9 Dec 2026). Flickr has no photo of the old depot near Ione (geo search, 9 Dec 2026). Every size is scaled from two photos and the satellite roof, so the whole model is an estimate in the details. See "Estimates" below.

ERA 1 (default) = railroad era: cream siding, brown trim, shingle roof (ESTIMATE, from the 2004 paint). ERA 2 = as photographed in 2014: tan siding, dark brown trim, green front door, tan ribbed metal roof, no name boards.

## Interior
INTERIOR = 1 draws a fitted interior; the whole layout is an ESTIMATE (no plan or interior photo). Ground floor: freight room 34 ft (scale, crates, barrels), office 12 ft (telegraph table, desk, safe, ticket case, ticket window with grille, stove, stair to the upper rooms), waiting room 16 ft (benches, stove). The upper floor lifts out: storage loft over the freight room, sitting room and kitchen over the office, bedroom over the waiting room, with partitions shaped to the roof. CUT = 1 takes the roof off (upper rooms show); CUT = 2 also takes the upper floor off and cuts every wall at 7.5 ft. Kit part "interior" replaces "floor"; kit part "upper" is the lift-out upper floor.

## Files
- OpenSCAD / Ione_Depot.scad: the master model, uses Stations / _common / rsw_depot.scad. SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Ione_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in). Remake them with OpenSCAD / make_kit.py after any change to the master.
- STL / G, O, HO: one STL per kit part, ERA 1. Every piece of a part sits side by side; pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: build guide for all three scales.
- Notes / Ione_Depot_review.jpg: four OpenSCAD views (ERA 1 three sides, ERA 2). Notes / Ione_Depot_interior_review.jpg: roof off and walls cut.
- Reference: the 2014 Waymarking photo (full size), the 2004 trainweb photo (screen grab), Google Maps satellite views and a Google Earth tilted view (Aug 2026 imagery). The photos are other people's: for reference only, do not republish.
- Blender renders: RSW / Blender / render_ione.py and "Render Ione.bat". Pictures go to RSW / Blender / Renders / Ione.

## Model sizes (body 62 x 24 ft, roof 68 x 29 ft over the rakes and eaves)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 652 x 252 mm | 394 x 152 mm | 217 x 84 mm |
| Ridge height | 243 mm | 147 mm | 81 mm |
| Roof (one slope, print 2) | 715 x 190 mm | 432 x 115 mm | 238 x 64 mm |
| Upper floor (lift-out) | 641 x 242 mm | 387 x 146 mm | 214 x 81 mm |
| Track platform | 778 x 126 mm | 470 x 76 mm | 259 x 42 mm |

## Known (from the photos and the satellite view)
- Gable roof, ridge north-south along the track. Satellite (Google Maps, 2026): main roof about 8.6 x 20.5 m over the eaves and rakes; a pink flat-roof annex on the north-east corner and a wider wing on the south-east are later house additions (not modelled).
- Storey and a half: two lower and two upper windows in the north gable. The upper sills sit about level with the long-side eave.
- Hooded gables: rake about 3 ft out; a horizontal collar beam across the hood just above the upper windows, on two knee braces from the gable wall; a long strut under each lower rake end.
- Deep eaves on knee braces about every 8 ft along both long sides, exposed rafter ends.
- Drop siding full height, no wainscot belt; corner boards, water table, plain casings. Lower windows 6-over-6, two lights wide; upper windows 1-over-1.
- West (track) side, from the north end: window, passenger door, window, blank wall, window, window, freight door, window, door, window (positions from the 2014 photo by perspective, +-1 ft).
- Colours: 2004 cream siding, brown trim, dark purple-brown roof; 2014 tan siding, dark brown trim, green door, tan ribbed metal roof.

## Estimates in the model (to check)
- Body 62 x 24 ft (roof measure less 2'-6" eaves and 3'-0" rakes; perspective count along the west wall gives 61-65 ft), floor 1'-6" above grade, plate 12 ft over the floor (photo-scaled from the door), roof pitch 9 in 12, upper floor 10 ft over the ground floor.
- Every opening centre and size (+-1 ft). The whole east (town) side and the south gable: hidden by the house additions in every photo found, so drawn as a typical depot (freight doors both sides, a freight door in the south gable).
- No bay window is visible on the west side; none is modelled.
- Which side faced the track: west taken (the depot was moved straight east across Railroad Ave).
- Chimney (none shows in the photos; one placed on the town slope), name boards, track platform 12 ft wide.
- All railroad-era colours.
- Interior layout and upper rooms.

## Sources
- Waymarking WMKYE4, "Idaho & Washington Northern Station - Ione, WA" (T0SHEA, posted 14 Jun 2014; photo 27 Apr 2014): built about 1909, moved 60-80 ft east across Railroad Avenue, now a private residence. https://www.waymarking.com/waymarks/wmKYE4
- Chris Guenzler, "The Pend Oreille Hiawatha on the Pend Oreille Valley Railroad 5/23/2004", trainweb.org/chris/04pendoreille.html, photo 26: "The Milwaukee Road station in Ione built in 1909 and relocated fifty feet east of its original location."
- Waymarking wmNKYZ, "Lions Train Station - Ione, WA": the excursion depot by the track is "a miniaturized recreation of the original" I&WN station (not this building).
- HistoryLink 23551: I&WN track reached Ione 31 Oct 1909, passenger service from 8 Nov 1909.
- Wikipedia, "Idaho and Washington Northern Railroad".
- Google Maps satellite and Google Earth (imagery 27 Aug 2026), viewed from Shops 9 Dec 2026. Depot at about 48.7407 N, 117.4226 W.
- Milwaukee Public Library MilwRoad collection: searched for Ione, Metaline, Idaho & Washington, Cusick, Newport, Usk, Tiger: no structure item.
