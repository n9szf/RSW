// =====================================================================
// RSW  AM-10-P629  Amtrak Dome Car 9210-9214   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P629 Dome Car 9210-9214\scad
//
// Prototype: Amtrak heritage dome car 9210-9214, former BNQ 305; BNS 306; BNP 309 & 313.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.629 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [22.01, 45.55, 16.27, [[22.84, 1.28, 13.65, 15.42], [25.37, 2.19, 13.65, 14.87], [25.37, 2.19, 15.23, 15.78], [28.51, 2.38, 13.53, 14.81], [28.51, 2.38, 15.23, 15.78], [31.55, 2.38, 15.17, 15.72], [31.58, 2.44, 13.53, 14.81], [34.63, 2.32, 13.53, 14.75], [34.66, 2.26, 15.17, 15.72], [37.86, 2.44, 15.11, 15.66], [37.89, 2.5, 13.53, 14.81], [41.0, 2.38, 13.53, 14.69], [41.0, 2.38, 14.99, 15.66], [43.59, 1.22, 13.59, 15.48]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.21;   // CMO-117 p.629, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9210";
CAR = "AM-10-P629 Dome Car 9210-9214";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [9.97, 3.23, 0, 7.43, 9.02],
    [16.38, 3.11, 0, 7.43, 9.02],
    [27.96, 2.87, 0, 7.37, 8.65],
    [37.62, 2.93, 0, 7.37, 8.65],
    [46.37, 3.11, 0, 7.31, 8.96],
    [58.35, 3.29, 0, 7.25, 8.96],
    [70.69, 3.35, 0, 7.19, 8.96],
    [80.6, 1.71, 0, 8.35, 10.3]];
PANELS = [
    ];
SPLICE_WIN = [7.19, 10.3];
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
