// =====================================================================
// RSW  AM-07-03  Amtrak Viewliner II diner   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Viewliner\AM-07-03 Viewliner II diner\scad
//
// Prototype: CAF Viewliner II dining car 68000-68024, 2016-. Model car 68007 (photo in Phase III, kit in Phase VII).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: hebners.net photo of 68007, Metropark NJ, 13 Oct 2024 (3/4 view, perspective fit 0.8 px).
// Window heights copied from AM-07-01 Viewliner I sleeper. All ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
SG_FAM = "viewliner";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "68007";
CAR = "AM-07-03 Viewliner II diner";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [43.9, 5.3, 0, 7.3, 9.6],
    [50.5, 5.2, 0, 7.3, 9.6],
    [57.2, 5.3, 0, 7.3, 9.6],
    [63.85, 5.3, 0, 7.3, 9.6],
    [70.35, 5.3, 0, 7.3, 9.6],
    [77.05, 5.3, 0, 7.3, 9.6],
    [44.199999999999996, 5.3, 0, 10.5, 12.0],
    [50.8, 5.2, 0, 10.5, 12.0],
    [57.5, 5.3, 0, 10.5, 12.0],
    [64.15, 5.3, 0, 10.5, 12.0],
    [70.64999999999999, 5.3, 0, 10.5, 12.0],
    [77.35, 5.3, 0, 10.5, 12.0],
    [9.45, 1.7, 0, 10.5, 12.0],
    [14.15, 1.9, 0, 10.5, 12.0],
    [29.25, 1.5, 0, 10.5, 12.0]];
PANELS = [[35.45, 2.9, 3.4, 11.3, 0, 2]];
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
