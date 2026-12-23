// =====================================================================
//  MILWAUKEE ROAD - HARLOWTON, MONTANA ROUNDHOUSE AND TURNTABLE (1907-08, with the 1916 electric bays)
//  Rib Side Works, ST-17 (22 Dec 2026).  HAND-BUILT FIRST SHAPE.
//  KNOWN (NRHP 88001024): begun 1907 with 12 bays 110 ft deep, 90 ft turntable, 55 ft apron, stall
//   doors 12 x 18 ft, 165 ft along the inner curve, 315 ft along the outer wall; bays 13-17 added
//   1916 for the electric engines, 129 ft deep, turntable enlarged to 107 ft; taller roof with
//   6-light clerestory over bays 15-16; concrete foundation, timber frame (12 x 12 posts,
//   8 x 16 roof beams), interior walls lined with brick, 4 in beveled siding outside, 6-light
//   windows in groups of six, double doors about 18 ft tall, overhead crane in bay 15.
//   Bays 1-8, the machine shop, engine men's room, store, blacksmith shop, boiler room, power
//   house and shop lunchroom on the east end were torn down in the early 1950s (not drawn).
//  ERA about 1917: all 17 bays, 107 ft table; the 1930/1932 stall lengthenings not drawn.
//  ESTIMATE: 7.5 degree stall spacing, wall heights, colours (RSW default grays), pits, benches.
//  Switches ROOF, INTERIOR.  Turntable at the origin, stalls fan toward -y.  SCALE 29 / 48 / 87.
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
// 12 original bays (110 ft) then 5 electric bays (129 ft); the inner wall at 108 ft gives 165 ft of curve
roundhouse([[-60, 12, 110, 20, 16], [30, 2, 129, 20, 16], [45, 2, 129, 26, 22], [60, 1, 129, 20, 16]], 108, 7.5, 12, 18, 53.5);
// clerestory windows over bays 15-16 (NRHP)
paint("glass") for (a = [43, 47, 51]) rotate(a) translate([-ft(3), -ft(200), ft(22.5)]) cube([ft(6), ft(0.2), ft(2.5)]);
if (INTERIOR) paint("trim") rotate(48.75) translate([-ft(8), -ft(200), ft(20)]) cube([ft(16), ft(1), ft(1)]);   // overhead crane, bay 15
