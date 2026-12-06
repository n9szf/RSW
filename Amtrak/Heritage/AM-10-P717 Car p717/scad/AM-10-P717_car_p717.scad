// =====================================================================
// RSW  AM-10-P717  Amtrak Heritage car p717   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P717 Car p717\scad
//
// Prototype: Amtrak heritage car p717.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.717 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.59;   // CMO-117 p.717, measured on the drawing
CAR_TRUCK_CTR = 56.3;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p717";
CAR = "AM-10-P717 Heritage car p717";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.15, 1.83, 0, 7.32, 8.6, 13],
    [2.18, 2.75, 0, 9.4, 10.31],
    [2.18, 2.75, 0, 6.34, 9.28, 13],
    [6.19, 1.96, 0, 9.7, 10.44, 13],
    [10.28, 2.57, 0, 7.2, 8.48],
    [13.01, 2.39, 0, 7.2, 8.48, 13],
    [16.92, 2.39, 0, 7.2, 8.48, 13],
    [19.55, 2.39, 0, 7.2, 8.48, 13],
    [23.49, 2.32, 0, 7.2, 8.42, 13],
    [25.45, 1.1, 0, 7.2, 8.42, 13],
    [26.34, 2.14, 0, 7.13, 8.42, 13],
    [30.28, 2.45, 0, 7.13, 8.42, 13],
    [32.98, 2.45, 0, 7.13, 8.42, 13],
    [36.86, 2.39, 0, 7.07, 8.36, 13],
    [39.64, 2.57, 0, 7.07, 8.36, 13],
    [48.2, 2.45, 0, 7.07, 8.42, 13],
    [52.39, 2.51, 0, 7.13, 8.42, 13],
    [55.09, 2.39, 0, 7.13, 8.42, 13],
    [58.88, 2.02, 0, 7.13, 8.42, 13],
    [61.75, 2.39, 0, 7.07, 8.42, 13],
    [65.91, 2.26, 0, 7.13, 8.42, 13],
    [68.48, 2.39, 0, 7.13, 8.42, 13],
    [76.03, 1.83, 0, 9.7, 10.5, 13],
    [80.1, 2.87, 0, 9.46, 10.31],
    [80.1, 2.87, 0, 6.4, 9.34, 13],
    [80.1, 1.77, 0, 7.32, 8.66, 13]];
PANELS = [
    ];
SPLICE_WIN = [6.34, 10.5];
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
