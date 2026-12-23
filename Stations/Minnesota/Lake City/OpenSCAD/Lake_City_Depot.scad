// =====================================================================
//  MILWAUKEE ROAD - LAKE CITY, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 23, 17 September 1899 (with sheets 135 and 136, MPL 6306-6307) (MPL MilwRoad 6195).
//  Source: MPL MilwRoad 6195, album sheet 23, 17 September 1899 (with sheets 135 and 136, MPL 6306-6307) (company drawing, private reference).
//  Rev 1 is kept as Notes/Lake_City_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the turret is eight-sided on the drawing and square here; ridge cresting and the band of upright boards left off; the toilets behind the office not drawn; colours.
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
translate([ft(144), 0, 0]) mirror([1, 0, 0]) {
half_hip(12, 84, 88, -6.5, 37, 11.8, 0.5);    // the lower roof over the pavilion
}
depot(blocks = [[0, 80, 0, 24, 17.8, 0.92, 0, 6.5, 0], [120, 24, 0, 24, 17.3, 0.84, 0, 6.5, 0], [34.2, 12.4, 13, 11.5, 22.9, 2.1, 0, 1.2, 0]],
      pavs   = [[80, 40, 0, 24, 15.1, 0.5, 5, 0, 3, 2]],
      wins   = [[75.1, 1, 3.2, 6.3, 4], [64.69, 1, 3.2, 6.3, 4], [16.84, 1, 3.2, 6.3, 4], [5.54, 1, 3.2, 6.3, 4], [140.23, 1, 3, 6.3, 4, 1], [124.73, 1, 3, 6.3, 4, 1], [75, 0, 3.2, 6.3, 4], [65, 0, 3.2, 6.3, 4], [20, 0, 3.2, 6.3, 4], [9, 0, 3.2, 6.3, 4], [140, 0, 3, 6.3, 4, 1], [124.5, 0, 3, 6.3, 4, 1], [40.4, 1, 4.5, 3, 14.8, 2], [6.5, 2, 3.2, 6.3, 4], [17.5, 2, 3.2, 6.3, 4]],
      doors  = [[54.06, 1, 3.4, 8.2, 0], [27.25, 1, 3.4, 8.2, 0], [132.26, 1, 6, 8.4, 1, 1], [53.39, 0, 3.4, 8.2, 0], [27.47, 0, 3.4, 8.2, 0], [131.82, 0, 6, 8.4, 1, 1]],
      bays   = [[40.4, 1, 14, 4, 0]],
      chims  = [[143.4, 12, 28.5], [79.6, 12, 28.8], [0.6, 12, 29.5]],
      plat   = [-8, 160, 14, 0.4],
      rooms  = [[0, 32.5, 4], [32.5, 15, 1], [47.5, 32.5, 0]]);
