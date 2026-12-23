# Eau Claire, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
proposed plan dated 6 Oct 1885; building to this plan not confirmed. Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 67.5 x 20 ft; wood frame; hip roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee reached Eau Claire by its Chippewa Valley line. In October 1885 its engineers drew a passenger depot for the city: a long low building with a ladies' waiting room, a gents' waiting room, the agent's office between them, a baggage room and covered sheds at both ends. The model follows that drawing.

It is in the station index of the 1943 and 1953 public timetables.

Town: Eau Claire was incorporated as a city in 1872 after three lumber villages grew together at the meeting of the Eau Claire and Chippewa rivers.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: waiting room 0-22.6 ft; office 22.6-33.2 ft; women's waiting room 33.2-56 ft; baggage 56-67.5 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. 16 x 20 ft hall widths scaled from the drawing (the 56 ft main part is written on it); the end roofs are drawn as separate low sheds.

## Sources
- MPL MilwRoad 7577 (drawings B-2016, B-2017, B-2050), 1885
- Wikipedia, Eau Claire, Wisconsin (web, part)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Eau_Claire_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Eau Claire.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Eau_Claire_Depot.glb; pictures from aurora job stations75_1222
