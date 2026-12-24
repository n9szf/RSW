// =====================================================================
//  MILWAUKEE ROAD - BETHESDA DEPOT (company standard plan, about 1916)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of about 1916 (album sheet 11, MPL MilwRoad 6183), whose list names Bethesda.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 3;      // the roof runs this far past the end walls, from the sheet
blocks = [[0.0, 39.33, 0, 17, 13.04, 0.51, 1, 3.4, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[35.83, 1, 3, 6.1, 3.9], [32.33, 0, 3, 6.1, 3.9], [22.63, 0, 3, 6.1, 3.9], [8.5, 3, 3, 6.1, 3.9]],
      doors  = [[31.23, 1, 3, 7.5, 0], [10.03, 1, 6.3, 8.0, 2], [9.03, 0, 6.3, 8.0, 2], [10, 2, 6, 8.0, 2]],
      bays   = [[22.53, 1, 8.8, 3]],
      chims  = [[26.83, 8.5, 20.4]],
      plat   = [-6, 51.33, 12, 0.6],
      rooms  = [[0.03, 18, 3], [18.03, 9, 1], [27.03, 12.3, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.4, 8.76, "BETHESDA");
board(3, 12.4, 8.76, "BETHESDA");
