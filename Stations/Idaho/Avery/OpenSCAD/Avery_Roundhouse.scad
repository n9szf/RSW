// =====================================================================
//  MILWAUKEE ROAD - AVERY, IDAHO ROUNDHOUSE, MOTOR SHED AND TURNTABLE (first shape, rev 2 22 Dec 2026)
//  Rib Side Works, ST-08 (22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple, uses the depot builder's
//  paints so the GLB is in colour.
//
//  KNOWN
//   - REV 2 (Research Library pass, 22 Dec 2026): company valuation history, Idaho Section 1
//     ("History of PCE Construction", MRA folders): "an engine terminal consisting of a twelve stall
//     round house, fuel oil storage, turn table, sand storage, clinker pit, coal storage, ice house"
//     on fill in the river valley, plus apartment houses and a hotel for employes.  Was 6 stalls.
//   - Avery roundhouse with a foreman, machinists and blacksmith (Employes' Magazine Nov 1917,
//     Sep 1918); forces cut when electric engines took over in 1917 (Mar 1917); lights wanted on
//     the path from the roundhouse to the street crossing (Jul 1919).
//   - Aug 1974 (wx4.org photos, web): low frame roundhouse beside a taller gable-roofed electric
//     motor shed with the trolley wire inside (about 24 ft 2 in above the rail - Railroad Modeler
//     article, milwaukeeroadarchives.com); one turntable for both, a heavy through-truss table
//     under the wires; a two-storey frame shop building with big windows; sand tower, fuel pump
//     house, old water tank on the hillside.
//
//  ESTIMATE: stall length 90 ft, 7.5 degree spacing, turntable 90 ft, every height,
//   the motor shed 30 x 130 ft, colours (RSW default grays, dark roof).  Interior: pits in every
//   stall (dark floor slabs), smoke jacks, workbenches; motor shed with a pit and the trolley wire.
//  Switches: ROOF (false = look in), INTERIOR (default true).  SCALE 29 G, 48 O, 87 HO.
//  Turntable centre at the origin; stalls fan toward -y (hill side).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
ROOF = true; INTERIOR = true;
TT = 45;                          // turntable radius (90 ft table) ESTIMATE
N = 12; A0 = -41.25; DA = 7.5;    // 12 stalls (company valuation history); first angle and spacing ESTIMATE
R0 = 70; R1 = 160;                // inner and outer wall radius
H0 = 18; H1 = 14;                 // inner and outer wall heights

module sector(r0, r1, a0, a1, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h))
    polygon([for (a = [a0 : (a1 - a0) / 4 : a1]) ft(r0) * [sin(a), -cos(a)], for (a = [a1 : -(a1 - a0) / 4 : a0]) ft(r1) * [sin(a), -cos(a)]]);
a_lo = A0 - DA / 2; a_hi = A0 + (N - 0.5) * DA;
// walls: outer, inner (with door openings), ends
paint("walls") difference() {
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

// electric motor shed: taller gable building beside the roundhouse, wire inside (1974 photo)
module motor_shed() {
    x0 = 128; y0 = -150; L = 30; W = 130; H = 28;    // 30 ft wide, 130 ft long, along -y, beside the 12-stall fan
    paint("walls") difference() { fbox(x0, y0, 0, L, W, H); fbox(x0 + 0.75, y0 + 0.75, 0.3, L - 1.5, W - 1.5, H + 1); fbox(x0 + 8, y0 + W - 2, 0, 14, 4, 26); }
    if (ROOF) paint("roof") for (s = [0, 1]) hull() { fbox(s ? x0 + L / 2 : x0 - 1.5, y0 - 1, H - 0.9, L / 2 + 1.5, W + 2, 0.4); fbox(x0 + L / 2 - 0.2, y0 - 1, H + L / 2 * 0.6, 0.4, W + 2, 0.4); }
    if (ROOF) paint("walls") for (y = [y0, y0 + W - 0.5]) translate([ft(x0), ft(y), ft(H)]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(L), 0], [ft(L / 2), ft(L / 2 * 0.6)]]);
    if (INTERIOR) { paint("doors") fbox(x0 + 13, y0 + 5, 0.3, 4, W - 10, 0.05);
                    paint("trim") fbox(x0 + 14.9, y0 + 1, 24.2, 0.2, W + 1, 0.2); }      // trolley wire about 24 ft 2 in
}
motor_shed();
