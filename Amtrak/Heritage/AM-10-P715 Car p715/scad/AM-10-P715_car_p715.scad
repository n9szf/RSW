// =====================================================================
// RSW  AM-10-P715  Amtrak Heritage car p715   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P715 Car p715\scad
//
// Prototype: Amtrak heritage car p715.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.715 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.8;   // CMO-117 p.715, measured on the drawing
CAR_TRUCK_CTR = 56.33;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p715";
CAR = "AM-10-P715 Heritage car p715";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.46, 2.81, 0, 9.37, 10.29],
    [2.46, 1.83, 0, 7.29, 8.64, 13],
    [2.49, 2.87, 0, 6.31, 9.31, 13],
    [6.52, 2.02, 0, 9.68, 10.41, 13],
    [10.59, 2.57, 0, 7.17, 8.45],
    [13.28, 2.32, 0, 7.17, 8.45],
    [17.2, 2.45, 0, 7.17, 8.45, 13],
    [19.86, 2.39, 0, 7.17, 8.45, 13],
    [23.77, 2.39, 0, 7.17, 8.45, 13],
    [25.76, 1.1, 0, 7.17, 8.45, 13],
    [26.64, 2.14, 0, 7.17, 8.45, 13],
    [30.53, 2.45, 0, 7.17, 8.45, 13],
    [33.22, 2.45, 0, 7.17, 8.45, 13],
    [52.64, 2.51, 0, 7.17, 8.45, 13],
    [55.33, 2.39, 0, 7.17, 8.45],
    [59.34, 2.45, 0, 7.17, 8.45, 13],
    [62.03, 2.45, 0, 7.17, 8.51, 13],
    [66.03, 2.51, 0, 7.17, 8.51, 13],
    [68.75, 2.45, 0, 7.17, 8.51, 13],
    [76.31, 1.9, 0, 9.74, 10.53, 13],
    [80.31, 2.81, 0, 9.49, 10.41],
    [80.31, 2.81, 0, 6.43, 9.37, 13]];
PANELS = [
    ];
SPLICE_WIN = [6.31, 10.53];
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
