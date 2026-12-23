// =====================================================================
//  MILWAUKEE ROAD - MERRILL, WI DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (second lot, five stations).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1901 (drawings dated May 1901).
//  Plan: drawings B-2346, B-2347 and B-2348, "Station at Merrill", Frost & Granger, May 1901 (MPL MilwRoad 7743-7745).
//  Source: MPL MilwRoad 7743-7745, drawings B-2346, B-2347 and B-2348, "Station at Merrill", Frost & Granger, May 1901 (company drawing, private reference).
//  Rev 1 is kept as Notes/Merrill_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the length, scaled from the 1/8 inch elevations, since the floor plan is not in the set; the rooms; arched window heads drawn square, timber pattern in the gables, lattice sash and round end windows left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
module lowhip(xo, xe, run) if (DEPOT_ROOF) { a = min(xo, xe); l = abs(xe - xo); s = xe > xo ? 1 : -1;    // the lower hips, 5 in 12 at the sides and 7 in 12 at the ends
    paint("roof") hull() { fbox(a, -5.4, 9.3, l, 40, 0.5); fbox(min(xo + s * run, xe), 14.55, 17.7, l - run, 0.1, 0.5); }
    paint("trim") for (y = [-5.4, 33.6]) fbox(a, y, 8.4, l, 1, 0.9); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(76.8), 0, 0]) mirror([1, 0, 0]) {
if (DEPOT_ROOF) { paint("roof") roof_solid(-2.8, 82.4, -7.2, 43.6, 9.4, 0.92, 1); gable_ends(0, 76.8, 0, 29.2, 16, 0.92, 1, 2); }
lowhip(-34.8, 0, 14.2); lowhip(112, 76.8, 14.2);
paint("brick") for (x = [91, 105.7], y = [-3, 29.8]) fbox(x, y, 0, 2.4, 2.4, 8.6);    // pavilion piers
paint("roof") fbox(39, -6.4, 9.2, 17, 6.4, 0.5);    // flat porch over the town door
paint("trim") for (x = [39.4, 55]) fbox(x, -6, 0, 0.7, 0.7, 9.2);
paint("chimney") fbox(19.3, 15.5, 10, 6.4, 3, 25.6); paint("stone") fbox(18.9, 15.1, 35.2, 7.2, 3.8, 0.5);
paint("trim") for (x = [4 : 6 : 76], s = [0, 1]) if (s || x < 38 || x > 57) if (x < 18 || x > 40) translate([ft(x), s ? ft(29.2) : 0, ft(6.9)]) rotate([0, 0, s ? 0 : 180]) bracket(5.6, 2.4);
}
depot(blocks = [[0, 76.8, 0, 29.2, 16, 0.92, 5, 0, 2], [76.8, 31.3, 1.6, 26, 11.4, 0.42, 5, 0, 2], [38.3, 19.2, -2.6, 34.4, 16.3, 1.03, 2, 3.2, 2]],
      pavs   = [],
      wins   = [[13.7, 1, 9.6, 7.3, 4], [14.2, 0, 9.6, 7.6, 4], [66.4, 0, 9.6, 7.6, 4], [45.2, 1, 8.4, 4.5, 4.6, 2], [48.2, 0, 8, 4.6, 5, 2], [9.6, 2, 5.4, 5.4, 4.4], [19.6, 2, 5.4, 5.4, 4.4], [13, 3, 6, 2.4, 7.6, 1]],
      doors  = [[66.6, 1, 9.2, 9.4, 1], [30.5, 1, 8.6, 7.8, 1], [30.6, 0, 5.6, 8, 1], [54.4, 1, 2.8, 7.6, 0, 2], [88.8, 1, 5.4, 8.3, 1, 1], [88.6, 0, 5.4, 8.3, 1, 1]],
      bays   = [],
      chims  = [],
      plat   = [-37.2, 150, 16, 0.4],
      rooms  = [[0, 38.3, 0], [38.3, 19.2, 1], [57.5, 19.3, 4]]);
