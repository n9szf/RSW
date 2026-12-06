// =====================================================================
// RSW  AM-10-P531  Amtrak Diner 8020-8022   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P531 Diner 8020-8022\scad
//
// Prototype: Amtrak heritage diner 8020-8022, former SCL 5920-5922, built BUDD 11.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.531 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.71;   // CMO-117 p.531, measured on the drawing
CAR_TRUCK_CTR = 59.6;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "8020";
CAR = "AM-10-P531 Diner 8020-8022";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [9.31, 3.91, 0, 6.95, 8.66],
    [12.46, 2.63, 0, 6.58, 8.97, 13],
    [15.48, 3.79, 0, 6.95, 8.66],
    [18.66, 2.81, 0, 6.58, 9.03, 13],
    [21.69, 3.98, 0, 6.95, 8.66],
    [27.96, 4.04, 0, 6.95, 8.66],
    [34.2, 3.91, 0, 6.95, 8.66],
    [40.44, 4.04, 0, 6.95, 8.66],
    [49.12, 1.71, 0, 6.95, 8.72],
    [55.18, 1.59, 0, 6.95, 8.72],
    [61.38, 1.77, 0, 6.95, 8.72],
    [67.29, 1.59, 0, 7.01, 8.72],
    [74.96, 1.65, 0, 6.95, 8.72],
    [79.31, 1.16, 0, 8.42, 9.46],
    [81.72, 1.35, 0, 6.58, 9.03]];
PANELS = [
    ];
SPLICE_WIN = [6.58, 9.46];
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
