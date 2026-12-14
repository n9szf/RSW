// =====================================================================
//  MILWAUKEE ROAD - MILBANK, SD DEPOT
//  Rib Side Works, rev 2, 13 Dec 2026.  Hand-built on the shared builder - not cut into print sections.
//  Add Milbank to CUSTOM in _common/generator/make_depots.py before any generator run.
//  PLAN: company standard "24' X 60' Station Class A" (MPL MilwRoad 8459 front elevation and plan,
//    8458 rear / end elevations and section; private - in copyright, modelling only).  Tom chose to
//    build Milbank to it (13 Dec) because the photo matches its width, hip roof, bracketed eaves,
//    board wainscot and track-side bay.
//    From the plan: 60'-0" over sheathing x 24'; waiting room (west), agent's office with the bay
//    (3'-0" + 6'-6" + 3'-0" faces), baggage room 9'-0" wide, freight room east; 5'-0" x 8'-0" baggage
//    door on the track side; openings placed from the elevations (scaled, about +/- 1 ft).
//  FROM THE PHOTO (Tom, undated, probably 1960s-70s), where Milbank differs from the plan:
//    plain hip roof - no half-timbered gable dormer over the bay; open roofed shelter on posts at the
//    west end; two brick chimneys; triple window in the east end wall.
//  ESTIMATE: shelter 16 ft, eave height 12 ft, roof pitch, chimney places, room split scaled from the
//    plan drawing (waiting 18, office 12, baggage 9, freight 21 ft), colours (Milwaukee Road default
//    light gray / dark gray; photo is black and white).
//  x along the track from the west (waiting room) end, y = 0 town side, track side +y, feet.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 60, 0, 24, 12, 0.42, 0, 2.5, 0]],
      pavs   = [[-16, 16, 0, 24, 11.5, 0.42, 0, 2.5, 2, 2]],
      wins   = [[7.5, 1, 3, 5.5, 3.0], [19.5, 1, 3, 5.5, 3.0], [29.5, 1, 3, 5.5, 3.0],      // track side
                [10, 0, 3, 5.5, 3.0], [25, 0, 5, 5.5, 3.0],                                 // town side
                [8, 2, 3, 5.5, 3.0], [16, 2, 3, 5.5, 3.0],                                  // west (waiting room) end
                [8, 3, 3, 4, 4.5], [12, 3, 3, 4, 4.5], [16, 3, 3, 4, 4.5]],                 // east end triple (photo)
      doors  = [[14, 1, 3, 7.5, 0], [35, 1, 5, 8, 1], [16.5, 0, 3, 7.5, 0], [51, 0, 8, 8, 2]],
      bays   = [[24, 1, 12.5, 3]],
      chims  = [[18, 12, 21], [30, 12, 21]],
      plat   = [-20, 100, 14, 0.4],
      rooms  = [[0, 18, 0], [18, 12, 1], [30, 9, 2], [39, 21, 3]]);
