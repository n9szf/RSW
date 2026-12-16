// =====================================================================
//  rsw_truck_andrews.scad  -  RSW shared truck library
//  Printed Andrews-type cast freight / tender truck.
//  First used under the Milwaukee Road transfer (terminal) caboose 01738,
//  which rides on the trucks of the L-3 tender it was built from (TDQ-539).
//
//  Do not open on its own - include rsw_trucks.scad.
//
//  SHAPE FROM PHOTOS, NOT A DRAWING: ETRM 01738, the ctcpix end close-up,
//  C1 and the Walthers HO 01731. The Andrews frame copies the old arch-bar
//  truck in cast steel:
//    - top member: straight, rising over the bolster
//    - bottom (tension) member: drops from each journal box to the column
//    - tie bar: straight, under both journal boxes
//    - two columns with the bolster end and a nest of coil springs between
//    - separate journal boxes held between the top member and the tie bar
//  5'-6" wheelbase and 33" wheels are guesses (TDQ-539 / TDQ-537).
//
//  Per truck: 2 sideframes + 1 bolster (glued), 4 printed wheels,
//  2 brass axles, 4 bearings, 1 pivot screw - same running gear as the
//  Bettendorf truck.
//
//  Settings a car can give before the include (prototype inches unless noted):
//      AT_WB_IN       = 66;    // wheelbase
//      AT_WHEEL_D     = mm;    // tread diameter in mm (default: 33", 28.9 mm in G)
//      AT_BOLSTER_TOP = mm;    // rail top to top of bolster (centre plate), mm
//                              //   (default: 22 mm in G, scaled for O)
//  Origin: truck centre, z = 0 at the rail top, x along the track.
// =====================================================================

at_wb        = is_undef(AT_WB_IN) ? rg_in(66) : rg_in(AT_WB_IN);
at_wheel_d   = is_undef(AT_WHEEL_D) ? rg_in(33) : AT_WHEEL_D;
at_bolster_h = is_undef(AT_BOLSTER_TOP) ? rg_mm(22) : AT_BOLSTER_TOP;

// side view, prototype inches above the rail                          ESTIMATES
at_box_w     = 11;      // journal box along the track
at_box_bot   = 10;      // journal box bottom
at_box_top   = 24.5;    // journal box top
at_tie_bot   = 7.5;     // tie bar
at_tie_top   = 9.5;
at_top_end   = 24.5;    // top member over the boxes (bottom edge)
at_top_mid   = 29.0;    // top member over the bolster (bottom edge)
at_top_t     = 3.0;     // top member depth
at_bot_t     = 3.0;     // bottom member depth
at_col_x     = 10.5;    // column centre from truck centre
at_col_w     = 3.5;     // column width
at_end       = 5.5;     // frame past each axle (outside the box)
at_paint     = "#1E1E1E";

at_bolster_d = rg_mm(8);
at_bolster_l = rg_in(12);
at_tongue    = rg_mm(2.4);
at_plate_d   = rg_mm(16);
at_win       = rg_in(7.5);      // bolster tongue half-width (between the columns)

at_zc = at_wheel_d / 2;         // axle centre above the rail

function at_q(i) = rg_in(i);

// a bar between two points in the side view, given depth
module at_bar(p1, p2, t) {
    hull() { translate(p1) square([0.01, t], center = true); translate(p2) square([0.01, t], center = true); }
}

// side view outline (x along the track, y up from the rail), one piece
module at_sideframe2d() {
    h = at_wb / 2; q = function (i) at_q(i);
    xc = q(at_col_x); cw = q(at_col_w);
    union() {
        for (s = [1, -1]) scale([s, 1]) {
            // journal box seat (the frame round the box)
            translate([h - q(at_box_w) / 2 - q(1), q(at_tie_bot)]) square([q(at_box_w) + q(2), q(at_box_top - at_tie_bot)]);
            // top member: over the box, rising to the column
            at_bar([h + q(at_end), q(at_top_end + at_top_t / 2)], [h - q(at_box_w) / 2, q(at_top_end + at_top_t / 2)], q(at_top_t));
            at_bar([h - q(at_box_w) / 2, q(at_top_end + at_top_t / 2)], [xc, q(at_top_mid + at_top_t / 2)], q(at_top_t));
            // bottom (tension) member: from the box down to the foot of the column
            at_bar([h - q(at_box_w) / 2, q(at_box_bot + at_bot_t / 2)], [xc + cw / 2, q(at_tie_top + at_bot_t / 2 - 0.5)], q(at_bot_t));
            // column
            translate([xc - cw / 2, q(at_tie_bot)]) square([cw, q(at_top_mid + at_top_t - at_tie_bot)]);
        }
        // top member across the bolster
        translate([-q(at_col_x), q(at_top_mid)]) square([2 * q(at_col_x), q(at_top_t)]);
        // tie bar, end to end under the boxes
        translate([-h - q(at_box_w) / 2 - q(1), q(at_tie_bot)]) square([at_wb + q(at_box_w) + q(2), q(at_tie_top - at_tie_bot)]);
        // spring plank / bottom member across under the springs
        translate([-q(at_col_x), q(at_tie_bot)]) square([2 * q(at_col_x), q(at_tie_top - at_tie_bot + at_bot_t - 0.5)]);
    }
}

// the +Y sideframe in place: inner face at y = rg_yi, detail on the outside
module at_sideframe() {
    q = function (i) at_q(i);
    h  = at_wb / 2;
    yo = rg_yi + rg_sf_t;
    yf = yo - rg_mm(1.0);                 // floor of the recessed bolster window
    zb = at_bolster_h;
    xw = q(at_col_x) - q(at_col_w) / 2;   // window half-width
    zs = q(at_tie_top + at_bot_t - 0.5);  // spring seat
    zt = q(at_top_mid);                   // window top
    difference() {
        union() {
            // window backing plate so the bolster slot has something behind it
            translate([-xw, rg_yi, zs]) cube([2 * xw, rg_sf_t, zt - zs]);
            translate([0, yo, 0]) rotate([90, 0, 0]) linear_extrude(rg_sf_t) at_sideframe2d();
            for (a = [-h, h]) {
                // journal box: proud of the frame, sloping lid, hinge lug on top
                translate([a - q(at_box_w) / 2 + q(0.5), yo - 0.01, q(at_box_bot)])
                    cube([q(at_box_w - 1), q(3.5), q(at_box_top - at_box_bot - 1)]);
                translate([a - q(at_box_w) / 2 + q(1), yo + q(3.5) - 0.02, q(at_box_bot + 1)]) hull() {
                    cube([q(at_box_w - 2), 0.01, q(at_box_top - at_box_bot - 3)]);
                    translate([q(0.6), q(1.2), q(0.4)]) cube([q(at_box_w - 3.2), 0.01, q(at_box_top - at_box_bot - 4.5)]);
                }
                translate([a - q(1.5), yo - 0.01, q(at_box_top - 1)]) cube([q(3), q(2.5), q(1.5)]);
            }
            // column bolts (two per column, on the outside face)
            for (s = [1, -1]) for (z = [q(at_tie_top + 3), q(at_top_mid - 1.5)])
                translate([s * q(at_col_x), yo - 0.01, z]) rotate([-90, 0, 0]) cylinder(d = q(2.2), h = q(1.0), $fn = 6);
            // tie bar bolts at the boxes
            for (a = [-h, h]) for (d = [-1, 1])
                translate([a + d * q(3.5), yo - 0.01, q((at_tie_bot + at_tie_top) / 2)]) rotate([-90, 0, 0]) cylinder(d = q(1.6), h = q(0.8), $fn = 6);
        }
        // bolster window, recessed (not through)
        translate([-xw, yf, zs]) cube([2 * xw, rg_mm(1.0) + 0.01, zt - zs]);
        // bearing pockets
        for (a = [-h, h]) translate([a, rg_yi - 0.01, at_zc]) rotate([-90, 0, 0]) rg_bearing_pocket();
        // slot for the bolster tongue
        translate([-at_win, rg_yi - 1, zb - at_bolster_d - 0.15]) cube([2 * at_win, at_tongue + 1.2, at_bolster_d + 0.3]);
    }
    // in the window: the bolster end on a nest of three coil springs
    translate([-xw + q(0.5), yf - 0.01, zb - q(7)]) cube([2 * xw - q(1), rg_mm(1.0) + q(1.0), q(6.5)]);
    for (sx = [-1, 0, 1]) translate([sx * q(4.2), yf + rg_mm(0.3), zs])
        for (k = [0 : 3]) translate([0, 0, q(0.9) + k * q(1.6)])
            rotate_extrude($fn = 24) translate([q(1.8), 0]) circle(r = q(0.8), $fn = 10);
}

// bolster: same fit as the Bettendorf truck
module at_bolster() {
    zb = at_bolster_h;
    difference() {
        union() {
            translate([-at_bolster_l / 2, -rg_yi, zb - at_bolster_d]) cube([at_bolster_l, 2 * rg_yi, at_bolster_d]);
            for (s = [1, -1]) scale([1, s, 1])
                translate([-at_win + 0.2, rg_yi - 0.01, zb - at_bolster_d]) cube([2 * at_win - 0.4, at_tongue - 0.2, at_bolster_d]);
            translate([0, 0, zb - at_bolster_d]) cylinder(d = at_plate_d, h = at_bolster_d, $fn = 48);
        }
        translate([0, 0, zb - at_bolster_d - 1]) cylinder(d = rg_screw_d, h = at_bolster_d + 2, $fn = 24);
    }
}

module at_frame() { for (s = [1, -1]) scale([1, s, 1]) at_sideframe(); at_bolster(); }
module at_assembly(wheels = true) {
    color(at_paint) at_frame();
    if (wheels) for (a = [-at_wb / 2, at_wb / 2]) translate([a, 0, at_zc]) rg_wheelset(at_wheel_d);
}

module at_sideframe_print() { translate([0, 0, -rg_yi]) rotate([90, 0, 0]) at_sideframe(); }
module at_bolster_print()   { translate([0, 0, -(at_bolster_h - at_bolster_d)]) at_bolster(); }
module at_wheel_print()     { rg_wheel(at_wheel_d); }

at_pocket_wall = min(at_zc - rg_pocket_d / 2 - rg_in(at_tie_bot), rg_in(at_box_top) - at_zc - rg_pocket_d / 2);

module at_part(part = "truck") {
    echo(str("Andrews truck, ", rg_scale_name, " scale 1:", rg_scale, ": wheelbase ", round(at_wb * 10) / 10,
             " mm, wheels ", round(at_wheel_d * 10) / 10, " mm, bolster top ", round(at_bolster_h * 10) / 10, " mm above rail"));
    echo(str("Buy per car: ", rg_buy_text(2)));
    if (at_pocket_wall < 0.6) echo(str("WARNING: only ", round(at_pocket_wall * 100) / 100, " mm of frame round the bearing pocket"));
    if (part == "truck_sideframe")     at_sideframe_print();   // print 4 per car
    else if (part == "truck_bolster")  at_bolster_print();     // print 2 per car
    else if (part == "truck_wheel")    at_wheel_print();       // print 8 per car
    else if (part == "bearing_coupon") rg_bearing_coupon();    // print 1 first
    else { at_assembly(); rg_track(at_wb + rg_mm(60)); }
}
