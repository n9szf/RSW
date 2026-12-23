// =====================================================================
//  MILWAUKEE ROAD - COON VALLEY, WI DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (before 1917).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: all sizes worked out from the photograph (a door taken as 3 ft); rooms, town side and far end guessed; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the little gable at the top of each hipped end, with its half-round window
module gablets() if (DEPOT_ROOF) { PL = 13.8; RI = 0.85; W = 20; L = 36; H = 4.2; R = PL + RI * W / 2;
    for (e = [0, 1]) translate([e ? ft(L) : 0, 0, 0]) mirror([e, 0, 0]) {
        paint("walls") translate([ft(W / 2 - H + 0.6), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(H - 0.6)) polygon([[ft(W / 2 - H), ft(R - H * RI)], [ft(W / 2 + H), ft(R - H * RI)], [ft(W / 2), ft(R)]]);
        paint("roof") for (s = [-1, 1]) translate([ft(W / 2 - H - 0.4), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(H + 0.6)) polygon([for (p = [[0, R], [H + 0.3, R - (H + 0.3) * RI], [H + 0.3, R - (H + 0.3) * RI + 0.6], [0, R + 0.6]]) [ft(W / 2 + s * p[0]), ft(p[1])]]);
        paint("sash") translate([ft(W / 2 - H + 0.45), ft(W / 2), ft(R - H * RI + 0.7)]) rotate([90, 0, 90]) linear_extrude(ft(0.2)) intersection() { circle(r = ft(1.3), $fn = 32); translate([-ft(2), 0]) square([ft(4), ft(2)]); }
        paint("glass") translate([ft(W / 2 - H + 0.4), ft(W / 2), ft(R - H * RI + 0.85)]) rotate([90, 0, 90]) linear_extrude(ft(0.2)) intersection() { circle(r = ft(1), $fn = 32); translate([-ft(2), 0]) square([ft(4), ft(2)]); }
    } }
gablets();
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 11.09;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 36, 0, 20, 13.8, 0.85, 0, 2.6, 0]],
      pavs   = [],
      wins   = [[27, 1, 2.8, 6.4, 3.6], [12.8, 1, 2.8, 6.4, 3.6], [10, 3, 3, 6.4, 3.6], [30, 0, 2.8, 6.4, 3.6], [19, 0, 2.8, 6.4, 3.6], [10, 2, 2.8, 2.5, 7]],
      doors  = [[32.4, 1, 3, 7.4, 0], [4.6, 1, 5.5, 8, 2], [4.6, 0, 5.5, 8, 2]],
      bays   = [[19.6, 1, 7, 2]],
      chims  = [[17, 10, 25.8]],
      plat   = [-6, 48, 10, 0.4],
      rooms  = [[0, 13, 3], [13, 11, 1], [24, 12, 0]]);
