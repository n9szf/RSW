# Spokane, Wash. - Milwaukee Road east freight house and office building (1913-14)

Item 5 of Tom's second Washington list (Candidate_Structures_2.md). Folder made 9 Dec 2026.
The Chicago, Milwaukee & Puget Sound built a two-storey brick freight office and a long brick freight house on Front Ave. (later Trent Ave., now Spokane Falls Blvd.), from Bernard St. east to Center St., just east of Union Station, which the Milwaukee shared with the OWR&N / Union Pacific. A West Freight House ran on west of Bernard St. toward Washington St. (not modelled). The office and east freight house stood 1914-1973 and were torn down early in 1973 for Expo '74. Part of the freight house's concrete foundation was left in the ground and built into the Convention Center; the site is now under the First Interstate Center for the Arts and the Spokane Convention Center (Google Earth, July 2023 imagery).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Office building (2 storeys, 136 x 46 ft) with a trucking passage under the second floor on the track side | First shape, kit parts for G, O and HO | MPL 1913 drawings D2610 (first floor), D2612 (Front Ave.), D2613 (north), D2614 (ends), D2617 (details) |
| East freight house (208'-8" x 46'-4", one storey) with the Front Ave. canopy | First shape, kit parts for G, O and HO | MPL D2605 (plan and elevations), General Layout D2599, 1929 Libby photo |

## Interior (added 9 Dec 2026)
The model now has an interior, on by default (INTERIOR = 1). CUT = 1 takes the roofs off; CUT = 2 cuts the building off below the second floor to show the office ground floor.
- Office ground floor (from First Floor Plan D2610): main hall with the stair up at the west end, clerks' coat closet, public space with the cashier's cage, freight clerks' room with a wood floor and one row of 10 x 10 in. chamfered posts at 15'-4", vault at the east end against the trucking-passage wall, clerks' desks.
- Office second floor: ESTIMATE. The second-floor plan (D2611) is not online, so it is drawn as a central corridor with an office on each side of every bay, desks and a stair rail.
- Freight house (from D2605): cement floor, steel columns on the centre line at each bay line, two scale offices with platform scales, the elevator, the temporary baggage room and the temporary passenger station (benches, ticket counter, vestibule at the Center St. door, stair well). Crates and barrels are placed as an ESTIMATE.

## Files
- OpenSCAD / Spokane_Freight_House.scad: the master model. SCALE 29 G, 48 O, 87 HO (default). PART "all" draws it assembled in colour; the kit parts are listed in the file header. Estimates are listed in the header.
- OpenSCAD / Kit / Spokane_Freight_House_G.scad, _O.scad, _HO.scad: stand-alone kit files (same file, SCALE set). No BOSL2.
- STL / G, O, HO: one STL per kit part, every piece of the part side by side (use "split to objects" in the slicer, or set SECTION = n in the kit file for one piece). Pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: kit build guide for G, O and HO.
- Notes / Spokane_Freight_House_review.jpg: four OpenSCAD views (HO).
- Reference / 1929 photo (Libby collection, Eastern Washington Historical Society, as printed in the Spokesman-Review; for reference only) and the Google Earth view of the site today.
- Blender renders: RSW / Blender / render_spokane_freight_house.py and "Render Spokane Freight House.bat" (own script). Pictures go to RSW / Blender / Renders / Spokane Freight House.

## Model sizes (whole building 344.7 x 46.3 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Whole length | 3623 mm | 2189 mm | 1208 mm |
| Depth | 487 mm | 294 mm | 162 mm |
| Office parapet / arch caps | 352 / 400 mm | 213 / 241 mm | 117 / 133 mm |
| Freight house parapet | 197 mm | 119 mm | 66 mm |
| Pieces to print (without floor) | about 110 | about 62 | about 28 |
| Interior pieces (three floor plates) | 44 | 24 | 8 |

HO is 1.2 m long. For a smaller HO scene the office alone (480 mm) with two or three freight house bays makes a good flat or shortened model; cut the fh_front, fh_rear and fh_roof parts at a pilaster.

## Known (from the 1913 drawings and the 1929 photo)
- Drawings: C.M.& P.S. Ry. Engineering Dept., "Freight House and Office Building, Spokane, Wash.", J.H. Prior, Engineer of Design, C.F. Loweth, Consulting Engineer, March 1913, drawings D2599-D2617 (copies dated 6-14-16). MPL Milwaukee Road Drawing Collection MRAC 20, item 7718 (sheets 7711-7717). The set title also carries 1939 (changes).
- Office: face brick; stone or cement-block sills, belt, coping; raised corner pavilions with banded brick parapets and segmental-arch caps; six centre bays with brick pilasters (piers 1'10", windows 8'8", 90'6" over the bays); entrance with a stone surround in the west pavilion; "CHICAGO, MILWAUKEE & ST. PAUL RY." in bronze letters on a terra cotta panel in the parapet, the same inscription on the north side. Ground floor = freight room, main hall and stairs, vault, refrigerator room; the second floor (offices) runs over a trucking passage on the north side carried on a steel girder and steel columns.
- East freight house: 208'-7 7/8" from the office to Center St., 46'-4" deep; parapet 17'-9" above the floor; Front Ave. bays 25'-3", five of 26 ft (two openings each), then 13 ft bays (one opening each); each opening 8'-6" wide, door with a transom sash above. Track side: steel columns with cross-horizontal folding doors. Bays 27-30 at the east end fitted as a temporary passenger station and baggage room. Center St. end: a door at the Front Ave. corner and three round-arched barred windows.
- 1929 photo: dark red-brown brick, a flat steel canopy on rods along Front Ave. over most of the freight house, awnings on the transoms, a chimney at the east end.

## Estimates in the model (to check)
- Office length 136 ft (scaled from the General Layout; the front bay dimensions are drawn, the pavilion widths are scaled), pavilions 20 ft each, centre bays 16 ft.
- Heights scaled from the elevations: first storey to 14.5 ft, roof line 28 ft, parapet 33.5 ft, pavilion parapet 35.5 ft, arch caps 38 ft above the sidewalk.
- Trucking passage 11.3 ft deep, column places (from the North Elevation), passage back-wall door places, office window sizes other than the front bays, end-wall windows (4 on each end upstairs).
- Freight house floor taken 1 ft above grade on both sides (in fact the track side was a loading level with a basement under the freight house); rear wall 17.5 ft; canopy 10 ft deep and 164 ft long; the two east bays drawn with a brick panel and a window.
- All colours of sash, doors and canopy.

## Sources
- Milwaukee Public Library, Milwaukee Road Archives, item 7718 "East Freight House and Office Building at Spokane, Washington Drawings" (In Copyright; reference only, not copied into this folder): https://content.mpl.org/digital/collection/MilwRoad/id/7718
- Spokesman-Review, "Then and Now: The Milwaukee Road freight office" (19 Aug 2019, first run 14 Sep 2015), 1929 photo, Libby Collection, Eastern Washington Historical Society: https://spokesman.com/stories/2019/aug/19/then-and-now-the-milwaukee-road-freight-office
- Spokesman-Review, "Then and Now: Milwaukee Road part of area rail boom" (2015): https://www.spokesman.com/stories/2015/sep/14/then-and-now-milwaukee-road-part-of-area-rail-boom/
- Google Earth, site today (imagery 16 July 2023), saved in Reference.
- Flickr search (9 Dec 2026): no photos of this building found.

## Leads
- Northwest Museum of Arts & Culture (EWHS) Libby collection: more 1914-1950s views of the freight house and office (the 1929 photo is Libby L87-1.40647-29 or similar).
- Spokane Public Library Northwest Room (lange.spokanelibrary.org) Expo '74 "views before" photos, 1972-73, may show the north side.
- MPL drawings D2606-D2609, D2611, D2615-D2616 (sections, second floor plan) and D2629-D2630 (temporary passenger station) are not online; Greg queue if wanted.
