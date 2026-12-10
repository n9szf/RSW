# Lind, Wash. - Milwaukee Road depot (Coast Division, Othello - Spokane line)

Two-storey wood depot with the agent's living rooms upstairs, a one-storey freight wing on its east end and a squared operator's bay on the track side. The Chicago, Milwaukee & Puget Sound's passenger trains first served Lind on 15 June 1909 (HistoryLink 22824); the Milwaukee left Lind in 1980. The depot stood on the north side of the Milwaukee line, south of the town and east of the Lind viaduct (bridge EE194a, modelled in "Lind Viaduct"). In a 2 May 1976 photo the depot site is just "among the shade trees", so the building seems to have been gone by then. Folder made 9 Dec 2026 (item 15 of Candidate_Structures_4.md).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Lind depot, 1950s | Kit parts for G, O and HO, with interior and lift-off roofs | three photos (1951 and 1950s), Google Earth for the site. No drawing. |

ERA 2 (default) = 1950s, from the colour photo: pale gray-green lap siding, darker blue-gray board wainscot, dark gray trim, brown shingle roof, blue Western Union sign by the bay. ERA 1 = 1909-1930s Milwaukee standard light gray / dark gray (estimate).

## Files
- OpenSCAD / Lind_Depot.scad: the master model (stand-alone, no library). SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header. INTERIOR 1/0; CUT 0 whole, 1 roofs off, 2 ground floor cut at 7.5 ft, 3 roofs off and upstairs cut at 7 ft.
- OpenSCAD / Kit / Lind_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files. Remake them after any change with OpenSCAD / make_kit.py ("python make_kit.py stl" also exports every STL).
- STL / G, O, HO: one STL per kit part (17 parts), ERA 2. Every piece of a part sits side by side; pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: build guide for all three scales.
- Notes / Lind_Depot_review.jpg: nine OpenSCAD views (outside, roofs off, ground floor cut, upstairs).
- Reference: Google Earth Jul 2026 views of the site; screen copies of the three photos. The photos are other people's (all rights reserved): for reference only, do not republish.
- Blender renders: RSW / Blender / render_lind_depot.py and "Render Lind Depot.bat". Pictures go to RSW / Blender / Renders / Lind Depot.

## Model sizes (two-storey block 36 x 30 ft, freight wing 48 x 24 ft, 84 ft overall)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Footprint | 883 x 315 mm | 533 x 191 mm | 294 x 105 mm |
| Ridge, two-storey | 368 mm | 222 mm | 123 mm |
| Ridge, freight wing | 192 mm | 116 mm | 64 mm |
| Track platform | 1135 x 126 mm | 686 x 76 mm | 378 x 42 mm |
| Pieces to print | about 60 | about 26 | about 20 |

## Known (from the photos)
- Wade Stevenson photo, track side and east end (NPRHA archives, courtesy MRHA 357.1.30-880): two-storey block at the west end with the ridge along the track; one-storey freight wing on the east end with a lower ridge; both gables have a stick truss (collar, king post, struts) and knee brackets; squared one-storey bay with its own low roof; two brick chimneys on the ridge; vertical-board wainscot up to the sills and lap siding above on both storeys; freight wing track side: door, window, sign board, sliding freight door with a transom window; LIND board and a gable window on the freight end; a scalloped shingle band at the base of the freight gable.
- Wade Stevenson colour photo (Allen Miller collection, 4-8-4 No. 263 passing): colours; blue Western Union sign by the bay; train order signal at the bay.
- Ron V. Nixon 1951, train No. 18 (CRF Ainsworth collection): from the north-east; the two-storey gable is clearly wider than the freight gable, so the two-storey block is deeper and stands out on the town side; posts of a small porch in that corner.
- milwelectric.org virtual tour day 10 (Lind): "The two-story depot at Lind had living quarters for the agent upstairs."
- MPL Milwaukee Road drawings: nothing for the depot (only viaduct items 6675, 6877, 6887, 6889). Flickr: nothing of the depot found (viaduct and trail photos only).
- Google Earth (Jul 2026): the Milwaukee grade is now the Palouse to Cascades trail along the south edge of Lind; no trace of the depot. The exact site along the trail is not fixed.

## Estimates in the model (to check)
- Every size: two-storey 36 x 30 ft, freight wing 48 x 24 ft (track sides flush), floor 1'-9" above grade, 12 ft 1st storey, wall plate 21'-6" over the floor, 9/12 pitch; freight wing plate 10 ft, 6/12 pitch; bay 10 x 3 ft; chimney places.
- Every window and door place (about 2 ft). The town side and west end were not seen in any photo and are made up in the same style; the waiting-room door is on the west end.
- The town-side porch (9 x 6 ft, shed roof).
- The whole interior: freight room 36 ft and express room 12 ft in the wing; stair hall 8 ft, agent's office 15 ft with the bay and ticket window, waiting room 13 ft; upstairs hall, kitchen, dining room, bedroom and sitting room.
- ERA 1 colours; the track platform.

## Sources
- Cascade Rail Foundation, "Palouse to Cascades Trail Virtual Tour - Lind" (Mark Borleske, 29 May 2020), milwelectric.org: the three depot photos and the 1976 Klawunder site photo.
- HistoryLink.org essay 22824, "Lind - Thumbnail History".
- Milwaukee Public Library, Milwaukee Road Drawings Collection (searched 9 Dec 2026 through the Shops browser).
- Google Earth, July 2026 imagery.
