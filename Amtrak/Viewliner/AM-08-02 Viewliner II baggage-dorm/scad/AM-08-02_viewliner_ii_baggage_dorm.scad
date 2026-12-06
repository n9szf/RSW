// =====================================================================
// RSW  AM-08-02  Amtrak Viewliner II baggage-dorm   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Viewliner\AM-08-02 Viewliner II baggage-dorm\scad
//
// Prototype: CAF Viewliner II baggage-dormitory 69000-69009, 2016-. Model car 69006 (photo in Phase III, kit in Phase VII).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Wikimedia Commons 'AMTK 69006.jpg' (3/4 view; perspective from end heights).
// Window heights copied from AM-07-01. All ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
SG_FAM = "viewliner";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "69006";
CAR = "AM-08-02 Viewliner II baggage-dorm";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [44.3, 5.2, 0, 7.3, 9.6],
    [52.1, 5.2, 0, 7.3, 9.6],
    [58.2, 5.0, 0, 7.3, 9.6],
    [63.25, 2.9, 0, 7.3, 9.6],
    [67.85, 4.3, 0, 7.3, 9.6],
    [73.25, 4.35, 0, 7.3, 9.6],
    [78.6, 4.3, 0, 7.3, 9.6],
    [36.7, 5.2, 0, 10.5, 12.0],
    [44.5, 5.1, 0, 10.5, 12.0],
    [52.2, 5.1, 0, 10.5, 12.0],
    [58.4, 5.05, 0, 10.5, 12.0],
    [63.3, 2.8, 0, 10.5, 12.0],
    [68.0, 4.4, 0, 10.5, 12.0],
    [73.4, 4.4, 0, 10.5, 12.0],
    [78.75, 4.4, 0, 10.5, 12.0],
    [14.0, 1.0, 0, 9.3, 10.6], [16.8, 1.0, 0, 9.3, 10.6]];
PANELS = [[15.4, 6.9, 4.25, 11.5, 0, 0], [83.33, 2.5, 3.4, 11.3, 0, 2], [40.4, 1.1, 7.3, 12.0, 0, 1]];
SPLICE_WIN = [7.3, 12.0];
BAND = [9.7, 10.3];   // paint band, ft above rail (ESTIMATE)

OPENINGS = concat([for (w = WINDOWS) [w[0], w[1]]], [for (p = PANELS) [p[0], p[1]]]);
L  = sg_L(SCALE);
J  = section_plan(L, sg_piers(SCALE, OPENINGS));
JF = section_plan(L, [], len(J) + 1);
Z0 = ft(SG_SILL, SCALE);
// for render_amtrak.py
R_L = L; R_W = sg_W(SCALE, SG_FAM); R_H = ft(sg_H(SG_FAM), SCALE); R_ZB = Z0;
R_BAND0 = ft(BAND[0], SCALE); R_BAND1 = ft(BAND[1], SCALE);
module ghost_trucks() sg_truck_ghost(SCALE);

module body()  sg_body(SCALE, WINDOWS, PANELS);
module floor_() sg_floor(SCALE);

amtrak_print_report(str(CAR, " ", CAR_NUMBER), L, R_W, R_H - Z0, SCALE, joints = J);
echo(str("body joints mm: ", [for (j = J) round(j)], "  floor joints mm: ", [for (j = JF) round(j)], "  splice bands: ", len(J)));

if (PART == "all") {
    color("#B0B4B8") body();
    color("#777") floor_();
    ghost_trucks();
    for (sd = [-1, 1]) phase_band(L, R_BAND0, R_BAND1, PHASE, y = sd * (R_W/2 + 0.2) - (sd < 0 ? 0.05 : 0));
}
else if (PART == "body") {
    translate([0, 0, -Z0]) if (SECTION < 0) body(); else keep_section(SECTION, J, L) body();
}
else if (PART == "floor") {
    translate([0, 0, -sg_floor_z0(SCALE) + kadee(SCALE)[2]]) if (SECTION < 0) floor_(); else keep_section(SECTION, JF, L) floor_();
}
else if (PART == "splice") {
    sg_splice(SCALE, SPLICE_WIN[0], SPLICE_WIN[1]);
}
