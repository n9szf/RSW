// =====================================================================
// Rib Side Works - Amtrak single-level shared body  (5 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\single_level_shell.scad
// Used by the Amfleet (AM-01/02), Horizon (AM-06), Viewliner (AM-07/08)
// and Heritage (AM-10) kits. Needs amtrak_common.scad first.
//
// Coordinates as the Superliner shell: X from the A end, Y across,
// Z up from top of rail.  Set SG_FAM before using: "amfleet", "horizon",
// "viewliner" or "heritage".
//
// KNOWN: 85 ft 0 in nominal car, 59 ft 6 in truck centres, outline per
//   Amtrak D 05-1355 Rev E (in hand); floor 51 in above rail for Amfleet,
//   Viewliner, Horizon (FRA ADA platform guidance); coupler 34.5 in ATOR
//   (TS 1139). Amfleet 10 ft 6 in wide, 12 ft 8 in high; Viewliner 14 ft
//   high (Station Program and Planning Guide).
// ESTIMATE: body length over end sills, cross-section curves, side sill
//   height, window heights. Each value is marked.
// =====================================================================

SG_L_BODY  = is_undef(CAR_L_BODY) ? 83 + 6/12 : CAR_L_BODY;    // ESTIMATE body over end sills (85 ft 4 in over couplers)
SG_TRUCK_CTR = is_undef(CAR_TRUCK_CTR) ? 59 + 6/12 : CAR_TRUCK_CTR;    // KNOWN for Amfleet, Horizon, Viewliner; heritage cars set CAR_TRUCK_CTR
SG_FLOOR   = 51/12;          // KNOWN floor 51 in above rail (FRA)
SG_CLEAR_MARGIN_IN = 0.5;
include <amtrak_clearance_single_level.scad>

// Half cross-sections, [half-width, height] in feet, from the side sill up
// to the roof centre. ESTIMATE shapes, fitted inside D 05-1355.
SG_PROFILES = [
  ["amfleet",   [[4.70, 3.30], [5.10, 3.80], [5.25, 5.00], [5.25, 7.80], [5.05, 9.60],
                 [4.55, 10.90], [3.70, 11.90], [2.40, 12.45], [0, 12.67]]],      // tube, 12 ft 8 in
  ["horizon",   [[5.00, 3.30], [5.25, 3.70], [5.25, 10.40], [4.85, 11.40],
                 [3.90, 12.15], [2.40, 12.65], [0, 12.85]]],                     // Comet-type, ESTIMATE 12 ft 10 in
  ["viewliner", [[5.00, 3.30], [5.25, 3.70], [5.25, 11.60], [4.95, 12.50],
                 [4.20, 13.30], [3.00, 13.85], [0, 14.00]]],                     // 14 ft 0 in
  ["heritage",  [[4.95, 3.30], [5.04, 3.75], [5.04, 11.25], [4.70, 12.10],
                 [3.70, 13.00], [2.10, 13.42], [0, 13.54]]],                      // MILW 1947 coach: 10 ft 1 in wide, 13 ft 6.5 in (CMO-117 p.277); roof curve ESTIMATE
  ["hilevel",   [[4.95, 3.30], [5.00, 4.00], [5.00, 13.80], [4.60, 14.80], [3.40, 15.35], [0, 15.55]]],   // Santa Fe Hi-Level / CNW bi-level, about 15 ft 6 in (CMO-117); shape ESTIMATE, taller than the single-level clearance
  ["venture",   [[4.80, 3.30], [5.25, 4.30], [5.25, 10.90], [5.05, 12.30],
                 [4.40, 13.25], [3.00, 13.85], [0, 14.00]]]                     // Siemens Venture: 10 ft 6 in wide, 14 ft 0 in high (spec); shape ESTIMATE from end photo of 4015
];
function sg_half(f) = [for (p = SG_PROFILES) if (p[0] == f) p[1]][0];
function sg_H(f) = sg_half(f)[len(sg_half(f)) - 1][1];
function sg_Wmax(f) = 2 * max([for (p = sg_half(f)) p[0]]);
SG_SILL = 3.30;              // ESTIMATE bottom of the side sheets

function sg_L(s) = ft(SG_L_BODY, s);
function sg_W(s, f) = ft(sg_Wmax(f), s);
function sg_wall(s) = s == "G" ? 2.4 : s == "O" ? 2.0 : 1.4;

// Cross-section (Y,Z) solid from z0 up, smoothed, kept inside D 05-1355.
module sg_profile(s, f, z0, inset = 0) {
    h = sg_half(f);
    pts = concat([[0, ft(SG_SILL, s) - 50]], [for (p = h) [ft(p[0], s), ft(p[1], s)]]);
    full = concat(pts, [for (i = [len(pts) - 1 : -1 : 0]) [-pts[i][0], pts[i][1]]]);
    offset(delta = -inset) intersection() {
        offset(r = ft(0.6, s)) offset(delta = -ft(0.6, s)) polygon(full);
        translate([-ft(8, s), z0]) square([ft(16, s), ft(20, s)]);
        if (f == "hilevel") translate([-ft(8, s), -ft(8, s)]) square([ft(16, s), ft(40, s)]);
        else offset(delta = -inch(SG_CLEAR_MARGIN_IN, s)) amtrak_clearance_2d(s);
    }
}

// Window opening through one side. x centre (ft), w width (ft).
module sg_window_cut(s, side, x, w, sill, head, r_in = 4) {
    r = min(inch(r_in, s), ft(w, s) / 2 - 0.01, ft(head - sill, s) / 2 - 0.01);
    xw = ft(w, s); z0 = ft(sill, s); z1 = ft(head, s);
    translate([ft(x, s), side * sg_W(s, SG_FAM) / 2, 0]) rotate([90, 0, 0])
        linear_extrude(6 * sg_wall(s) + 4, center = true)
            hull() for (dx = [-xw/2 + r, xw/2 - r], z = [z0 + r, z1 - r]) translate([dx, z]) circle(r = r, $fn = 20);
}

// Recessed panel: [x_ft, w_ft, z0_ft, z1_ft, side(+1/-1/0), type]
// type 0 plain (door, baggage door), 1 louvre grille, 2 side door with a window.
module sg_panel_cut(s, p) {
    for (side = p[4] == 0 ? [-1, 1] : [p[4]]) {
        x = ft(p[0], s); w = ft(p[1], s); z0 = ft(p[2], s); z1 = ft(p[3], s);
        rec = sg_wall(s) * 0.5; y = side * sg_W(s, SG_FAM) / 2;
        translate([x - w/2, side > 0 ? y - rec : y - 1 - ft(0.3, s), z0]) cube([w, rec + 1 + ft(0.3, s), z1 - z0]);
        if (p[5] == 1 && s != "HO")
            for (z = [z0 + inch(2.5, s) : inch(2.5, s) : z1 - inch(1.25, s)])
                translate([x - w/2 + inch(2, s), side > 0 ? y - rec * 1.6 : y - 1 - ft(0.3, s), z - inch(0.5, s)])
                    cube([w - inch(4, s), rec * 0.6 + 1 + ft(0.3, s), inch(1, s)]);
        if (p[5] == 2)
            sg_window_cut(s, side, p[0], min(p[1] * 0.5, 1.4), p[2] + (p[3] - p[2]) * 0.45, p[3] - 0.6, 3);
    }
}

// ---- domes (heritage dome cars) ----  CAR_DOMES = [[x0_ft, x1_ft, top_ft, [[x_ft, w_ft, z0_ft, z1_ft], ...panes]], ...]
// Dome cross-section ESTIMATE (Budd / Pullman short dome, about 9 ft wide at the base), scaled to the measured top.
SG_DOME_HALF = [[4.60, 12.30], [4.45, 13.60], [3.70, 14.90], [2.30, 15.40], [0, 15.55]];
SG_DOME_RAMP = 3.0;   // ft, sloped dome ends
module sg_dome_xs(s, top, inset = 0) {
    k = (top - 12.3) / (15.55 - 12.3);
    h = [for (p = SG_DOME_HALF) [ft(p[0], s), ft(12.3 + (p[1] - 12.3) * k, s)]];
    full = concat([[0, ft(11.5, s)]], h, [for (i = [len(h) - 1 : -1 : 0]) [-h[i][0], h[i][1]]]);
    offset(delta = -inset) offset(r = ft(0.4, s)) offset(delta = -ft(0.4, s)) polygon(concat([[ft(4.6, s), ft(11.5, s)]], h, [for (i = [len(h) - 1 : -1 : 0]) [-h[i][0], h[i][1]]], [[-ft(4.6, s), ft(11.5, s)]]));
}
module sg_dome(s, d, inset = 0) {
    x0 = ft(d[0], s); x1 = ft(d[1], s); r = ft(SG_DOME_RAMP, s); e = 0.01;
    hull() {
        for (x = [x0 + inset, x1 - inset - e]) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(e) offset(delta = -inset) intersection() {
            sg_dome_xs(s, d[2]); translate([-ft(8, s), 0]) square([ft(16, s), ft(12.8, s)]); }
        for (x = [x0 + r, x1 - r - e]) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(e) sg_dome_xs(s, d[2], inset);
    }
}
SG_DOMES = is_undef(CAR_DOMES) ? [] : CAR_DOMES;

// The body: WINDOWS = [[x_ft, w_ft, side, sill_ft, head_ft, corner_r_in (optional)], ...]; PANELS as above.
module sg_body(s, WINDOWS, PANELS = []) {
    L = sg_L(s); t = sg_wall(s); f = SG_FAM;
    difference() {
        union() {
            rotate([90, 0, 90]) linear_extrude(L) sg_profile(s, f, ft(SG_SILL, s));
            for (d = SG_DOMES) sg_dome(s, d);
        }
        translate([t, 0, 0]) rotate([90, 0, 90]) linear_extrude(L - 2 * t) sg_profile(s, f, ft(SG_SILL, s) - 1, t);
        for (d = SG_DOMES) {
            sg_dome(s, d, t);
            for (p = d[3]) translate([ft(p[0] - p[1]/2, s), -ft(6, s), ft(p[2], s)]) cube([ft(p[1], s), ft(12, s), ft(p[3] - p[2], s)]);
        }
        for (w = WINDOWS) for (sd = w[2] == 0 ? [-1, 1] : [w[2]]) sg_window_cut(s, sd, w[0], w[1], w[3], w[4], len(w) > 5 ? w[5] : 4);
        for (p = PANELS) sg_panel_cut(s, p);
        // end doors / diaphragm openings (D-00-2031: 38.63 x 75.63 in, bottom at the floor)
        for (x = [-1, L - t - 1]) translate([x, -inch(38.63, s)/2, ft(SG_FLOOR, s)]) cube([t + 2, inch(38.63, s), inch(75.63, s)]);
    }
}

// Floor: a plate at floor level that fits inside the body, with bolster
// bosses and Kadee pads. Prints separately.
SG_FIT = 0.3;
function sg_floor_z0(s) = ft(SG_FLOOR, s) - max(inch(3, s), 1.6);
module sg_floor(s) {
    L = sg_L(s); t = sg_wall(s); th = max(inch(3, s), 1.6); z0 = sg_floor_z0(s);
    tc = (L - ft(SG_TRUCK_CTR, s)) / 2;
    intersection() {
        translate([-1, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2) sg_profile(s, SG_FAM, -ft(5, s), t + SG_FIT);
        difference() {
            union() {
                translate([t + SG_FIT, -ft(6, s), z0]) cube([L - 2 * (t + SG_FIT), ft(12, s), th]);
                for (x = [tc, L - tc]) translate([x, 0, z0 - th]) cylinder(d = ft(1.6, s), h = th, $fn = 32);
            }
            for (x = [tc, L - tc]) translate([x, 0, z0 - 2 * th]) cylinder(d = s == "HO" ? 1.8 : 2.6, h = 4 * th, $fn = 20);
        }
    }
    for (x = [t + SG_FIT + kadee(s)[0]/2 + 1, L - t - SG_FIT - kadee(s)[0]/2 - 1]) translate([x, 0, z0]) coupler_pad(s);
}

module sg_truck_ghost(s) {
    L = sg_L(s); tc = (L - ft(SG_TRUCK_CTR, s)) / 2;
    for (x = [tc, L - tc]) color("#333") translate([x - ft(4.5, s), -ft(4.2, s), 0]) cube([ft(9, s), ft(8.4, s), ft(3.2, s)]);
}

// Section piers clear of every opening (openings = [[x_ft, w_ft], ...]).
function sg_piers(s, openings) =
    [for (xf = [3 : 0.5 : SG_L_BODY - 3])
        if (len([for (o = openings) if (abs(xf - o[0]) < o[1]/2 + 0.25) 1]) == 0) ft(xf, s)];

// Splice band: U inside the body across a joint, with the window strip open.
module sg_splice(s, sill, head, len_mm = 0) {
    t = sg_wall(s); l = len_mm > 0 ? len_mm : max(ft(2, s), 16);
    rotate([90, 0, 90]) linear_extrude(l) difference() {
        sg_profile(s, SG_FAM, ft(SG_FLOOR, s) + ft(0.4, s), t + SG_FIT);
        sg_profile(s, SG_FAM, ft(SG_FLOOR, s), t + SG_FIT + t);
        translate([-ft(8, s), ft(sill, s) - inch(1, s)]) square([ft(16, s), ft(head - sill, s) + inch(2, s)]);
    }
}
