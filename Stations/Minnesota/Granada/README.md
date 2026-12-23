# Granada, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1896 (west2k); the standard plan it is listed on is dated 1900. Plan: see Sources; followed for size, rooms and roof.

## Still standing?
yes - Voss Park, County Road 105, Butterfield, Minn.; museum

## The model
- Size 36 x 18 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Granada's little depot was moved to Voss Park in Butterfield, where it is a museum piece at the threshing grounds. The company's Album of Depot Plans lists Granada on its standard 18 x 36 ft plan. The model follows that plan. It once stood on South Main Street between Becker and Chipman.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: The town was named for Granada, Spain.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: waiting room 0-11.2 ft; office 11.2-20.4 ft; freight 20.4-48 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. see the notes in the .scad file.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 3
- west2k.com, Martin County stations (web)
- Wikipedia, Granada, Minnesota (web)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Granada_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Granada.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Granada_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
