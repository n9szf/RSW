// =====================================================================
// RSW  AM-10-P687  Amtrak Dome-Lounge-Dorm 9810-9812   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P687 Dome-Lounge-Dorm 9810-9812\scad
//
// Prototype: Amtrak heritage dome-lounge-dorm 9810-9812, former BNQ 250, 251 & WP 252.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.687 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [19.8, 44.87, 16.21, [[22.65, 1.21, 13.6, 15.42], [25.11, 2.12, 13.54, 14.63], [25.11, 2.12, 15.11, 15.6], [28.18, 2.31, 13.48, 14.63], [28.18, 2.31, 15.11, 15.66], [31.33, 2.31, 15.11, 15.66], [31.36, 2.25, 13.48, 14.63], [34.34, 2.25, 13.48, 14.63], [34.37, 2.19, 15.11, 15.66], [37.59, 2.43, 13.48, 14.57], [37.59, 2.43, 15.05, 15.66], [40.74, 2.31, 15.05, 15.66], [40.81, 2.43, 13.48, 14.63], [43.29, 1.21, 13.54, 15.36]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 82.55;   // CMO-117 p.687, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9810";
CAR = "AM-10-P687 Dome-Lounge-Dorm 9810-9812";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.89, 2.06, 0, 9.65, 10.32],
    [3.31, 1.88, 0, 7.22, 8.74],
    [7.66, 4.01, 0, 7.22, 8.8],
    [15.28, 3.95, 0, 7.16, 8.74],
    [20.19, 1.88, 0, 7.16, 8.74],
    [25.11, 4.07, 0, 7.16, 8.44],
    [30.48, 2.67, 0, 7.1, 8.44],
    [34.73, 2.79, 0, 7.1, 8.38],
    [40.2, 4.13, 0, 7.04, 8.38],
    [45.45, 1.88, 0, 7.1, 8.68],
    [52.31, 1.88, 0, 7.1, 8.74],
    [59.08, 1.82, 0, 7.1, 8.74],
    [65.82, 1.82, 0, 7.1, 8.74],
    [72.65, 1.88, 0, 7.1, 8.74],
    [80.79, 2.12, 0, 9.59, 10.26]];
PANELS = [
    ];
SPLICE_WIN = [7.04, 10.32];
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
