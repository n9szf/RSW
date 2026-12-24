# Rockwell City, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Rev 3, 23 December 2026 - checked against photographs
- The depot still stands, as a museum, and two photographs show it. The track is in front, with the baggage end on the left: the building is turned end for end from the sheet, as at Sac City. The model is turned to match (REVERSED = true).
- They confirm the end gable with paired windows, the high window in the baggage end, the brackets and the bay. The turret, and the cresting, were gone by the time of the slide; whether the town-side gable was ever there is not shown.
- Paint: gray with a dark band below the windows in railroad days; tan over red-brown as a museum. AS_BUILT = false draws the later look with the dark band.
- The version before is kept as Notes / Rockwell_City_Depot_rev2.scad.

## Rev 2, 23 December 2026
- Redrawn from album sheet 129 (MPL MilwRoad 6300): flared hip roof with an upright gable at each end, a third gable on the town side, ridge cresting, and an eight-sided turret with a bell-shaped roof standing on the office bay (it was a plain square one).
- Openings, eave brackets, chimneys and roof lines scaled from the elevations; the baggage room's town side has a high window, not a door. Rooms from the plan, with the passage along the town wall, the ticket counter and the stove between office and women's room.
- AS_BUILT = false leaves off the turret, town-side gable and cresting.
- The version before is kept as Notes / Rockwell_City_Depot_rev1.scad.

## Built
1900 (plan dated 17 Jan 1900, J. U. Nettenstrom). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
Yes - Rockwell City Landmark Depot Museum, 217 Lake St., Rockwell City (web). Service to the depot ended in 1975. The freight house was moved back beside it in 2014 (Associated Press, web).

## The model
- Size 64 x 24 ft; wood frame; flared hip roof with gables and a turret.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Album of Depot Plans names Rockwell City first on a 24 x 64 ft standard depot drawn in January 1900, also built at Sac City and Storm Lake. It had a men's and a women's waiting room either side of the office, a baggage room, and a pointed turret above the bay.

It is in the station index of the 1943 public timetable.

Town: Rockwell City was platted in 1876 and named for its founders, John and Charlotte Rockwell.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: baggage 0-17 ft; women's waiting room 17-35 ft; office 35-47.5 ft; waiting room 47.5-64 ft. From the plan.

## ESTIMATE
width, face and windows of the town-side gable (the sheet shows it only from the side); heights of the baggage room's town and end windows; town-side brackets; colours; loose furniture.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 129
- Wikipedia, Rockwell City, Iowa (web)
- Calhoun County visitor page, Rockwell City Landmark Depot Museum (web): the only one left of the town's three depots
- Associated Press, 28 April 2014 (web): freight house moved back; gives 1899 for the depot
- Annual report, year ending June 1899 (passenger station spending at Rockwell City)
- Public timetable station index (master list): 1943

## Photos (not downloaded - links only)
- Colour slide, caboose 991950 and the depot, railroad days: https://live.staticflickr.com/65535/52028109335_c45bb18816_b.jpg and https://live.staticflickr.com/65535/52025458222_c6e98abc50_b.jpg (flickr.com)
- As a museum, about 2010: trainweb.org, "Rockwell City, IA"

## Historical society
Rockwell City Landmark Depot Museum, 217 Lake St., Rockwell City, IA 50579, phone 515-571-4922 (from a county visitor page). No email found; not contacted.

## Files
- OpenSCAD / Rockwell_City_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rockwell City.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rockwell_City_Depot.glb; pictures from aurora job stations75_1222

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
