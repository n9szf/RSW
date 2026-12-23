// =====================================================================
//  MILWAUKEE ROAD - FARIBAULT, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (second lot, five stations).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7411, ICC valuation photograph, 1918.
//  Rev 1 is kept as Notes/Faribault_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E4A36";   // ESTIMATE brick red
COL_PLAT = "#9A948A";
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// an eight-sided tower standing in the roof; m = wall colour, lou = height of the openings near the top
module tower8(cx, cy, a, z0, z1, h, m = "walls", lou = 2.6) if (DEPOT_ROOF) translate([ft(cx), ft(cy), 0]) rotate([0, 0, 22.5]) { R = a / cos(22.5);
    paint(m) translate([0, 0, ft(z0)]) cylinder(r = ft(R), h = ft(z1 - z0), $fn = 8);
    paint("trim") { translate([0, 0, ft(z1 - 0.5)]) cylinder(r = ft(R + 0.5), h = ft(0.5), $fn = 8); translate([0, 0, ft(z1 - lou - 1.4)]) cylinder(r = ft(R + 0.2), h = ft(0.4), $fn = 8); }
    paint("roof") translate([0, 0, ft(z1)]) cylinder(r1 = ft(R + 1.2), r2 = ft(0.2), h = ft(h), $fn = 8);
    paint("trim") for (q = [0 : 45 : 315]) rotate([0, 0, q - 22.5]) translate([ft(a - 0.1), -ft(a * 0.33), ft(z1 - lou - 0.8)]) cube([ft(0.2), ft(a * 0.66), ft(lou)]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(90), 0, 0]) mirror([1, 0, 0]) {
half_hip(95.5, 38, 36, -3.5, 35, 10.3, 0.52);    // the lower end
tower8(18.5, 20.5, 5.2, 12, 25.6, 11, "walls", 2.4); tower8(15.4, 14, 2.6, 18, 27.2, 7, "walls", 1.8);
paint("trim") fbox(17, 13.9, 24.6, 22, 0.2, 0.8);    // ridge cresting
}
depot(blocks = [[34, 56, 0, 28, 14.5, 0.76, 0, 5.5, 2], [0, 34, 2, 24, 13.3, 0.52, 5, 0, 2], [41, 9, 16, 9, 20.6, 0.8, 0, 0.9, 0]],
      pavs   = [],
      wins   = [[86, 1, 3.2, 4.8, 4.2], [63, 1, 3.2, 4.8, 4.2], [56, 1, 3.2, 4.8, 4.2], [44, 1, 3.2, 4.8, 4.2], [83, 0, 3.2, 4.8, 4.2], [70, 0, 3.2, 4.8, 4.2], [57, 0, 3.2, 4.8, 4.2], [42, 0, 3.2, 4.8, 4.2], [8, 3, 3.2, 4.8, 4.2], [20, 3, 3.2, 4.8, 4.2], [29, 1, 2.8, 4, 5, 1], [5, 1, 2.8, 4, 5, 1], [28, 0, 2.8, 4, 5, 1], [6, 0, 2.8, 4, 5, 1], [14, 2, 3.2, 4.8, 4.2, 1]],
      doors  = [[80, 1, 3.2, 7.6, 0], [49.7, 1, 3.2, 7.6, 0], [50, 0, 3.2, 7.6, 0], [17, 1, 6.4, 7.8, 1, 1], [17, 0, 6.4, 7.8, 1, 1]],
      bays   = [[71.5, 1, 10, 2.6, 0]],
      chims  = [[61.5, 15, 35], [62.7, 15, 35]],
      plat   = [-10, 110, 16, 0.4],
      rooms  = [[0, 31, 0], [31, 12, 1], [43, 13, 4]]);
