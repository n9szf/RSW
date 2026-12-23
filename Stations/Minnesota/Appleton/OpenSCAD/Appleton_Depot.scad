// =====================================================================
//  MILWAUKEE ROAD - APPLETON, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1914 (the company sheet says "Built in 1914"); the first depot was two-storey.
//  Plan: album sheet 103, built in 1914 (MPL MilwRoad 6274).
//  Source: MPL MilwRoad 6274, album sheet 103, built in 1914 (company drawing, private reference).
//  Rev 1 is kept as Notes/Appleton_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: town-side openings partly read from the floor plan; the coal and boiler rooms not drawn; colours.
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
translate([ft(142), 0, 0]) mirror([1, 0, 0]) {
half_hip(-4.5, 88, 95, -4.5, 33, 13.8, 0.44);    // freight end
}
depot(blocks = [[0, 63, -2, 28, 16.09, 0.51, 3, 4.5, 0], [63, 79, 0, 24, 15.8, 0.44, 5, 0, 0], [24.9, 22.3, -5.5, 4, 13, 0, 5, 0, 0]],
      pavs   = [],
      wins   = [[59.2, 1, 3.3, 6.5, 4.6], [45.4, 1, 3.3, 6.5, 4.6], [13.35, 1, 3.3, 6.5, 4.6], [5.56, 1, 3.3, 6.5, 4.6], [117.74, 1, 6, 2.2, 9.4, 1], [105.05, 1, 6, 2.2, 9.4, 1], [58, 0, 3.3, 6.5, 4.6], [52, 0, 3.3, 6.5, 4.6], [21, 0, 3.3, 6.5, 4.6], [15, 0, 3.3, 6.5, 4.6], [8, 0, 3.3, 6.5, 4.6], [41, 0, 2.6, 4, 6.4, 2], [31, 0, 2.6, 4, 6.4, 2], [4, 2, 3.3, 6.5, 4.6], [12, 2, 3.3, 6.5, 4.6], [20, 2, 3.3, 6.5, 4.6], [12, 3, 6, 2.2, 9.4, 1]],
      doors  = [[52.3, 1, 3.4, 8.4, 0], [21.37, 1, 3.4, 8.4, 0], [131.09, 1, 6.2, 9.2, 1, 1], [92.37, 1, 6.2, 9.2, 1, 1], [78.79, 1, 6.2, 9.2, 1, 1], [131.09, 0, 6.2, 9.2, 1, 1], [104.39, 0, 6.2, 9.2, 1, 1]],
      bays   = [[34.94, 1, 12.2, 3.5, 0]],
      chims  = [[64.5, 12, 27.5], [26.5, 12, 30]],
      plat   = [-8, 158, 14, 0.4],
      rooms  = [[0, 25.2, 0], [25.2, 20, 1], [45.2, 17.8, 4]]);
