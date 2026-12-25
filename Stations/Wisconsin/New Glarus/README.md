# New Glarus, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: date and basics documented, sizes guessed.**

## Built
1887. Plan: none found.

## Still standing?
yes - 418 Railroad Street, the Sugar River State Trail office; National Register

## The model
- Size 90 x 24 ft; wood frame, two storeys; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
New Glarus got its depot in 1887. The south end has two floors, with the waiting room and office below and the agent's home above. The north end, about 51 feet long, is a one-storey freight room. The state fixed the building up in 1972 and 1973, and it is now the office of the Sugar River State Trail.

It is in the station index of the 1953 public timetable.

Town: New Glarus is in Green County, Wisconsin. It had 1,068 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. ESTIMATE.

## ESTIMATE
exact places of the openings (the National Register form gives their order, not their positions); wall heights taken from the similar Type 1900 plan; brackets simplified; the later windows and toilets left out.

## Sources
- National Register form, New Glarus depot, 2000 https://npgallery.nps.gov/NRHP/GetAsset/NRHP/00000359_text
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / New_Glarus_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - New Glarus.md, Notes / Story.json (viewer)
- Blender / GLB / stations / New_Glarus_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.

## Checked against the fire insurance map, 24 Dec 2026
Sanborn fire insurance map, edition 002: 89 x 25 ft, two storeys at the south end, one storey freight house at the north, office bay on the track side at the joint. That agrees with the model (90 x 24 ft). The map puts the joint 59 ft from the north end; the model keeps the 51 ft of the National Register form. Model not changed.
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_New_Glarus,_Green_County,_Wisconsin._LOC_sanborn09638_002-2.jpg
