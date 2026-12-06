// =====================================================================
// RSW  AM-10-P311  Amtrak Heritage car p311   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P311 Car p311\scad
//
// Prototype: Amtrak heritage car p311, former UP 5543-5556 -- 4583-4596, built ACF 1954.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.311 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.92;   // CMO-117 p.311, measured on the drawing
CAR_TRUCK_CTR = 59.48;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p311";
CAR = "AM-10-P311 Heritage car p311";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [3.28, 1.41, 0, 7.64, 9.35],
    [7.16, 1.71, 0, 7.64, 9.29],
    [11.11, 1.77, 0, 7.64, 9.35],
    [19.18, 3.24, 0, 7.57, 9.35],
    [23.59, 3.24, 0, 7.64, 9.29],
    [27.9, 3.3, 0, 7.57, 9.29],
    [32.24, 3.3, 0, 7.57, 9.35],
    [36.58, 3.3, 0, 7.57, 9.35],
    [40.93, 3.3, 0, 7.57, 9.35],
    [45.3, 3.36, 0, 7.57, 9.29],
    [49.67, 3.3, 0, 7.57, 9.35],
    [53.98, 3.36, 0, 7.57, 9.35],
    [58.36, 3.3, 0, 7.57, 9.35],
    [62.82, 3.3, 0, 7.57, 9.35],
    [70.99, 3.24, 0, 7.51, 9.29],
    [80.74, 0.98, 0, 7.82, 9.53]];
PANELS = [
    ];
SPLICE_WIN = [7.51, 9.53];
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
