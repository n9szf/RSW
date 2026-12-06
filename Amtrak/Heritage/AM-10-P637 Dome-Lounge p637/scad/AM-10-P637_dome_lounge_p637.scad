// =====================================================================
// RSW  AM-10-P637  Amtrak Dome-Lounge p637   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P637 Dome-Lounge p637\scad
//
// Prototype: Amtrak heritage dome-lounge p637, former BNQ 360 & 361.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.637 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [35.03, 59.13, 16.23, [[37.5, 1.28, 13.66, 15.5], [39.95, 2.14, 13.6, 14.7], [39.95, 2.14, 15.13, 15.68], [43.07, 2.39, 13.54, 14.76], [43.1, 2.32, 15.19, 15.74], [46.25, 2.26, 15.13, 15.74], [46.31, 2.26, 13.54, 14.7], [49.28, 2.2, 13.42, 14.7], [49.28, 2.2, 15.13, 15.74], [52.55, 2.39, 13.6, 14.64], [52.55, 2.39, 15.13, 15.8], [55.73, 2.39, 15.13, 15.74], [55.82, 2.57, 13.54, 14.7], [58.33, 1.22, 13.6, 15.44]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.64;   // CMO-117 p.637, measured on the drawing
CAR_TRUCK_CTR = 59.82;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p637";
CAR = "AM-10-P637 Dome-Lounge p637";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.66, 2.63, 0, 7.18, 8.83],
    [5.42, 2.94, 0, 7.18, 8.83],
    [9.27, 2.81, 0, 7.18, 8.83],
    [15.36, 4.59, 0, 7.18, 8.83],
    [21.75, 5.38, 0, 7.12, 8.83],
    [28.75, 5.44, 0, 7.18, 8.89],
    [35.67, 5.2, 0, 7.18, 8.89],
    [41.63, 0.73, 0, 7.24, 8.16],
    [44.38, 0.73, 0, 7.24, 8.22],
    [47.47, 0.67, 0, 7.24, 8.22],
    [50.07, 0.86, 0, 7.18, 8.16],
    [57.68, 2.75, 0, 5.83, 7.55],
    [64.9, 5.32, 0, 7.12, 8.83],
    [71.9, 5.38, 0, 7.12, 8.77],
    [80.96, 1.71, 0, 8.22, 10.18]];
PANELS = [
    ];
SPLICE_WIN = [5.83, 10.18];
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
