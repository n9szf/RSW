// =====================================================================
//  MILWAUKEE ROAD - RUSHFORD, MN DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1867.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: only "two-storey, 1867, wood" is from sources; sizes, roof and every opening guessed. Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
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
depot(blocks = [[0, 60, 0, 24, 21.58, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 0, 2.8, 6, 3], [5, 1, 2.8, 6, 3], [12, 0, 2.8, 6, 3], [12, 1, 2.8, 6, 3], [30, 0, 2.8, 6, 3], [6, 0, 2.8, 5, 14], [6, 1, 2.8, 5, 14], [18, 0, 2.8, 5, 14], [18, 1, 2.8, 5, 14], [30, 0, 2.8, 5, 14], [30, 1, 2.8, 5, 14], [42, 0, 2.8, 5, 14], [42, 1, 2.8, 5, 14], [54, 0, 2.8, 5, 14], [54, 1, 2.8, 5, 14], [7, 2, 2.8, 5, 3.5], [7, 2, 2.8, 5, 14], [17, 2, 2.8, 5, 3.5], [17, 2, 2.8, 5, 14], [7, 3, 2.8, 5, 14], [17, 3, 2.8, 5, 14]],
      doors  = [[20, 1, 3.5, 8, 0], [20, 0, 3.5, 8, 0], [48, 1, 8, 8, 2], [48, 0, 8, 8, 2]],
      bays   = [[30, 1, 8, 2.5]],
      chims  = [[24, 12, 31.68]],
      plat   = [-8, 76, 12, 0.6],
      rooms  = [[0, 24, 0], [24, 12, 1], [36, 24, 3]]);
