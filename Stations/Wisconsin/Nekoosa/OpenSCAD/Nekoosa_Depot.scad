// =====================================================================
//  MILWAUKEE ROAD - NEKOOSA, WI DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1898 (plan dated Nov 1898, "as built").
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. on the sheet the office takes a corner out of an 18 ft 6 in waiting room; the builder draws straight partitions, so the two rooms are shown side by side.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
GABLE_OUT = 5.3;   // the roof runs this far past the end walls (drawing)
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
depot(blocks = [[0, 48, 0, 24, 13.82, 0.54, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[44.7, 1, 2.6, 6, 4.2], [42.5, 0, 3, 6, 4.2], [32.5, 0, 3, 6, 4.2], [7, 3, 3, 6, 4.2], [17, 3, 3, 6, 4.2]],
      doors  = [[40.2, 1, 3, 7.5, 0], [17, 1, 7, 8, 2], [17, 0, 7, 8, 2]],
      bays   = [[32.5, 1, 8, 2.5]],
      chims  = [[28, 12, 23.8]],
      plat   = [-6, 60, 12, 0.6],
      rooms  = [[0, 28, 3], [28, 9, 1], [37, 11, 0]]);
