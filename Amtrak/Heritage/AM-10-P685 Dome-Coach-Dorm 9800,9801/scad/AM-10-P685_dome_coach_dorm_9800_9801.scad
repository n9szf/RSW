// =====================================================================
// RSW  AM-10-P685  Amtrak Dome-Coach-Dorm 9800,9801   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P685 Dome-Coach-Dorm 9800,9801\scad
//
// Prototype: Amtrak heritage dome-coach-dorm 9800,9801, former BNQ 320 & 321.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.685 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [21.45, 45.36, 16.47, [[22.46, 1.28, 13.78, 15.55], [24.96, 2.26, 13.78, 15.0], [24.96, 2.26, 15.37, 15.92], [28.08, 2.39, 13.72, 14.94], [28.08, 2.39, 15.37, 15.92], [31.2, 2.39, 15.37, 15.86], [31.23, 2.45, 13.72, 15.0], [34.32, 2.26, 13.72, 14.94], [34.32, 2.26, 15.37, 15.92], [37.59, 2.45, 15.37, 15.92], [37.59, 2.57, 13.72, 15.06], [40.84, 2.32, 13.78, 14.94], [40.84, 2.32, 15.25, 15.98], [43.4, 1.22, 13.78, 15.74]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.04;   // CMO-117 p.685, measured on the drawing
CAR_TRUCK_CTR = 59.91;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9800";
CAR = "AM-10-P685 Dome-Coach-Dorm 9800,9801";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [3.01, 1.9, 0, 7.36, 9.07],
    [7.47, 4.1, 0, 7.42, 9.07],
    [14.11, 4.04, 0, 7.36, 9.07],
    [19.52, 2.75, 0, 7.36, 9.07],
    [25.45, 4.1, 0, 7.36, 8.64],
    [30.93, 2.81, 0, 7.36, 8.64],
    [35.18, 2.87, 0, 7.42, 8.7],
    [40.53, 4.16, 0, 7.36, 8.64],
    [49.43, 2.87, 0, 7.36, 9.07],
    [55.73, 5.93, 0, 7.42, 9.07],
    [63.53, 5.87, 0, 7.42, 9.07],
    [69.4, 1.96, 0, 7.42, 9.07],
    [73.1, 1.9, 0, 7.42, 9.07],
    [75.82, 1.83, 0, 7.42, 9.07],
    [80.71, 1.71, 0, 8.52, 10.42]];
PANELS = [
    ];
SPLICE_WIN = [7.36, 10.42];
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
