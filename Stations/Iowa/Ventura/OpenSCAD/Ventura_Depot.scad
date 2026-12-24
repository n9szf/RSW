// =====================================================================
//  MILWAUKEE ROAD - VENTURA DEPOT (company standard plan, November 1898)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of November 1898 (album sheet 4, MPL MilwRoad 6176), whose list names Ventura;
//   University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 12789: agrees with the plan; 12805 and 12828 are later.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bassett depot, 22 Dec 2026
GABLE_OUT = 4.9;      // the roof runs this far past the end walls, from the sheet
blocks = [[0, 40, 0, 24, 13.45, 0.545, 1, 4.5, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[36.5, 1, 3, 6, 3.65], [12, 3, 3, 6, 3.65]],
      doors  = [[31, 1, 3, 7.5, 0], [11, 1, 6, 8, 2], [11, 0, 6, 8, 2]],
      bays   = [[21.5, 1, 8, 3]],
      chims  = [[24, 12, 23.4]],
      plat   = [-6, 52, 12, 0.6],
      rooms  = [[0, 17.4, 3], [17.4, 10, 1], [27.4, 12.6, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.8, 8.04, "VENTURA");
board(3, 12.8, 8.04, "VENTURA");
