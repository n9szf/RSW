// =====================================================================
// RSW  AM-10-P689  Amtrak Dome-Lounge-Dorm p689   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P689 Dome-Lounge-Dorm p689\scad
//
// Prototype: Amtrak heritage dome-lounge-dorm p689, former BNQ 253 & 254.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.689 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [22.18, 45.6, 16.17, [[22.97, 1.1, 13.54, 15.31], [25.39, 2.14, 15.07, 15.56], [25.42, 2.08, 13.48, 14.58], [28.54, 2.32, 13.48, 14.64], [28.54, 2.32, 15.07, 15.62], [31.69, 2.26, 15.07, 15.62], [31.75, 2.26, 13.48, 14.58], [34.74, 2.26, 13.29, 14.58], [34.77, 2.2, 15.07, 15.62], [37.95, 2.32, 15.01, 15.68], [37.99, 2.39, 13.48, 14.52], [41.1, 2.39, 13.42, 14.52], [41.14, 2.32, 15.01, 15.62], [43.7, 1.22, 13.54, 15.31]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.58;   // CMO-117 p.689, measured on the drawing
CAR_TRUCK_CTR = 59.66;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p689";
CAR = "AM-10-P689 Dome-Lounge-Dorm p689";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [8.05, 4.28, 0, 6.99, 8.71],
    [14.87, 4.22, 0, 6.99, 8.71],
    [20.47, 2.81, 0, 6.99, 8.71],
    [25.91, 4.16, 0, 6.99, 8.28],
    [31.38, 2.75, 0, 6.99, 8.28],
    [35.64, 2.81, 0, 6.99, 8.28],
    [41.11, 4.22, 0, 7.06, 8.28],
    [47.04, 2.87, 0, 6.99, 8.71],
    [57.47, 2.81, 0, 7.06, 8.71],
    [67.5, 2.81, 0, 7.06, 8.77],
    [77.47, 2.81, 0, 7.06, 8.77]];
PANELS = [
    ];
SPLICE_WIN = [6.99, 8.77];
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
