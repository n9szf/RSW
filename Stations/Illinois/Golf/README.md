# Golf, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
unknown (undated drawing by Frost & Granger). Plan: see Sources; followed for size, rooms, roof and openings.

## Still standing?
unknown

## The model
- Size 55.4 x 21.2 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Golf has a small suburban station by Frost & Granger, the Chicago architects who drew many of the Milwaukee Road's best stations. The story goes that about 1899 the railroad's president, Albert J. Earling, had his private car set off here so he could play at the Glen View Club. Other members used the siding too, and it became the "golf stop". The steep main roof has open porches at both ends and the word GOLF in a little gable over the door.

It is in the station index of the 1910 and 1943 public timetables (marked non-agency: 1943).

Town: Golf is in Cook County, Illinois. It had 158 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
the steep roof turns flatter near the eaves on the drawing, drawn here as one slope; arched braces and carved trim left off; the bay is a sharp V on the drawing; the lettering GOLF left off.

## Sources
- MPL MilwRoad 9397-9401, drawing A-4014, Station at Golf, Frost & Granger (private reference)
- Wikipedia, Golf, Illinois https://en.wikipedia.org/wiki/Golf,_Illinois
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Golf_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Golf.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Golf_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
