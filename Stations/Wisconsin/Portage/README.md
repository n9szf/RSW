# Portage, Wisconsin - Milwaukee Road passenger depot

Project folder made 24 Nov 2026. Status: drawings filed and dated; model 1 (1918-1944) rev 1 made 8 Dec 2026, model 2 (1944 remodel) rev 1 made 8 Dec 2026 (TDQ-339); 1918 rev 2 (baggage house) and 1944 rev 2 (interior) 9 Dec 2026.

HAND-BUILT station: the depot generator must not overwrite this folder.

## Models

### Model 1 - depot and hotel building, 1918 to 1944 (rev 2, 9 Dec 2026)
- `OpenSCAD\Portage_Depot_1918.scad` (hand-built; uses `_common\rsw_depot.scad` for paint() and ft()). Open the `_G`, `_O` or `_HO` file.
- Switches: `SHOW_SHED` (1940 shelter shed and canopies B and C, default off), `SHOW_BAY` (ticket bay, default on), `SHOW_BAGGAGE` (baggage and express house, default on; rev 2, Tom 9 Dec - it is in the 1919 ICC photo #148), `BG_SIGN` (lettering on it, default none: "RAILWAY EXPRESS" dates from 1929), `SHOW_ROOF`. `SHOW = "building"` leaves out the platform.
- Print parts (`print_parts.json`, `LIST = true`): building_walls, building_roof, baggage_house, platform, shelter_shed. Sections: HO 4/4/1/5/4 (baggage house 1 at HO; others below as before), O 8/8/8/8, G on the Giga 2/2/4/4 (P1S 48/24/26/24).
- Shape: two-storey brick block 123'-1" long; hotel wing 29'-11" wide running 67'-9" back from the track face with gables at both ends (oculus in the town pediment); middle 25'-1" with a lower roof; east block 30'-1" with gables both ends; one-storey west part 26'-5" (roof only on the 1918 second-floor plan); 1918 east stair addition with flat roof, stone coping and the PORTAGE board (1919 photo).
- The 1919 ICC photo (#142) was taken from the track with the east end on the LEFT.
- ESTIMATE: roof pitches, window heights, ticket bay date and roof, chimney places, colours, platform, shed post height and distance from the building. Details in the .scad header.
- Review picture: `Notes\Portage_1918_review rev1.jpg`.

- 3D: `Portage_Depot_1918_HO.glb` (HO size, colours).

### Model 2 - as remodelled in 1944 (rev 1, 8 Dec 2026)
- `OpenSCAD\Portage_Depot_1944.scad` (hand-built; same x as model 1). Open the `_G`, `_O` or `_HO` file. Print list: `print_parts_1944.json`.
- The 1944 job (B-5618 to B-5660, AFE 60440): second floor and roofs off, walls cut 1'-3 above the old second floor and capped with concrete coping; hotel wing cut back to 41'-7 from the track; east stair hall removed (a 2 ft projection with a triple window in its place); raised brick block with a 9'-1 glass-brick window over the ticket office; flat-front ticket bay; flat window heads with a corrugated transite strip; 47'-0 x 6'-0 flat canopy; U-shaped concrete steps at three entrances; canopies to the shelter shed taken away.
- Footprint and openings from the 1955 floor plan (139'-6 overall, including the one-storey yardmaster's block at the west end).
- Switches: `SHOW_SHED` (1940 shed, on), `SHOW_BAGGAGE` (baggage and express house, on), `BAGGAGE_FLAT` (the flat roof proposed on B-6039 in 1945; default off = the twin gables of the 1919 photo #148), `SHOW_ROOF`.
- Print parts: depot_walls, depot_roofs (lift off), baggage_house, platform, shelter_shed. Sections: HO 3/3/1/5/4, O 8/8/4/8/8, G on the Giga 2/2/1/4/4.
- ESTIMATE: coping heights, raised block depth, window sizes, yardmaster's and west-part openings, chimney, colours (dark green sash and canopy), baggage house position.
- Review picture: `Notes\Portage_1944_review rev1.jpg`.

## Eras - Tom 7 Dec 2026: model BOTH, 1918 first, then 1944

Dates read on the half-size MPL sheets (MPL record MilwRoad 9328, pages 9307-9327), 8 Dec 2026:

| Set | Sheets | Date | What it shows |
|---|---|---|---|
| A | 01 (A-6390) | Chicago, Sept 15, 1905; J. U. Nettenstrom, architect (C.M.&St.P. Bridge & Building Dept.) | Plan of alteration to the old depot (ladies' waiting room, turret office bay, smoking room) |
| B | 02-03 (B-2336/7) | Chicago, Apr 18, 1918; H. Gothholz, Engineer of Design (C.M.&St.P. Engineering Dept.) | Depot and hotel building: two-storey brick, pedimented gables, round-head windows; dispatcher and train master offices upstairs |
| E1 | 04-05 shelter sheds (B-4832?, AFE 54615) | Chicago, May 6, 1940; A. O. Lagerstrom, architect; R. J. Middleton, Asst. Chief Engineer | New shelter shed for the eastbound main track - goes with the 1918 building (before the remodel) |
| C | 18, 19, 20 (16-947 A/C/B) | Office of Division Engineer, La Crosse, March 24 and 30, 1942 | As-built plans before the remodel; first floor 131'-9" long |
| D | 06-16 (B-5618 to B-5660, AFE 60440) | Chicago, May 15, 1944; A. O. Lagerstrom, architect; R. J. Middleton | Remodel to a one-storey flat-roof depot with clerestory over the waiting room, canopy |
| E2 | 17 baggage room (B-6039) | June 25, 1945 | Baggage room for the remodelled depot |
| F | 21 (J-1189d.4) | La Crosse, Nov 28, 1955, revised Dec 1, 1976 | First-floor plan of the remodelled station as used later |

Other MPL records: 7504 = ICC valuation sheet, Aug 27, 1919, with photo #162 of the depot and hotel (massing check for model 1); 7519 = ICC sheet for the express and baggage room.

Model 1 = 1918-1944 depot and hotel (sets B + C, with the 1940 shelter shed as an option). Model 2 = 1944 remodel (sets D + E2, F as a later check).

There are 21 MPL sheets covering several eras: the depot and hotel building remodeling (B-2336, B-2337), new shelter sheds for the eastbound main track, the big alteration and remodeling of the passenger depot (B-5618 to B-5660, with a canopy), and floor plans (16-947). Tom to pick the era to model.

Drawings (private, in copyright) are in RSW / reference / Stations / Wisconsin / Portage / MPL drawings (private - in copyright). Half-size copies (about 5000 px) go to the "MPL drawings half size" folder next to it, fetched by `Processed\Get Portage MPL drawings.bat` (TDQ-737):
- 01 Plan of Alterations (16-943-4).jpg
- 02 Remodeling depot and hotel building - plans (B-2336).jpg
- 03 Remodeling depot and hotel building - elevations, full size details (B-2337).jpg
- 04 New shelter shed for east bound main track (1).jpg
- 05 New shelter shed for east bound main track (2).jpg
- 06 Alteration and remodeling to passenger depot (B-5618).jpg
- 07 Alteration and remodeling to passenger depot (B-5619).jpg
- 08 Alteration and remodeling to passenger depot (B-5620).jpg
- 09 Alteration and remodeling to passenger depot (B-5621).jpg
- 10 Alteration and remodeling to passenger depot - elevations (B-5622).jpg
- 11 Alteration and remodeling to passenger depot - elevations (B-5623).jpg
- 12 Alteration and remodeling to passenger depot - elevations (B-5624).jpg
- 13 Alteration and remodeling to passenger depot - window and door details (B-5625).jpg
- 14 Alteration and remodeling to passenger depot - window details (B-5658).jpg
- 15 Alteration and remodeling to passenger depot - details (B-5659).jpg
- 16 Alteration and remodeling to passenger depot - canopy and corrugated details (B-5660).jpg
- 17 Basement plan.jpg
- 18 Baggage room - plan and elevations.jpg
- 19 Second floor plan (16-947-C).jpg
- 20 First floor plan (16-947-B).jpg
- 21 First floor plan (Engineering Department).jpg

The copies are about 750 px wide, which is small. Re-save the sheets for the chosen era at full size.

## Interior (1944 remodel, rev 2, 9 Dec 2026)

`Portage_Depot_1944.scad` has `SHOW_INTERIOR` (off by default, so prints are unchanged) and `SHOW_CEILING`.
Turn on SHOW_INTERIOR and turn off SHOW_ROOF and SHOW_CEILING to look into the rooms.

- Rooms from the first-floor plan J-1189d.4 (sheet 21; Nov 28 1955, rev Dec 1 1976): waiting room, curved ticket counter under the glass-brick block, vestibules, offices, janitor, check locker, toilets, west store and locker rooms, yardmaster's rooms.
- Waiting room: four double benches and two 8x8 posts, as drawn on the plan.
- No interior photos have been found. Colours (tan floor, cream plaster, oak), bench and counter shapes, ceiling height and lamps are ESTIMATES.
- 3D file: `Portage_Depot_1944_interior_HO.glb` (roof and ceilings off). For the public viewer, `OpenSCAD/Portage_Depot_1944_inside.scad` makes the same view (G scale). Review pictures: `Notes/Review 1944 interior - *.jpg`.

## Renders
- `RSW\Blender\Render Portage.bat` (render_portage.py, 9 Dec 2026): 11 review stills, 1920x1080, both eras, into `RSW\Blender\Renders\Portage`. Done when `DONE - Portage renders.txt` says Finished.
- 3D viewer for both models: claude.ai artifact "Portage depot in 3D".

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
