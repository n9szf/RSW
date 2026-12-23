// =====================================================================
//  MILWAUKEE ROAD - CANTON, SD DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 64, drawing B-120, 5 July 1907 (MPL MilwRoad 6236).
//  Source: MPL MilwRoad 6236, album sheet 64, drawing B-120, 5 July 1907 (company drawing, private reference).
//  Rev 1 is kept as Notes/Canton_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the depot stood between two main tracks; the side on the Sioux City & Dakota track is used as the track side here, so the office bay is on the far side; the lattice sash is drawn plain; the lunch counter and kitchen not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(200), 0, 0]) mirror([1, 0, 0]) {
half_hip(206.5, 62, 58, -6.5, 37, 13, 0.4);    // lunch room, pavilion and baggage rooms under one roof
}
depot(blocks = [[124, 76, 0, 24, 16.25, 0.5, 3, 6.5, 0], [74, 50, 0, 24, 15.6, 0.4, 5, 0, 0], [0, 42, 0, 24, 15.6, 0.4, 5, 0, 0]],
      pavs   = [[42, 32, 0, 24, 15.6, 0.4, 5, 0, 2, 2]],
      wins   = [[193, 1, 6.2, 6.3, 4], [182, 1, 6.2, 6.3, 4], [164, 1, 6.2, 6.3, 4], [153, 1, 6.2, 6.3, 4], [134, 1, 6.2, 6.3, 4], [112, 1, 6.2, 6.3, 4, 1], [98, 1, 6.2, 6.3, 4, 1], [86, 1, 3.2, 6.3, 4, 1], [193, 0, 6.2, 6.3, 4], [182, 0, 6.2, 6.3, 4], [140, 0, 6.2, 6.3, 4], [130, 0, 6.2, 6.3, 4], [116, 0, 3.2, 6.3, 4, 1], [106, 0, 3.2, 6.3, 4, 1], [96, 0, 3.2, 6.3, 4, 1], [6.5, 3, 6, 6.3, 4], [17.5, 3, 6, 6.3, 4]],
      doors  = [[172.38, 1, 3.4, 8, 0], [142.27, 1, 3.4, 8, 0], [120.99, 1, 3.4, 8, 0, 1], [32.04, 1, 6.2, 8.4, 1, 2], [21.27, 1, 6.2, 8.4, 1, 2], [172.38, 0, 3.4, 8, 0], [142.27, 0, 3.4, 8, 0], [32.04, 0, 6.2, 8.4, 1, 2], [21.27, 0, 6.2, 8.4, 1, 2]],
      bays   = [[157.5, 0, 11, 4, 0]],
      chims  = [[85, 12, 27.6]],
      plat   = [-8, 216, 12, 0.4],
      rooms  = [[0, 21.5, 4], [21.5, 22, 1], [43.5, 32.5, 0]]);
