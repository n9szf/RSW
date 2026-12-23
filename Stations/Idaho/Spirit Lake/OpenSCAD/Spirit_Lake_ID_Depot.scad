// =====================================================================
//  MILWAUKEE ROAD - SPIRIT LAKE, ID DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1907-10 (Idaho & Washington Northern; designed by Kirtland Cutter).
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: Size, wall height, roof shape, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence) - body is brick
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
BAY_TOP = 11.2;   // one storey, with its own small roof
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
    paint("roof") hull() { translate([ft(x - w / 2 - 0.6), ft(yb), ft(BAY_TOP)]) cube([ft(w + 1.2), ft(d + 0.8), ft(0.3)]); translate([ft(x - w / 2), ft(yb), ft(BAY_TOP)]) cube([ft(w), ft(0.3), ft(1.8)]); }
}
depot(blocks = [[0, 100, 0, 36, 22, 0.5, 0, 3, 2]],
      pavs   = [],
      wins   = [[5.16, 0, 2.8, 5.5, 4], [12.49, 0, 2.8, 5.5, 4], [19.81, 0, 2.8, 5.5, 4], [27.14, 0, 2.8, 5.5, 4], [5.16, 1, 2.8, 5.5, 4], [12.49, 1, 2.8, 5.5, 4], [19.81, 1, 2.8, 5.5, 4], [27.14, 1, 2.8, 5.5, 4], [42, 0, 2.8, 5.5, 4], [58.03, 0, 2.8, 5.5, 4], [67.67, 0, 2.8, 5.5, 4], [58.03, 1, 2.8, 5.5, 4], [67.67, 1, 2.8, 5.5, 4], [10.8, 2, 2.8, 5.5, 4], [25.2, 2, 2.8, 5.5, 4], [18, 3, 2.8, 2.5, 7], [8.22, 0, 2.8, 5, 14], [8.22, 1, 2.8, 5, 14], [18.67, 0, 2.8, 5, 14], [18.67, 1, 2.8, 5, 14], [29.11, 0, 2.8, 5, 14], [29.11, 1, 2.8, 5, 14], [39.56, 0, 2.8, 5, 14], [39.56, 1, 2.8, 5, 14], [50, 0, 2.8, 5, 14], [50, 1, 2.8, 5, 14], [60.44, 0, 2.8, 5, 14], [60.44, 1, 2.8, 5, 14], [70.89, 0, 2.8, 5, 14], [70.89, 1, 2.8, 5, 14], [81.33, 0, 2.8, 5, 14], [81.33, 1, 2.8, 5, 14], [91.78, 0, 2.8, 5, 14], [91.78, 1, 2.8, 5, 14], [10.8, 2, 2.8, 5, 14], [10.8, 3, 2.8, 5, 14], [25.2, 2, 2.8, 5, 14], [25.2, 3, 2.8, 5, 14]],
      doors  = [[33, 0, 3.5, 8, 0], [33, 1, 3.5, 8, 0], [51, 0, 3.5, 8, 0], [51, 1, 3.5, 8, 0], [87, 0, 8, 8, 2], [87, 1, 8, 8, 2]],
      bays   = [[42, 1, 10, 3]],
      chims  = [[18, 18, 34.5], [42, 18, 34.5]],
      plat   = [-8, 116, 12, 0.4],
      rooms  = [[0, 36, 0], [36, 12, 1], [48, 26, 4], [74, 26, 2]]);
