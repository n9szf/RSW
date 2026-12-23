# Ellendale, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 72 x 24 ft.
- Plan: album sheet 97, built in 1914 (MPL MilwRoad 6268).
- Size: 108.5 x 26 ft. Walls: stucco on a concrete base. Roof: gable, slate, between raised end walls.
- Estimates: the concrete base, about 3 ft high, drawn as wall; roof ventilators left off; colours.
- Source: MPL MilwRoad 6268, album sheet 97, built in 1914 (company drawing, private reference).
- The first version is kept as Notes / Ellendale_Depot_rev1.scad.

## Built
1914 (second depot; drawings dated Oct-Nov 1914). First depot about 1882, which 'served for thirty years'.. Modelled as built. Plan: album sheet 97, built in 1914 (MPL MilwRoad 6268).

## Still standing?
unknown - a Depot Museum existed until about 2002; whether it was in the 1914 depot is not confirmed

## What is known
- Size and shape: see Rev 2 above.
- Colour: unknown (default gray).
- Wings: unknown - '1914 passenger depot' suggests a separate freight house, but this is not confirmed. Changes: Replaced the first frame depot in 1914. A low concrete passenger platform is shown about 1910 (ND MPDF caption). The city site mentions an old 'Depot Museum' whose artifacts were moved in 2002.
- Interior found: rooms on the company plan
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee's line north from Aberdeen reached the Ellendale area in fall 1881. The townsite was platted on May 8, 1882, and became the seat of Dickey County that year. The railroad first put up a small shanty for the telegraph instruments, then a depot that served for about thirty years. In 1914 the company drew up plans for a new passenger station at Ellendale. The line was extended north to Edgeley in 1886 and met the Northern Pacific there. In later years the old depot housed a local Depot Museum, whose collection was moved in 2002. We still need to confirm the building's design, material and fate.

The company's drawing of the depot (album sheet 97, built in 1914) gives its size, rooms and openings, and the model follows it.

Town: Ellendale was named for Ellen Merrill, wife of Milwaukee Road general manager S. S. Merrill. (Trails to the Past, Dickey County Historical Society 1930, 'The City of Ellendale' (ndtttp.genealogyvillage.com) (web); Wikipedia - Ellendale, North Dakota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
the concrete base, about 3 ft high, drawn as wall; roof ventilators left off; colours.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6268 'Passenger Station Elendale No. Dak.' (1914), Album of Depot Plans, MRAC 20
- SHSND coll. 10952 CM&StP Railway Drawings: 10952-00007-1 Station Map 05/10/1917; -2 Passenger Depot 10/20/1914; -3 Passenger Station Section and Details 11/09/1914 (web)
- PNR Archive (Timothy Miller coll. D0027) Struc007674 'Milwaukee Road Engineering Drawing, Depot at Ellendale, ND, 1914' (web)
- ND Railroads MPDF, SHPO ND, p.46 and photo caption 'CM&StP station at Ellendale ... ca. 1910' (web)
- Trails to the Past - Dickey County (1930) (web)
- ellendalend.gov/visit (web)
- MPL MilwRoad 6268, album sheet 97, built in 1914 (company drawing, private reference)

## Photos (not downloaded - links only)
- CM&StP station at Ellendale with low concrete platform (figure in MPDF) (ca. 1910; probably SHSND - ask): https://www.history.nd.gov/hp/PDFinfo/North-Dakota-Railroads-MPDF-Final-corrected.pdf

## Historical society
Ellendale Historical Society / Coleman Museum - colemanmuseum@gmail.com, but the address is only on the city visit page (https://ellendalend.gov/visit/), not the society's own site. Status: not sent - for Tom.

## Files
- OpenSCAD / Ellendale_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Ellendale.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Ellendale_Depot.glb, viewer picture Blender / Renders / Fleet / Ellendale_Depot.png).
- Notes / Ellendale_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Open question
A photograph to check the model against.
