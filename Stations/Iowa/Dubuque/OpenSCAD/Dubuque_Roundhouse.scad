// =====================================================================
//  MILWAUKEE ROAD - DUBUQUE, IOWA SHOPS ROUNDHOUSE (1871 brick, enlarged 1902) - FIRST SHAPE
//  Rib Side Works, ST-13 (big-station batch, 22 Dec 2026).  HAND-BUILT, simple; uses the depot builder's paints.
//
//  KNOWN (Encyclopedia Dubuque, "Milwaukee Railroad Shops", web, marked): red-brick roundhouse built
//   1871 that could take 24 engines; roundhouse annex 1902; power plant and blacksmith shop 1903; coal
//   chute 1905; the shops north of 17th Street covered about 50 acres (1906), closed 1929 except a small
//   engine crew, new office 1935, closed for good about 1954.  Employes' Magazine 1913-1920: new
//   machines (Jul 1913), "the new roundhouse" (Jul 1915), Dubuque Shops correspondents.
//  ESTIMATE: everything about the shape - 24 stalls at 7.5 deg, 85 ft stalls, 80 ft turntable, wall
//   heights, brick colour; the shop buildings, power house and coal chute are NOT drawn.
//  Interior: pits, rails, smoke jacks, a workbench.  Switches ROOF, INTERIOR.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 40;                          // turntable radius (80 ft table) ESTIMATE
N = 24; A0 = -86.25; DA = 7.5;    // 24 stalls (Encyclopedia Dubuque), spacing ESTIMATE
R0 = 60; R1 = 145;                // inner and outer wall radius
H0 = 18; H1 = 14;                 // inner and outer wall heights

module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / 4 : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / 4 : a0]) ft(r1) * [sin(a), -cos(a)]]);
a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
// walls: outer, inner (with door openings), ends
paint("brick") difference() {
    union() { sector(R1 - 0.75, R1, a_lo, a_hi, 0, H1); sector(R0, R0 + 0.75, a_lo, a_hi, 0, H0);
              for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.4), -ft(R1), 0]) cube([ft(0.8), ft(R1 - R0), ft(H1)]); }
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(6.5), -ft(R0 + 2), 0]) cube([ft(13), ft(4), ft(16)]);
    for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R1 + 1), ft(5)]) cube([ft(4), ft(3), ft(6)]);   // back windows
}
paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([s > 0 ? 0 : -ft(6.5), -ft(R0 + 1.8), 0]) rotate(s * 70) translate([s > 0 ? 0 : 0, 0, 0]) cube([ft(6.5), ft(0.25), ft(15.5)]);
if (ROOF) {
    paint("roof") for (i = [0 : N - 1]) let (a = A0 + i * DA) hull() { sector(R0 - 2, R0 - 1.9, a - DA / 2 - 0.05, a + DA / 2 + 0.05, H0, 0.5); sector(R1 + 1.5, R1 + 1.6, a - DA / 2 - 0.05, a + DA / 2 + 0.05, H1 - 0.3, 0.5); }   // one slab per stall
    paint("chimney") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1), -ft(R0 + 22), 0]) cube([ft(2), ft(2), ft(H0 + 4)]);   // smoke jacks
}
paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
if (INTERIOR) {
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R0 + 70), ft(0.3)]) cube([ft(4), ft(64), ft(0.05)]);   // pits (dark)
    paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R0 + 88), ft(0.3)]) cube([ft(0.3), ft(88), ft(0.3)]);   // rails
    paint("doors") rotate(a_lo + 2) translate([-ft(2), -ft(R1 - 3), 0]) cube([ft(10), ft(2.5), ft(3)]);   // workbench
}

// turntable pit and through-truss bridge (1974 photo)
paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
paint("trim") for (s = [-1, 1]) translate([ft(s * 5.5) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(3)]);   // deck girders
