// =====================================================================
//  MILWAUKEE ROAD - CEDAR RAPIDS, IA DEPOT
//  Rib Side Works.  REV 3, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: photographs of 1921 (MPL MilwRoad 7317) for the look; Sanborn fire insurance map, edition 006 (corrected to about 1949), for the plan: about 129 ft long, 39.5 ft wide for 48 ft at the First Avenue end and 30.5 ft wide for the rest, a 16 ft square tower 50 ft high at the First Avenue corner on the track side, baggage room at the far end, an office bay on the track side, and a canopy about 210 ft long against the track wall and 73 ft past the end.
//  The version before it is kept as Notes/Cedar_Rapids_Depot_rev2.scad.
//  ESTIMATE: how many gables there were and where, the heights except the tower, the openings, the rooms except the baggage room, and the colours. The Gazette gives 160 x 38 ft; the map measures shorter, and the model follows the map.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// a stone course round the walls, cut away at the doors; cuts = [x, y, half width]
module ring(x0, l, y0, w, z, h, out = 0.15, cuts = [], p = "stone") paint(p) difference() { fbox(x0 - out, y0 - out, z, l + 2 * out, w + 2 * out, h); fbox(x0 + 0.1, y0 + 0.1, z - 0.1, l - 0.2, w - 0.2, h + 0.2);
    for (c = cuts) fbox(c[0] - c[2], c[1] - c[2], z - 0.2, 2 * c[2], 2 * c[2], h + 0.4); }
module clock() { paint("stone") cylinder(r = ft(2.6), h = ft(0.5), $fn = 32); paint("doors") translate([0, 0, ft(0.45)]) { cylinder(r = ft(2.1), h = ft(0.12), $fn = 32); }
    paint("stone") translate([0, 0, ft(0.5)]) { translate([-ft(0.12), 0, 0]) cube([ft(0.24), ft(1.7), ft(0.15)]); translate([0, -ft(0.12), 0]) cube([ft(1.2), ft(0.24), ft(0.15)]); } }
// tower, porch and stonework: u runs from the tower end, v from the track side
translate([ft(129), ft(39.5), 0]) rotate([0, 0, 180]) {
ring(0, 48, 0, 39.5, 0.5, 3.2, 0.25, [[24, 0, 3.4], [40, 39.5, 3.4], [16, 39.5, 3.4], [48, 15, 16.4], [0, 8, 9.4], [8, 0, 9.4]]);
ring(48, 81, 0, 30.5, 0.5, 3.2, 0.25, [[62, 0, 3.4], [55, 0, 8], [90, 0, 3.4], [112, 0, 4], [72, 30.5, 3.4], [112, 30.5, 4], [48, 15, 16.4]]);
ring(-1, 18, -1, 18, 0.5, 3.2, 0.25, [[8, -1, 3.4], [-1, 8, 3.4], [17, 17, 17]]);
for (z = [17.6, 35.6, 43]) ring(-1, 18, -1, 18, z, 0.6, 0.35);
if (DEPOT_ROOF) { paint("roof") difference() { hull() { fbox(-14, -14, 12.2, 48, 47, 0.5); fbox(-1.2, -1.2, 17.4, 24, 24, 0.3); }    // porch roof wrapped round the tower
        fbox(-0.9, -0.9, 11, 60, 60, 12); fbox(-15, -15, 10.5, 60, 60, 1.6); }
    paint("trim") { fbox(-14, -14, 11.6, 48, 0.9, 0.7); fbox(-14, -14, 11.6, 0.9, 47, 0.7); } }
paint("brick") for (p = [[-13, -13], [2, -13], [17, -13], [31, -13], [-13, 2], [-13, 17], [-13, 30]]) fbox(p[0], p[1], 0, 2, 2, 11.7);
translate([ft(8), ft(-1), ft(30)]) rotate([90, 0, 0]) clock();
translate([ft(-1), ft(8), ft(30)]) rotate([90, 0, -90]) clock();
paint("trim") translate([ft(8), ft(8), ft(55)]) cylinder(r1 = ft(0.5), r2 = ft(0.1), h = ft(5), $fn = 8);
}
function row(xs, s, y, b, w = 4, h = 7) = [for (x = xs) [x, s, w, h, y, b]];
function four(b, s, c) = row([c - 5.4, c - 1.8, c + 1.8, c + 5.4], s, 18.6, b, 3, 5.4);
blocks = [[0, 81, 9, 30.5, 19.4, 0.9, 0, 2, 2], [112, 18, 22.5, 18, 46.5, 1.15, 0, 2.4, 2], [81, 48, 0, 39.5, 19.4, 0.8, 0, 2, 2],
          [6, 18, 25.5, 14, 25, 1, 2, 0.6, 2], [31, 18, 25.5, 14, 25, 1, 2, 0.6, 2], [56, 18, 25.5, 14, 25, 1, 2, 0.6, 2], [87, 18, 25.5, 14, 25, 1, 2, 0.6, 2],
          [18, 18, 9, 14, 25, 1, 2, 0.6, 2], [48, 18, 9, 14, 25, 1, 2, 0.6, 2], [96, 18, 0, 14, 25, 1, 2, 0.6, 2], [115, 14, 2, 18, 25, 1, 1, 0.6, 2]];
wins   = concat(row([8, 28, 47, 57], 1, 4, 0), row([6, 30, 44, 68], 0, 4, 0), row([15, 24, 33], 2, 4, 0), row([87, 97], 1, 4, 2), row([98, 105, 122], 0, 4, 2), row([5, 15], 3, 4, 2),
          four(3, 1, 15), four(4, 1, 40), four(5, 1, 65), four(6, 1, 96), four(7, 0, 27), four(8, 0, 57), four(9, 0, 105), four(10, 3, 11),
          row([116.4, 121, 125.6], 1, 37.6, 1, 3.4, 5), row([26.7, 31.5, 36.3], 3, 37.6, 1, 3.4, 5));
doors  = [[17, 1, 7, 8.6, 1, 0], [17, 0, 7, 8.6, 1, 0], [39, 1, 5, 8.4, 1, 0], [57, 0, 5, 8.4, 1, 0], [105, 1, 5, 8.6, 1, 2], [89, 0, 5, 8.6, 1, 2], [113, 0, 5, 8.6, 1, 2], [121, 1, 6, 8.6, 1, 1], [31.5, 3, 6, 8.6, 1, 1]];
bays   = [[72.5, 1, 14, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      pavs   = [[-73, 167.5, 40, 16.4, 13.4, 0.25, 1, 0.6, 12, 2]],
      chims  = [[100, 19.7, 45], [58, 24, 45], [26, 24, 45]],
      plat   = [-75, 219, 20, 0.5],
      rooms  = [[0, 45, 2], [45, 18, 0], [63, 18, 1]]);
