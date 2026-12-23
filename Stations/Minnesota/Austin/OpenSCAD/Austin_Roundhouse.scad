// =====================================================================
//  MILWAUKEE ROAD - AUSTIN, MINNESOTA ROUNDHOUSE AND MACHINE SHOP (era about 1918)
//  Rib Side Works, ST-25 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple, using the
//  depot builder's paints so the GLB is in colour.
//
//  KNOWN
//   - ICC valuation photos 1918 (MPL MilwRoad 7415, 7420 - public domain, ICC Minnesota 9): brick
//     roundhouse with tall square smoke jacks and big multi-pane windows, a gabled brick building beside it,
//     coal plant (7416) and power house (7419) with a tall stack, water tank.
//   - Austin's roundhouse had 20 stalls and was torn down in 1955 (Austin Daily Herald, 14 Oct 2017).
//   - Employes' Magazine 1913-1914: Austin shops being enlarged (1913), heavy repairs in the roundhouse,
//     first flue and side-sheet work at the Austin shops, a roundhouse foreman and shop foreman.
//
//  ESTIMATE: stall spacing 7 degrees, 90 ft stalls, 85 ft turntable, wall heights, the machine shop 60 x 150 ft and its place, power house and stack, colours (red-brown brick).
//  Interior: pits in every stall, rails, smoke jacks, workbench; machine shop with two lathes and a work pit.
//  Switches: ROOF (false = look in), INTERIOR (default true).  SCALE 29 G, 48 O, 87 HO.
//  Turntable centre at the origin; stalls fan toward -y.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E4A36";
ROOF = true; INTERIOR = true;
TT = 42.5; N = 20; DA = 7; A0 = -(N - 1) * DA / 2;
R0 = TT + 25; R1 = R0 + 90; H0 = 20; H1 = 16; WP = "brick";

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
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R0 + 70), ft(0.3)]) cube([ft(4), ft(70 - 6), ft(0.05)]);
    paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.4) - ft(0.15), -ft(R1 - 2), ft(0.3)]) cube([ft(0.3), ft(R1 - 2 - TT), ft(0.3)]);
    paint("doors") rotate(a_lo + DA / 2) translate([-ft(2), -ft(R1 - 3), 0]) cube([ft(10), ft(2.5), ft(3)]);
}
// turntable pit and deck girder bridge
paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
paint("trim") { for (s = [-1, 1]) translate([ft(s * 4) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(4)]);
                translate([-ft(3), -ft(TT), ft(4)]) cube([ft(6), ft(2 * TT), ft(0.3)]); }
// machine shop (gabled brick, 1918 photo) beside the house, and the power house with its stack - ESTIMATE
module shop() {
    x0 = 150; y0 = -190; L = 60; W = 150; H = 26;
    paint("brick") difference() { fbox(x0, y0, 0, L, W, H); if (INTERIOR) fbox(x0 + 1, y0 + 1, 0.3, L - 2, W - 2, H + 1);
        for (y = [y0 + 8 : 14 : y0 + W - 8], s = [0, 1]) fbox(s ? x0 + L - 1.5 : x0 - 0.5, y, 5, 2, 9, 14);
        fbox(x0 + L / 2 - 8, y0 + W - 2, 0.3, 16, 4, 18); }
    paint("glass") for (y = [y0 + 8 : 14 : y0 + W - 8], s = [0, 1]) fbox(s ? x0 + L - 0.6 : x0 - 0.2, y, 5, 0.1, 9, 14);
    if (ROOF) paint("roof") for (s = [0, 1]) hull() { fbox(s ? x0 + L / 2 : x0 - 1.5, y0 - 1, H - 0.9, L / 2 + 1.5, W + 2, 0.4); fbox(x0 + L / 2 - 0.2, y0 - 1, H + L / 2 * 0.5, 0.4, W + 2, 0.4); }
    if (ROOF) paint("brick") for (y = [y0, y0 + W - 1]) translate([ft(x0), ft(y + 1), ft(H)]) rotate([90, 0, 0]) linear_extrude(ft(1)) polygon([[0, 0], [ft(L), 0], [ft(L / 2), ft(L / 2 * 0.5)]]);
    if (INTERIOR) { paint("trim") for (y = [y0 + 20 : 30 : y0 + W - 30]) fbox(x0 + 6, y, 0.3, 4, 12, 4);
                    paint("doors") fbox(x0 + 28, y0 + 10, 0.3, 4, W - 20, 0.05);
                    paint("trim") for (s = [-1, 1]) fbox(x0 + 30 + s * 2.4, y0 + 2, 0.3, 0.3, W, 0.3); }
    paint("brick") fbox(x0 + 70, y0 + 40, 0, 40, 30, 22);                                                  // power house
    paint("chimney") translate([ft(x0 + 100), ft(y0 + 55), 0]) cylinder(r = ft(4), h = ft(110), $fn = 24); // stack
}
shop();
