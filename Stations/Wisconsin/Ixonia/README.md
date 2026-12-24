# Ixonia, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report or magazine text was checked.

Master list name: "Ixonia".

## Built
unknown (line opened through the town in the 1850s; station in the 1910 and 1953 indexes). Plan: none found. Modelled: about 1900.

## Still standing?
unknown

## Model
46 x 22 ft, wood frame, gable roof (ESTIMATE). Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
Ixonia lies on the old La Crosse & Milwaukee line between Oconomowoc and Watertown, one of the first railroads in Wisconsin and later the Milwaukee Road main line to the Twin Cities. The town history says the settlement moved to its present site, then called Ixonia Center, shortly after the railroad was built.

No photograph, plan or date for the depot has been found yet. The model is a best guess at a frame combination depot of about 1900: waiting room, agent's office with a bay on the track side, and a freight room at the far end. Main line trains such as the Hiawathas ran through without stopping.

Town: Ixonia got its name in 1846 by chance: letters were written on slips of paper and drawn by a young girl, Mary Piper, until a name could be made. It is the only town of that name in the United States.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (x0, length, kind): [[0, 15, 0], [15, 10, 1], [25, 21, 3]] - ESTIMATE.

## ESTIMATE
Every size, the window and door places, the rooms and the colours.

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1910, 1953 (company)
- Town of Ixonia - history page (townofixonia.wi.gov) (web)

## Historical society
Watertown Historical Society - already emailed 17 Dec 2026; no Ixonia society with a published email found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Ixonia_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Ixonia.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1223 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Ixonia_Depot.glb, viewer picture Blender / Renders / Fleet / Ixonia_Depot.png).
