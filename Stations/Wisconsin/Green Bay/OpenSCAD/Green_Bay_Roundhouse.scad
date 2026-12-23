// =====================================================================
//  MILWAUKEE ROAD - GREEN BAY, WIS. ROUNDHOUSE AND TURNTABLE (first shape, ESTIMATE)
//  Rib Side Works, ST-23 (22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple, uses the depot builder's
//  paints so the GLB is in colour.
//
//  KNOWN
//   - Green Bay was a division point (Superior Division offices, district master mechanic, chief
//     dispatcher) with a roundhouse and shops: wiring of the roundhouse and shops finished Dec 1916, new shop
//     smokestack 1918, roundhouse foreman A. A. Woodruff (Employes' Magazine Dec 1916, Apr and Oct 1918, Mar 1920).
//   - The yard (later called the Oakland Ave yard) lay under the Ashland Ave viaduct; shop gone about 1992-95
//     (Trains forum, web).  No plan, photo, stall count or date found.
//  ESTIMATE: everything - 10 brick stalls, 90 ft stalls, 85 ft turntable, heights, colours.
//  Interior: pits, rails, smoke jacks, workbench.
//  Switches: ROOF (false = look in), INTERIOR (default true).  SCALE 29 G, 48 O, 87 HO.
//  Turntable centre at the origin; stalls fan toward -y (hill side).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 42.5;                          // turntable radius (90 ft table) ESTIMATE
N = 10; A0 = -33.75; DA = 7.5;     // stalls, first angle, spacing ESTIMATE
R0 = 70; R1 = 160;                // inner and outer wall radius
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
    paint("roof") hull() { sector(R0 - 2, R0 - 1.9, a_lo - 0.3, a_hi + 0.3, H0, 0.5); sector(R1 + 1.5, R1 + 1.6, a_lo - 0.3, a_hi + 0.3, H1 - 0.3, 0.5); }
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
paint("trim") for (s = [-1, 1]) translate([ft(s * 6.5) - ft(0.5), -ft(TT), 0]) {
    cube([ft(1), ft(2 * TT), ft(2)]);
    hull() { translate([0, ft(8), ft(10)]) cube([ft(1), ft(2 * TT - 16), ft(1)]); translate([0, 0, ft(1)]) cube([ft(1), ft(1), ft(1)]); translate([0, ft(2 * TT - 1), ft(1)]) cube([ft(1), ft(1), ft(1)]); }
}

