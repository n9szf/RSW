# Sumner, Wash. - Milwaukee Road depot and yard

Item 9 of Tom's fourth Washington list (Candidate_Structures_4.md). Made 24 Dec 2026. This replaces the first-shape model the nightly task made here on 19 Dec (its README and scad are kept in _superseded_2026-12-23).

The Chicago, Milwaukee & Puget Sound built its own Tacoma - Seattle line up the Stuck and White River valley in 1909-10, with combination freight and passenger depots at North Puyallup, Sumner, Auburn and Kent. The line was electrified (trolley wire shows in the Ainsworth photo) and later run jointly with the Union Pacific. In the late 1970s the Milwaukee's "Valley Owl" GP9 was based at Sumner. The depot still stood beside the joint track on 25 Nov 1978. It is gone; the site, on the outside of the curve just northeast of the grade crossing (about 47.2043, -122.2481), is paved parking today. This is not the Northern Pacific depot, which stood elsewhere in town and was pulled down in 1976 (now the Sounder station).

## The model
| Building | What it is | File |
|---|---|---|
| Depot | One-storey frame combination depot, 60 x 24 ft, gable roof (5.6 in 12) with 3.5 ft eaves on knee braces, brick chimney near the ridge at the east (waiting-room) end and a thin stovepipe over the office, squared operator's bay on the track side, SUMNER boards on both end walls, two tall windows in the east end, freight doors both sides and in the west end, freight dock at the west end, plank platform along the track | OpenSCAD/Sumner_Depot.scad |
| Depot interior | Freight room 22 ft (scale, crates, barrels), agent's office 12 ft (telegraph table in the bay, desk, safe, ticket case and window, stove), waiting room 26 ft (benches, stove) | same file, INTERIOR = 1 |
| Water tank | Round wood tank, 16 ft across and 16 ft high, nearly flat roof, on a braced 14 ft timber tower, with a spout. Its place west of the depot is an estimate: the Ainsworth photo does not show which way the camera faced | OpenSCAD/Sumner_Yard.scad |
| Section tool house | 14 x 20 ft board-and-batten gable shed, motor-car door in the track end; interior with motor car, push car, tool rack, bench and shelves | Sumner_Yard.scad |
| Oil / supply shed | 8 x 10 ft board shed, shed roof, oil barrels | Sumner_Yard.scad |

ERA 1 (default) = 1910s-1950s: Milwaukee standard light gray / dark gray, white gables. ERA 2 = 1978: pale grey-green all over, white trim.

No substation stood at Sumner: none shows in any photo, and the Coast Division substations near here were No. 28 Tacoma Junction and No. 27 Renton (both already modelled in this project).

## Files
- OpenSCAD/Sumner_Depot.scad: master depot (uses Stations/_common/rsw_depot.scad). SCALE 29 G, 48 O, 87 HO; ERA 1 or 2; INTERIOR; CUT 0 whole, 1 roof off, 2 walls cut at 7.5 ft; PART "all" or a kit part.
- OpenSCAD/Sumner_Yard.scad: stand-alone yard file. BLDG tank, toolhouse, shed or yard; PART "all" or a kit part; CUT 1 roofs off.
- OpenSCAD/Kit/: stand-alone kit files for each scale (library inlined). Remake with OpenSCAD/make_kit.py ("Make Sumner kit STLs.bat").
- STL/G, O, HO: 23 STLs per scale (12 depot, 11 yard), binary; pieces fit a 240 mm bed.
- Notes/Building_Instructions.md, Notes/Sumner_review.jpg (OpenSCAD views).
- Blender/render_sumner.py + "Render Sumner.bat": 11 stills (outside both eras, station scene, interior, cutaway, tool house) to Renders/.
- Reference/: photos and notes gathered 23 Dec 2026 (notes.txt lists each). The photos are copyrighted; modelling reference only.

## Model sizes (depot body 60 x 24 ft, ridge about 20 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 631 x 252 mm | 381 x 152 mm | 210 x 84 mm |
| Depot ridge | 209 mm | 126 mm | 70 mm |
| Water tank, overall height | 338 mm | 204 mm | 113 mm |
| Tool house | 210 x 147 mm | 127 x 89 mm | 70 x 49 mm |

## Known (from photos)
- 1978 (Bill Edgar, railpictures.net 612133): plain gable roof along the track, slope about 0.47, wide eaves with braces, tall chimney near the ridge a few feet in from the east end, thin stovepipe farther along, SUMNER board just below the plate on the end wall, two tall double-hung windows in that end, belt lines at the window heads and under the sills, door, bay and windows on the track side.
- Undated, electrified years (Ainsworth collection WWAMP2440, Cascade Rail Foundation): the depot from the west with a white gable end over darker walls; west of it a round wood water tank on a braced timber tower and weathered board sheds, one with a lean-to. Large packing warehouses across the tracks (not railroad buildings, not modelled).
- Company history: Sumner had a combination freight and passenger depot.

## Estimates (to check)
- Every size. Width 24 ft from a person and the windows in the 1978 photo; length 60 ft from the Ainsworth view; plate, floor, eaves, bay, every opening.
- Room layout and furniture (usual Milwaukee combination depot), freight dock.
- Water tank size, tower, spout; tool house and shed sizes and places; all yard colours.
- ERA 1 colours (project standard gray), ERA 2 colour read from one foggy colour photo.

## Sources
- Bill Edgar, railpictures.net 612133, 649010, 512856 (25 Nov 1978).
- Pacific Northwest Railroad Archive, Ainsworth collection: WWAMP2440 "Milwaukee Road facilities at Sumner, Washington, undated"; WWAMP1531 / 1533 (E28 at Sumner, place uncertain).
- Milwaukee Road valuation history, Washington sections 4, 5, 5a (milwaukeeroadarchives.com), for the 1909-10 combination depots.
- City of Sumner historic walking tour (NP depot history, removed 1976).
- MPL Milwaukee Road archives: nothing for Sumner WA (searched Dec 2026). Flickr: no depot photos.
- Google Earth and Esri World Imagery (16 Apr 2025) of the site.

## Leads
- 1918 ICC valuation station maps for the Tacoma - Seattle line (Cascade Rail Foundation) would give the depot's true length and the yard layout.
- PNR Archive 1937 Northern Pacific station maps of Sumner (Plat010694-010697) may show the Milwaukee depot across town; only small previews are online.
