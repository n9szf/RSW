# Gordons Ferry, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report or magazine text was checked.

Master list name: "Gordon’s Ferry".

## Built
unknown (station and express office by 1895). Plan: none found. Modelled: about 1900.

## Still standing?
unknown - probably gone

## Model
30 x 16 ft, wood frame, gable roof (ESTIMATE). Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
Gordon's Ferry was a small stop in Jackson County on the Milwaukee Road's Mississippi River line between Dubuque and Sabula, below the bluffs on the Iowa bank. The 1895 Business Atlas and Shippers' Guide lists a post office, a railroad station and an express office there.

The stop is in the timetable indexes of 1910, 1943 and 1953, marked non-agency in 1953. No photograph or plan has been found, so the model is a best guess at a small frame depot with a waiting room, agent's office and baggage room.

Town: Gordon's Ferry lay on the Iowa bank of the Mississippi in Jackson County; in 1895 the hamlet had its own post office as well as the station and express office.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (x0, length, kind): [[0, 10, 0], [10, 8, 1], [18, 12, 2]] - ESTIMATE.

## ESTIMATE
Every size, the window and door places, the rooms and the colours.

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company)
- Rand McNally Business Atlas and Shippers' Guide 1895, via roadsidethoughts.com (book / web)

## Historical society
Jackson County Historical Society (Maquoketa) - phone only (logged 16 Dec). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Gordons_Ferry_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Gordons Ferry.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1223 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Gordons_Ferry_Depot.glb, viewer picture Blender / Renders / Fleet / Gordons_Ferry_Depot.png).
