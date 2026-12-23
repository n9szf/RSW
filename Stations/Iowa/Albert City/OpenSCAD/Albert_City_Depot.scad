// =====================================================================
//  MILWAUKEE ROAD - ALBERT CITY, IA DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1899.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: sizes from the similar standard plan of 1900 (sheets 14-15), not measured from this building; the two-storey bay is described in the National Register text. Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the description, lengths ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
BAY_TOP = 18.7;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8, 14]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 28.5, 0, 24, 20.7, 0.6, 0, 2.5, 0], [28.5, 31.5, 0, 24, 12.15, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[4, 1, 3, 6.1, 4.1], [4, 0, 3, 6.1, 4.1], [21.7, 0, 3, 6.1, 4.1], [4, 0, 3, 5, 13], [4, 1, 3, 5, 13], [9.5, 0, 3, 5, 13], [9.5, 1, 3, 5, 13], [21.7, 1, 5, 5, 13], [7, 2, 3, 6.1, 4.1], [7, 2, 3, 5, 13], [17, 2, 3, 6.1, 4.1], [17, 2, 3, 5, 13]],
      doors  = [[11, 1, 3, 7.5, 0], [11, 0, 3, 7.5, 0], [44, 1, 7, 8, 2, 1], [44, 0, 7, 8, 2, 1]],
      bays   = [[21.7, 1, 9, 3]],
      chims  = [[15, 12, 31.4]],
      plat   = [-6, 72, 12, 0.6],
      rooms  = [[0, 15, 0], [15, 13.5, 1]]);
