// =====================================================================
//  MILWAUKEE ROAD - MILES CITY, MONTANA ROUNDHOUSE AND TURNTABLE (about 1907-08) - FIRST SHAPE
//  Rib Side Works, ST-16 (22 Dec 2026).  HAND-BUILT.  REV 2 (Research Library pass, 22 Dec 2026): 19 stalls.
//  KNOWN: Miles City became the Milwaukee's eastern Montana division point in 1907 with offices,
//   machine shops and a roundhouse northeast of Main Street (Montana Historic Landscape);
//   "Miles City Shops" appear in every Employes' Magazine 1913-1920 (Musselshell Division and
//   Miles City Shop notes: machinists, boilermakers, erecting shop).  Some shop buildings remain.
//  REV 2: "The railroad shops consist of three large buildings and a 19-stall round house, involving a
//   cost of more than $100,000" (Montana Bureau of Agriculture, 11th biennial report, 1908, in the
//   MRA folders); AR 1943: terminal enlarged - 150-ton skip-hoist coaling station, two sand towers,
//   two cinder pits (not drawn).
//  ESTIMATE: 110 ft deep, frame with brick-lined walls like Harlowton, 90 ft table,
//   colours (RSW default grays).  The machine shop and other shop buildings are not drawn.
//  Switches ROOF, INTERIOR.  SCALE 29 / 48 / 87.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
// ---- roundhouse helper (stalls fan toward -y from a turntable at the origin)
module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / 4 : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / 4 : a0]) ft(r1) * [sin(a), -cos(a)]]);
// stalls [[first_angle, count, depth, wall_h_in, wall_h_out]], R0 inner radius, DA spacing, DW door width
module roundhouse(STALLS, R0, DA, DW = 12, DH = 17, TT = 45) {
    for (g = STALLS) let (a_lo = g[0] - DA / 2, a_hi = g[0] + (g[1] - 0.5) * DA, R1 = R0 + g[2], H0 = g[3], H1 = g[4]) {
        paint("walls") difference() {
            union() { sector(R1 - 0.75, R1, a_lo, a_hi, 0, H1); sector(R0, R0 + 0.75, a_lo, a_hi, 0, H0);
                      for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.4), -ft(R1), 0]) cube([ft(0.8), ft(R1 - R0), ft(max(H0, H1))]); }
            for (i = [0 : g[1] - 1]) rotate(g[0] + i * DA) translate([-ft(DW / 2), -ft(R0 + 2), 0]) cube([ft(DW), ft(4), ft(DH)]);
            for (i = [0 : g[1] - 1]) rotate(g[0] + i * DA) translate([-ft(2.5), -ft(R1 + 1), ft(5)]) cube([ft(5), ft(3), ft(6)]);
        }
        if (ROOF) {
            paint("roof") hull() { sector(R0 - 2, R0 - 1.9, a_lo - 0.2, a_hi + 0.2, H0, 0.5); sector(R1 + 1.5, R1 + 1.6, a_lo - 0.2, a_hi + 0.2, H1 - 0.3, 0.5); }
            paint("chimney") for (i = [0 : g[1] - 1]) rotate(g[0] + i * DA) translate([-ft(1), -ft(R0 + 22), 0]) cube([ft(2), ft(2), ft(H0 + 3)]);
        }
        paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
        if (INTERIOR) {
            paint("doors") for (i = [0 : g[1] - 1]) rotate(g[0] + i * DA) translate([-ft(2), -ft(R0 + g[2] - 10), ft(0.3)]) cube([ft(4), ft(g[2] - 16), ft(0.05)]);   // pits
            paint("trim") for (i = [0 : g[1] - 1], s = [-1, 1]) rotate(g[0] + i * DA) translate([ft(s * 2.4) - ft(0.15), -ft(R0 + g[2] - 2), ft(0.3)]) cube([ft(0.3), ft(g[2]), ft(0.3)]);   // rails
            paint("doors") rotate(a_lo + 1.5) translate([-ft(2), -ft(R1 - 3), 0]) cube([ft(10), ft(2.5), ft(3)]);   // workbench
        }
    }
    paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
    paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
    paint("trim") for (s = [-1, 1]) translate([ft(s * 6) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(3)]);   // deck-girder table
    paint("trim") for (i = [0 : 5]) rotate(i * 60) translate([ft(TT) - ft(0.5), 0, 0]) cube([ft(0.5), ft(0.5), ft(0.5)]);
}
roundhouse([[-67.5, 19, 110, 20, 16]], 100, 7.5, 12, 17, 45);   // 19 stalls (1908 state report)
