// =====================================================================
// RSW  AM-10-P045  Amtrak Baggage-Dorm 1500-1503   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P045 Baggage-Dorm 1500-1503\scad
//
// Prototype: Amtrak heritage baggage-dorm 1500-1503, former SFE 1380, 1381; 1383 & 1385, built BUDD 1937.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.45 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.86;   // CMO-117 p.45, measured on the drawing
CAR_TRUCK_CTR = 59.79;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "1500";
CAR = "AM-10-P045 Baggage-Dorm 1500-1503";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.55, 1.47, 0, 8.24, 10.02],
    [5.02, 1.53, 0, 8.24, 10.02],
    [29.09, 2.2, 0, 7.14, 8.8],
    [37.99, 2.26, 0, 7.02, 8.73],
    [45.85, 4.77, 0, 7.02, 8.73],
    [52.49, 4.71, 0, 7.02, 8.8],
    [59.09, 4.71, 0, 7.02, 8.8],
    [67.23, 4.59, 0, 7.02, 8.73],
    [75.39, 4.53, 0, 7.02, 8.73],
    [80.53, 1.71, 0, 8.31, 10.26]];
PANELS = [
    [3.77, 5.14, 3.4, 10.51, 0, 0]];
SPLICE_WIN = [7.02, 10.26];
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
