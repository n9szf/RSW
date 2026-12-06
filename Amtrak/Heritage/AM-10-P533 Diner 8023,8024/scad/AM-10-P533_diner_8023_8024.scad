// =====================================================================
// RSW  AM-10-P533  Amtrak Diner 8023,8024   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P533 Diner 8023,8024\scad
//
// Prototype: Amtrak heritage diner 8023,8024, former SCL 5923 & 5925, built BUOO 1947.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.533 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.04;   // CMO-117 p.533, measured on the drawing
CAR_TRUCK_CTR = 59.91;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "8023";
CAR = "AM-10-P533 Diner 8023,8024";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.01, 7.22, 0, 6.53, 9.03],
    [9.34, 3.91, 0, 6.95, 8.67],
    [12.55, 2.75, 0, 6.59, 9.03, 13],
    [15.51, 3.79, 0, 6.95, 8.67],
    [21.81, 4.04, 0, 6.95, 8.67],
    [28.05, 4.04, 0, 6.95, 8.67],
    [40.59, 4.04, 0, 6.95, 8.73],
    [49.34, 1.71, 0, 6.95, 8.73],
    [55.36, 1.65, 0, 6.95, 8.73],
    [67.56, 1.71, 0, 7.02, 8.79],
    [75.24, 1.65, 0, 7.02, 8.79],
    [79.61, 1.22, 0, 8.48, 9.58],
    [82.03, 1.41, 0, 6.59, 9.09]];
PANELS = [
    ];
SPLICE_WIN = [6.53, 9.58];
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
