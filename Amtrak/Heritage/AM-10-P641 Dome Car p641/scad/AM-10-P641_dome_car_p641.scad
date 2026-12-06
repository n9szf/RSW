// =====================================================================
// RSW  AM-10-P641  Amtrak Dome Car p641   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P641 Dome Car p641\scad
//
// Prototype: Amtrak heritage dome car p641, former BNQ 36.5 & 366.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.641 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [35.51, 61.33, 16.34, [[42.15, 2.14, 15.24, 15.79], [42.18, 2.08, 13.71, 14.75], [45.3, 2.32, 13.71, 14.81], [45.3, 2.32, 15.3, 15.85], [48.48, 2.32, 13.65, 14.81], [48.48, 2.32, 15.24, 15.85], [51.51, 2.26, 13.53, 14.81], [51.54, 2.2, 15.3, 15.85], [54.75, 2.39, 13.65, 14.75], [54.75, 2.39, 15.24, 15.91], [57.93, 2.39, 13.65, 14.75], [57.93, 2.39, 15.18, 15.85], [60.5, 1.28, 13.71, 15.55]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 87.66;   // CMO-117 p.641, measured on the drawing
CAR_TRUCK_CTR = 59.22;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p641";
CAR = "AM-10-P641 Dome Car p641";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [5.48, 2.81, 0, 7.29, 8.88],
    [10.59, 4.59, 0, 7.29, 8.88],
    [17.87, 4.59, 0, 7.23, 8.94],
    [24.26, 5.38, 0, 7.23, 8.94],
    [31.26, 5.44, 0, 7.23, 9.0],
    [38.14, 5.26, 0, 7.29, 9.0],
    [43.8, 0.67, 0, 7.35, 8.33],
    [46.55, 0.8, 0, 7.35, 8.33],
    [49.67, 0.8, 0, 7.35, 8.33],
    [52.27, 0.86, 0, 7.35, 8.33],
    [59.86, 2.69, 0, 5.94, 7.6],
    [67.07, 5.38, 0, 7.23, 8.88],
    [74.08, 5.32, 0, 7.17, 8.82],
    [83.16, 1.71, 0, 8.27, 10.23]];
PANELS = [
    ];
SPLICE_WIN = [5.94, 10.23];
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
