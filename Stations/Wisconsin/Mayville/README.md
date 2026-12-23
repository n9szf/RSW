# Mayville, Wis. Passenger And Freight Depot (1897)

Milwaukee Road (C.M.&St.P.) station. Rebuilt by hand 10 Dec 2026 (replaces the 24 Nov generator first shape). Rev 2 22 Dec 2026: spindle frieze, corner braces. Rev 3 23 Dec 2026: every height, the roof pitch and both overhangs re-measured at the sheet's true scale (11.5 px per ft; rev 2 used 14.2 by mistake).
**HAND-BUILT** - in CUSTOM in _common / generator / make_depots.py so the generator skips it.

## Still standing?
Yes - moved 2007 to Kekoskee and altered (see claude/Handoff - Mayville depot.md). Modelled as built 1897.

## Plan
Album Sheet No. 140, drawing 7418, "24 x 100 passenger and freight depot as built at Mayville", Bridge and Building Dept., Chicago, July 23 1897, J. U. Nettenstrom architect, C. F. Loweth engineer. Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919 (in copyright, private reference).

## From the sources
100 ft frame depot, built 20 ft wide at Mayville (note on the sheet: "Mayville depot only 20 ft wide"); freight room with a baggage room at its end (left on the track side), smoking room 9 x 20 and office 14 x 20 with an 11 ft bay to the track, waiting room 23 x 24 (right); lap siding with a belt, gable roof with deep eaves, board-and-batten gables, one chimney.
Measured off the elevations (rev 3): eave edge about 14.0 ft above grade, side eaves about 4.5 ft out, roof about 6 in 12, roof about 6 ft past each end wall (GABLE_OUT = 6); a spindle frieze on the wall face under the soffit, all round the building - head rail, spindles about 7 in apart ending in drops, stiles about 9.6 ft apart - from about 11.2 ft up to the soffit (13.4 ft); sills about 3.7 ft, sash about 6.3 ft, doors about 7.6 ft plus transom, wainscot to the sills; knee braces at the corners only, no brackets along the eaves; board-and-batten on the ends from the frieze up.

## Files
- OpenSCAD / Mayville_Depot.scad: HAND-BUILT model on the shared builder (sets DEPOT_BRACKETS = false and draws its own corner braces) (Stations / _common / rsw_depot.scad), coloured via PAINTS. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Mayville_Depot_review.png: track side, the end and the office bay (rev 3, OpenSCAD preview).
- Blender / GLB / stations / Mayville_Depot.glb: made by 'Make station GLBs.bat'.

## Modelled as
As built. RSW default colours (light gray body, dark gray trim, dark roof) - no colour evidence for the as-built scheme. No interior.

## Estimates in the model
Ridge about 21.1 ft (the sheet draws 24 ft wide and 22.8 ft; built 20 ft wide with the same eave and pitch), spindle size and the long / short drop pattern, the frieze round the bay, town-side openings (side not drawn), window widths. The original frieze and overhang were cut back in the 2007 move, so the sheet is the only source.
