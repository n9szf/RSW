// =====================================================================
//  MILWAUKEE ROAD - BOWMAN, ND DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1908 (drawing B-312, noted as superseded by B-355).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. scaled from the drawing's outline (small written sizes not all readable); upstairs flat not divided into rooms; the smoking room (15 ft) and freight room are one space in the lower part.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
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
depot(blocks = [[0, 36, 0, 28, 27.82, 0.54, 1, 6.7, 0], [-44.5, 44.5, 0, 28, 15.88, 0.49, 1, 6.9, 0]],
      pavs   = [],
      wins   = [[32, 1, 2.8, 6.4, 4.9], [27.5, 1, 2.8, 6.4, 4.9], [6, 1, 2.8, 6.4, 4.9], [3, 1, 2.8, 6.4, 4.9], [30, 0, 2.8, 6.4, 4.9], [22, 0, 2.8, 6.4, 4.9], [8, 0, 2.8, 6.4, 4.9], [9, 3, 2.8, 6.4, 4.9], [19, 3, 2.8, 6.4, 4.9], [31, 0, 2.8, 4.5, 18.5], [31, 1, 2.8, 4.5, 18.5], [23, 0, 2.8, 4.5, 18.5], [23, 1, 2.8, 4.5, 18.5], [13, 0, 2.8, 4.5, 18.5], [13, 1, 2.8, 4.5, 18.5], [5, 0, 2.8, 4.5, 18.5], [5, 1, 2.8, 4.5, 18.5], [8, 3, 2.8, 4.5, 18.5], [20, 3, 2.8, 4.5, 18.5], [8, 2, 2.8, 4.5, 18.5], [20, 2, 2.8, 4.5, 18.5], [-8, 1, 2.8, 6.4, 4.9, 1], [-8, 0, 2.8, 6.4, 4.9, 1], [14, 2, 6, 2.6, 8.4, 1]],
      doors  = [[19, 1, 3.5, 8, 0], [-3, 1, 3.5, 8, 0, 1], [-29, 1, 8, 8, 2, 1], [-29, 0, 8, 8, 2, 1]],
      bays   = [[10, 1, 8, 2.5]],
      chims  = [[15, 14, 38.88]],
      plat   = [-52, 96, 12, 0.6],
      rooms  = [[0, 15, 1], [15, 21, 0]]);
