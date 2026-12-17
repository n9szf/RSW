# Butte, Mont. passenger station (1916-17), baggage & express annex, concourse and umbrella train sheds

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.

Chicago, Milwaukee & St. Paul passenger station at 1003 South Montana Street, Butte, with a 95 ft clock tower. Western division point of the Pacific Extension, served by the Olympian / Olympian Hiawatha and the Columbian. Built by Company forces: begun 1 Mar 1916, opened 1 Feb 1917. Replaced by a small trackside station on 10 May 1957; **stands** - KXLF-TV since 1957, in the Butte National Historic Landmark District. Folder made 7 Dec 2026 (thread ST-06).

## Sources (company first)
- *Milwaukee Railway System Employes' Magazine*, March 1917, pp 13-15, "New Passenger Station at Butte, Montana": full description and two photos (street view from the north-east; the umbrella train sheds). Research Library / Milwaukee Road Magazine / 1917 / 1917-03 March.pdf.
- *Milwaukee Road Magazine*, Nov 1956 (new station being built; KXLF to take the old one about 30 Apr 1957) and Jun 1957 p 18 ("Dedicate New Depot at Butte").
- 1943 and 1953 public timetables (Research Library / RSW / Timetables).
- Web, to fill gaps (marked): historicmt.org item 2017 (St. Louis pressed brick, head house + baggage/express building joined by a glass vestibule; 1984 SHPO photo views; KXLF since 1957).
- MPL digital collection (content.mpl.org, MilwRoad), saved 8 Dec 2026 to Research Library / RSW / Stations / Montana / Butte / MPL photos (private - in copyright): **8816 architectural rendering, ca 1916** (tower at the front centre, two-storey centre with one-storey ends, annex behind - agrees with rev 2); **6689 general waiting room and ticket office** (catalogued "ca 1910" but it is this 1917 station: beamed ceiling, square piers, ticket windows, TO TRAINS doors - for the interior, TDQ-757); 7101 Olympian Hiawatha at Butte 1948 (tower in the distance); 7154 the downtown city ticket office 1929 (not the station). Model use only; not for the book without Tom's OK.
- **1916 Engineering Department drawings** (B-1701 to B-1750, B-1851 to B-1900, B-2026, B-2027, D-3678; 104 sheets). Reference copies came from Aubrey Jaap, Butte-Silver Bow Public Archives, on 16 Dec 2026; the originals are at MPL. PRIVATE: model use only. Filed in Research Library / RSW / Stations / Montana / Butte / Drawings (MPL ref, private); sheet list in Notes / Butte drawings index.md.

## From the 1917 article
- Tower at the front centre of the main building, 95 ft, sides perceptibly battered; illuminated "Milwaukee" trade-mark signs of tile and illuminated clock dials on all four faces near the top.
- Mottled brick about burnt orange, chocolate brown mortar; roofs of red Spanish tile.
- All trains back in. Six tracks under steel umbrella sheds paved with concrete ("the only umbrella train sheds in the State of Montana").
- Glass-roofed concourse through iron gates; from it to the street through the baggage checking office, or to the general waiting room by two vestibuled entrances.
- General waiting room seats 160; ticket office opposite the entrance vestibule; restaurant and lunch room, smoking room, women's room; ornamental iron stair to second-floor offices.
- Boilers under the baggage checking office; coal dropped from cars into an underground hopper.
- Baggage & express annex parallel to the tracks (baggage, trainmen, news, mail, dining car commissary, express).
- Elliptical concrete driveway with grass plots; ornamental iron marquise over the entrance; six verde antique lamp posts along the sidewalk.

## Model (OpenSCAD / Butte_Depot.scad) - FIRST SHAPE, 1917 as built
Shared depot builder (Stations / _common / rsw_depot.scad), in colour via PAINTS. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
Switches: TOWER, SHEDS, TRACKS, SITE, MARQUEE (all on).

**ESTIMATE (everything that is a size)** - scaled from the 1917 street photo using the 95 ft tower:
- Head house 96 x 60 ft, 2 storeys, eave 34 ft, hip roof, 4.5 ft eaves on brackets; stone base 3.3 ft; sill course at the 2nd floor.
- Tower 18.5 ft square at grade, 17.4 ft at 72 ft; clock stage 72-86 ft; dials 7.3 ft at 79 ft; trade-mark signs 7 x 6.5 ft at 65.5 ft; tile cap from 87 to 95 ft.
- North one-storey wing 68 x 16 ft; front-south wing (baggage checking office) 48 x 20 ft, flat roof; annex 176 x 42 ft, flat roof, 18 ft; glass vestibule 10 ft.
- Concourse: 42 x 120 ft across the track ends plus a 48 x 20 ft arm to the street wing; glass gable roofs on steel posts.
- Six tracks (centres y 40-146), three island platforms, umbrella sheds 480 x 26 ft, posts every 20 ft.
- **Layout (TDQ-753):** tracks put on the SOUTH of the annex, ending behind the head house. The 1917 street view (from the north-east) shows the north wing and annex; the shed photo shows the tower beyond the track ends.
- Colours, sash colour, floor height, window and door layout.

## Rev 2 (8 Dec 2026) - layout from Google satellite and Street View (web, modelling only)
- Satellite (20 ft scale bar = 61 px): head house roof about 147 x 57 ft, its long side on **Montana St** (north-south); two-storey centre about 103 ft with one-storey blocks at the north and south ends; tower cap about 23 ft square at the middle of the front. The flat-roofed annex runs **west along W 2nd St**. The stub tracks came in from the west, south of the annex, and ended at the concourse behind the head house (agrees with the 1917 shed photo and "annex at right angles to the main building, parallel to the tracks").
- Model: head house 48 x 134 ft (centre 94 ft, end blocks 20 ft), eave 30 ft; annex 184 x 40 ft; concourse 42 x 140 ft behind the head house; tracks south of the annex. The 1917 street view is taken from the north-east (Montana St and W 2nd St).
- Street View images: Research Library / RSW / Stations / Montana / Butte / Street View (web).

## Rev 3 (16 Dec 2026) - rebuilt from the 1916 drawings
**Supersedes the rev 1 and rev 2 sizes above.** Rev 2 was also a mirror image (x east, y south). Rev 3 uses x = east, y = north and z = up, with the origin at the front building line, the centre line, and grade EL 5481.75.
- Head house 146 ft 4 in on the building line. The two-storey centre is 98 x 41 ft 3 in, with a hip roof at 1/4 pitch, eave about 29 ft and ridge about 41 ft above the floor. The one-storey wings are 24 ft 2 in wide and 37 ft deep, with hip-and-deck tile roofs. Behind them are 22 ft 4 in flat-roofed rear parts: the kitchen (south) and the men's toilet (north).
- Tower 19 ft 4 in square, vertical to the second-floor belt and then battered to 13 ft 9 3/4 in at the clock stage. The clock stage runs from EL 5553.21 to 5571.67, with 6 ft 6 in dial openings, a tile panel below, a pyramid tile roof and a 30 ft flag pole. The tower stands about 12 ft in front of the building line (scaled, ESTIMATE).
- Concourse 95 ft 10 in wide. A single-slope wire-glass roof on arched steel ribs runs out 36 ft 9 in to the column line and overhangs it by 12 ft. There is an iron fence with gates, and the ticket office bay projects into the concourse.
- Baggage & Express Building 215 x 29 ft 4 in, flat roof, coping EL 5504. A 16 ft baggage-check passage joins it to the head house.
- Tracks at 7 deg 30 min (TDQ-927), in pairs 13 ft apart with 28 ft between pairs. Two 19 ft 6 in island platforms carry butterfly umbrella sheds, about 560 ft long on posts 40 ft apart (full length, TDQ-928). The baggage platform has a lean-to canopy. Tracks are 1000 ft from the bumpers (TRACK_L).
- Interior from B-1711 (TDQ-929): the general waiting room with six 17 ft 10 in settees, the ticket office and counter, vestibules, news stand, lunch room with U counter, kitchen, women's rest room, smoking room and toilets. The second floor is a plain floor for now (TDQ-931).
- Switches: TOWER, SHEDS, TRACKS, SITE, MARQUEE, CONCOURSE, TRACK_L, plus the builder's DEPOT_INTERIOR and DEPOT_ROOF.
- Still ESTIMATE: overhangs, undimensioned window positions, the marquise, the drive layout, the south-island shed length, track beyond the platforms, and the B&E doors.
- The rev 2 file is kept in OpenSCAD / old.

## Files
- OpenSCAD / Butte_Depot.scad - the model.
- Notes / Butte_Depot_review.jpg - 1917 Magazine photos beside the first-shape model (cloud preview renders).
- Notes / Book page - Butte.md - for The Milwaukee Road Book.

## TDQs
753 DONE (layout), 754 DONE (drawings received 12/16), 755 photos, 756 the 1957 replacement station, 757 DONE (interior from B-1711), 758 book render, 927 DONE skewed tracks, 928 DONE full-length sheds, 929 DONE exterior + interior, 930 trolley wire (D-3678), 931 second floor (B-1712).
