// =====================================================================
//  MILWAUKEE ROAD - SISSETON, SD DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: guessed.  Built: unknown (line from Wilmot built 1893).
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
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
depot(blocks = [[0, 72, 0, 24, 13.3, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[6.79, 0, 2.8, 5.5, 3], [6.79, 1, 2.8, 5.5, 3], [22.78, 0, 2.8, 5.5, 3], [37.33, 0, 2.8, 5.5, 3], [37.33, 1, 2.8, 5.5, 3], [7.2, 2, 2.8, 5.5, 3], [16.8, 2, 2.8, 5.5, 3], [12, 3, 2.8, 2.5, 7]],
      doors  = [[14.28, 0, 3.5, 8, 0], [14.28, 1, 3.5, 8, 0], [31.28, 0, 3.5, 8, 0], [31.28, 1, 3.5, 8, 0], [47.18, 0, 6, 8, 2], [47.18, 1, 6, 8, 2], [61.84, 0, 8, 8, 2], [61.84, 1, 8, 8, 2]],
      bays   = [[22.78, 1, 9, 3]],
      chims  = [[8.64, 12, 24], [22.78, 12, 24]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0, 17.28, 0], [17.28, 11, 1], [28.28, 14.4, 4], [42.68, 9, 2], [51.68, 20.32, 3]]);
