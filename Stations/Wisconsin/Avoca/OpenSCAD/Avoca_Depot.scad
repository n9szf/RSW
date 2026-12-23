// =====================================================================
//  MILWAUKEE ROAD - AVOCA, WI DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (before 1919).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: all sizes worked out from the photograph (a door taken as 3 ft 3 in); rooms, town side and far end guessed; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// boxed cornice returns at the gable ends
module returns() if (DEPOT_ROOF) for (x = [-1, 49.6], y = [-2.6, 22.4]) { z = 13.6 - 2.6 * 0.62; paint("trim") fbox(x, y, z - 0.6, 1.4, 4.2, 0.9); paint("roof") fbox(x - 0.1, y, z + 0.3, 1.6, 4.2, 0.2); }
returns();
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 11.49;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 50, 0, 24, 13.6, 0.62, 1, 2.6, 0]],
      pavs   = [],
      wins   = [[46.3, 1, 2.8, 5.5, 3.6], [6.5, 1, 2.8, 5.5, 3.6], [8, 3, 3, 5.8, 3.4], [8.5, 3, 3, 5, 13.4], [16, 3, 3, 5, 13.4], [45, 0, 2.8, 5.5, 3.6], [38, 0, 2.8, 5.5, 3.6], [29.5, 0, 2.8, 5.5, 3.6]],
      doors  = [[15.4, 3, 3.3, 7.6, 0], [31.5, 1, 3.3, 7.6, 0], [19, 1, 4, 8, 1], [14, 0, 6, 8, 2]],
      bays   = [[39.8, 1, 8, 2.5]],
      chims  = [[33, 12, 24.54]],
      plat   = [-8, 66, 10, 0.4],
      rooms  = [[0, 25, 3], [25, 9, 1], [34, 16, 0]]);
