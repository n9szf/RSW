// =====================================================================
//  MILWAUKEE ROAD - MANNING, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 115, built in 1914 (MPL MilwRoad 6286).
//  Source: MPL MilwRoad 6286, album sheet 115, built in 1914 (company drawing, private reference).
//  Rev 1 is kept as Notes/Manning_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the sheet cuts the long freight room short, so its two pairs of doors are placed by eye; the coal room and toilets not drawn; colours.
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
translate([ft(154.4), 0, 0]) mirror([1, 0, 0]) {
half_hip(-4.2, 108, 113, -4.2, 32.5, 13.2, 0.49);    // freight and baggage end
}
depot(blocks = [[0, 57, 0, 24.1, 15.38, 0.52, 3, 4.2, 0], [57, 97.4, 0, 24.1, 15.3, 0.49, 5, 0, 0], [24.7, 17, -4, 5, 12.8, 0, 5, 0, 0]],
      pavs   = [],
      wins   = [[53.04, 1, 3.3, 6.3, 4.4], [13.26, 1, 3.3, 6.3, 4.4], [6.74, 1, 3.3, 6.3, 4.4], [53.4, 0, 3.3, 6.3, 4.4], [45.4, 0, 3.3, 6.3, 4.4], [19.4, 0, 3.3, 6.3, 4.4], [12.4, 0, 3.3, 6.3, 4.4], [5.4, 0, 3.3, 6.3, 4.4], [37.4, 0, 2.6, 4, 6.4, 2], [28.9, 0, 2.6, 4, 6.4, 2], [6.3, 2, 3.4, 6.3, 4.4], [17.8, 2, 3.4, 6.3, 4.4], [12, 3, 5, 2.2, 8.6, 1]],
      doors  = [[43.48, 1, 3.4, 8.2, 0], [22.17, 1, 3.4, 8.2, 0], [70.65, 1, 5.6, 8.6, 1, 1], [102.8, 1, 6, 8.6, 1, 1], [137.4, 1, 6, 8.6, 1, 1], [137.4, 0, 6, 8.6, 1, 1], [102.8, 0, 6, 8.6, 1, 1], [74.4, 0, 5.6, 8.6, 1, 1]],
      bays   = [[32.83, 1, 12.6, 3.4, 0]],
      chims  = [[57.8, 12, 26.5], [25.8, 12, 28.4]],
      plat   = [-7.6, 170, 14, 0.4],
      rooms  = [[0, 24.7, 0], [24.7, 17, 1], [41.7, 15.3, 4]]);
