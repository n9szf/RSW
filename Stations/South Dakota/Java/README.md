# Java, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1901 (finished July 1901). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
yes - National Register 2001, northwest corner of Railway Ave and Main St

## The model
- Size 56 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Java's depot was finished in July 1901, a few months after the first lots were sold. The company's Album of Depot Plans names Java on its standard plan, with the waiting room four feet shorter than usual. The National Register form describes the same row of openings along the track. It served passengers until 1975, then became a warehouse, and a local group has worked on restoring it.

It is in the station index of the 1943 public timetable.

Town: The town is said to be named for the coffee that railroad crews stopped for.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-16.5 ft; agent's rooms 16.5-29.5 ft; office 29.5-40 ft; waiting room 40-56 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the office shares its strip of the building with the agent's bedroom on the sheet, drawn here with straight partitions; ridge cresting and the fringe under the eaves left off.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 31 (MPL MilwRoad 6203)
- National Register registration form, Java Depot, ref. 01000640 https://npgallery.nps.gov/GetAsset/03bd7cc0-a6da-4c04-87ec-57f9955ed1d5
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Wikipedia, Java, South Dakota (web)
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Java_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Java.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Java_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)

## Compared with photographs, 23 Dec 2026
Flickr album 'South Dakota Milwaukee Depots': the general shape agrees; not measured, small details not checked. Model not changed.
