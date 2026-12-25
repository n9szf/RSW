// =====================================================================
//  depot_gables.scad - steep, flared and clipped gable roofs, cross gables, stone gables and stone trim
//  Rib Side Works, 23 Dec 2026 (Winona, Marinette, Bedford).  Include AFTER rsw_depot.scad and depot_extras.scad.
//  Data in feet.  P = half profile of a roof: [[distance from the ridge line, height], ...] from the eave in to [0, ridge].
// =====================================================================
function g_sym(P) = concat([for (p = P) [-p[0], p[1]]], [for (i = [len(P) - 2 : -1 : 0]) P[i]]);
function g_ft(L) = [for (p = L) [ft(p[0]), ft(p[1])]];
function g_z(P, d, i = 0) = d >= P[i + 1][0] || i >= len(P) - 2 ? P[i][1] + (P[i + 1][1] - P[i][1]) * (P[i][0] - d) / (P[i][0] - P[i + 1][0]) : g_z(P, d, i + 1);   // roof height at distance d
module g_along(x0, x1, ym) translate([ft(x0), ft(ym), 0]) rotate([90, 0, 90]) linear_extrude(ft(x1 - x0)) children();     // section in y-z, run along x
module g_shell(P, t = 0.7) let (S = g_sym(P), n = len(P), up = DEPOT_SHINGLES ? [for (i = [0 : n - 2]) each shg_line([-P[i][0], P[i][1] + t], [-P[i + 1][0], P[i + 1][1] + t])] : [for (p = P) [-p[0], p[1] + t]])      // rows of shingles, 24 Dec 2026
    polygon(g_ft(concat(up, [for (i = [len(up) - 1 : -1 : 0]) [-up[i][0], up[i][1]]], [for (i = [len(S) - 1 : -1 : 0]) S[i]])));
// side view that clips both ends: zc = height of the clipped edge, k = run back to the ridge at zr
module g_clip(x0, x1, zc, k, zr, w) translate([0, ft(w), 0]) rotate([90, 0, 0]) linear_extrude(ft(2 * w))
    polygon(g_ft([[x0 - 0.01, 0], [x1 + 0.01, 0], [x1 + 0.01, zc], [x1 - k, zr], [x0 + k, zr], [x0 - 0.01, zc]]));
// main roof along x from x0 to x1 (overhangs included); zc > 0 = ends clipped at that height
module g_roof(x0, x1, ym, P, zc = 0, k = 0, t = 0.7) if (DEPOT_ROOF) { zr = P[len(P) - 1][1]; paint("roof") {
    if (zc == 0) g_along(x0, x1, ym) g_shell(P, t);
    else { intersection() { g_along(x0, x1, ym) g_shell(P, t); translate([0, ft(ym), 0]) g_clip(x0, x1, zc + t, k, zr + t + 0.01, 60); }
        for (e = [0, 1]) intersection() { g_along(x0, x1, ym) polygon(g_ft([for (p = g_sym(P)) [p[0], p[1] + t]]));      // the sloping clips
            translate([0, ft(ym + 60), 0]) rotate([90, 0, 0]) linear_extrude(ft(120)) polygon(g_ft([for (p = [[0, zc], [k, zr], [k, zr + t], [0, zc + t]]) [e ? x1 - p[0] : x0 + p[0], p[1]]])); } } }
    paint("trim") for (s = [-1, 1]) translate([ft(x0), ft(ym + s * P[0][0]) - (s > 0 ? ft(0.4) : 0), ft(P[0][1] - 0.35)]) cube([ft(x1 - x0), ft(0.4), ft(0.55)]); }
// end wall under the roof, above the plate; hw = half width of the wall
module g_end(x, ym, hw, P, z0, zc = 99, sid = 0, th = 0.6) if (DEPOT_ROOF) wall_paint(sid) g_along(x, x + th, ym) intersection() {
    polygon(g_ft(concat([[-hw, z0], [-hw, g_z(P, hw)]], [for (p = g_sym(P)) if (abs(p[0]) < hw) p], [[hw, g_z(P, hw)], [hw, z0]])));
    translate([-ft(hw + 1), 0]) square([ft(2 * hw + 2), ft(zc)]); }
// bargeboards on a gable end
module g_barge(x, ym, P, zc = 99, w = 0.9, th = 0.35) if (DEPOT_ROOF) paint("trim") g_along(x, x + th, ym) intersection() {
    let (S = g_sym(P)) polygon(g_ft(concat([for (p = S) [p[0], p[1] + 0.05]], [for (i = [len(S) - 1 : -1 : 0]) [S[i][0], S[i][1] - w]])));
    translate([-ft(60), 0]) square([ft(120), ft(zc)]); }
// put a thing drawn with its face at y = 0, looking to +y, on the town (s 0) or track (1) side, or the low-x (2) or high-x (3) end
module g_at(x, y, s) translate([ft(x), ft(y), 0]) rotate([0, 0, [180, 0, 90, -90][s]]) children();
// cross gable: hw half width of its roof at the foot zf, peak zp; hb, z0, z1 the wall below it; back = how far its ridge runs in
module g_cross(hw, zf, zp, hb, z0, z1, back, sid = 2, out = 1.2) if (DEPOT_ROOF) { P = [[hw, zf], [0, zp]];
    rotate([0, 0, 90]) {
        paint("roof") g_along(-back, out, 0) g_shell(P);
        paint("walls") g_along(-0.6, 0, 0) polygon(g_ft([[-(hw - 0.1), zf], [hw - 0.1, zf], [0, zp]]));
        g_barge(out - 0.34, 0, P);
        paint("trim") { g_along(-0.1, 0.25, 0) translate([-ft(hw - 0.2), ft(zf)]) square([ft(2 * hw - 0.4), ft(0.5)]);
            if (hw > hb + 0.5) for (k = [-hw, hb]) g_along(-3, out - 0.3, 0) translate([ft(k), ft(zf - 0.15)]) square([ft(hw - hb), ft(0.25)]); } }
    if (z1 > z0) wall_paint(sid) difference() { fbox(-hb, -back * 0.5, z0, 2 * hb, back * 0.5, z1 - z0); fbox(-hb + 0.6, -back, z0 - 1, 2 * hb - 1.2, back - 0.6, z1 - z0 + 0.4); } }
// stone gable or dormer front with raised coping: hw half width, z0 foot, zs shoulder, zp peak; roof runs back
module g_stone(hw, z0, zs, zp, back, win, fin = false) if (DEPOT_ROOF) { P = [[hw, zs], [0, zp]];
    paint("stone") rotate([0, 0, 90]) { g_along(-0.9, 0, 0) polygon(g_ft([[-hw, z0], [hw, z0], [hw, zs], [0, zp], [-hw, zs]]));
        g_along(-1.1, 0.25, 0) polygon(g_ft([[-hw - 0.3, zs - 0.3], [-hw - 0.3, zs + 0.4], [0, zp + 0.8], [hw + 0.3, zs + 0.4], [hw + 0.3, zs - 0.3], [hw - 0.4, zs - 0.1], [0, zp - 0.1], [-hw + 0.4, zs - 0.1]]));
        g_along(-0.1, 0.14, 0) translate([0, ft(zp - (zp - zs) * 0.6)]) scale([1, 0.6]) circle(r = ft((zp - zs) * 0.34), $fn = 24); }     // carved panel
    paint("roof") rotate([0, 0, 90]) { g_along(-back, -0.85, 0) translate([0, -ft(0.7)]) g_shell(P);
        for (k = [-hw, hw - 0.5]) g_along(-back, -0.85, 0) translate([ft(k), ft(z0)]) square([ft(0.5), ft(zs - z0 - 0.3)]); }
    if (fin) paint("stone") translate([0, -ft(0.4), ft(zp + 0.5)]) for (q = [[0.7, 0, 0.6], [0.35, 0.5, 0.8], [0.75, 1.2, 0.4], [0.3, 1.5, 0.9], [0.5, 2.3, 0.5]]) translate([0, 0, ft(q[1])]) cylinder(r = ft(q[0]), h = ft(q[2]), $fn = 16);
    translate([0, 0.01, 0]) rotate([90, 0, 180]) g_win(win[0], win[1], win[2], win[3]); }
module g_win(w, h, sill, n = 1) { window(w, h, sill); if (n > 1) paint("sash") for (i = [1 : n - 1]) translate([ft(-w / 2 + i * w / n - 0.1), ft(sill), 0]) cube([ft(0.2), ft(h), ft(0.22)]); }
// brackets under a deep eave, reach d, drop h, top at z = top, on side s of block B from a to b
module g_brk(B, s, a, b, step, top, d, h) if (DEPOT_ROOF) paint("trim") for (v = [a : step : b + 0.01]) translate([ft(s == 2 ? B[0] : s == 3 ? B[0] + B[1] : v), ft(s == 0 ? B[2] : s == 1 ? B[2] + B[3] : v), ft(top - h)]) rotate([0, 0, [180, 0, 90, -90][s]]) scale([1.6, 1, 1]) bracket(d, h);
// limestone: quoins on the corners of a block (0 low x town, 1 high x town, 2 low x track, 3 high x track)
module g_quoins(B, z1, list = [0, 1, 2, 3], z0 = 0.5) paint("stone") for (c = list, i = [0 : floor((z1 - z0) / 1.1) - 1]) let (L = i % 2 == 0 ? 1.7 : 1.0, M = i % 2 == 0 ? 1.0 : 1.7, hx = c % 2 == 1, hy = c > 1) {
    fbox(hx ? B[0] + B[1] - L + 0.13 : B[0] - 0.13, hy ? B[2] + B[3] - 0.5 : B[2] - 0.13, z0 + i * 1.1, L, 0.63, 1.04);
    fbox(hx ? B[0] + B[1] - 0.5 : B[0] - 0.13, hy ? B[2] + B[3] - M + 0.13 : B[2] - 0.13, z0 + i * 1.1, 0.63, M, 1.04); }
module g_belt(blocks, i, z, h, wins, doors, bays) let (B = blocks[i]) paint("stone") difference() { fbox(B[0] - 0.12, B[2] - 0.12, z, B[1] + 0.24, B[3] + 0.24, h); fbox(B[0] + 0.05, B[2] + 0.05, z - 1, B[1] - 0.1, B[3] - 0.1, h + 2);
    for (s = [0 : 3], o = _op(i, s, wins, doors, bays)) if (o[2] < z && o[3] > z) on_face(B, o[0], s) translate([-ft(o[1] - 0.05), 0, -ft(1)]) cube([ft(2 * o[1] - 0.1), ft(60), ft(2)]); }
module g_sur(w, h, sill, foot = true) paint("stone") { n = ceil(h / 1.3); for (k = [-1, 1], i = [0 : n - 1]) let (q = i % 2 == 0 ? 0.95 : 0.6) translate([k > 0 ? ft(w / 2 + 0.3) : -ft(w / 2 + 0.3 + q), ft(sill + i * h / n), 0]) cube([ft(q), ft(h / n - 0.04), ft(0.16)]);
    translate([-ft(w / 2 + 1.1), ft(sill + h + 0.4), 0]) cube([ft(w + 2.2), ft(0.7), ft(0.2)]); if (foot) translate([-ft(w / 2 + 1.1), ft(sill - 0.8), 0]) cube([ft(w + 2.2), ft(0.5), ft(0.3)]); }
// painted band of a second colour round the foot of frame walls (paint "stone"), with a dark rail on top
module g_band(blocks, wins, doors, bays, top, list) for (q = [["stone", 0.5, top - 0.5, 0.135], ["trim", top - 0.3, 0.35, 0.16]]) paint(q[0]) for (i = list) let (B = blocks[i], g = q[3]) difference() {
    fbox(B[0] - g, B[2] - g, q[1], B[1] + 2 * g, B[3] + 2 * g, q[2]); fbox(B[0] + 0.05, B[2] + 0.05, 0, B[1] - 0.1, B[3] - 0.1, top + 1);
    for (j = [0 : len(blocks) - 1]) if (j != i) let (K = blocks[j]) fbox(K[0] - 0.02, K[2] + 0.1, 0, K[1] + 0.04, K[3] - 0.2, top + 1);
    for (s = [0 : 3], o = _op(i, s, wins, doors, bays)) if (o[2] < top) on_face(B, o[0], s) translate([-ft(o[1] - 0.05), 0, -ft(1)]) cube([ft(2 * o[1] - 0.1), ft(top + 1), ft(2)]); }
