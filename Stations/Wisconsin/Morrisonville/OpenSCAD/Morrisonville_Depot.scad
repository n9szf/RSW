// =====================================================================
//  MILWAUKEE ROAD - MORRISONVILLE DEPOT (company standard plan, November 1898)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of November 1898 (album sheet 5, MPL MilwRoad 6177), whose list names Morrisonville;
//   an early photograph on a web page about the depot agrees with the plan.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Summit depot, 22 Dec 2026
GABLE_OUT = 4.8;      // the roof runs this far past the end walls, from the sheet
blocks = [[0, 48, 0, 20, 15, 0.66, 1, 4.8, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[45, 1, 2.8, 6, 4.4], [42.5, 0, 2.8, 6, 4.4], [33, 0, 2.8, 6, 4.4], [10, 3, 2.8, 6, 4.4]],
      doors  = [[40.6, 1, 3, 7.3, 0], [14.2, 1, 6, 7.5, 2], [14.2, 0, 6, 7.5, 2]],
      bays   = [[31.9, 1, 9, 3]],
      chims  = [[27.6, 10, 25.1]],
      plat   = [-6, 60, 12, 0.5],
      rooms  = [[0, 27.6, 3], [27.6, 9.2, 1], [36.8, 11.2, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 14.4, 12, "MORRISONVILLE");
board(3, 14.4, 12, "MORRISONVILLE");
