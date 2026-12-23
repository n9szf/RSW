// =====================================================================
//  MILWAUKEE ROAD - MONTEVIDEO, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheets 41 and 42, drawing A-357, 21 January 1901 (MPL MilwRoad 6212-6213).
//  Source: MPL MilwRoad 6212-6213, album sheets 41 and 42, drawing A-357, 21 January 1901 (company drawing, private reference).
//  Rev 1 is kept as Notes/Montevideo_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: ridge cresting and the band of upright boards left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#8E4A36";
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(76), 0, 0]) mirror([1, 0, 0]) {
half_hip(82, 34, 30, -6, 36, 12.4, 0.51);    // smoking room and baggage room
}
depot(blocks = [[31.8, 44.2, 0, 24, 16.12, 0.62, 3, 6, 0], [-0, 31.8, 0, 24, 15.4, 0.51, 5, 0, 0], [31, 15, -4, 5, 12.6, 0, 5, 0, 0]],
      pavs   = [],
      wins   = [[68.59, 1, 3.4, 6.6, 4.6], [58.08, 1, 3.4, 6.6, 4.6], [50.45, 1, 3.4, 6.6, 4.6], [26.88, 1, 3.4, 6.6, 4.6, 1], [19.25, 1, 3.4, 6.6, 4.6, 1], [68.4, 0, 3.4, 6.6, 4.6], [54.6, 0, 3.4, 6.6, 4.6], [41.2, 0, 3, 6, 4.6, 2], [36, 0, 3, 6, 4.6, 2], [25.3, 0, 3.4, 6.6, 4.6, 1], [21, 0, 3.4, 6.6, 4.6, 1], [10.3, 0, 6, 2.2, 8.4, 1], [6.7, 3, 3.4, 6.6, 4.6], [16.7, 3, 3.4, 6.6, 4.6], [12, 2, 6, 2.2, 8.4, 1]],
      doors  = [[54.21, 1, 3.3, 8.4, 0], [23.12, 1, 3.3, 8.4, 0, 1], [10.51, 1, 6, 9, 1, 1]],
      bays   = [[38.6, 1, 14, 3.8, 0]],
      chims  = [[75.3, 12, 27.6], [32.2, 12, 27.6]],
      plat   = [-8, 92, 14, 0.4],
      rooms  = [[0, 13.9, 1], [13.9, 30.3, 0]]);
