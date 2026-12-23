// =====================================================================
//  MILWAUKEE ROAD - CEDAR RAPIDS, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (second lot, five stations).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the two photographs of 1921, size from the newspaper account.
//  Source: MPL MilwRoad 7317, ICC valuation photographs, 1921.
//  Rev 1 is kept as Notes/Cedar_Rapids_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: which corner the tower stood on, the side away from the street, how many gables there were, heights, openings, the train shed (195 ft long per the Gazette, its shape guessed) and the colours. The four-storey brick building beside it, marked Rock Island, is taken to be a separate building and left out.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a stone course round the walls, cut away at the doors; cuts = [x, y, half width]
module ring(x0, l, y0, w, z, h, out = 0.15, cuts = [], p = "stone") paint(p) difference() { fbox(x0 - out, y0 - out, z, l + 2 * out, w + 2 * out, h); fbox(x0 + 0.1, y0 + 0.1, z - 0.1, l - 0.2, w - 0.2, h + 0.2);
    for (c = cuts) fbox(c[0] - c[2], c[1] - c[2], z - 0.2, 2 * c[2], 2 * c[2], h + 0.4); }
module clock() { paint("stone") cylinder(r = ft(2.6), h = ft(0.5), $fn = 32); paint("doors") translate([0, 0, ft(0.45)]) { cylinder(r = ft(2.1), h = ft(0.12), $fn = 32); }
    paint("stone") translate([0, 0, ft(0.5)]) { translate([-ft(0.12), 0, 0]) cube([ft(0.24), ft(1.7), ft(0.15)]); translate([0, -ft(0.12), 0]) cube([ft(1.2), ft(0.24), ft(0.15)]); } }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(160), 0, 0]) mirror([1, 0, 0]) {
ring(0, 160, 0, 38, 0.5, 3.2, 0.25, [[53, 0, 3.4], [116, 0, 3.4], [28, 38, 3.4], [80, 38, 2.1], [126, 38, 3.4], [156, 38, 2.9], [8, 0, 9.4], [0, 8, 9.4]]);
ring(-1, 18, -1, 18, 0.5, 3.2, 0.25, [[8, -1, 3.4], [-1, 8, 3.4]]);
for (z = [17.6, 35.6, 43]) ring(-1, 18, -1, 18, z, 0.6, 0.35);
if (DEPOT_ROOF) { paint("roof") difference() { hull() { fbox(-14, -14, 12.2, 48, 47, 0.5); fbox(-1.2, -1.2, 17.4, 24, 24, 0.3); }    // porch roof wrapped round the tower
        fbox(-0.9, -0.9, 11, 60, 60, 12); fbox(-15, -15, 10.5, 60, 60, 1.6); }
    paint("trim") { fbox(-14, -14, 11.6, 48, 0.9, 0.7); fbox(-14, -14, 11.6, 0.9, 47, 0.7); } }
paint("brick") for (p = [[-13, -13], [2, -13], [17, -13], [31, -13], [-13, 2], [-13, 17], [-13, 30]]) fbox(p[0], p[1], 0, 2, 2, 11.7);
translate([ft(8), ft(-1), ft(30)]) rotate([90, 0, 0]) clock();
translate([ft(-1), ft(8), ft(30)]) rotate([90, 0, -90]) clock();
paint("trim") translate([ft(8), ft(8), ft(55)]) cylinder(r1 = ft(0.5), r2 = ft(0.1), h = ft(5), $fn = 8);
}
depot(blocks = [[0, 160, 0, 38, 19.4, 0.9, 0, 2, 2], [143, 18, -1, 18, 46.5, 1.15, 0, 2.4, 2], [117, 18, 0, 14, 25, 1, 2, 0.6, 2], [89, 18, 0, 14, 25, 1, 2, 0.6, 2], [53, 18, 0, 14, 25, 1, 2, 0.6, 2], [15, 18, 0, 14, 25, 1, 2, 0.6, 2], [117, 18, 24, 14, 25, 1, 2, 0.6, 2], [89, 18, 24, 14, 25, 1, 2, 0.6, 2], [53, 18, 24, 14, 25, 1, 2, 0.6, 2], [15, 18, 24, 14, 25, 1, 2, 0.6, 2], [146, 14, 18.4, 18, 25, 1, 1, 0.6, 2]],
      pavs   = [[-35, 195, 56, 16, 13.6, 0.25, 1, 2.4, 11, 2]],
      wins   = [[136, 0, 4, 7, 4], [126, 0, 4, 7, 4], [116, 0, 4, 7, 4], [98, 0, 4, 7, 4], [88, 0, 4, 7, 4], [70, 0, 4, 7, 4], [62, 0, 4, 7, 4], [52, 0, 4, 7, 4], [34, 0, 4, 7, 4], [24, 0, 4, 7, 4], [14, 0, 4, 7, 4], [152, 1, 4, 7, 4], [140, 1, 4, 7, 4], [126, 1, 4, 7, 4], [116, 1, 4, 7, 4], [104, 1, 4, 7, 4], [92, 1, 4, 7, 4], [68, 1, 4, 7, 4], [56, 1, 4, 7, 4], [44, 1, 4, 7, 4], [24, 1, 4, 7, 4], [12, 1, 4, 7, 4], [23, 3, 4, 7, 4], [32, 3, 4, 7, 4], [8, 2, 4, 7, 4], [19, 2, 4, 7, 4], [30, 2, 4, 7, 4], [131.4, 0, 3, 5.4, 18.6, 2], [127.8, 0, 3, 5.4, 18.6, 2], [124.2, 0, 3, 5.4, 18.6, 2], [120.6, 0, 3, 5.4, 18.6, 2], [103.4, 0, 3, 5.4, 18.6, 3], [99.8, 0, 3, 5.4, 18.6, 3], [96.2, 0, 3, 5.4, 18.6, 3], [92.6, 0, 3, 5.4, 18.6, 3], [67.4, 0, 3, 5.4, 18.6, 4], [63.8, 0, 3, 5.4, 18.6, 4], [60.2, 0, 3, 5.4, 18.6, 4], [56.6, 0, 3, 5.4, 18.6, 4], [29.4, 0, 3, 5.4, 18.6, 5], [25.8, 0, 3, 5.4, 18.6, 5], [22.2, 0, 3, 5.4, 18.6, 5], [18.6, 0, 3, 5.4, 18.6, 5], [131.4, 1, 3, 5.4, 18.6, 6], [127.8, 1, 3, 5.4, 18.6, 6], [124.2, 1, 3, 5.4, 18.6, 6], [120.6, 1, 3, 5.4, 18.6, 6], [103.4, 1, 3, 5.4, 18.6, 7], [99.8, 1, 3, 5.4, 18.6, 7], [96.2, 1, 3, 5.4, 18.6, 7], [92.6, 1, 3, 5.4, 18.6, 7], [67.4, 1, 3, 5.4, 18.6, 8], [63.8, 1, 3, 5.4, 18.6, 8], [60.2, 1, 3, 5.4, 18.6, 8], [56.6, 1, 3, 5.4, 18.6, 8], [29.4, 1, 3, 5.4, 18.6, 9], [25.8, 1, 3, 5.4, 18.6, 9], [22.2, 1, 3, 5.4, 18.6, 9], [18.6, 1, 3, 5.4, 18.6, 9], [22, 3, 3, 5.4, 18.6, 10], [25.6, 3, 3, 5.4, 18.6, 10], [29.2, 3, 3, 5.4, 18.6, 10], [32.8, 3, 3, 5.4, 18.6, 10], [154.2, 0, 3, 5.4, 18.6, 1], [149.8, 0, 3, 5.4, 18.6, 1], [156.8, 0, 3.4, 5, 37.6, 1], [152, 0, 3.4, 5, 37.6, 1], [147.2, 0, 3.4, 5, 37.6, 1], [5.8, 3, 3, 5.4, 18.6, 1], [10.2, 3, 3, 5.4, 18.6, 1], [3.2, 3, 3.4, 5, 37.6, 1], [8, 3, 3.4, 5, 37.6, 1], [12.8, 3, 3.4, 5, 37.6, 1]],
      doors  = [[152, 0, 6, 8.6, 1, 1], [8, 3, 6, 8.6, 1, 1], [107, 0, 6, 8.6, 1], [44, 0, 6, 8.6, 1], [132, 1, 6, 8.6, 1], [80, 1, 3.4, 8.2, 0], [34, 1, 6, 8.6, 1], [4, 1, 5, 8.4, 1]],
      bays   = [],
      chims  = [[108, 19, 45], [72, 19, 45], [38, 19, 45]],
      plat   = [-26, 200, 14, 0.5],
      rooms  = [[0, 24, 2], [24, 50, 0], [74, 12, 1], [86, 74, 0]]);
