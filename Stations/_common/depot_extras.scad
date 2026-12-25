// =====================================================================
//  depot_extras.scad - add-ons to rsw_depot.scad for stations drawn from photographs
//  Rib Side Works, 23 Dec 2026.  Include it AFTER rsw_depot.scad.  Same data formats (feet).
//   x_band   dark painted band round the walls, below the windows
//   x_batten board-and-batten strips      x_arch  arched window heads      x_vent  round vent in a gable
//   x_truss  stick ornament in a gable    x_rake  brackets under the overhang of a gable
//   x_jroof  gable roof with clipped (jerkinhead) ends, for a block of roof kind 5
//   x_floor2 upper floor of a two-storey block      x_lid  roof over a one-storey bay on a two-storey block
//  e = 2 low-x end, 3 high-x end.
// =====================================================================
BAY1 = 11.6;      // top of a one-storey bay on a two-storey block
TALL_BAY = false; // true = the bay runs up both storeys
function bay_top(B, plate) = B[4] > 16 && !TALL_BAY ? BAY1 : BAY_UNDER_EAVE && (B[6] == 0 || B[6] == 1 || B[6] == 3 || B[6] == 5)
    ? min(plate - 0.3, B[4] - B[7] * B[5] - 0.55) : plate - 0.3;
function _b(o) = o[5] == undef ? 0 : o[5];
function _bb(o) = o[4] == undef ? 0 : o[4];
// openings on wall s of block i: [centre, half width, bottom, top]
function _op(i, s, wins, doors, bays) = concat(
    [for (o = wins) if (_b(o) == i && o[1] == s) [o[0], o[2] / 2 + 0.4, o[4] - 0.4, o[4] + o[3] + 0.6]],
    [for (o = doors) if (_b(o) == i && o[1] == s) [o[0], o[2] / 2 + 0.4, 0, FLOOR + o[3] + 1.8]],
    [for (o = bays) if (_bb(o) == i && o[1] == s) [o[0], o[2] / 2, 0, 12]]);
module x_wall(B, s) { on_face(B, 0, s) children(); }
module x_band(blocks, wins, doors, bays, top) paint("trim") for (i = [0 : len(blocks) - 1]) let (B = blocks[i]) if (B[8] == 0) difference() {
    fbox(B[0] - 0.135, B[2] - 0.135, 0.5, B[1] + 0.27, B[3] + 0.27, top - 0.5);   // proud of the lap siding (24 Dec 2026)
    fbox(B[0] + 0.05, B[2] + 0.05, 0, B[1] - 0.1, B[3] - 0.1, top + 1);
    for (j = [0 : len(blocks) - 1]) if (j != i) let (K = blocks[j]) fbox(K[0] - 0.02, K[2] + 0.1, 0, K[1] + 0.04, K[3] - 0.2, top + 1);
    for (s = [0 : 3], o = _op(i, s, wins, doors, bays)) if (o[2] < top) on_face(B, o[0], s) translate([-ft(o[1] - 0.3), 0, -ft(1)]) cube([ft(2 * o[1] - 0.6), ft(top + 1), ft(2)]);
}
// a station that calls x_batten also sets DEPOT_LAP = false; or the lap siding shows between the battens (24 Dec 2026)
module x_batten(blocks, wins, doors, bays, z0, list) for (i = list) let (B = blocks[i]) paint("walls") for (s = [0 : 3]) {
    n0 = s < 2 ? B[0] : B[2]; n1 = n0 + (s < 2 ? B[1] : B[3]); ops = _op(i, s, wins, doors, bays);
    for (x = [n0 + 1 : 1.25 : n1 - 0.6]) { gab = ((B[6] == 1 || B[6] == 5) && s > 1) ? B[5] * (B[3] / 2 - abs(x - B[2] - B[3] / 2)) : 0;
        t = B[4] - (s < 2 ? B[7] * B[5] + 0.6 : 0.2) + gab - (gab > 0 ? 0.5 : 0);
        hit = [for (o = ops) if (abs(x - o[0]) < o[1]) o];
        lo = len(hit) > 0 ? max([for (o = hit) o[3]]) : z0;
        if (t - lo > 0.5) on_face(B, x, s) translate([-ft(0.09), ft(lo), 0]) cube([ft(0.18), ft(t - lo), ft(0.1)]); }
}
module x_arch(B, x, s, w, z) on_face(B, x, s) translate([0, ft(z), 0]) scale([1, 0.55, 1]) intersection() {
    translate([-ft(w), 0, -1]) cube([ft(2 * w), ft(w), ft(2)]);
    union() { paint("sash") difference() { cylinder(r = ft(w / 2 + 0.35), h = ft(0.25), $fn = 28); translate([0, 0, -1]) cylinder(r = ft(w / 2), h = ft(1), $fn = 28); }
              paint("glass") cylinder(r = ft(w / 2), h = ft(0.08), $fn = 28); } }
module x_vent(B, e, z, r) on_face(B, B[2] + B[3] / 2, e) translate([0, ft(z), 0]) paint("trim") { difference() { cylinder(r = ft(r), h = ft(0.3), $fn = 28); translate([0, 0, -1]) cylinder(r = ft(r - 0.35), h = ft(2), $fn = 28); }
    for (a = [-1 : 0.5 : 1]) translate([-ft(r * 0.75), ft(a * r * 0.55) - ft(0.08), 0]) cube([ft(r * 1.5), ft(0.16), ft(0.18)]); }
module _end(B, e) translate([ft(e == 2 ? B[0] : B[0] + B[1]), ft(B[2] + B[3] / 2), 0]) rotate([90, 0, e == 2 ? -90 : 90]) children();
module _stick(a, b, t = 0.35, d = 0.35) hull() for (p = [a, b]) translate([ft(p[0]), ft(p[1]), 0]) cylinder(d = ft(t), h = ft(d), $fn = 8);
module x_truss(B, e) if (DEPOT_ROOF) paint("trim") _end(B, e) translate([0, 0, ft(GABLE_OUT - 0.45)]) {
    top = B[4] + B[5] * B[3] / 2 - 0.2; h = min(5, B[5] * B[3] / 2 * 0.75); k = h / B[5];
    _stick([-k, top - h], [k, top - h]); _stick([0, top - h - 0.6], [0, top]); _stick([0, top - h], [-k / 2, top - h / 2]); _stick([0, top - h], [k / 2, top - h / 2]); }
module x_rake(B, e) if (DEPOT_ROOF && GABLE_OUT > 1.4) paint("trim") _end(B, e) for (f = [-0.98, -0.5, 0.5, 0.98]) let (y = f * B[3] / 2, z = B[4] + B[5] * B[3] / 2 * (1 - abs(f)) - 0.1, d = GABLE_OUT * 0.85)
    translate([ft(y), ft(z), 0]) rotate([0, -90, 0]) linear_extrude(ft(0.3), center = true) polygon([for (p = [[0, 0], [0, -2.2], [0.35, -2.2], [d, -0.35], [d, 0]]) [ft(p[0]), ft(p[1])]]);
// clipped gable roof; c = how far down from the ridge the ends are clipped, as a part of the roof height
module x_jroof(B, c = 0.4) { x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3]; H = B[4]; r = B[5]; ov = B[7]; g = GABLE_OUT; hr = r * w / 2; ym = y0 + w / 2;
    module prism(dz) translate([ft(x0 - g - 0.01), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(l + 2 * g + 0.02)) let (up = DEPOT_SHINGLES && r > 0.12 ? shg_line([y0 - ov, H - ov * r + dz], [ym, H + hr + dz]) : [[y0 - ov, H - ov * r + dz], [ym, H + hr + dz]])      // rows of shingles, 24 Dec 2026
        polygon([for (p = concat([[y0 - ov, H - ov * r - 0.05]], up, [for (i = [len(up) - 1 : -1 : 0]) [2 * ym - up[i][0], up[i][1]]], [[y0 + w + ov, H - ov * r - 0.05]])) [ft(p[0]), ft(p[1])]]);
    module cut(dz, e) translate([0, ft(y0 + w + ov + 2), 0]) rotate([90, 0, 0]) linear_extrude(ft(w + 2 * ov + 4)) let (zc = H + hr * (1 - c) + dz, zr = H + hr + dz + 0.01, k = hr * c / 0.9) polygon([for (p = [[x0 - g - e, H - ov * r - 3], [x0 + l + g + e, H - ov * r - 3], [x0 + l + g + e, zc - e * 0.9], [x0 + l + g - k, zr], [x0 - g + k, zr], [x0 - g - e, zc - e * 0.9]]) [ft(p[0]), ft(p[1])]]);
    if (DEPOT_ROOF) { paint("roof") difference() { intersection() { prism(0.6); cut(0.6 + (DEPOT_SHINGLES ? SHG_D : 0), 0); } intersection() { scale([1, 1, 1]) prism2(B, g); cut(0, 1); } }
        paint("trim") for (s = [0, 1]) fbox(x0 - g, s ? y0 + w - 0.3 : y0 - ov, H - ov * r - 0.6, l + 2 * g, ov + 0.3, 0.6);
        wall_paint(B[8]) intersection() { for (x = [x0, x0 + l - 0.5]) translate([ft(x), ft(y0), ft(H)]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(w), 0], [ft(w / 2), ft(hr)]]); cut(0, 0); } } }
module prism2(B, g) let (y0 = B[2], w = B[3], H = B[4], r = B[5], q = B[7] + 1, hr = r * w / 2) translate([ft(B[0] - g - 1), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(B[1] + 2 * g + 2)) polygon([for (p = [[y0 - q, H - q * r], [y0 + w / 2, H + hr], [y0 + w + q, H - q * r]]) [ft(p[0]), ft(p[1])]]);
module x_floor2(B, z = 12) if (DEPOT_ROOF && DEPOT_INTERIOR) paint("doors") fbox(B[0] + WALL - 0.05, B[2] + WALL - 0.05, z - 0.5, B[1] - 2 * WALL + 0.1, B[3] - 2 * WALL + 0.1, 0.5);
module x_lid(blocks, bays) if (!TALL_BAY) paint("roof") for (o = bays) let (K = blocks[_bb(o)], w = o[2], d = o[3]) if (K[4] > 16)
    translate([ft(o[0]), ft(K[2] + K[3]), ft(BAY1 - 0.02)]) hull() { linear_extrude(ft(0.3)) polygon([for (p = [[-w / 2 - 0.4, 0], [w / 2 + 0.4, 0], [w / 2 - 0.7 * d + 0.5, d + 0.7], [-w / 2 + 0.7 * d - 0.5, d + 0.7]]) [ft(p[0]), ft(p[1])]]);
        translate([-ft(w / 2 - 1), 0, 0]) cube([ft(w - 2), ft(0.1), ft(1.3)]); }

// roof of one block in a row of blocks: k 0 hip, 1 gable; a, b = how far it runs past the low-x and high-x walls;
// N = blocks it runs into (their rooms are kept clear)
module x_roof(B, k, a, b, N = [], ga = true, gb = true) if (DEPOT_ROOF) { ov = B[7]; r = B[5]; eave = B[4] - ov * r;
    paint("roof") difference() { roof_solid(B[0] - a, B[1] + a + b, B[2] - ov, B[3] + 2 * ov, eave, r, k); for (K = N) fbox(K[0] + 0.05, K[2] - 0.0, 0, K[1] - 0.1, K[3], K[4]); }
    paint("trim") difference() { union() { if (k == 1) for (s = [0, 1]) fbox(B[0] - a, s ? B[2] + B[3] - 0.3 : B[2] - ov, eave - 0.6, B[1] + a + b, ov + 0.3, 0.6);
        else difference() { fbox(B[0] - a, B[2] - ov, eave - 0.6, B[1] + a + b, B[3] + 2 * ov, 0.6); fbox(B[0] + 0.3, B[2] + 0.3, 0, B[1] - 0.6, B[3] - 0.6, 99); } }
        for (K = N) fbox(K[0] - 0.02, K[2], 0, K[1] + 0.04, K[3], K[4]); }
    if (k == 1) wall_paint(B[8]) for (e = [0, 1]) if (e ? gb : ga) translate([ft(e ? B[0] + B[1] - 0.5 : B[0]), ft(B[2]), ft(B[4])]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(B[3]), 0], [ft(B[3] / 2), ft(r * B[3] / 2)]]); }
// eave brackets of a block of roof kind 5
module x_eave(B, x0, x1) if (B[7] >= 2) paint("trim") for (x = [x0 : 6 : x1], s = [0, 1]) translate([ft(x), s ? ft(B[2] + B[3]) : ft(B[2]), ft(B[4] - B[7] * B[5] - 2.2)]) rotate([0, 0, s ? 0 : 180]) bracket(B[7] * 0.8, 1.6);
// eight-sided signal tower (Junction City)
module x_tower(x, y, r, z1, z2) { module oct(q) rotate(22.5) circle(r = ft(q), $fn = 8);
    translate([ft(x), ft(y), 0]) { paint("foundation") linear_extrude(ft(0.5)) oct(r); 
        paint("walls") difference() { translate([0, 0, ft(0.5)]) linear_extrude(ft(z2 - 0.5)) oct(r); translate([0, 0, ft(FLOOR)]) linear_extrude(ft(z1 - FLOOR - 0.5)) oct(r - 0.6); translate([0, 0, ft(z1)]) linear_extrude(ft(z2 - z1 - 0.4)) oct(r - 0.6);
            for (i = [0 : 7]) rotate(i * 45) translate([ft(r * cos(22.5)), 0, 0]) { translate([-ft(1), -ft(1.3), ft(z1 + 2.8)]) cube([ft(2), ft(2.6), ft(4.6)]); if (i < 5) translate([-ft(1), -ft(1.2), ft(FLOOR + 2.6)]) cube([ft(2), ft(2.4), ft(5.4)]); } }
        for (i = [0 : 7]) rotate(i * 45) translate([ft(r * cos(22.5)), 0, 0]) rotate([90, 0, 90]) { window(2.6, 4.6, z1 + 2.8); if (i < 5) window(2.4, 5.4, FLOOR + 2.6); }
        paint("trim") for (z = [z1 + 0.6, z2 - 0.5]) translate([0, 0, ft(z)]) linear_extrude(ft(0.4)) difference() { oct(r + 0.15); oct(r - 0.2); }
        if (DEPOT_ROOF) paint("roof") hull() { translate([0, 0, ft(z2 - 0.4)]) linear_extrude(ft(0.4)) oct(r + 2.8); translate([0, 0, ft(z2 + 4.6)]) linear_extrude(ft(0.3)) oct(0.3); } } }

// hip roof with small upright gables at the ridge ends (roof kind 5)
module x_gablet(B, q = 0.42) if (DEPOT_ROOF) { x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3]; H = B[4]; r = B[5]; ov = B[7]; g = w * q; zg = H + r * (w - g) / 2; xi = (w - g) / 2 - 0.6;
    paint("roof") { roof_solid(x0 - ov, l + 2 * ov, y0 - ov, w + 2 * ov, H - ov * r, r, 0); roof_solid(x0 + xi - 0.8, l - 2 * xi + 1.6, y0 + (w - g) / 2 - 0.4, g + 0.8, zg - 0.4 * r + 0.1, r, 1); }
    paint("trim") difference() { fbox(x0 - ov, y0 - ov, H - ov * r - 0.6, l + 2 * ov, w + 2 * ov, 0.6); fbox(x0 + 0.3, y0 + 0.3, 0, l - 0.6, w - 0.6, 99); }
    wall_paint(B[8]) for (x = [x0 + xi, x0 + l - xi - 0.4]) translate([ft(x), ft(y0 + (w - g) / 2), ft(zg - 0.3)]) rotate([90, 0, 90]) linear_extrude(ft(0.4)) polygon([[0, 0], [ft(g), 0], [ft(g / 2), ft(r * g / 2 + 0.3)]]); }
// steep gabled roof of width w2 rising out of a low hip roof (Hartford)
module x_upper(B, w2, rs = 0.95) if (DEPOT_ROOF) { x0 = B[0]; l = B[1]; ym = B[2] + B[3] / 2; z0 = B[4] + B[5] * (B[3] - w2) / 2; g = 1.5;
    paint("roof") roof_solid(x0 - g, l + 2 * g, ym - w2 / 2 - 0.6, w2 + 1.2, z0 - 0.4, rs, 1);
    wall_paint(B[8]) for (x = [x0 + 0.2, x0 + l - 0.7]) translate([ft(x), ft(ym - w2 / 2), ft(B[4] - 0.5)]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(w2), 0], [ft(w2), ft(z0 - B[4] + 0.5)], [ft(w2 / 2), ft(z0 - B[4] + 0.5 + rs * w2 / 2)], [0, ft(z0 - B[4] + 0.5)]]);
    for (e = [2, 3], k = [-1.6, 1.6]) on_face([x0 + 0.2, l - 0.4, B[2], B[3]], ym + k, e) window(2.2, 3.2, z0 + 1.6); }
// square two-storey signal tower on the track side (Green Island)
module x_sqtower(x, y, w, d, z1, z2) { K = [x, w, y, d]; paint("foundation") fbox(x, y, 0, w, d, 0.5);
    paint("walls") difference() { fbox(x, y, 0.5, w, d, z2 - 0.5); fbox(x + 0.6, y + 0.6, FLOOR, w - 1.2, d - 1.2, z1 - FLOOR - 0.5); fbox(x + 0.6, y + 0.6, z1, w - 1.2, d - 1.2, z2 - z1 - 0.4);
        for (k = [-1, 1]) on_face(K, x + w / 2 + k * w / 4, 1) { translate([-ft(1.7), ft(z1 + 2.8), -ft(1)]) cube([ft(3.4), ft(4.6), ft(2)]); translate([-ft(1.3), ft(FLOOR + 2.4), -ft(1)]) cube([ft(2.6), ft(6), ft(2)]); }
        for (s = [2, 3], k = [-1, 1]) on_face(K, y + d / 2 + k * d / 4, s) translate([-ft(1.1), ft(z1 + 2.8), -ft(1)]) cube([ft(2.2), ft(4.6), ft(2)]); }
    for (k = [-1, 1]) on_face(K, x + w / 2 + k * w / 4, 1) { window(3.4, 4.6, z1 + 2.8); window(2.6, 6, FLOOR + 2.4); }
    for (s = [2, 3], k = [-1, 1]) on_face(K, y + d / 2 + k * d / 4, s) window(2.2, 4.6, z1 + 2.8);
    paint("trim") difference() { fbox(x - 0.15, y - 0.15, z1 + 0.6, w + 0.3, d + 0.3, 0.4); fbox(x + 0.1, y + 0.1, 0, w - 0.2, d - 0.2, 99); }
    if (DEPOT_ROOF) { paint("roof") roof_solid(x - 2.2, w + 4.4, y - 2.2, d + 4.4, z2 - 0.6, 0.5, 0); } }
