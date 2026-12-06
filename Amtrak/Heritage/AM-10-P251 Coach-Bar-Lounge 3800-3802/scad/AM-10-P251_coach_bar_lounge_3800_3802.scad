// =====================================================================
// RSW  AM-10-P251  Amtrak Coach-Bar-Lounge 3800-3802   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P251 Coach-Bar-Lounge 3800-3802\scad
//
// Prototype: Amtrak heritage coach-bar-lounge 3800-3802, former SCL 5800, 5801 & 5802 wr. A  END TOTAL, built BUDD 194.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.251 (full-size diagram), openings measured from the scan
// at 16.45 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 80.43;   // CMO-117 p.251, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "3800";
CAR = "AM-10-P251 Coach-Bar-Lounge 3800-3802";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.9, 2.37, 0, 6.61, 9.05, 13],
    [8.34, 4.5, 0, 6.98, 8.68],
    [12.26, 3.59, 0, 6.61, 9.05, 13],
    [15.24, 4.44, 0, 6.98, 8.74],
    [22.26, 4.5, 0, 6.98, 8.68],
    [29.25, 4.5, 0, 6.98, 8.68],
    [34.88, 2.13, 0, 6.98, 8.68],
    [40.84, 2.13, 0, 6.92, 8.68],
    [47.68, 5.35, 0, 6.92, 8.68],
    [54.64, 5.41, 0, 6.92, 8.68],
    [61.6, 5.23, 0, 6.92, 8.62],
    [68.6, 5.47, 0, 6.86, 8.62],
    [78.05, 2.13, 0, 7.16, 8.68]];
PANELS = [
    ];
SPLICE_WIN = [6.61, 9.05];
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
