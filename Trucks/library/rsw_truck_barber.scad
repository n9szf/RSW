// =====================================================================
//  rsw_truck_barber.scad  -  RSW shared truck library
//  Printed Barber stabilized 50-ton freight truck (AAR cast sideframe, 1940s).
//  First used under the Milwaukee Road 1944 rib side box cars 21188-22187
//  (MPL Freight Equipment Diagrams ca. 1940, p.22: "Truck - Barber Stabilized").
//
//  Do not open on its own - include rsw_trucks.scad.
//
//  SHAPE IS A BEST GUESS, drawn by eye from the diagram side view (17 Dec 2026):
//  5'-6" wheelbase, 33" wheels, straight top chord, U-shaped tension member,
//  big spring window with the stabilizer wedges at the top corners.
//
//  Same running gear, bolster fit, centre plate and pivot screw as the
//  Bettendorf truck, so a car can take either truck.
//  Per truck: 2 sideframes + 1 bolster (glued), 4 printed wheels,
//  2 brass axles, 4 bearings, 1 pivot screw.
//
//  Settings a car can give before the include (prototype inches unless noted):
//      BS_WB_IN       = 66;    // wheelbase
//      BS_WHEEL_D     = mm;    // tread diameter in mm (default: 33", 29 mm in G)
//      BS_BOLSTER_TOP = mm;    // rail top to top of bolster, mm (default 22 mm in G)
//  Origin: truck centre, z = 0 at the rail top, x along the track.
// =====================================================================

bs_wb        = is_undef(BS_WB_IN) ? rg_in(66) : rg_in(BS_WB_IN);
bs_wheel_d   = is_undef(BS_WHEEL_D) ? rg_mm(29) : BS_WHEEL_D;
bs_bolster_h = is_undef(BS_BOLSTER_TOP) ? rg_mm(22) : BS_BOLSTER_TOP;

bs_top_in    = 27.0;          // top chord, inches above rail                     ESTIMATE
bs_end_in    = 8.0;           // frame past each axle                             ESTIMATE
bs_bolster_d = rg_mm(8);
bs_bolster_l = rg_in(12);
bs_tongue    = rg_mm(2.4);
bs_plate_d   = rg_mm(16);
bs_paint     = "#1E1E1E";

bs_zc  = bs_wheel_d / 2;
bs_win = rg_in(8);

module bs_sideframe2d() {
    h  = bs_wb / 2;
    zt = rg_in(bs_top_in);
    e  = rg_in(bs_end_in);
    function q(i) = rg_in(i);
    difference() {
        polygon([
            [-h - e, q(10)], [-h - e, q(23)], [-h + q(5), q(24)], [-h + q(11), zt],
            [ h - q(11), zt], [ h - q(5), q(24)], [ h + e, q(23)], [ h + e, q(10)],
            [ h - q(7), q(10)], [ q(17), q(4.5)], [-q(17), q(4.5)], [-h + q(7), q(10)]]);
        // lightening window each side, between the column and the pedestal
        for (s = [1, -1]) scale([s, 1])
            polygon([[q(13), q(9.5)], [q(13), q(22.5)], [h - q(10), q(21.5)], [h - q(8.5), q(13)]]);
    }
}

module bs_sideframe() {
    function q(i) = rg_in(i);
    h  = bs_wb / 2;
    yo = rg_yi + rg_sf_t;
    yf = yo - rg_mm(1.0);
    zb = bs_bolster_h;
    difference() {
        union() {
            translate([0, yo, 0]) rotate([90, 0, 0]) linear_extrude(rg_sf_t) bs_sideframe2d();
            for (a = [-h, h]) {
                // journal box with a flat lid and a hinge lug
                translate([a - q(4.5), yo - 0.01, bs_zc - q(5)]) cube([q(9), q(3.4), q(10)]);
                translate([a - q(4), yo + q(3.4) - 0.02, bs_zc - q(4.5)]) cube([q(8), q(0.8), q(8.5)]);
                translate([a - q(1.5), yo - 0.01, bs_zc + q(5)]) cube([q(3), q(2.5), q(1.5)]);
            }
            translate([-q(9.5), yo - 0.01, q(7.8)]) cube([q(19), q(2.6), q(1.8)]);   // spring plank lip
        }
        translate([-q(9), yf, q(9.6)]) cube([q(18), rg_mm(1.0) + 0.01, q(15.5)]);   // spring window (recessed)
        for (a = [-h, h]) translate([a, rg_yi - 0.01, bs_zc]) rotate([-90, 0, 0]) rg_bearing_pocket();
        translate([-bs_win, rg_yi - 1, zb - bs_bolster_d - 0.15]) cube([2 * bs_win, bs_tongue + 1.2, bs_bolster_d + 0.3]);
    }
    // in the window: bolster end, two stabilizer wedges at its top corners, five springs on the plank
    translate([-q(6.5), yf - 0.01, zb - q(6.5)]) cube([q(13), rg_mm(1.0) + q(1.0), q(6)]);
    for (sx = [-1, 1]) translate([sx * q(7.2), yf - 0.01, zb - q(6.5)])
        hull() { cube([q(0.01), rg_mm(1.0) + q(1.0), q(6)]); translate([sx > 0 ? 0 : -q(1.6), 0, q(4)]) cube([q(1.6), rg_mm(1.0) + q(1.0), q(2)]); }
    for (sx = [-2 : 2]) translate([sx * q(3.3), yf + rg_mm(0.3), q(9.6)])
        for (k = [0 : 3]) translate([0, 0, q(0.8) + k * q(1.4)])
            rotate_extrude($fn = 20) translate([q(1.3), 0]) circle(r = q(0.65), $fn = 8);
}

module bs_bolster() {
    zb = bs_bolster_h;
    difference() {
        union() {
            translate([-bs_bolster_l / 2, -rg_yi, zb - bs_bolster_d]) cube([bs_bolster_l, 2 * rg_yi, bs_bolster_d]);
            for (s = [1, -1]) scale([1, s, 1])
                translate([-bs_win + 0.2, rg_yi - 0.01, zb - bs_bolster_d]) cube([2 * bs_win - 0.4, bs_tongue - 0.2, bs_bolster_d]);
            translate([0, 0, zb - bs_bolster_d]) cylinder(d = bs_plate_d, h = bs_bolster_d, $fn = 48);
        }
        translate([0, 0, zb - bs_bolster_d - 1]) cylinder(d = rg_screw_d, h = bs_bolster_d + 2, $fn = 24);
    }
}

module bs_frame() { for (s = [1, -1]) scale([1, s, 1]) bs_sideframe(); bs_bolster(); }
module bs_assembly(wheels = true) {
    color(bs_paint) bs_frame();
    if (wheels) for (a = [-bs_wb / 2, bs_wb / 2]) translate([a, 0, bs_zc]) rg_wheelset(bs_wheel_d);
}

module bs_sideframe_print() { translate([0, 0, -rg_yi]) rotate([90, 0, 0]) bs_sideframe(); }
module bs_bolster_print()   { translate([0, 0, -(bs_bolster_h - bs_bolster_d)]) bs_bolster(); }
module bs_wheel_print()     { rg_wheel(bs_wheel_d); }

bs_pocket_wall = min(bs_zc - rg_pocket_d / 2 - rg_in(10), rg_in(23) - bs_zc - rg_pocket_d / 2);

module bs_part(part = "truck") {
    echo(str("Barber stabilized truck, ", rg_scale_name, " scale 1:", rg_scale, ": wheelbase ", round(bs_wb * 10) / 10,
             " mm, wheels ", round(bs_wheel_d * 10) / 10, " mm, bolster top ", round(bs_bolster_h * 10) / 10, " mm above rail"));
    echo(str("Buy per car: ", rg_buy_text(2)));
    if (bs_pocket_wall < 0.6) echo(str("WARNING: only ", round(bs_pocket_wall * 100) / 100, " mm of frame round the bearing pocket"));
    if (part == "truck_sideframe")     bs_sideframe_print();
    else if (part == "truck_bolster")  bs_bolster_print();
    else if (part == "truck_wheel")    bs_wheel_print();
    else if (part == "bearing_coupon") rg_bearing_coupon();
    else { bs_assembly(); rg_track(bs_wb + rg_mm(60)); }
}
