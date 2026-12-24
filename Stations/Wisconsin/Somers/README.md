# Somers, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report or magazine text was checked.

Master list name: "Somers".

## Built
unknown - the brick depot is recorded as the second depot (WHS survey 1975). Plan: none found. Modelled: as it stood in the 1950s-70s.

## Still standing?
no - demolished soon after April 1987 (RailPictures.Net)

## Model
32 x 24 ft, brick, hip roof (ESTIMATE). Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
Somers, in Kenosha County, was a station on the Milwaukee Road's Chicago and Milwaukee line, opened by the Chicago, Milwaukee & St. Paul in 1873. The Wisconsin Historical Society survey of 1975 records the depot beside County Highway E as the second depot there: a one-storey brick building, almost square, with segmental arched window heads and stone sills.

A photograph taken in April 1987 shows the depot in poor condition, and it was torn down shortly afterwards. The building date and floor plan are not known; the model's size and rooms (waiting room, agent's office and bay, baggage room) are a best guess from the description.

Town: The Town of Somers once took in the whole village of Somers; the village incorporated separately in 2015, and the remaining town lands are due to join the City of Kenosha by 2035.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (x0, length, kind): [[0, 12, 0], [12, 9, 1], [21, 11, 2]] - ESTIMATE.

## ESTIMATE
Every size, the window and door places, the rooms and the colours.

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1943, 1953 (company)
- Wisconsin Historical Society AHI record 13093, Railroad Depot (second), Somers, surveyed 1975 (government)
- RailPictures.Net photo 614506, Milwaukee Road depot at Somers, Greg Mross, April 1987 (web)
- Wikipedia - Somers (town), Wisconsin (web)

## Historical society
Kenosha History Center (Kenosha County Historical Society), archives@kenoshahistorycenter.org - emailed tonight. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Somers_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Somers.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1223 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Somers_Depot.glb, viewer picture Blender / Renders / Fleet / Somers_Depot.png).
