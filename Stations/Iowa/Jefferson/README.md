# Jefferson, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1906-1909 (on the August 1909 Sanborn map). Modelled as built.

## Still standing?
yes - 507 East Lincoln Way, Jefferson; Raccoon River Valley Trail trailhead (NRHP 1994)

## What is known
NRHP 1994: hip roof with central cross gable, mirror-image bays track side and back, wide eaves on scrolled brackets, drop siding over V-notch boards, open pavilion 27.5 x 24 ft at the north end; rooms waiting / ticket office / waiting / baggage-freight with coal room. Line: Des Moines - Fonda/Spirit Lake line (ex Wabash 'High Bridge Route', DMN&W), Iowa Division.

## History
The line through Jefferson began as the narrow-gauge Wabash "High Bridge Route" from Des Moines; it was widened in 1891 and the Chicago, Milwaukee & St. Paul took it over in 1895. About 1906-1909 the Milwaukee built this depot to a company standard plan, a near twin of the Adel depot, with extra decoration because Jefferson is the county seat: a hip roof with a central cross gable, bays on both sides and an open pavilion at the north end. Passenger service ended in the early 1950s and the depot served as a freight office until about 1980. It was listed on the National Register in 1994 and restored as the trailhead of the Raccoon River Valley Trail, with railroad memorabilia inside.

Town: Jefferson lies on the Lincoln Highway; the depot stands on East Lincoln Way. (NRHP nomination 93000326)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from description (NRHP 1994), lengths ESTIMATE): waiting room 0-20 ft, agent's office 20-32 ft, women's waiting room 32-48 ft, baggage and express 48-66 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL: Iowa Division Timetables 1960 (9469) and 1967 (9470) - Jefferson Tower, C&NW crossing, industry spurs
- NRHP nomination 93000326, Rebecca Conard, 1992 (npgallery.nps.gov)
- Wikipedia, Jefferson station (Iowa) (web)
- Greene County Conservation, mycountyparks.com Milwaukee Train Depot (web)
- Clio entry 141371 (web)
- MPL items found: 9469 - Iowa Division, Timetable No. 1, 09/25/1960; 9470 - Iowa Division, Timetable No. 11, 09/24/1967; 7099 - Olympian Hiawatha in Jefferson Canyon (Montana; not this town); 8080 - Ottumwa, IA passenger station drawings (hit only, not Jefferson)

## Historical society
Greene County Historical Society - no contact found

## Files
- OpenSCAD / Jefferson_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Jefferson.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Jefferson_Depot.glb, viewer picture Blender / Renders / Fleet / Jefferson_Depot.png).

## Estimates in the model
ESTIMATE: main body length 66 (NRHP gives width 24.5 and pavilion 27.5 x 24), plate 13 ft, every opening, room lengths, colours (default gray).

## Open question
Full dimensions and room lengths (NRHP size looks like a typo) - get the Adel 1906 standard plan or Sanborn 1909 footprint.
