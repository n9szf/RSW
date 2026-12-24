// =====================================================================
//  MILWAUKEE ROAD - HICKSON DEPOT (company standard plan, November 1898)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: two photographs of the depot on trainweb.org, which match the company's standard plan of November 1898 (album sheet 1, MPL MilwRoad 6173).
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan. The sheet does not name Hickson; the photographs show the same building.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bell Center depot, 22 Dec 2026
GABLE_OUT = 4.5;      // the roof runs this far past the end walls, from the sheet
blocks = [[0, 24, 0, 16, 13.9, 0.69, 1, 4.3, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[16.7, 0, 3, 6.1, 4.05], [3.8, 3, 3, 6.1, 4.05]],
      doors  = [[8.8, 1, 5, 7.5, 2], [8.8, 0, 5, 7.5, 2], [8.2, 3, 3, 7.5, 0]],
      bays   = [[16.4, 1, 8, 2.8]],
      chims  = [[12.5, 8, 23]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 8.04, "HICKSON");
board(3, 12.6, 8.04, "HICKSON");
