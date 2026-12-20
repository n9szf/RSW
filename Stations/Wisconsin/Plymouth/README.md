# Plymouth, Wis. Passenger Depot (1911, built 1912)

Milwaukee Road (C.M.&St.P.) station on the old Milwaukee & Northern line (Schwartzburg - Hilbert Junction).
**HAND-BUILT** - not in the generator; do not let make_depots.py overwrite it.

## Still standing? YES (latest dated photo 13 Mar 2021)
- Owned by Wisconsin & Southern (WSOR); Plymouth is a WSOR junction again since the old C&NW line to Sheboygan Falls reopened (2014).
- Next to the 1912 C&NW depot (114 Depot Rd, a restaurant since 1973, now PJ Campbell's at the Depot). Both depots replaced a union depot that burned; before 1912 both roads used the C&NW depot.
- 2017 photo caption: "looking good". **No colour evidence found** - model is RSW default gray.
- Web photo links: reference\Station photos web\Plymouth\index.csv (links only; not downloaded).

## Plan (in copyright, private reference)
Album Sheet No. 75, drawing B-946, Bridge and Building Dept., Chicago, Oct 13 1911. Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.

## From the sheet
- 75'0" x 24 ft frame depot, lap siding with a belt, shingle hip roof with knee braces, eave on posts beyond the waiting-room end.
- Rooms from the baggage end: baggage 17'6" x 23 (double door to the track, high window, louvred end window), coal bin, smoking room 16 x 23, ticket office 11 ft with a three-sided bay to the track and a door either side, passage and women's / men's toilets on the town side, main waiting room 27 x 23.
- Written: ceiling 12'3 3/4" above the floor (section through the baggage room).

## Files
- OpenSCAD / Plymouth_Depot.scad: shared builder (Stations / _common / rsw_depot.scad), coloured via PAINTS, interior from the floor plan (DEPOT_ROOF = false to look in). SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Mirrored so the track side reads like the sheet.
- Notes / Plymouth_Depot_review.png: track side and two corners. Notes / Plymouth_Depot_interior.png: roof off.
- Blender / GLB / stations / Plymouth_Depot.glb: made by 'Make station GLBs.bat'.

## Revisions
- 10 Dec 2026: first shape (nightly run).
- 20 Dec 2026 rev 2: plate from the written ceiling height (was 1.5 ft low); floor 1.1 ft (was 1.5); windows 3.9 - 10.3 ft as drawn (were 2 ft short); doors, bay (15 ft) and window spacing re-measured; rooms from the plan (the default layout put the waiting room at the baggage end); bay walls stop under the eave (they came through the roof - a shared-builder fault, fixed here only).

## Estimates in the model
Roof about 5.8 in 12 (from the scaled 19.2 ft ridge and the written plate), 4 ft overhang, post size and spacing, town-side and end window sizes, platform, interior fittings, colours. The written ceiling puts the eave edge about 1 ft higher than the elevation scales; the written figure is used.

## Next
Road trip: colour, four sides, measurements (see the handoff checklist). Look for full-size MPL sheets (content.mpl.org MilwRoad search "Plymouth") to firm up the roof and windows.
