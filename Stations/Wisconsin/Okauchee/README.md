# Okauchee, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report or magazine text was checked.

Master list name: "Okauchee".

## Built
about 1880 (WHS survey). Plan: none found. Modelled: as built, about 1880.

## Still standing?
yes - moved about 1950 to N51 W34751 E Wisconsin Ave and remodelled as a house

## Model
40 x 20 ft, wood frame, gable roof (ESTIMATE). Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
The Chicago, Milwaukee & St. Paul built a depot at Okauchee, on its line between Hartland and Oconomowoc, about 1880. The village grew up as a resort on Okauchee Lake, and summer visitors from Milwaukee and Chicago came out by train.

By 1943 Okauchee was a non-agency stop. About 1950 the depot was moved to a new site on East Wisconsin Avenue and remodelled as a house, later covered in asbestos siding; it still stands. The model shows it as it was built, with the size and rooms (waiting room, agent's office and bay, freight room) a best guess.

Town: Increase Lapham described the lake in 1844 as 'Kauchee', a triangular lake of 957 acres on the Oconomowoc River whose level had already been raised by a mill dam.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (x0, length, kind): [[0, 13, 0], [13, 9, 1], [22, 18, 3]] - ESTIMATE.

## ESTIMATE
Every size, the window and door places, the rooms and the colours.

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company)
- Wisconsin Historical Society AHI record 112801, Okauchee Depot (government)
- Wisconsin Historical Society, Okauchee Lake (Lapham 1844) (government)

## Historical society
Oconomowoc Area Historical Society - web form only (logged for Tom). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Okauchee_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Okauchee.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1223 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Okauchee_Depot.glb, viewer picture Blender / Renders / Fleet / Okauchee_Depot.png).
