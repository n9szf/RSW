// =====================================================================
// RSW  AM-10-P645  Amtrak Dome Car 9350-9355   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P645 Dome Car 9350-9355\scad
//
// Prototype: Amtrak heritage dome car 9350-9355, former SFE 500-.505.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.645 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [38.84, 62.47, 15.98, [[40.97, 0.73, 13.12, 14.03], [43.1, 2.56, 13.06, 14.28], [46.18, 2.74, 13.06, 14.28], [49.25, 2.68, 13.06, 14.28], [52.42, 2.56, 13.06, 14.34], [55.59, 2.8, 13.06, 14.28], [58.85, 2.74, 13.06, 14.28], [61.1, 0.67, 13.06, 13.97]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 84.34;   // CMO-117 p.645, measured on the drawing
CAR_TRUCK_CTR = 61.0;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9350";
CAR = "AM-10-P645 Dome Car 9350-9355";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.64, 3.23, 0, 7.33, 9.04],
    [9.14, 3.11, 0, 7.33, 9.04],
    [14.38, 4.69, 0, 7.33, 9.1],
    [20.44, 4.75, 0, 7.39, 9.1],
    [26.56, 4.81, 0, 7.39, 9.1],
    [32.87, 2.56, 0, 7.33, 9.1],
    [68.92, 4.75, 0, 7.39, 9.22],
    [75.93, 4.75, 0, 7.46, 9.22],
    [82.11, 1.64, 0, 7.94, 9.22]];
PANELS = [
    ];
SPLICE_WIN = [7.33, 9.22];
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
