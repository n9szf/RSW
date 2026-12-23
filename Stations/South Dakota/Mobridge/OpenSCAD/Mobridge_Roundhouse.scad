// =====================================================================
//  MILWAUKEE ROAD - MOBRIDGE, S.D. ROUNDHOUSE, TURNTABLE, COAL ELEVATOR AND WATER TANK (first shapes)
//  Rib Side Works, ST-10 (22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple.
//  KNOWN: Mobridge roundhouse with machine shop and car shop; brick lining (Employes' Magazine Jun 1919:
//   "brick lining of Mobridge roundhouse is loosened up"); turntable with a cinder approach track (Jun 1919);
//   roundhouse foreman, electrician, machinists 1914-17.  Yard photo about 1910 (Huettner, Mobridge): steel
//   frame coal elevator under construction, water tank, tall stack.  Roundhouse later replaced by a wye
//   (1967/69 USGS map, web); coal tower and water tower still stand (satellite, web).
//  ESTIMATE: stall count 12, 7.5 deg spacing, 90 ft stalls, 85 ft turntable, brick walls (brick lining
//   could mean a frame house lined with brick - TDQ), heights, coal elevator and tank sizes and places.
//  Interior: pits, rails, smoke jacks, bench.  Switches ROOF, INTERIOR.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 42.5; N = 12; A0 = -41.25; DA = 7.5; R0 = 66; R1 = 156; H0 = 20; H1 = 15; RH_WALL = "brick";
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

// coal elevator (steel frame, about 1910 photo) and water tank, beside the turntable lead - ESTIMATE
paint("trim") translate([ft(70), ft(20), 0]) {
    for (x = [0, 24], y = [0, 30]) translate([ft(x), ft(y), 0]) cube([ft(1.2), ft(1.2), ft(62)]);
    for (z = [14, 30, 46, 60]) { translate([0, 0, ft(z)]) cube([ft(25.2), ft(1), ft(1)]); translate([0, ft(30), ft(z)]) cube([ft(25.2), ft(1), ft(1)]);
                                 translate([0, 0, ft(z)]) cube([ft(1), ft(31.2), ft(1)]); translate([ft(24), 0, ft(z)]) cube([ft(1), ft(31.2), ft(1)]); }
}
paint("walls") translate([ft(73), ft(23), ft(40)]) cube([ft(19), ft(25), ft(24)]);          // bins (later clad)
paint("roof") translate([ft(72), ft(22), ft(64)]) cube([ft(21), ft(27), ft(1)]);
paint("trim") translate([ft(-60), ft(30), 0]) { for (a = [0 : 90 : 270]) rotate(a) translate([ft(10), 0, 0]) cylinder(r = ft(0.6), h = ft(30), $fn = 8); }
paint("walls") translate([ft(-60), ft(30), ft(30)]) cylinder(r = ft(12), h = ft(16), $fn = 32);   // water tank
paint("roof") translate([ft(-60), ft(30), ft(46)]) cylinder(r1 = ft(12.5), r2 = ft(1), h = ft(5), $fn = 32);
