// =====================================================================
//  MILWAUKEE ROAD - ST. MARIES, ID DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: drawing WB-940, 1 November 1918 (office enlarged 1919) (MPL MilwRoad 6317).
//  Source: MPL MilwRoad 6317, drawing WB-940, 1 November 1918 (office enlarged 1919) (company drawing, private reference).
//  Rev 1 is kept as Notes/St_Maries_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: town-side windows only guessed; the office bay is square on the drawing; ridge cresting left off; the small express room and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(100), 0, 0]) mirror([1, 0, 0]) {
half_hip(-5.5, 54, 58, -5.5, 35, 13, 0.52);    // freight end
}
depot(blocks = [[0, 57, 0, 24, 16.57, 0.65, 3, 5.5, 0], [57, 43, 0, 24, 15.8, 0.52, 5, 0, 0]],
      pavs   = [],
      wins   = [[50.67, 1, 3.2, 6.4, 4.4], [15.11, 1, 3.2, 6.4, 4.4], [50, 0, 3.2, 6.4, 4.4], [38, 0, 3.2, 6.4, 4.4], [26, 0, 3.2, 6.4, 4.4], [14, 0, 3.2, 6.4, 4.4], [6, 0, 3.2, 6.4, 4.4], [8, 2, 3.2, 6.4, 4.4], [17, 2, 3.2, 6.4, 4.4], [12, 3, 6, 2.2, 8.4, 1]],
      doors  = [[41.56, 1, 3.4, 8.4, 0], [5.78, 1, 3.4, 8.4, 0], [78.44, 1, 7.2, 8.6, 2, 1], [78.44, 0, 7.2, 8.6, 2, 1]],
      bays   = [[27.78, 1, 9.4, 3, 0]],
      chims  = [[56, 12, 26], [22, 12, 32.6]],
      plat   = [-8, 116, 14, 0.4],
      rooms  = [[0, 12.5, 4], [12.5, 23.5, 1], [36, 21, 0]]);
