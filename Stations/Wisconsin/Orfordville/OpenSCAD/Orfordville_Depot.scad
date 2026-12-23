// =====================================================================
//  MILWAUKEE ROAD - ORFORDVILLE, WI DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1886.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: length and width guessed; the order of the rooms, and the freight room taking half the building, are from the National Register text; gable trusses simplified. Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the description, lengths ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// simple trusses in the gable ends, set out at the rake
module gable_truss() if (DEPOT_ROOF) paint("trim") for (x = [-0.95, 60.65]) { z = 13.9; fbox(x, 5, z + 3, 0.3, 14, 0.5); fbox(x, 11.8, z + 0.6, 0.3, 0.4, 6.4);
    for (s = [-1, 1]) hull() { fbox(x, 11.8, z + 1, 0.3, 0.4, 0.4); fbox(x, 11.8 + s * 4, z + 4, 0.3, 0.4, 0.4); } }
gable_truss();
// the office bay, stopped under the eave and drawn with its sash bars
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
depot(blocks = [[0, 60, 0, 24, 13.9, 0.6, 1, 4, 0]],
      pavs   = [],
      wins   = [[55.5, 1, 2.8, 6, 4], [55.5, 0, 2.8, 6, 4], [49, 0, 2.8, 6, 4], [38, 0, 2.8, 6, 4], [7, 3, 2.8, 6, 4], [17, 3, 2.8, 6, 4], [12, 2, 2.8, 2.5, 7]],
      doors  = [[47, 1, 3.2, 7.5, 0], [30, 1, 4.5, 7.5, 1], [14, 1, 7, 8, 2], [14, 0, 7, 8, 2]],
      bays   = [[38, 1, 9, 3]],
      chims  = [[43, 12, 24.6]],
      plat   = [-8, 76, 12, 0.6],
      rooms  = [[0, 27, 3], [27, 6, 2], [33, 10, 1], [43, 17, 0]]);
