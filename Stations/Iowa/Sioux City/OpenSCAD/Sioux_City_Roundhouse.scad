// =====================================================================
//  MILWAUKEE ROAD - SIOUX CITY, IOWA ENGINE TERMINAL ROUNDHOUSE AND TURNTABLE (1917-18), first shape
//  Rib Side Works, ST-15 (22 Dec 2026).  HAND-BUILT FIRST SHAPE; builder paints only.
//  KNOWN: Employes' Magazine Oct 1916 - new engine terminal just east of the Sioux River, north of
//   the main track, about 5 1/2 miles west of the depot, on about 50 acres: 90-foot turntable,
//   25-stall roundhouse (as planned), cinder pit, coaling plant, power house, machine and blacksmith
//   shop, car repair shop, water station, sand towers, office; freight yard across the river in
//   South Dakota.  Built 1916-18 (NRHP 100002243, 2018 - Milwaukee Railroad Shops Historic
//   District); later 30 stalls, cut to 6 from 1954 (Wikipedia); six stalls survive as the Sioux City
//   Railroad Museum (3400 Sioux River Rd); masonry (2000 tuck pointing - Heritage Rail Alliance).
//  ESTIMATE: 30 stalls (the 1950s count; the 1916 plan said 25), 6.5 degree spacing, inner radius
//   130 ft, stalls 110 ft deep, heights, brick walls #8E4A36, dark roof; interior pits, rails,
//   smoke jacks, workbench.  Not modelled: shops, power house, coal dock, sand towers.
//  Switches: ROOF (false = look in), INTERIOR.  SCALE 29 / 48 / 87.  Turntable centre at the origin.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 45; N = 30; DA = 6.5; A0 = -(N - 1) * DA / 2;
R0 = 130; R1 = 240; H0 = 22; H1 = 18;
module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / 24 : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / 24 : a0]) ft(r1) * [sin(a), -cos(a)]]);
a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
paint("brick") difference() {
    union() { sector(R1 - 1.2, R1, a_lo, a_hi, 0, H1); sector(R0, R0 + 1.2, a_lo, a_hi, 0, H0);
              for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.6), -ft(R1), 0]) cube([ft(1.2), ft(R1 - R0), ft(H1)]); }
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(6.5), -ft(R0 + 2), 0]) cube([ft(13), ft(4), ft(17)]);
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(3), -ft(R1 + 1), ft(5)]) cube([ft(6), ft(3), ft(8)]);
}
paint("glass") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(3), -ft(R1 - 0.6), ft(5)]) cube([ft(6), ft(0.1), ft(8)]);
paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(6.5), -ft(R0 + 0.4), 0]) cube([ft(13), ft(0.2), ft(16.5)]);   // doors closed
if (ROOF) {
    paint("roof") hull() { sector(R0 - 2, R0 - 1.9, a_lo - 0.2, a_hi + 0.2, H0, 0.5); sector(R1 + 1.5, R1 + 1.6, a_lo - 0.2, a_hi + 0.2, H1 - 0.3, 0.5); }
    paint("chimney") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1.2), -ft(R0 + 25), 0]) cube([ft(2.4), ft(2.4), ft(H0 + 5)]);
}
paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
if (INTERIOR) {
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R0 + 80), ft(0.3)]) cube([ft(4), ft(72), ft(0.05)]);
    paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R0 + 108), ft(0.3)]) cube([ft(0.3), ft(108), ft(0.3)]);
    paint("doors") for (k = [0 : 4]) rotate(a_lo + 4 + k * 40) translate([-ft(4), -ft(R1 - 4), 0]) cube([ft(8), ft(2.5), ft(3)]);
}
// turntable pit (90 ft) and deck girder bridge, radiating tracks to the doors
paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 96); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 96); }
paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 96);
paint("trim") { translate([-ft(5), -ft(TT), 0]) cube([ft(10), ft(2 * TT), ft(1.2)]); translate([-ft(1.5), -ft(1.5), ft(1.2)]) cube([ft(3), ft(3), ft(6)]); }
paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R0 + 1), 0]) cube([ft(0.3), ft(R0 - TT), ft(0.3)]);
