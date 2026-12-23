// =====================================================================
//  MILWAUKEE ROAD - WHEATON, MN DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: about 1906.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: length and width guessed (no measured size found); order of rooms, two passenger doors and two freight doors on the track side are from the description. Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the description, lengths ESTIMATE.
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
depot(blocks = [[0, 80, 0, 24, 13.9, 0.6, 0, 4, 0]],
      pavs   = [],
      wins   = [[5, 0, 2.8, 6, 3], [5, 1, 2.8, 6, 3], [11, 0, 2.8, 6, 3], [11, 1, 2.8, 6, 3], [43, 0, 2.8, 6, 3], [43, 1, 2.8, 6, 3], [26, 0, 2.8, 6, 3], [7, 2, 2.8, 6, 3], [17, 2, 2.8, 6, 3]],
      doors  = [[17, 1, 3.5, 8, 0], [35.5, 1, 3.5, 8, 0], [17, 0, 3.5, 8, 0], [56, 1, 7, 8, 2], [71, 1, 7, 8, 2], [62, 0, 7, 8, 2]],
      bays   = [[26, 1, 9, 3]],
      chims  = [[20, 12, 24.6], [32, 12, 24.6]],
      plat   = [-8, 96, 12, 0.6],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 16, 4], [48, 32, 3]]);
