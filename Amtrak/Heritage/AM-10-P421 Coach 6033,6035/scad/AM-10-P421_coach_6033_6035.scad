// =====================================================================
// RSW  AM-10-P421  Amtrak Coach 6033,6035   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P421 Coach 6033,6035\scad
//
// Prototype: Amtrak heritage coach 6033,6035, former SFE 3138 & 3140, built BUDD 1114.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.421 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 81.36;   // CMO-117 p.421, measured on the drawing
CAR_TRUCK_CTR = 58.26;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "6033";
CAR = "AM-10-P421 Coach 6033,6035";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.05, 1.28, 0, 6.58, 9.03, 13],
    [2.24, 1.22, 0, 6.89, 8.66],
    [4.38, 3.06, 0, 6.58, 9.03, 13],
    [8.14, 4.59, 0, 6.89, 8.66],
    [12.06, 3.24, 0, 6.58, 9.03, 13],
    [15.82, 4.53, 0, 6.89, 8.66],
    [19.21, 2.26, 0, 6.58, 9.03, 13],
    [22.7, 4.59, 0, 6.89, 8.72],
    [26.19, 2.39, 0, 6.58, 9.03, 13],
    [29.67, 4.59, 0, 6.89, 8.66],
    [36.55, 4.65, 0, 6.89, 8.72],
    [43.46, 4.65, 0, 6.89, 8.72],
    [50.31, 4.65, 0, 6.77, 8.72],
    [57.13, 4.59, 0, 6.95, 8.79],
    [62.73, 1.96, 0, 6.95, 8.72],
    [66.86, 2.02, 0, 6.95, 8.72],
    [71.81, 2.02, 0, 7.01, 8.72],
    [79.06, 1.71, 0, 8.17, 10.19]];
PANELS = [
    ];
SPLICE_WIN = [6.58, 10.19];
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
