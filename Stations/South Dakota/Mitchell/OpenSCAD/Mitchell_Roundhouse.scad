// =====================================================================
//  MILWAUKEE ROAD - MITCHELL, S. DAK. ROUNDHOUSE AND TURNTABLE (first shape)
//  Rib Side Works, ST-26 (Tuesday big-station task, 29 Dec 2026).  HAND-BUILT FIRST SHAPE, simple, with a
//  basic interior.  Not cut into print sections.
//  KNOWN: roundhouse from 1884 (NRHS extant-roundhouse survey HRSS-SD-03, via the nightly README); brick walls
//   on a wood frame, 14 + 2 stalls, 75 ft turntable on a Y lead; south-west of W. Railroad St and S. Main St,
//   across the tracks from the depot; taken down 1987, turntable and leads still there in 2015 (NRHS
//   HRSS-SD-03).  Employes' Magazine: two new seventy-foot smokestacks at the roundhouse (Jan 1915); pond south
//   of the roundhouse (Jan 1915); roundhouse foremen named 1915-1920; Aberdeen and Mitchell yards rebuilt 1920
//   (Jun 1920).  State survey: division point and main junction of the South Dakota lines, with a major yard
//   and maintenance facility (South Dakota's Railroads, SD SHPO).
//  ESTIMATE: 16 stalls laid at 7.5 deg as one fan (14 old + 2 added - which two, and when, not known), stall
//   length 85 ft, heights, door sizes, smoke jacks, roof pitch, the power-house stacks (two 70 ft stacks
//   drawn behind the house), colours.  Interior: pits, rails, smoke jacks, a workbench, drop-pit corner.
//  Origin = turntable centre; stalls fan toward -y.  Feet.  SCALE 29 G, 48 O, 87 HO.
//  Switches: ROOF (false = look in), INTERIOR.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 37.5;               // 75 ft turntable (NRHS)
N = 16; DA = 7.5; A0 = -(N - 1) * DA / 2;
R0 = 45; R1 = 130;       // door wall and back wall radius (ESTIMATE)
H0 = 19; H1 = 15;        // door wall and back wall heights (ESTIMATE)
module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / max(4, N) : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / max(4, N) : a0]) ft(r1) * [sin(a), -cos(a)]]);
module roundhouse() {
    a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
    paint("brick") difference() {
        union() { sector(R1 - 1, R1, a_lo, a_hi, 0, H1);
                  for (a = [a_lo, a_hi]) rotate(a) translate([-ft(0.5), -ft(R1), 0]) cube([ft(1), ft(R1 - R0), ft(H1)]);
                  for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1), -ft(R0 + 1), 0]) cube([ft(2), ft(1.5), ft(H0)]); }   // brick door piers
        for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2.5), -ft(R1 + 1), ft(5)]) cube([ft(5), ft(3), ft(6)]);      // back windows
    }
    paint("glass") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2.5), -ft(R1 - 0.5), ft(5)]) cube([ft(5), ft(0.08), ft(6)]);
    paint("walls") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(4), -ft(R0 + 1), ft(15.5)]) cube([ft(8), ft(1.2), ft(H0 - 15.5)]);  // wood header over the doors
    paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([s > 0 ? 0 : -ft(5.5), -ft(R0 + 0.5), 0]) rotate(s * 70) cube([ft(5.5), ft(0.25), ft(15.5)]);
    if (ROOF) {
        paint("roof") for (i = [0 : N - 1]) let (a = A0 + i * DA) hull() {
            sector(R0 - 2, R0 - 1.9, a - DA / 2 - (i == 0 ? 0.3 : 0), a + DA / 2 + (i == N - 1 ? 0.3 : 0), H0, 0.5);
            sector(R1 + 1.5, R1 + 1.6, a - DA / 2 - (i == 0 ? 0.3 : 0), a + DA / 2 + (i == N - 1 ? 0.3 : 0), H1 - 0.3, 0.5); }
        paint("chimney") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(1), -ft(R0 + 20), 0]) cube([ft(2), ft(2), ft(H0 + 3)]);   // smoke jacks
    }
    // power house / boiler room behind the fan with the two 70 ft stacks of 1915 (place and size ESTIMATE)
    rotate(a_hi - 20) translate([-ft(15), -ft(R1 + 32), 0]) {
        paint("brick") difference() { cube([ft(30), ft(30), ft(16)]); if (INTERIOR) translate([ft(0.75), ft(0.75), ft(0.3)]) cube([ft(28.5), ft(28.5), ft(ROOF ? 15.3 : 17)]);
            translate([ft(12), -ft(1), 0]) cube([ft(6), ft(3), ft(10)]); }
        if (ROOF) paint("roof") translate([0, 0, ft(16)]) cube([ft(30), ft(30), ft(0.6)]);
        paint("chimney") for (x = [8, 22]) translate([ft(x), ft(22), 0]) cylinder(r = ft(2.2), h = ft(70), $fn = 16);
        if (INTERIOR) paint("trim") for (x = [4, 17]) translate([ft(x), ft(14), ft(0.3)]) cube([ft(9), ft(14), ft(7)]);   // boilers
    }
    paint("foundation") sector(R0, R1, a_lo, a_hi, 0, 0.3);
    if (INTERIOR) {
        paint("doors") for (i = [0 : N - 1]) rotate(A0 + i * DA) translate([-ft(2), -ft(R1 - 6), ft(0.3)]) cube([ft(4), ft(R1 - R0 - 16), ft(0.05)]);   // pits
        paint("trim") for (i = [0 : N - 1]) rotate(A0 + i * DA) for (s = [-1, 1]) translate([ft(s * 2.35) - ft(0.15), -ft(R1 - 2), ft(0.3)]) cube([ft(0.3), ft(R1 - R0 + 2), ft(0.3)]);   // rails
        paint("doors") rotate(a_lo + DA / 3) translate([-ft(2), -ft(R1 - 4), 0]) cube([ft(10), ft(2.5), ft(3)]);    // workbench
        paint("trim") rotate(a_hi - DA / 3) translate([-ft(3), -ft(R1 - 12), 0]) cube([ft(6), ft(6), ft(5)]);      // drop-pit jack / machine (ESTIMATE)
    }
    // turntable pit and deck-girder bridge
    paint("foundation") difference() { cylinder(r = ft(TT + 1), h = ft(0.4), $fn = 72); translate([0, 0, -1]) cylinder(r = ft(TT), h = ft(3), $fn = 72); }
    paint("platform") translate([0, 0, -ft(0.1)]) cylinder(r = ft(TT), h = ft(0.15), $fn = 72);
    paint("trim") for (s = [-1, 1]) translate([ft(s * 3.5) - ft(0.5), -ft(TT), 0]) cube([ft(1), ft(2 * TT), ft(3)]);
    paint("trim") translate([ft(5.5), ft(TT - 3), 0]) cube([ft(3), ft(3), ft(7)]);   // operator's shanty (ESTIMATE)
}
roundhouse();
