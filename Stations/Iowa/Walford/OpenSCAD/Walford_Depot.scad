// =====================================================================
//  MILWAUKEE ROAD - WALFORD DEPOT (company standard plan, November 1898)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of November 1898 (album sheet 6, MPL MilwRoad 6178), whose list names Walford;
//   University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 12477: agrees, with a freight door in the right-hand end.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Nekoosa depot, 22 Dec 2026
GABLE_OUT = 5.3;      // the roof runs this far past the end walls, from the sheet
blocks = [[0, 48, 0, 24, 13.82, 0.54, 1, 4.3, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[44.7, 1, 2.6, 6, 4.2], [42.5, 0, 3, 6, 4.2], [32.5, 0, 3, 6, 4.2], [7, 3, 3, 6, 4.2], [17, 3, 3, 6, 4.2]],
      doors  = [[40.2, 1, 3, 7.5, 0], [17, 1, 7, 8, 2], [17, 0, 7, 8, 2], [12, 2, 6, 8, 2]],
      bays   = [[32.5, 1, 8, 2.5]],
      chims  = [[28, 12, 23.8]],
      plat   = [-6, 60, 12, 0.6],
      rooms  = [[0, 28, 3], [28, 9, 1], [37, 11, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13.2, 8.04, "WALFORD");
board(3, 13.2, 8.04, "WALFORD");
