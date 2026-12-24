// =====================================================================
//  MILWAUKEE ROAD - GILLETT GROVE DEPOT (company standard plan, 16 January 1900)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of 16 January 1900 (album sheet 14, MPL MilwRoad 6186), whose list names Gillett Grove.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Lytton, Iowa, depot
blocks = [[0, 29.2, 0, 24, 22.12, 0.7, 1, 2.6, 0], [-0, 11.4, 12, 12, 21.8, 1.2, 2, 1.2, 4], [-30.8, 30.8, 0, 24, 13, 0.65, 0, 3.6, 0]];
depot(blocks = blocks,
      pavs   = [],
      wins   = [[23, 1, 3, 6.1, 4.1], [23, 0, 3, 6.1, 4.1], [7.2, 0, 3, 6.1, 4.1], [23.2, 1, 3, 4.4, 14.7], [14.7, 1, 3, 4.4, 14.7], [23.2, 0, 3, 4.4, 14.7], [14.7, 0, 3, 4.4, 14.7], [6.2, 0, 3, 4.4, 14.7], [7, 3, 3, 6.1, 4.1], [7, 3, 3, 4.4, 14.7], [17, 3, 3, 6.1, 4.1], [17, 3, 3, 4.4, 14.7]],
      doors  = [[14.7, 1, 3, 7.3, 0], [18.2, 0, 3, 7.3, 0], [-15.8, 1, 6, 7.6, 2, 2], [-15.8, 0, 6, 7.6, 2, 2]],
      bays   = [[5.7, 1, 10, 3]],
      chims  = [[11.2, 12, 34.02]],
      plat   = [-36.8, 72, 12, 0.6],
      rooms  = [[0, 11.2, 1], [11.2, 18, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 12.2, 12, "GILLETT GROVE");
