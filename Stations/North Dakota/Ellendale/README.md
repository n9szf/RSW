# Ellendale, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1914 (second depot; drawings dated Oct-Nov 1914). First depot about 1882, which 'served for thirty years'.. Plan: none found (MPL items listed in README not seen). Modelled as built.

## Still standing?
unknown - a Depot Museum existed until about 2002; whether it was in the 1914 depot is not confirmed

## What is known
- Modelled as: 1914 passenger depot, frame, hip roof (plans not seen); size 72 x 24 ft ESTIMATE.
- Plan / builder: CM&StP Engineering Dept. drawing 'Passenger Station Ellendale' 1914 - probably a one-off design or a larger standard plan; type unknown. Material: None. Colour: unknown (default gray).
- Wings: unknown - '1914 passenger depot' suggests a separate freight house, but this is not confirmed. Changes: Replaced the first frame depot in 1914. A low concrete passenger platform is shown about 1910 (ND MPDF caption). The city site mentions an old 'Depot Museum' whose artifacts were moved in 2002.
- Interior found: unknown - 'Section and Details' sheet exists (SHSND 10952-00007-3)
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee's line north from Aberdeen reached the Ellendale area in fall 1881. The townsite was platted on May 8, 1882, and became the seat of Dickey County that year. The railroad first put up a small shanty for the telegraph instruments, then a depot that served for about thirty years. In 1914 the company drew up plans for a new passenger station at Ellendale. The line was extended north to Edgeley in 1886 and met the Northern Pacific there. In later years the old depot housed a local Depot Museum, whose collection was moved in 2002. We still need to confirm the building's design, material and fate.

Town: Ellendale was named for Ellen Merrill, wife of Milwaukee Road general manager S. S. Merrill. (Trails to the Past, Dickey County Historical Society 1930, 'The City of Ellendale' (ndtttp.genealogyvillage.com) (web); Wikipedia - Ellendale, North Dakota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-18 ft, women's waiting room 18-32 ft, agent / ticket office 32-44 ft, baggage and express 44-72 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 72 x 24 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6268 'Passenger Station Elendale No. Dak.' (1914), Album of Depot Plans, MRAC 20
- SHSND coll. 10952 CM&StP Railway Drawings: 10952-00007-1 Station Map 05/10/1917; -2 Passenger Depot 10/20/1914; -3 Passenger Station Section and Details 11/09/1914 (web)
- PNR Archive (Timothy Miller coll. D0027) Struc007674 'Milwaukee Road Engineering Drawing, Depot at Ellendale, ND, 1914' (web)
- ND Railroads MPDF, SHPO ND, p.46 and photo caption 'CM&StP station at Ellendale ... ca. 1910' (web)
- Trails to the Past - Dickey County (1930) (web)
- ellendalend.gov/visit (web)

## Photos (not downloaded - links only)
- CM&StP station at Ellendale with low concrete platform (figure in MPDF) (ca. 1910; probably SHSND - ask): https://www.history.nd.gov/hp/PDFinfo/North-Dakota-Railroads-MPDF-Final-corrected.pdf

## Historical society
Ellendale Historical Society / Coleman Museum - colemanmuseum@gmail.com, but the address is only on the city visit page (https://ellendalend.gov/visit/), not the society's own site. Status: not sent - for Tom.

## Files
- OpenSCAD / Ellendale_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Ellendale.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Ellendale_Depot.glb, viewer picture Blender / Renders / Fleet / Ellendale_Depot.png).

## Open question
Does the 1914 depot still stand (and was it the Depot Museum)? Need a photo of it to get material, roof and size.
