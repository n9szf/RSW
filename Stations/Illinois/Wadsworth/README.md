# Wadsworth, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report or magazine text was checked.

Master list name: "Wadsworth".

## Built
unknown - station from 1873-74. Plan: none found. Modelled: about 1900.

## Still standing?
unknown - probably gone

## Model
44 x 20 ft, wood frame, gable roof (ESTIMATE). Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
The Chicago, Milwaukee & St. Paul finished its Chicago - Milwaukee line in 1873, along the east bank of the Des Plaines River. The next year the railroad accepted farmer John Lux's village plat as a station stop and named it after Elisha Wadsworth, one of its large stockholders.

Wadsworth station was a milk stop: dairy farmers around the village shipped their cans to Chicago on the morning trains, so the model has a long freight room for milk and express. No photograph or plan of the depot has been found yet; size and rooms are a best guess.

Town: Wadsworth was named in 1874 for Elisha Wadsworth, a major stockholder of the Milwaukee Road, when the railroad made John Lux's new plat a station.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (x0, length, kind): [[0, 14, 0], [14, 10, 1], [24, 20, 3]] - ESTIMATE.

## ESTIMATE
Every size, the window and door places, the rooms and the colours.

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1910, 1943 (company)
- Encyclopedia of Chicago - Wadsworth, IL (book / web)

## Historical society
none found with a published email tonight (Lake County history groups not checked). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Wadsworth_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Wadsworth.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1223 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Wadsworth_Depot.glb, viewer picture Blender / Renders / Fleet / Wadsworth_Depot.png).
