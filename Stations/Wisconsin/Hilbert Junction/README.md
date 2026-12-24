# Hilbert Jct., Wis. Passenger Depot (1910)

Milwaukee Road (C.M.&St.P.) station. Folder made 10 Dec 2026.
**HAND-BUILT** first shape - not in the generator; do not let make_depots.py overwrite it.

## Still standing?
Yes - between the tracks just south of W. Cedar St, Hilbert. Seen on Google Street View Aug 2026 and the Google Earth aerial of 15 Sep 2025: white paint (peeling), dark roof, overhead door added in the freight (north) end, some windows boarded, two chimneys.

## Plan (in copyright, private reference)
Album Sheet No. 71, drawing B-697, Bridge and Building Dept., Chicago, June 30 1910. Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.

## From the sheet
93 x 24 ft frame depot, lap siding with paneled wainscot and trim boards, stained shingles; steep hip roof over the passenger end (general waiting room 19 ft 6 x 23, smoking room 17 ft 6 x 11 ft 3, office 17 ft 6 x 11 ft 3 with a bay to the track, conductors' room), lower hip roof over the baggage room 16 ft 9 x 19 and freight room 36 ft 9 x 23; wide eaves on knee braces.

## Files
- OpenSCAD / Hilbert_Junction_Depot.scad: FIRST SHAPE MODEL on the shared builder (Stations / _common / rsw_depot.scad), coloured via PAINTS. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Mirrored so the track side reads like the sheet.
- Notes / Hilbert_Junction_Depot_review.png: track side and a corner.
- Notes / Hilbert_Junction_Depot_interior.png: interior with the roof off (DEPOT_ROOF = false).
- Blender / GLB / stations / Hilbert_Junction_Depot.glb: made by 'Make station GLBs.bat'.

## Modelled as
As drawn on the sheet, RSW default colours (light gray body, dark gray trim, dark roof), kept by choice (Tom 18 Dec 2026) although the building is white today. Interior drawn in this file from the sheet 71 floor plan (18 Dec 2026): general waiting room, smoking room and office side by side, conductors' room, baggage room with raised platform and town-side passage, freight room; stoves as drawn. Doorways where the print is unclear, the office-to-baggage door and all furniture are ESTIMATE.

## Estimates in the model
Eave 11.6, passenger ridge 26.9, freight ridge 21.5 ft above grade (scaled; section gives about 10 ft 9 inside), window sizes and spacing, floor 1.5 ft.

## Changes
- 18 Dec 2026: roofs merged - the freight roof has a hip only at its far end; its ridge runs into the passenger roof (valley), as on sheet 71 and in the 2026 Street View. Roof heights checked against the sheet (eave ~12, passenger ridge ~27, freight ridge ~21.5 ft) - unchanged. Tom: keep the RSW default colours.
- 18 Dec 2026: interior from the sheet 71 floor plan replaces the builder's generic layout (ROOMS = [[0, 37, 6]] switches it off).

## Next
Look for full-size MPL sheets (content.mpl.org MilwRoad search) to replace the scaled heights; photos for colour.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1948: the depot shows only in the distance, with the steep hip roof of the model; a two-storey interlocking tower with a low wing also stood here and is not modelled. Model not changed.
