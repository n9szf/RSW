# Savanna, Ill. passenger station, pavilion and baggage & express house

**HAND-BUILT** - not made by the depot generator; add Savanna to CUSTOM in `_common/generator/make_depots.py` before any generator run touches Illinois.
Folder made 7 Dec 2026 (thread ST-02). **Rev 1 built 7 Dec 2026**: `OpenSCAD/Savanna_Depot.scad` (hand-built, not the generator). 3D file: double-click `Processed/Make Savanna GLB.bat` -> `Blender/GLB/stations/Savanna_Depot.glb`. Review pictures: `Notes/Savanna_Depot_review.png`, `Notes/Savanna_Depot_interior.png`. Review and ESTIMATES: TDQ-742, TDQ-743.

C.M.& St.P. division-point station on the Mississippi, where the Chicago-Omaha and Chicago-Kansas City lines meet the river line (Dubuque and La Crosse). The station was moved to a new site at the south end of Sixth Street and built in 1911; it opened July 1, 1912 [secondary: City of Savanna history page]. Still standing in May 1979 (photo, rrpicturearchives); gone today - open lot at Sixth and South Streets (Tom, satellite view, Dec 2026; TDQ-735 closed). Demolition date not known.

## Model (rev 1)
- Main building 96'-0 x 36'-0, floor 1'-6 above the platform, 14'-4 rooms, hip roof (0.59 rise, 5 ft eaves) also covering the 27'-8 open porch on two columns at the waiting-room end; three-sided ticket-office bay; curved steps at the track and porch doors.
- Service wing 119 x 26 ft (kitchen 21'-6, open pavilion 28', baggage 20'-9, express 48'-9) under one gable roof, ridge 22'-10 1/2; timbered gable with three gable windows at the express end.
- 1927 maroon and gold: maroon siding, gold trim and sash, dark maroon doors (TDQ-743a, from Tom's photo of about 1912: dark body, light trim); red stained shingles (sheet note). Rev 1b: front gable over the porch with the SAVANNA board (same photo). Interiors: 5 ft board wainscot and plaster, maple floors, benches, ticket office, rest rooms and toilets, conductors' room, smoking room, lunch room with the U counter and stools, cigar counter, kitchen fittings, baggage trucks.
- Switches: `-D SHOW_ROOF=false` cut-away; `-D INTERIOR=false`; SCALE 29 G / 48 O / 87 HO. All 17 paints export cleanly (OpenSCAD 2021, a few seconds each).
- Rev 2 (7 Dec, TDQ-743): wing placed from the B-929 foundation plan (7'-0 from the town face, 3'-0 back from the track face); sash from B-933; baggage/express doors and windows and the kitchen rooms from the B-930 upper plan; pavilion columns, porch piers and gable windows from B-938.
- Rev 2b (7 Dec): wing roof carried back under the main hip into a valley (Tom: open roof end at the lunch room).
- Rev 2c (7 Dec): porch posts in line with the side walls and the porch gable boarded eave to eave (Tom; matches the 1912 photo - sheet 03 has the posts 6 ft in).
- Rev 2d (7 Dec): end-canopy trusses along the porch sides (B-937); ticket window front with three 42 x 42 Syenite-glass sash, counters on brackets and cornice (B-939, drawn straight - the sheet angles the outer sash at 45 degrees); wainscot cap rail (B-940). Not modelled: panelled inside doors and the telephone booth (B-940, place not shown).
- Viewer for the Mac: claude.ai artifact "Savanna Depot 3D" (roof off, go-inside views).
- ESTIMATE (marked in the .scad header): opening centres scaled from the dimension strings, sliding door widths, chimney tops, platform, colour shades, furniture shapes.

## Source drawings (private - in copyright)
**Full size (used for rev 1):** Research Library / RSW / Stations / Illinois / Savanna / MPL drawings 1912 full size (private - in copyright), 13 sheets, about 5600 x 3800 px, MPL MilwRoad 8081-8093: 01 foundation and sections, 02 main floor plan revisions, 03 main floor plan B-930 (Sept 4 1911, revised to April 1 1912), 04 elevations B-931, 05 cross sections B-932, 06-07 window details, 08 detail sheet, 09 sections, 10 truss details, 11 gable windows and pavilion columns, 12 ticket window B-939, 13 telephone booth and wainscot B-940. Photo: MPL photos / The Arrow at Savanna IL depot (MilwRoad 6898), 1960s, track side.

**Earlier previews:**
Research Library / RSW / Stations / Illinois / Savanna / MPL drawings 1911 (private - in copyright). C.M.& St.P. Engineering Department, Chicago, 1911. Low-res previews only (about 700 x 470 px, MPL watermark) - dimensions cannot be read.

| File | Sheet | What it shows |
|---|---|---|
| 07 | 16-839-2 (blueprint) | Main floor plan, pavilion, baggage & express house, elevation of chimney, lighting symbols |
| 08 | 16-839-2 (tracing) | Same sheet, cleaner - best for room layout |
| 09 | 16-839-4 | Track side elevation, main building; track side elevation, express & baggage house; end elevation |
| 10 | 16-839-5 | Sections through main building, pavilion and baggage-express building; end elevation of pavilion; vent duct sections |
| 11, 13 | - | Window details (12 and 14 are duplicate files of 11 and 13) |
| 15 | B-935 | Detail sheet |
| 16 | B-936 | Details |
| 17 | B-937 | Truss details |
| 18 | - | Gable window and pavilion column details |
| 19 | B-939 | Ticket window details |
| 20 | B-940 | Telephone booth and wainscot details |

## What the previews show
- Long one-storey main building, low hipped roof with wide bracketed eaves and gabled ends (Arts & Crafts / bungalow style), on a raised base. Clapboard or siding below a belt course; groups of double-hung windows.
- Main floor, left to right on the plan: open **pavilion** (gabled roof on square columns) - **general waiting room** (benches) - central **passage** with women's rest room and toilets behind - **ticket office** in a three-sided bay on the track side - **smoking room** (benches) - **lunch room** with a U counter at the far end. Kitchen and service rooms on the upper part of the sheet.
- Separate **baggage & express house** (baggage room, express room) on the track side elevation, same roof style, with double doors.
- Pavilion end elevation has a large gable with exposed truss work and a gable window.
- Interior details on file for ticket window, telephone booth and wainscot - enough for an interior once the full-size sheets are in.

## Era
**1912 as built** (Tom, TDQ-732, 7 Dec 2026). Colours: **1927 maroon and gold** (Magazine Jun 1927; Tom, TDQ-740) - no 1912 colour record found. **Interiors modelled** (Tom, TDQ-740): waiting rooms, ticket office, lunch room, from the plan and detail sheets B-935 to B-940. 1933: part made into division offices. The 1965 flood aerial shows the depot painted white.

## Full-size drawings
MPL compound MilwRoad 8094: 13 sheets, about 5700 x 3800 px. Download with `RSW\Processed\Get Savanna MPL drawings.bat` into `Research Library\RSW\Stations\Illinois\Savanna\MPL drawings 1912 full size (private - in copyright)`.

## Gaps
- Town-side elevation not in the set we hold (TDQ-736).
- Colours by era; later changes; demolition date (after 1979).

## Trains (1943 / 1953 public timetables)
27 Lv/Ar entries - fifth on the system after Chicago, Milwaukee, Madison and Minneapolis: the Arrow, the Southwest Limited, the Midwest Hiawatha and the Chicago-Savanna locals.
