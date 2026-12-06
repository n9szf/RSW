// =====================================================================
// RSW  AM-10-P707  Amtrak High-Level Baggage Dorm 9990-9992   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P707 High-Level Baggage Dorm 9990-9992\scad
//
// Prototype: Amtrak heritage high-level baggage dorm 9990-9992, former SFE 3477, 3478 & 3479.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.707 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.26;   // CMO-117 p.707, measured on the drawing
CAR_TRUCK_CTR = 59.76;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9990";
CAR = "AM-10-P707 High-Level Baggage Dorm 9990-9992";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [14.87, 1.41, 0, 8.49, 10.08],
    [17.13, 1.53, 0, 8.49, 10.02],
    [33.22, 1.77, 0, 7.39, 9.23],
    [38.57, 2.57, 0, 7.39, 9.23],
    [41.66, 3.0, 0, 4.7, 5.68],
    [44.87, 2.57, 0, 7.39, 9.23],
    [56.37, 2.57, 0, 7.45, 9.23],
    [62.73, 2.57, 0, 7.45, 9.23],
    [67.04, 1.77, 0, 7.45, 9.23],
    [73.28, 2.51, 0, 7.45, 9.29],
    [77.44, 1.65, 0, 7.51, 9.23],
    [81.08, 0.98, 0, 7.94, 9.59]];
PANELS = [
    [15.97, 4.83, 3.4, 10.39, 0, 0]];
SPLICE_WIN = [4.7, 10.08];
BAND = [10.0, 10.6];   // paint band, ft above rail (ESTIMATE)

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
