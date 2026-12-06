// =====================================================================
// RSW  AM-01-04  Amtrak Amfleet I cafe   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Amfleet\AM-01-04 Amfleet I cafe\scad
//
// Prototype: Budd Amfleet I cafe (food service car), 1975-77. Model car 43372 (photo in Phase V, kit in Phase VII).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: hebners.net photo of 43372, Ivy City DC, 8 Dec 2008 (near broadside, fit 7.6 px).
// Window heights copied from AM-01-01. All ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
SG_FAM = "amfleet";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "43372";
CAR = "AM-01-04 Amfleet I cafe";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [14.45, 2.6, 0, 7.2, 8.9],
    [17.45, 2.6, 0, 7.2, 8.9],
    [21.05, 2.6, 0, 7.2, 8.9],
    [24.05, 2.6, 0, 7.2, 8.9],
    [27.65, 2.6, 0, 7.2, 8.9],
    [30.65, 2.6, 0, 7.2, 8.9],
    [49.25, 2.6, 0, 7.2, 8.9],
    [52.25, 2.6, 0, 7.2, 8.9],
    [55.95, 2.6, 0, 7.2, 8.9],
    [58.95, 2.6, 0, 7.2, 8.9],
    [62.8, 2.6, 0, 7.2, 8.9],
    [65.8, 2.6, 0, 7.2, 8.9],
    [69.65, 2.6, 0, 7.2, 8.9],
    [72.65, 2.6, 0, 7.2, 8.9]];
PANELS = [[2.25, 2.9, 3.4, 10.6, 0, 2], [81.65, 2.9, 3.4, 10.6, 0, 2]];
SPLICE_WIN = [7.2, 8.9];
BAND = [6.4, 7.1];   // paint band, ft above rail (ESTIMATE)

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
