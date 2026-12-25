# Delmont, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 003: named "C.M.& St.P. R.R. Station", the north end two storeys, the rest one storey, with a bay on the track (west) side at the joint.**
- Size: 70 x 22.5 ft: two storeys for 30 ft, one storey for 40 ft (scaled from the map).
- Still ESTIMATE: heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Delmont,_Douglas_County,_South_Dakota._LOC_sanborn08225_003.jpg
- The version before is kept as Notes / Delmont_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
probably no (not on the state list of surviving depots)

## The model
- Size: 70 x 22.5 ft: two storeys for 30 ft, one storey for 40 ft (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Delmont was on the Milwaukee's branch from Napa to Platte.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: The Onion House, with its onion-shaped metal dome, is on the National Register.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.

## Sources
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Wikipedia, Delmont, South Dakota (web)
- Public timetable station index (master list): 1910, 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Delmont,_Douglas_County,_South_Dakota._LOC_sanborn08225_003.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Delmont_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Delmont.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Delmont_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
- Notes / Delmont_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
