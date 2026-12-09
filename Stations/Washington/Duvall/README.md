# Duvall, Wash. - Milwaukee Road depot (Everett branch)

Small one-storey wood combination depot built in 1911 for the Chicago, Milwaukee & Puget Sound (Milwaukee Road) on its Snoqualmie Valley line to Everett: freight room, agent's office with a squared operator's bay, and a waiting room. The depot closed in 1936 (HistoryLink; one Flickr caption says 1946). Ray Burhen bought it in 1955 and moved it across the railbed; Ray and Tove Burhen gave it to the City of Duvall in 2001, and the city moved it to Depot Park, 26227 NE Stephens St. It survives, restored, and is rented for meetings. Folder made 9 Dec 2026 (item 5 of Candidate_Structures_3.md).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Duvall depot | Kit parts for G, O and HO | Flickr photos 2007-2025 (photo-scaled), Google Earth roof measure (Jul 2024 imagery) |

No drawing was found: the MPL Milwaukee Road collection has no Duvall item (searched 9 Dec 2026). Every size is scaled from photos and the Google Earth roof, so the whole model is an estimate in the details. See "Estimates" below.

ERA 2 (default) = restored, Depot Park: orange lap siding, dark red wainscot, gables, trim, sash and doors, dark gray shingle roof (from the 2015 and Dec 2025 photos). ERA 1 = railroad era: Milwaukee Road standard light gray with dark gray trim and wainscot (estimate; the restoration colours may be the original C.M.&P.S. scheme, as at Kittitas).

## Interior (added 9 Dec 2026)
INTERIOR = 1 draws a fitted interior: wood floor, partitions at 15 and 27 ft from the freight end (freight room / agent's office / waiting room), a ticket window with grille, waiting-room benches and stove, the office desk, telegraph table in the bay, safe and ticket case, and a freight scale with crates and barrels. The interior lining shows the windows and doors from inside. CUT = 1 takes the roof off and CUT = 2 also cuts the walls at 7.5 ft. The whole interior is an ESTIMATE: no plan or interior photo was found, so it follows the usual Milwaukee combination depot. Kit part "interior" replaces "floor".

## Files
- OpenSCAD / Duvall_Depot.scad: the master model, uses Stations / _common / rsw_depot.scad. SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Duvall_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in, no BOSL2). Remake them with OpenSCAD / make_kit.py after any change to the master.
- STL / G, O, HO: one STL per kit part, ERA 2. Every piece of a part sits side by side; pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: build guide for all three scales.
- Notes / Duvall_Depot_review.jpg: four OpenSCAD views (ERA 2). Notes / Duvall_Depot_interior_review.jpg: three views with the roof off.
- Reference: Google Earth roof measure and top view; Flickr photos (Peter Lewis 2007, Peter Svensk 2010, ljcouple 2015 and Dec 2025, Larry Myhre, Jasperdo, Greg Meyer) as contact sheets. These are other people's photos: for reference only, do not republish.
- Blender renders: RSW / Blender / render_duvall.py and "Render Duvall.bat" (own script). Pictures go to RSW / Blender / Renders / Duvall.

## Model sizes (body 50 x 24 ft, roof 54 x 29 ft over the rakes and eaves)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 525 x 252 mm | 318 x 152 mm | 175 x 84 mm |
| Ridge height | 256 mm | 155 mm | 86 mm |
| Roof (one slope, print 2) | 568 x 198 mm | 343 x 120 mm | 189 x 66 mm |
| Track platform | 694 x 126 mm | 419 x 76 mm | 231 x 42 mm |

## Known (from the photos and Google Earth)
- Gable roof with the ridge along the track. Google Earth ruler on the roof (Jul 2024 imagery): about 16.7 x 8.6 m over the eaves and rakes.
- Lap siding over a lap-sided wainscot that runs up to the window sills, with a cap belt. Board-and-batten gables over a skirt board at the plate. Three knee braces under each rake; exposed rafter tails and knee braces along the eaves. A brick chimney on the town-side slope about two-thirds along from the freight end.
- Town side (from the freight end): double board freight door, small high window, a pair of windows, a pair of windows.
- Track side (from the freight end): window, freight door, squared operator's bay with three front windows, small window, passenger door with transom, a pair of windows.
- Waiting-room end: one tall window. Freight end: a door-sized opening under the name board (boarded up in the 2007 photo). "DUVALL" boards on both gable ends.
- Windows are 6-over-6 (two sashes of 3 x 2 lights), with wide casings.
- In 2007-2010 the depot was painted white; by 2015 it was restored in orange and dark red. It now stands on a raised concrete base with a deck and ramp along the track side.

## Estimates in the model (to check)
- Body 50 x 24 ft (the roof measure less 2'-6" eaves and 2'-0" rakes), floor 1'-9" above grade, wall plate 12 ft above the floor, roof pitch 10 in 12.
- Every window and door centre and size (scaled from photos, about +-1 ft), bay 10 x 2 ft, gable vent, chimney place and height.
- Which side faced the track: the bay side is taken as the track side.
- Track platform 12 ft wide, door steps. The model sits at railroad-era height on a plank platform, not on the present concrete base and deck.
- All railroad-era colours.

## Sources
- HistoryLink essay 153, "Duvall - Thumbnail History" (closed 1936, sold to Ray Burhen 1955, given to the city, moved to Depot Park).
- Waymarking, "Duvall Depot Park - Duvall, WA" (built 1911, first site west of the Woodinville-Duvall bridge, donated 2001).
- Duvall Historical Society archive record 2010.12, "The Iron Trail, part 2", Duvall Citizen, 1 Jun 1912 (picture captioned "Chicago, Milwaukee and Puget Sound Station"; not seen).
- Flickr: Peter Lewis, "Duvall Depot" (Everett Branch set, 2007); Peter Svensk, "Historic train depot, Duvall, WA"; ljcouple (LJHankandKaren), "Train Depot (historic), Duvall, WA 5/17/15" and "Historic Train Depot, Duvall, WA 12/21/25"; Larry Myhre, "Duvall, WA Depot"; Jasperdo, "Duvall, Washington"; Greg Meyer, "Duvall Train Depot".
- Google Earth, July 2024 imagery (Depot Park, 47.7399 N, 121.9883 W).
- Milwaukee Public Library MilwRoad collection: searched for Duvall, no structure item.
