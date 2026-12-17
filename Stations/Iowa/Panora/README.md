# Panora, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1902 or 1906 (sources differ); second depot at Panora. Modelled as built.

## Still standing?
yes - moved 1968 to the Guthrie County Historical Village, Panora

## What is known
separate waiting rooms for men and women (Raccoon Valley Radio). Line: Iowa Division, Des Moines - Spirit Lake line (ex-Des Moines, Adel & Western narrow gauge 1879; Des Moines Northern & Western; Milwaukee from 1899); now Raccoon River Valley Trail.

## History
The narrow-gauge Des Moines, Adel & Western reached Panora by 1879. It came under the Wabash, became the Des Moines, Northern & Western and was widened to standard gauge in 1891, and the Milwaukee took it over by the late 1890s. Panora's second depot was built in 1902 or 1906 (the sources differ), with separate waiting rooms for men and women. Passenger trains between Des Moines and Spirit Lake ended about 1952. In 1968 the depot was moved to the Guthrie County Historical Village in Panora, where it is part of the depot and railroad exhibit with a 1956 caboose. The line later went to the Chicago & North Western and is now a trail.

Town: Settlers are said to have exclaimed "What a beautiful panorama!" on seeing the site, and the name was shortened to Panora. (City of Panora history (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (rooms named in a source (men's and women's waiting rooms), order and lengths ESTIMATE): women's waiting room 0-14 ft, waiting room 14-28 ft, agent's office 28-38 ft, freight room 38-56 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL search 'Panora' - Iowa Division timetables only
- TrailLink, Raccoon River Valley Trail history (web)
- Raccoon Valley Radio article on GCHV depot https://raccoonvalleyradio.com/?p=171314 (web)
- MyCountyParks, Guthrie County Historical Village (web)
- City of Panora history PDF (web)
- IAGenWeb Guthrie, Timothy Adams depot photos (web)
- MPL items found: 9469 - Iowa Division, Timetable No. 1, 09/25/1960; 9470 - Iowa Division, Timetable No. 11, 09/24/1967

## Historical society
Guthrie County Historical Village and Museum - not sent - email only seen on the county parks listing (to send next run if confirmed)

## Files
- OpenSCAD / Panora_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Panora.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Panora_Depot.glb, viewer picture Blender / Renders / Fleet / Panora_Depot.png).

## Estimates in the model
ESTIMATE: size 56 x 24, plate 13 ft, roof form, every opening, room lengths, colours (default gray).

## Open question
Measure the surviving Panora depot at the Historical Village (length, width, room lengths) and settle 1902 vs 1906.
