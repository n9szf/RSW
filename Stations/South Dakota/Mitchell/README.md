# Mitchell, S. Dak. - Milwaukee Road division point (ST-26)

**HAND-BUILT** - not made by the generator (Mitchell is in CUSTOM in _common / generator / make_depots.py, so the generator never overwrites this folder). Big-station thread ST-26, started 29 Dec 2026 by the Tuesday big-station task.

## What is here
| File | What | Status |
|---|---|---|
| OpenSCAD / Mitchell_Passenger_Station.scad | 1908-09 brick passenger station, from the company plan, WITH INTERIOR | first shape, ST-26 |
| OpenSCAD / Mitchell_Roundhouse.scad | 16-stall brick roundhouse, 75 ft turntable, power house with two stacks, basic interior | first shape, ST-26 |
| OpenSCAD / Mitchell_Freight_House.scad | the first (1880s) combination depot, later the freight house and office, basic interior | first shape, all ESTIMATE |
| OpenSCAD / Mitchell_Depot.scad | the nightly first shape of 11 Dec (every size guessed) | left as it was - superseded if Tom agrees (TDQ) |
| Notes / Story.json, Notes / Book page - Mitchell.md | viewer story and book page | rewritten 29 Dec |

Switches: passenger station INTERIOR, ROOF (false = look in); roundhouse ROOF, INTERIOR; freight house DEPOT_INTERIOR, DEPOT_ROOF. SCALE 29 G, 48 O, 87 HO. Not cut into print sections. Colours by PAINTS (coloured GLB).

## Era: 1909, as built
Reason: the company plan of the passenger station is dated 1908 ("built in 1908"; the station opened in 1909) and is the best document we hold; the roundhouse (1884) and the old depot (by then the freight house) stood beside it then. Later changes (the depot half closed after passenger service, the 1920 yard rebuilding, the roundhouse's two added stalls) are not modelled.

## Sources (company first)
- **MPL MilwRoad 6279** "Passenger Station Mitchell So. Dak." - elevations and floor plan, C.M.&St.P. Ry. Engineering Department, sheet 108, Album of Depot Plans, 1908 (company drawing; private - in copyright, modelling only; looked at in the browser 29 Dec, not saved - Research Library not connected this run). Gives: 214 ft 6 in x 28 ft; rooms from the west - express office 16 x 25, express room 15 ft 6 in x 25, baggage room 23 x 36 with office and scale, raised platform; lunch-room pavilion 27 ft 8 in (pantry, kitchen 15 x 20, tables), lunch room with an oval counter, smoking room 20 x 25; lobby pavilion 27 ft 8 in (vestibule and toilets town side, ticket office 11 ft 6 in x 25 with bay track side); general waiting room 25 x 36.
- *Employes' Magazine* (RSW Processed / Magazine OCR 1913-1920): lunch room manager appointed (Dec 1914); "Mitchell lunch room has the reputation of having the best looking girls on the line" (Jan 1915); two new seventy-foot smokestacks at the roundhouse (Jan 1915); pond south of the roundhouse (Jan 1915); freight office and freight house clerks (Apr, May, Jun, Jul 1915); chief dispatcher's phone (Jun 1915); night roundhouse foreman (Sep 1915); roundhouse foreman G. F. Hennessey (May 1916); no outside lights at the depot for stockmen (Oct 1917); Mitchell Yard (1915-1920); construction work in Aberdeen and Mitchell yards (Jun 1920); the Interstate (news) stand in the corner of the depot (Aug 1920).
- RSW timetable tables (export / Timetables / data): The Sioux (11/22), the Arrow's Sioux City section (117/118), other passenger trains and mixed / freight trains carrying passengers at Mitchell; lines Sioux City - Aberdeen and Madison - Rapid City.
- Government: *South Dakota's Railroads* (SD State Historic Preservation Office) - Mitchell a division point and main junction of the South Dakota lines with a major yard and maintenance facility; the passenger station Classical Revival by company architect J. U. Nettenstrom, with a pent entry gable and modillioned cornice; the earlier combination depot used for many years as the freight depot and office; Appendix 3: Mitchell depot on its site, a restaurant. NRHP Mitchell Historic Commercial District nomination (brick, cut stone trim, pilasters, dentiled pediment, fanlight). NRHS extant-roundhouse survey HRSS-SD-03 (brick, wood frame, 14 + 2 stalls, 75 ft turntable, taken down 1987, turntable still there 2015).
- Web (marked): onlyinyourstate.com (Depot Pub & Grill since 1990, about 40 years of service, empty before 1990).
- Not searched this run (Research Library not connected): 1919 Album sheet, annual reports, Magazine 1921-1977, Sanborn maps.

## ESTIMATE (passenger station)
Heights (eave about 15 ft, lobby pediment about 30 ft, lunch pediment about 23 ft, by eye off the elevations), roof pitch, floor height (2 ft), window and door places and sizes, chimney tops, colours (brick and stone colours not known), platform, ceiling heights, the fittings (counter, stools, range, tables, benches, ticket counter, desk, safe), the raised platform room as a loading deck.

## Interior (passenger station)
From the plan: express office, express room, baggage room (small office, scale), raised platform room, pantry, kitchen (range, work table), dining tables, lunch room with an oval counter, stools and back counter with urns, smoking room (benches, stove), lobby with vestibule and men's / women's toilets, ticket office (three ticket windows, counter, desk at the bay, telegraph table, ticket case, safe), general waiting room (benches, stove). Fittings ESTIMATE.

## Test exports (29 Dec 2026, OpenSCAD 2021 in the cloud)
Passenger station roof on (simple, clean) and ROOF=false (non-manifold warning - fine for renders and GLB); roundhouse roof on and off (non-manifold warning); freight house roof on and off (clean).

## Historical societies
Mitchell Area Historical Society (Carnegie Resource Center) - emailed 21 Dec by the stories task (no reply yet). Dakota Discovery Museum - emailed 29 Dec (history@dakotadiscovery.com). Mitchell Public Library - no published email (605-995-8480), for Tom. Milwaukee Road Historical Association - its one email was used 15 Dec.

---
## Nightly first shape (11 Dec 2026) - kept for the record
### Mitchell, S.D. passenger station (1909)

Milwaukee Road station. Folder made 11 Dec 2026 by the nightly buildings task.
**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1909

## Still standing?
Yes - 210 S. Main St., The Depot Pub & Grill and offices since 1990; contributing to the Mitchell Historic Commercial District (NRHP).

## History
The Milwaukee Road's brick Neoclassical station of 1909 replaced an earlier depot in this division town, where the road also had an 1884 roundhouse. It has brick pilasters with stone bases and caps, a dentiled pediment and a fanlight over the doors. It handled passengers and freight for about forty years, then served as freight offices with only half the building in use, stood empty, and was renovated as a restaurant in 1990. The Omaha Road had a separate 1887 depot at the north end of Main St.

## Sources
Company documents first, then government records, then web (marked).
- MPL search: none for the depot (8102-8119 are the observation car "Mitchell")
- NRHP Mitchell Historic Commercial District nomination (npgallery)
- Web: onlyinyourstate.com; NRHS extant roundhouse HRSS-SD-03
- Photos (web): rrpicturearchives cahancock 6038644 (2023)

## Files
- OpenSCAD / Mitchell_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Mitchell.md
- Renders and GLB: aurora job nightly_buildings_1211 (Blender / Renders / Stations / Nightly, Blender / GLB / stations).

## Estimates in the model
ESTIMATE: EVERY SIZE - 28 x 120 ft, one storey, plate 14 ft, hip roof 7 in 12, a pedimented cross gable 24 ft wide over the street door; openings, chimneys; brick colour (red default). Pilasters and dentils not drawn.

## Next
Mitchell: every size is a guess - get the district nomination photos or a Sanborn footprint, and the brick colour.
