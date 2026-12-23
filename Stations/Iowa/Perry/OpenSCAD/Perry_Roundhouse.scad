// =====================================================================
//  MILWAUKEE ROAD - PERRY, IOWA ROUNDHOUSE (1912-13) AND TURNTABLE (first shape)
//  Rib Side Works, ST-19 (22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple.
//  KNOWN: first roundhouse of eastern Iowa stone east of Seventh St; replaced 1912 by a 30-stall roundhouse,
//   in service 6 a.m. 6 Aug 1913, with a machine shop, blacksmith shop, power house, coal shed and a
//   150,000-gallon tank; fire Oct 1935 ($300,000, eight engines) (The Perry News 12 Oct 2019, web).
//   Roundhouse crew photo 1923 (MPL MRB01519, private).  Gone by the mid-1970s aerial photo (turntable
//   circle left).  Brownfield site "Chicago Milwaukee & Saint Paul Roundhouse", Perry (Iowa DNR 721).
//  ESTIMATE: 30 stalls laid as a near-full circle at 10 deg, 100 ft stalls, brick walls, 90 ft turntable,
//   heights.  Interior: pits, rails, smoke jacks, bench.  Switches ROOF, INTERIOR.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 45; N = 30; A0 = -145; DA = 10; R0 = 70; R1 = 170; H0 = 21; H1 = 16; RH_WALL = "brick";
// ---- generic roundhouse (first shape): stalls fan toward -y from a turntable at the origin
module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / max(4, N) : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / max(4, N) : a0]) ft(r1) * [sin(a), -cos(a)]]);
module roundhouse() {
    a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
    paint(RH_WALL) difference() {
        union() { sector(R1 - 1, R1, a_lo, a_hi, 0, H1); sector(R0, R0 + 1, a_lo, a_hi, 0, H0);
                  for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.5), -ft(R1), 0]) cube([ft(1), ft(R1 - R0), ft(H1)]); }
        for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(6.5), -ft(R0 + 2), 0]) cube([ft(13), ft(4), ft(16)]);
        for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2.5), -ft(R1 + 1), ft(5)]) cube([ft(5), ft(3), ft(6)]);
    }
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([s > 0 ? 0 : -ft(6.5), -ft(R0 + 1.8), 0]) rotate(s * 70) cube([ft(6.5), ft(0.25), ft(15.5)]);
    if (ROOF) {
        paint("roof") for (i = [0 : N - 1]) let (a = A0 + i * DA) hull() {      // one roof panel per stall (a single hull would fill the circle)
            sector(R0 - 2, R0 - 1.9, a - DA / 2 - (i == 0 ? 0.3 : 0), a + DA / 2 + (i == N - 1 ? 0.3 : 0), H0, 0.5);
            sector(R1 + 1.5, R1 + 1.6, a - DA / 2 - (i == 0 ? 0.3 : 0), a + DA / 2 + (i == N - 1 ? 0.3 : 0), H1 - 0.3, 0.5); }
        paint("chimney") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1), -ft(R0 + 22), 0]) cube([ft(2), ft(2), ft(H0 + 4)]);   // smoke jacks
    }
    paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
    if (INTERIOR) {
        paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R0 + (R1 - R0) - 12), ft(0.3)]) cube([ft(4), ft(R1 - R0 - 16), ft(0.05)]);   // pits (dark)
        paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R1 - 2), ft(0.3)]) cube([ft(0.3), ft(R1 - R0 + 2), ft(0.3)]);   // rails
        paint("doors") rotate(a_lo + DA / 3) translate([-ft(2), -ft(R1 - 4), 0]) cube([ft(10), ft(2.5), ft(3)]);   // workbench
    }
    // turntable pit and deck girder bridge
    paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
    paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
    paint("trim") for (s = [-1, 1]) translate([ft(s * 3.5) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(3)]);
    paint("trim") translate([ft(6), ft(TT - 3), 0]) cube([ft(4), ft(4), ft(8)]);   // operator's shanty / tractor
}

roundhouse();
