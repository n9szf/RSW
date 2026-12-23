# Van Horne, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1881-82 (drawn for the Marion extension). Plan: see Sources; followed for size, rooms, roof and openings.

## Still standing?
unknown

## The model
- Size 115 x 32 ft; wood frame, two storeys; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Van Horne had one of the biggest small-town depots on the railroad. The drawings, made for the "Marion Extension" to Council Bluffs, show a building 32 by 115 feet. The front part has two floors. Below are separate waiting rooms for ladies and gents, and above is a home with two bedrooms. The freight room behind it is 80 feet long.

It is in the station index of the 1943 public timetable.

Town: Van Horne is in Benton County, Iowa. It had 551 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
places of the windows on the long sides (there is no drawing of them); on the plan a wall runs lengthwise between the ladies' and gents' waiting rooms, drawn here as one room; the freight floor was higher than the platform; upright boards on the upper floor and the gable trim left off; upstairs rooms not drawn.

## Sources
- MPL MilwRoad 8423-8426, drawings 4370 and 4371, Marion Extension, Van Horne (private reference)
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12475 (Iowa Heritage) https://www.iowaheritage.org/items/show/12475
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Van_Horne_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Van Horne.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Van_Horne_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
