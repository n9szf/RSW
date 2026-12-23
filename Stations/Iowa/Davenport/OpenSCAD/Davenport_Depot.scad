// =====================================================================
//  MILWAUKEE ROAD - DAVENPORT, IA DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1924 (Union Station, joint with the CB&Q).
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
BAY_TOP = 13;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 150, 0, 44, 15, 0.5, 0, 3, 2]],
      pavs   = [],
      wins   = [[4.88, 0, 2.8, 6.5, 4], [11.64, 0, 2.8, 6.5, 4], [18.39, 0, 2.8, 6.5, 4], [25.15, 0, 2.8, 6.5, 4], [31.91, 0, 2.8, 6.5, 4], [38.66, 0, 2.8, 6.5, 4], [45.42, 0, 2.8, 6.5, 4], [4.88, 1, 2.8, 6.5, 4], [11.64, 1, 2.8, 6.5, 4], [18.39, 1, 2.8, 6.5, 4], [25.15, 1, 2.8, 6.5, 4], [31.91, 1, 2.8, 6.5, 4], [38.66, 1, 2.8, 6.5, 4], [45.42, 1, 2.8, 6.5, 4], [63, 0, 2.8, 6.5, 4], [81.24, 0, 2.8, 6.5, 4], [89.31, 0, 2.8, 6.5, 4], [97.39, 0, 2.8, 6.5, 4], [105.46, 0, 2.8, 6.5, 4], [81.24, 1, 2.8, 6.5, 4], [89.31, 1, 2.8, 6.5, 4], [97.39, 1, 2.8, 6.5, 4], [105.46, 1, 2.8, 6.5, 4], [142.2, 0, 2.8, 2.5, 7], [142.2, 1, 2.8, 2.5, 7], [13.2, 2, 2.8, 6.5, 4], [30.8, 2, 2.8, 6.5, 4], [22, 3, 2.8, 2.5, 7]],
      doors  = [[51, 0, 3.5, 8, 0], [51, 1, 3.5, 8, 0], [75, 0, 3.5, 8, 0], [75, 1, 3.5, 8, 0], [126.6, 0, 8, 8, 2], [126.6, 1, 8, 8, 2]],
      bays   = [[63, 1, 10, 3]],
      chims  = [[27, 22, 29.5], [63, 22, 29.5]],
      plat   = [-8, 166, 12, 0.4],
      rooms  = [[0, 54, 0], [54, 18, 1], [72, 39, 4], [111, 39, 2]]);
