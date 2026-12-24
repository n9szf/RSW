# Wentworth, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Wentworth (moved, museum) (looked at on the web, not copied).
They show: hip-roofed depot with a two-storey part at one end; cream with red trim today.
- Size about 34 x 26 + 24 x 26 ft; wood frame, two-storey part; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Wentworth_Depot_rev1.scad.

## Built
about 1902 or later (standard plan dated January 1902). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
yes when the state list was made - moved to Madison, museum (the list gives it as a joint Milwaukee and Great Northern depot)

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The company's Album of Depot Plans names Wentworth on its standard 24 x 60 ft plan of 1902. In December 1924 a company bridge and building crew was at work moving the depot here. By 1947 Wentworth had a union depot, shared with the Great Northern. A Wentworth depot now stands in the Prairie Village museum at Madison. Whether it is the building on this plan is not certain.

It is in the station index of the 1943 public timetable.

Town: Wentworth had 303 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Album of Depot Plans sheet 31, Jan 1902 (private reference)
- Milwaukee Road Magazine, January 1925 and March 1947
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Wentworth_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Wentworth.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Wentworth_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
