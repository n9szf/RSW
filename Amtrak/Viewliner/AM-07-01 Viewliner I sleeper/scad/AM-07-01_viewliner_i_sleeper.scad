// =====================================================================
// RSW  AM-07-01  Amtrak Viewliner I sleeper   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Viewliner\AM-07-01 Viewliner I sleeper\scad
//
// Prototype: Amtrak/Morrison-Knudsen Viewliner I sleeper, 1995-96. Model car 62000 (Phase VII).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: hebners.net broadside photo of 62000, Delray Beach 2006. Positions are ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
SG_FAM = "viewliner";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "62000";
CAR = "AM-07-01 Viewliner I sleeper";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [76.31, 6.53, 0, 7.3, 9.6],
    [68.05, 6.65, 0, 7.3, 9.6],
    [60.15, 6.53, 0, 7.3, 9.6],
    [52.97, 6.18, 0, 7.3, 9.6],
    [45.96, 5.94, 0, 7.3, 9.6],
    [39.25, 5.58, 0, 7.3, 9.6],
    [35.33, 1.07, 0, 7.3, 9.6],
    [31.18, 5.34, 0, 7.3, 9.6],
    [22.8, 5.23, 0, 7.3, 9.6],
    [17.1, 4.51, 0, 7.3, 9.6],
    [11.4, 4.51, 0, 7.3, 9.6],
    [76.43, 6.53, 0, 10.5, 11.9],
    [68.41, 6.41, 0, 10.5, 11.9],
    [60.57, 6.41, 0, 10.5, 11.9],
    [53.44, 5.94, 0, 10.5, 11.9],
    [46.26, 5.82, 0, 10.5, 11.9],
    [39.37, 5.82, 0, 10.5, 11.9],
    [31.29, 5.82, 0, 10.5, 11.9],
    [23.22, 5.11, 0, 10.5, 11.9],
    [17.22, 4.75, 0, 10.5, 11.9],
    [11.46, 4.63, 0, 10.5, 11.9]];
PANELS = [[1.66, 2.6, 3.4, 11.3, 0, 2]];
SPLICE_WIN = [7.3, 11.9];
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
