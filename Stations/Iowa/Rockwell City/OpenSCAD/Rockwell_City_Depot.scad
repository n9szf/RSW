// =====================================================================
//  MILWAUKEE ROAD - ROCKWELL CITY, IA DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1900 (plan dated 17 Jan 1900, J. U. Nettenstrom).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. the turret is drawn square with a pyramid roof; cresting left off. Sac City (19 Dec model) is the same plan and has no turret yet.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
BAY_TOP = 11;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 64, 0, 24, 16.78, 0.777, 0, 6.8, 0], [35.8, 11, 14, 11.5, 22, 2.2, 0, 1.2, 0]],
      pavs   = [],
      wins   = [[59, 1, 3, 6.2, 3.5], [22, 1, 3, 6.2, 3.5], [59, 0, 3, 6.2, 3.5], [52, 0, 3, 6.2, 3.5], [41.3, 0, 3, 6.2, 3.5], [28, 0, 3, 6.2, 3.5], [22, 0, 3, 6.2, 3.5], [7, 3, 3, 6.2, 3.5], [17, 3, 3, 6.2, 3.5], [41.3, 1, 4.5, 3, 14.2, 1]],
      doors  = [[51.4, 1, 3.2, 7.6, 0], [29.6, 1, 3.2, 7.6, 0], [8.5, 1, 7, 8, 2], [8.5, 0, 7, 8, 2]],
      bays   = [[41.3, 1, 11, 3]],
      chims  = [[49, 12, 29.6], [17, 12, 29.6]],
      plat   = [-8, 80, 14, 0.4],
      rooms  = [[0, 17, 2], [17, 18, 4], [35, 12.5, 1], [47.5, 16.5, 0]]);
