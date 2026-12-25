// depot_plan.scad - depots drawn from the outline of the floor plan (canted ends, octagons, turrets).  Rib Side Works, 24 Dec 2026.
// Include after rsw_depot.scad.  All sizes in feet.  P = wall outline, corners in order with the inside on the left; wall i runs from P[i] to the next corner.
function pl_n(P, i) = P[(i + 1) % len(P)];
function pl_len(P, i) = norm(pl_n(P, i) - P[i]);
function pl_ang(P, i) = let (v = pl_n(P, i) - P[i]) atan2(v[1], v[0]);
// place a child on wall i, u ft from its start (u < 0: in the middle): x along the wall, y up, z outward
module pl_at(P, i, u = -1) { L = pl_len(P, i); q = P[i] + (pl_n(P, i) - P[i]) * (u < 0 ? 0.5 : u / L);
    translate([ft(q[0]), ft(q[1]), 0]) rotate([0, 0, pl_ang(P, i)]) rotate([90, 0, 0]) children(); }
// place a child on corner i, looking out along the middle of the corner
module pl_corner(P, i) { a = pl_ang(P, (i + len(P) - 1) % len(P)); b = pl_ang(P, i); d = ((b - a + 540) % 360) - 180;
    translate([ft(P[i][0]), ft(P[i][1]), 0]) rotate([0, 0, a + d / 2]) rotate([90, 0, 0]) children(); }
module pl_out(P, o = 0) offset(delta = ft(o)) polygon([for (p = P) [ft(p[0]), ft(p[1])]]);
module pl_slab(P, o, z, h) translate([0, 0, ft(z)]) linear_extrude(ft(h)) pl_out(P, o);
// openings: [wall, u, "w", w, h, sill]  or  [wall, u, "d", w, h, type]   (type as in rsw_depot: 0 passenger, 1 double, 2 freight)
module pl_holes(P, O) for (o = O) pl_at(P, o[0], o[1]) translate([-ft(o[3] / 2), ft(o[2] == "w" ? o[5] : FLOOR), -ft(WALL + 0.5)]) cube([ft(o[3]), ft(o[4]), ft(WALL + 1.2)]);
module pl_fill(P, O, sid = 2) for (o = O) pl_at(P, o[0], o[1]) if (o[2] == "w") window(o[3], o[4], o[5]); else door(o[3], o[4], o[5], true, sid);
module pl_wall(P, O, z0, z1) difference() { pl_slab(P, 0, z0, z1 - z0); pl_slab(P, -WALL, z0 - 0.1, z1 - z0 + 0.2); pl_holes(P, O); }
// rough stone blocks standing off the wall between z0 and z1
module pl_blocks(P, O, z0, z1, rows, len0 = 2.1) difference() { h = (z1 - z0) / rows;
    for (i = [0 : len(P) - 1], r = [0 : rows - 1]) let (L = pl_len(P, i), n = max(1, round(L / len0)), s = r % 2 ? 0.5 : 0) pl_at(P, i, 0)
        for (k = [0 : n - 1 + (r % 2)]) let (a = max(0, (k - s) * L / n), b = min(L, (k + 1 - s) * L / n)) if (b - a > 0.2)
            hull() { translate([ft(a + 0.04), ft(z0 + r * h + 0.04), -ft(0.05)]) cube([ft(b - a - 0.08), ft(h - 0.08), ft(0.08)]);
                     translate([ft(a + 0.14), ft(z0 + r * h + 0.14), 0]) cube([ft(b - a - 0.28), ft(h - 0.28), ft(0.16)]); }
    for (o = O) if (o[2] == "d") pl_at(P, o[0], o[1]) translate([-ft(o[3] / 2 + 0.35), 0, -ft(1)]) cube([ft(o[3] + 0.7), ft(FLOOR + o[4]), ft(2)]); }
// stone lintel over, and sill under, each opening
module pl_stones(P, O, top, sill = true) paint("stone") for (o = O) pl_at(P, o[0], o[1]) { b = o[2] == "w" ? o[5] + o[4] + 0.45 : FLOOR + o[4] + 1.66;
    if (top - b > 0.2) translate([-ft(o[3] / 2 + 0.75), ft(b), -ft(0.1)]) cube([ft(o[3] + 1.5), ft(top - b), ft(0.22)]);
    if (sill && o[2] == "w") translate([-ft(o[3] / 2 + 0.6), ft(o[5] - 0.75), -ft(0.1)]) cube([ft(o[3] + 1.2), ft(0.4), ft(0.4)]); }
// shingled roof over a convex outline: Q = [[in from the eave edge, height], ...] from the edge up; the rows follow the curve
module pl_roof(P, ov, Q, smooth = 0) if (DEPOT_ROOF) paint("roof") for (j = [0 : len(Q) - 2]) let (a = Q[j], b = Q[j + 1], L = norm(b - a), n = DEPOT_SHINGLES && j >= smooth ? max(1, round(L / SHG)) : 1)
    for (i = [0 : n - 1]) let (p = a + (b - a) * i / n, q = a + (b - a) * (i + 1) / n) hull() {
        translate([0, 0, ft(p[1])]) linear_extrude(ft(n > 1 ? SHG_D : 0.05)) pl_out(P, ov - p[0]);
        translate([0, 0, ft(q[1])]) linear_extrude(ft(0.015)) pl_out(P, ov - q[0]); }
// iron cresting along a ridge from a to b at height z, with a scroll at each end listed in sc
module pl_crest(a, b, z, sc = [0, 1]) if (DEPOT_ROOF) paint("trim") { L = norm(b - a); n = max(2, round(L / 1.5));
    translate([ft(a[0]), ft(a[1]), ft(z)]) rotate([0, 0, atan2(b[1] - a[1], b[0] - a[0])]) {
        translate([0, -ft(0.3), -ft(0.5)]) cube([ft(L), ft(0.6), ft(0.55)]);
        translate([0, -ft(0.1), 0]) cube([ft(L), ft(0.2), ft(0.45)]);
        for (i = [0 : n - 1]) translate([ft((i + 0.5) * L / n), ft(0.1), ft(0.4)]) rotate([90, 0, 0]) cylinder(r = ft(0.42), h = ft(0.2), $fn = 16);
        for (e = sc) translate([ft(e ? L : 0), ft(0.14), ft(0.75)]) rotate([90, 0, 0]) difference() { cylinder(r = ft(0.75), h = ft(0.28), $fn = 24); translate([0, 0, -1]) cylinder(r = ft(0.32), h = ft(1) + 2, $fn = 16); } } }
module pl_finial(x, y, z, h = 1.6) if (DEPOT_ROOF) paint("trim") translate([ft(x), ft(y), ft(z)]) { cylinder(r1 = ft(0.45), r2 = ft(0.12), h = ft(h), $fn = 12); translate([0, 0, ft(h)]) sphere(r = ft(0.22), $fn = 12); }
// straight eave brace as on the 1898-1900 sheets: wall post with a turned foot, arm under the soffit, slanted brace.  d reach, h drop, top = soffit
module pl_brace(d, h, top) { t = 0.42; module b(z, y) translate([-ft(t / 2), ft(y), ft(z)]) cube([ft(t), ft(0.3), ft(0.3)]);
    paint("trim") { translate([-ft(t / 2), ft(top - h), -ft(0.05)]) cube([ft(t), ft(h), ft(0.4)]);
        translate([-ft(t / 2), ft(top - 0.4), 0]) cube([ft(t), ft(0.4), ft(d)]);
        hull() { b(0.1, top - h + 0.7); b(d - 0.75, top - 0.6); }
        for (k = [0, 0.38]) translate([-ft(t / 2), ft(top - h - 0.05 + k), ft(0.3)]) rotate([0, 90, 0]) cylinder(r = ft(0.24), h = ft(t), $fn = 14); } }
module pl_chimney(x, y, l, w, top, cap = "chimney") { f = CHIM_FLUE;
    paint("chimney") difference() { fbox(x - l / 2, y - w / 2, FLOOR, l, w, top - 0.6 - FLOOR); fbox(x - l / 2 + 0.4, y - w / 2 + 0.4, top - 2.5, l - 0.8, w - 0.8, 3); }
    paint(cap) difference() { fbox(x - l / 2 - 0.2, y - w / 2 - 0.2, top - 0.6, l + 0.4, w + 0.4, 0.6); fbox(x - l / 2 + 0.4, y - w / 2 + 0.4, top - 2.5, l - 0.8, w - 0.8, 3); }
    paint("roof") fbox(x - l / 2 + 0.35, y - w / 2 + 0.35, top - 2.6, l - 0.7, w - 0.7, 0.1); }
module pl_part(x0, y0, x1, y1, top, gaps = []) paint("stucco") difference() {      // inside partition with door gaps [from start, width]
    L = norm([x1 - x0, y1 - y0]); translate([ft(x0), ft(y0), 0]) rotate([0, 0, atan2(y1 - y0, x1 - x0)]) difference() {
        translate([0, -ft(0.2), ft(FLOOR)]) cube([ft(L), ft(0.4), ft(top - FLOOR)]);
        for (g = gaps) translate([ft(g[0]), -ft(1), ft(FLOOR + (g[2] == undef ? 0 : g[2]))]) cube([ft(g[1]), ft(2), ft(g[2] == undef ? 7 : 3)]); } }
