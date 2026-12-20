# Schleisingerville (Slinger), Wis. passenger depot (1911)

Milwaukee Road (C.M.&St.P.) depot. Folder made 24 Nov 2026.
**HAND-BUILT 27 Nov 2026 - do not overwrite with the album generator.**
Source drawing: Album sheet 74, drawing B-1026, Chicago Oct 30 1911 (track side and end elevations, floor plan, half section). Private reference (in copyright): Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
About 65 miles from Madison.

## The building now
It still stands. It was moved from the MILW/Soo crossing and turned about 90 degrees to face the road at 414 Kettle Moraine Dr S. It was restored in 1986 as the E.H. Wolf & Sons office, and since 2020 it has been the Schleisingerville to Slinger Historical Museum (free; open some Sundays, Wednesday evenings and the 4th Saturday - check before going). The museum has historic photos: the old and new depots together in 1912, the depot in 1954, and Soo Line trains passing.
The earlier depot (gable roof, board and batten) was moved to 121 Storck St as a house. The Schleisingerville postcard in reference / Station photos web / Slinger (08 and 14) shows that older depot, not this one.

## From the drawing
- 70 ft 6 in x 24 ft, plus an open pavilion 32 ft long at the waiting-room end.
- Track side: 38 ft 2 to the office bay, bay 12 ft, then 20 ft 4. Town side: 37 ft 2 to the toilet annex, annex 13 ft 6, then 19 ft 10.
- Rooms: freight and baggage 24-3 x 23-0, smoking 11-11 x 23-0, office 12-6 x 17-0, general waiting 19-4 x 23-6.
- Floor to ceiling 12 ft 2. 4 in lap siding above the belt, V-ceiling set vertical below it. Shingle hip roof. Boxed cornice with frieze and pilasters; no knee brackets drawn on the main building.
- Pavilion: hip roof, lower and narrower than the main roof; twin tapered columns on square pedestals.

## Files
- OpenSCAD / Slinger_Depot.scad: hand-built model. It uses the shared builder (Stations / _common / rsw_depot.scad) for walls, roof, windows and doors, and draws the toilet annex, office bay, frieze, pilasters and pavilion itself. Coloured via PAINTS for make_glb.py. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections yet.
- The data is in sheet feet from the freight end; the last line mirrors it, so seen from the track the freight room is on the left, as drawn.
- Notes / Slinger_Depot_review.png: track side, town side and two corner views.
- Blender / GLB / stations / Slinger_Depot.glb: made by 'Make station GLBs.bat'.

## Interior (added 19 Dec 2026, nightly interior backfill)
INTERIOR = true (default) hollows the walls with the openings cut and draws the rooms from the sheet-74 plan: freight and baggage 24-3 | smoking 11-11 | office 12-6 | general waiting 19-4, with the shared builder's benches, stoves, ticket counter and case, desk, safe, scale, crates and cart (fittings ESTIMATE). Office bay and toilet annex stay closed. DEPOT_ROOF = false takes the roofs off; INTERIOR = false gives the old solid model.

## Estimates in the model (see the .scad header)
Floor height (1 ft), town-side and end windows, toilet-annex windows, pilaster spacing, column and pedestal sizes, colours (default light gray body, dark gray trim - no colour photo yet). Eave overhang (5 ft), roof pitch (6 in 12) and the pavilion roof size are scaled from the sheet, not written on it.

## Road trip / museum visit
- Photograph all four sides, the pavilion columns, the cornice and frieze, and a gray card against the wall for colour.
- Ask the museum about the 1912 and 1954 photos, the original colours, and what the 1986 restoration changed (the pavilion may be gone or rebuilt).
- Put photos in Research Library / RSW / Stations / Wisconsin / Slinger / Photos (private).
