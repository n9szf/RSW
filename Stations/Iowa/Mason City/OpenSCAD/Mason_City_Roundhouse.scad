// =====================================================================
//  MILWAUKEE ROAD - MASON CITY, IOWA ROUNDHOUSE AND TURNTABLE (first shape, era about 1950)
//  Rib Side Works, ST-20 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple, using the
//  depot builder's paints so the GLB is in colour.
//
//  KNOWN
//   - Mason City was headquarters of the Iowa & Dakota Division from the 1870s (1883 History of Mason City);
//     car shops foreman 1880.  Roundhouse foremen named in the Employes' Magazine 1914.  The turntable
//     still exists south of the depot (towns-and-nature blog, 2021, satellite); a 1957 USGS aerial shows
//     the yard and roundhouse.
//
//  ESTIMATE: EVERYTHING: 12 stalls, 7.5 degree spacing, 85 ft stalls, 85 ft turntable, brick walls (could be frame), heights, colours. No photo of the roundhouse itself was found.
//  Interior: pits in every stall, rails, smoke jacks, workbench.
//  Switches: ROOF (false = look in), INTERIOR (default true).  SCALE 29 G, 48 O, 87 HO.
//  Turntable centre at the origin; stalls fan toward -y.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E4A36";
ROOF = true; INTERIOR = true;
TT = 42.5; N = 12; DA = 7.5; A0 = -(N - 1) * DA / 2;
R0 = TT + 25; R1 = R0 + 85; H0 = 20; H1 = 16; WP = "brick";

module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / 6 : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / 6 : a0]) ft(r1) * [sin(a), -cos(a)]]);
a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
paint(WP) difference() {
    union() { sector(R1 - 1, R1, a_lo, a_hi, 0, H1); sector(R0, R0 + 1, a_lo, a_hi, 0, H0);
              for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.5), -ft(R1), 0]) cube([ft(1), ft(R1 - R0), ft(H1)]); }
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(6.5), -ft(R0 + 2), 0]) cube([ft(13), ft(4), ft(17)]);
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(3), -ft(R1 + 1), ft(4)]) cube([ft(6), ft(3), ft(9)]);
}
paint("glass") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(3), -ft(R1 - 0.5), ft(4)]) cube([ft(6), ft(0.1), ft(9)]);
paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([s > 0 ? 0 : -ft(6.5), -ft(R0 + 1.8), 0]) rotate(s * 70) cube([ft(6.5), ft(0.25), ft(16.5)]);
if (ROOF) {
    paint("roof") hull() { sector(R0 - 2, R0 - 1.9, a_lo - 0.3, a_hi + 0.3, H0, 0.5); sector(R1 + 1.5, R1 + 1.6, a_lo - 0.3, a_hi + 0.3, H1 - 0.3, 0.5); }
    paint("chimney") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1.2), -ft(R0 + 24), 0]) cube([ft(2.4), ft(2.4), ft(H0 + 3.5)]);
}
paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
if (INTERIOR) {
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R0 + 66), ft(0.3)]) cube([ft(4), ft(66 - 6), ft(0.05)]);
    paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R1 - 2), ft(0.3)]) cube([ft(0.3), ft(R1 - 2 - TT), ft(0.3)]);
    paint("doors") rotate(a_lo + DA / 2) translate([-ft(2), -ft(R1 - 3), 0]) cube([ft(10), ft(2.5), ft(3)]);
}
// turntable pit and deck girder bridge
paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
paint("trim") { for (s = [-1, 1]) translate([ft(s * 4) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(4)]);
                translate([-ft(3), -ft(TT), ft(4)]) cube([ft(6), ft(2 * TT), ft(0.3)]); }

