// =====================================================================
// Rib Side Works - Superliner shared body  (AM-03-01 thread, 1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\superliner_shell.scad
// Used by every Superliner kit: AM-03 coaches, AM-04 sleepers,
// AM-05 diners and lounges. Needs amtrak_common.scad first.
//
// Coordinates: X along the car from the A end (0) to the B end,
// Y across (0 = centre line), Z up from top of rail. Kits move each
// print piece down to Z = 0.
//
// KNOWN (Wikipedia, Amtrak History): 85 ft 0 in over couplers,
//   10 ft 2 in wide, 16 ft 2 in high; one side door each side on the
//   lower level, set off centre toward the A end (Amtrak Unlimited
//   forum); boarding on the lower level, centre stair to the upper level;
//   upper-level end doors and diaphragms; Superliner I trucks Waggon
//   Union MD-76, Superliner II GSI-G70.
// ESTIMATE (until a diagram turns up - TDQ-AM-21x): body length, truck
//   centres, the drop-centre "well" ends, floor heights, window sizes and
//   spacing, door size, roof curve. Each value below is marked.
// =====================================================================

// ---------- prototype numbers (feet) ---------------------------------
SL_L_COUPLERS = 85;            // KNOWN over couplers
SL_L_BODY     = 83 + 8/12;     // ESTIMATE body over end sills
SL_W          = 10 + 2/12;     // KNOWN
SL_H          = 16 + 2/12;     // KNOWN, top of rail to roof
SL_ROOF_R     = 16 + 2/12;     // KNOWN roof arc radius, centred at rail level (Amtrak B 066-00050)
SL_CORNER_R   = 1.5;           // KNOWN roof corner radius R1'-6" (B 066-00050)
SL_TRUCK_CTR  = 59 + 6/12;     // KNOWN truck centres (B 066-00050 note 3A)
SL_WELL_IN    = 17 + 6/12;     // ESTIMATE well starts this far from each end
SL_WELL_BOT   = 10/12;         // ESTIMATE underside of the well; clearance allows 9.38 in (B 066-00050)
SL_END_BOT    = 4 + 0/12;      // ESTIMATE underside of the ends over the trucks
SL_LOWER_FLOOR= 15/12;         // KNOWN lower level floor 15 in above rail (FRA platform-gap study)
SL_UPPER_FLOOR= 8 + 8/12;      // ESTIMATE upper level floor

// upper level windows: sill and head (feet above rail)
SL_UW_SILL = 10 + 4/12;  SL_UW_HEAD = 13 + 0/12;   // ESTIMATE
// lower level windows
SL_LW_SILL = 3 + 8/12;   SL_LW_HEAD = 6 + 2/12;    // ESTIMATE
// Paint band (letterboard stripe): bottom at the top of the side door, 1 ft 3 in high
// (photos of 31013 and 33016, 5 Dec 2026) - ESTIMATE.
SL_BAND_Z0 = 7.6;  SL_BAND_Z1 = 8.85;
// side door (lower level)
SL_DOOR_W = 3 + 4/12;    SL_DOOR_TOP = 15/12 + 75.5/12;   // width ESTIMATE; door 75.5 in high (Amtrak Fleet Strategy)
// end door / diaphragm opening on the upper level
SL_END_DOOR_W = 2 + 10/12; SL_END_DOOR_H = 6 + 4/12; // forum: door 76 in high

SL_WIN_R = 4;   // ESTIMATE window corner radius, inches

SL_CLEAR_MARGIN_IN = 0.5;   // body kept this far inside the B 066-00050 outline
include <amtrak_clearance_bilevel.scad>

// ---------- derived, in mm for the chosen scale ----------------------
function sl_L(s)  = ft(SL_L_BODY, s);
function sl_W(s)  = ft(SL_W, s);
function sl_wall(s) = s == "G" ? 2.4 : s == "O" ? 2.0 : 1.4;

// Cross-section (Y,Z) of the body, solid, from z0 up to the roof.
// Shape from Amtrak B 066-00050: roof arc R16'-2" centred at rail level,
// R1'-6" corners, straight sides 10'-2" apart. inset shrinks it (for the
// hollow inside and the splice bands).
module sl_profile(s, z0, inset = 0) {
    W = sl_W(s); R = ft(SL_ROOF_R, s); rc = ft(SL_CORNER_R, s);
    offset(delta = -inset) intersection() {
        offset(r = rc) offset(delta = -rc) intersection() {
            circle(r = R, $fn = 720);
            translate([-W/2, -R]) square([W, 2 * R]);
        }
        translate([-W/2, z0]) square([W, 2 * R]);
        // lower sides taper in below 2'-3.88" as the outline does
        offset(delta = -inch(SL_CLEAR_MARGIN_IN, s)) amtrak_clearance_bilevel_2d(s);
    }
}

// The outer solid of the body: full length, then the ends notched up
// over the trucks.
module sl_outer(s) {
    L = sl_L(s);
    difference() {
        rotate([90, 0, 90]) linear_extrude(L) sl_profile(s, ft(SL_WELL_BOT, s));
        for (x0 = [-1, L - ft(SL_WELL_IN, s)])
            translate([x0, -sl_W(s), -1])
                cube([ft(SL_WELL_IN, s) + 1, 2 * sl_W(s), ft(SL_END_BOT, s) + 1]);
    }
}

// Rounded window opening punched through one side (side = +1 / -1).
// x = centre of the window from the A end (feet), w = width (feet).
module sl_window_cut(s, side, x, w, sill, head, r_in = SL_WIN_R) {
    r  = min(inch(r_in, s), ft(w, s) / 2 - 0.01);
    xw = ft(w, s); z0 = ft(sill, s); z1 = ft(head, s);
    y  = side * sl_W(s) / 2;
    translate([ft(x, s), y, 0]) rotate([90, 0, 0])
        linear_extrude(4 * sl_wall(s) + 2, center = true)
            hull() for (dx = [-xw/2 + r, xw/2 - r], z = [z0 + r, z1 - r])
                translate([dx, z]) circle(r = r, $fn = 24);
}

// Side door: recessed panel with a window in it (cars carry a window in
// the entry door - actionroad.net).
module sl_door_cut(s, side, x) {
    w = ft(SL_DOOR_W, s); z0 = ft(SL_LOWER_FLOOR, s); z1 = ft(SL_DOOR_TOP, s);
    rec = sl_wall(s) * 0.5;
    y = side * (sl_W(s) / 2);
    translate([ft(x, s) - w/2, side > 0 ? y - rec : y - 1, z0]) cube([w, rec + 1, z1 - z0]);
    sl_window_cut(s, side, x, SL_DOOR_W * 0.55, SL_LW_SILL + 0.4, SL_LW_HEAD, 3);
}

// Recessed side panel (baggage door) or louvred HVAC grille, lower level.
// p = [x_centre_ft, w_ft, z0_ft, z1_ft, side, type]; type 0 = plain recessed
// door panel, 1 = louvre grille (horizontal slots, G and O only).
// Photo-measured positions (actionroad.net, 5 Dec 2026) - ESTIMATE.
module sl_panel_cut(s, p) {
    x = ft(p[0], s); w = ft(p[1], s); z0 = ft(p[2], s); z1 = ft(p[3], s);
    side = p[4]; rec = sl_wall(s) * 0.5; y = side * sl_W(s) / 2;
    yy = side > 0 ? y - rec : y - 1;
    translate([x - w/2, yy, z0]) cube([w, rec + 1, z1 - z0]);
    if (p[5] == 1 && s != "HO") {
        pitch = inch(2.5, s); slot = inch(1.0, s);
        for (z = [z0 + pitch : pitch : z1 - pitch / 2])
            translate([x - w/2 + inch(2, s), side > 0 ? y - rec * 1.6 : y - 1, z - slot/2])
                cube([w - inch(4, s), rec * 0.6 + 1, slot]);
    }
}

// ---------- the body shell -------------------------------------------
// UPPER  = [[x_ft, w_ft, side], ...]   side +1, -1 or 0 (both)
// LOWER  = same, lower-level windows
// DOORS  = [[x_ft, side], ...]          side entry doors
module superliner_body(s, UPPER, LOWER, DOORS, PANELS = []) {
    L = sl_L(s); t = sl_wall(s);
    difference() {
        sl_outer(s);
        // hollow: inner profile, open at the bottom, closed ends
        translate([t, 0, 0]) rotate([90, 0, 90]) linear_extrude(L - 2 * t)
            sl_profile(s, ft(SL_WELL_BOT, s) - 1, t);
        // inner of the end sections over the trucks (open underneath)
        for (x0 = [t, L - ft(SL_WELL_IN, s)])
            translate([x0, -sl_W(s)/2 + t, ft(SL_END_BOT, s) - 1])
                cube([ft(SL_WELL_IN, s) - t, sl_W(s) - 2 * t, ft(SL_UPPER_FLOOR, s)]);
        // windows and doors  (window = [x_ft, w_ft, side, sill_ft, head_ft]; sill/head optional)
        for (w = UPPER) for (sd = w[2] == 0 ? [-1, 1] : [w[2]])
            sl_window_cut(s, sd, w[0], w[1], len(w) > 4 ? w[3] : SL_UW_SILL, len(w) > 4 ? w[4] : SL_UW_HEAD);
        for (w = LOWER) for (sd = w[2] == 0 ? [-1, 1] : [w[2]])
            sl_window_cut(s, sd, w[0], w[1], len(w) > 4 ? w[3] : SL_LW_SILL, len(w) > 4 ? w[4] : SL_LW_HEAD);
        for (d = DOORS) for (sd = d[1] == 0 ? [-1, 1] : [d[1]])
            sl_door_cut(s, sd, d[0]);
        for (p = PANELS) sl_panel_cut(s, p);
        // upper-level end doors
        for (x = [-1, L - t - 1])
            translate([x, -ft(SL_END_DOOR_W, s)/2, ft(SL_UPPER_FLOOR, s)])
                cube([t + 2, ft(SL_END_DOOR_W, s), ft(SL_END_DOOR_H, s)]);
    }
}

// ---------- floor (prints separately, fits inside the body) ----------
// The well bottom is a closed skin of the body; the floor piece sits on it.
function sl_floor_z0(s) = max(ft(SL_WELL_BOT, s) + inch(SL_CLEAR_MARGIN_IN, s) + sl_wall(s) + 0.2,
                              ft(SL_LOWER_FLOOR, s) - max(inch(3, s), 1.6));
// Well floor plus the two end decks over the trucks, with a truck
// bolster boss and a Kadee pad at each end.
SL_FIT = 0.3;   // clearance to the inside of the body, mm
module superliner_floor(s) {
    L = sl_L(s); t = sl_wall(s);
    w  = sl_W(s) - 2 * t - 2 * SL_FIT;
    ft_th = max(inch(3, s), 1.6);                    // floor plate thickness
    wi = ft(SL_WELL_IN, s);
    zl = sl_floor_z0(s);                             // bottom of the floor piece
    ze = ft(SL_END_BOT, s);
    tc = (L - ft(SL_TRUCK_CTR, s)) / 2;              // truck centre from each end
    // keep every floor piece inside the body's inner surface
    intersection() {
    translate([-1, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2)
        sl_profile(s, -ft(5, s), t + SL_FIT);
    difference() {
        union() {
            // well floor (only where the body's own bottom skin is below floor level)
            if (ft(SL_LOWER_FLOOR, s) - zl >= 0.6)
                translate([wi, -w/2, zl]) cube([L - 2 * wi, w, ft(SL_LOWER_FLOOR, s) - zl]);
            // end decks
            for (x0 = [t + SL_FIT, L - wi]) translate([x0, -w/2, ze]) cube([wi - t - SL_FIT, w, ft_th]);
            // risers joining the well floor to the end decks
            for (x0 = [wi, L - wi - ft_th]) translate([x0, -w/2, zl]) cube([ft_th, w, ze - zl + ft_th]);
            // bolster bosses (underside of the end decks)
            for (x = [tc, L - tc]) translate([x, 0, ze - ft_th]) cylinder(d = ft(1.6, s), h = ft_th, $fn = 32);
        }
        // truck pivot screw holes (M3 in G/O, M2 in HO)
        for (x = [tc, L - tc]) translate([x, 0, ze - 2 * ft_th])
            cylinder(d = s == "HO" ? 1.8 : 2.6, h = 4 * ft_th, $fn = 20);
    }
    }
    // Kadee pads under the end sills
    for (x = [t + SL_FIT + kadee(s)[0]/2 + 1, L - t - SL_FIT - kadee(s)[0]/2 - 1])
        translate([x, 0, ze]) coupler_pad(s);
}

// stand-in truck for previews only (real trucks come from the truck library)
module superliner_truck_ghost(s) {
    L = sl_L(s); tc = (L - ft(SL_TRUCK_CTR, s)) / 2;
    for (x = [tc, L - tc]) color("#333") translate([x - ft(4.5, s), -ft(4.2, s), 0])
        cube([ft(9, s), ft(8.4, s), ft(3.4, s)]);
}

// Section piers: put joints only where no window or door is cut.
// openings = list of [x_centre_ft, w_ft]; returns candidate x (mm) every
// 6 in that clear every opening by 3 in.
function sl_piers(s, openings) =
    [for (xf = [3 : 0.5 : SL_L_BODY - 3])
        if (len([for (o = openings) if (abs(xf - o[0]) < o[1]/2 + 0.25) 1]) == 0) ft(xf, s)];
