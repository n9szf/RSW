// =====================================================================
// RSW  AM-10-P673  Amtrak Dome Car 9477-9486   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P673 Dome Car 9477-9486\scad
//
// Prototype: Amtrak heritage dome car 9477-9486, former BNP 550-559.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.673 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [23.22, 47.99, 16.23, [[25.21, 1.28, 13.6, 15.43], [27.69, 2.2, 13.54, 14.82], [27.69, 2.2, 15.19, 15.74], [30.84, 2.39, 13.47, 14.76], [30.84, 2.39, 15.13, 15.74], [33.96, 2.39, 15.13, 15.68], [33.96, 2.51, 13.47, 14.76], [37.04, 2.32, 13.47, 14.7], [37.04, 2.32, 15.13, 15.68], [40.32, 2.51, 15.06, 15.61], [40.38, 2.63, 13.47, 14.82], [43.5, 2.39, 13.47, 14.7], [43.5, 2.39, 14.94, 15.68]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.74;   // CMO-117 p.673, measured on the drawing
CAR_TRUCK_CTR = 51.13;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9477";
CAR = "AM-10-P673 Dome Car 9477-9486";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.01, 1.71, 0, 5.09, 5.71],
    [6.86, 2.87, 0, 7.24, 8.95],
    [13.34, 6.06, 0, 7.24, 8.95],
    [19.67, 2.81, 0, 7.24, 8.95],
    [31.38, 2.87, 0, 7.24, 8.64],
    [40.22, 2.81, 0, 7.17, 8.64],
    [47.59, 2.75, 0, 7.17, 8.95],
    [58.6, 5.93, 0, 7.24, 8.95],
    [66.37, 5.81, 0, 7.24, 8.89],
    [74.08, 5.69, 0, 7.24, 8.95],
    [83.4, 1.71, 0, 8.4, 10.35]];
PANELS = [
    ];
SPLICE_WIN = [5.09, 10.35];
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
