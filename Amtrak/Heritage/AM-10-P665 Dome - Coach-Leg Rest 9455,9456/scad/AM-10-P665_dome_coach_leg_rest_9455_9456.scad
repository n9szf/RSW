// =====================================================================
// RSW  AM-10-P665  Amtrak Dome - Coach-Leg Rest 9455,9456   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P665 Dome - Coach-Leg Rest 9455,9456\scad
//
// Prototype: Amtrak heritage dome - coach-leg rest 9455,9456.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.665 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [21.85, 46.68, 16.49, [[22.77, 1.22, 13.8, 15.69], [25.24, 2.14, 13.74, 14.9], [25.24, 2.14, 15.33, 15.88], [28.36, 2.39, 13.74, 14.96], [28.39, 2.32, 15.39, 15.94], [31.54, 2.26, 15.39, 16.0], [31.63, 2.57, 13.55, 14.9], [34.6, 2.26, 15.39, 16.0], [34.69, 2.45, 13.55, 14.96], [37.87, 2.45, 13.8, 14.9], [37.87, 2.45, 15.33, 16.06], [41.02, 2.39, 13.8, 14.9], [41.05, 2.32, 15.33, 16.06], [43.59, 1.28, 13.86, 15.76]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.23;   // CMO-117 p.665, measured on the drawing
CAR_TRUCK_CTR = 59.97;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9455";
CAR = "AM-10-P665 Dome - Coach-Leg Rest 9455,9456";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.75, 3.12, 0, 7.25, 8.97],
    [11.08, 6.24, 0, 7.25, 8.97],
    [17.29, 3.0, 0, 7.31, 8.97],
    [26.37, 3.06, 0, 7.31, 8.78],
    [30.99, 3.12, 0, 7.38, 8.78],
    [35.09, 3.12, 0, 7.38, 8.78],
    [39.98, 3.12, 0, 7.38, 8.78],
    [46.43, 3.18, 0, 7.38, 9.09],
    [55.67, 6.36, 0, 7.38, 9.15],
    [63.56, 6.12, 0, 7.44, 9.15],
    [71.38, 6.24, 0, 7.5, 9.15],
    [79.18, 0.67, 0, 6.58, 11.66, 13],
    [80.77, 1.41, 0, 9.03, 10.86]];
PANELS = [
    [82.36, 0.67, 3.4, 11.66, 0, 2]];
SPLICE_WIN = [6.58, 11.66];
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
