// =====================================================================
// RSW  AM-10-P663  Amtrak Domecoachleg Rest p663   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P663 Domecoachleg Rest p663\scad
//
// Prototype: Amtrak heritage domecoachleg rest p663, former BNQ 4719 & 4720 TOTAL.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.663 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [22.06, 45.48, 16.38, [[23.0, 1.28, 13.69, 15.52], [25.51, 2.26, 13.69, 14.91], [25.51, 2.26, 15.34, 15.89], [28.63, 2.39, 13.62, 14.91], [28.63, 2.39, 15.34, 15.89], [31.75, 2.39, 15.34, 15.83], [31.75, 2.51, 13.62, 14.91], [34.84, 2.32, 13.69, 14.91], [34.87, 2.26, 15.28, 15.89], [38.11, 2.51, 13.69, 14.91], [38.11, 2.51, 15.28, 15.83], [41.35, 2.39, 13.69, 14.85], [41.35, 2.39, 15.15, 15.89], [43.95, 1.22, 13.75, 15.64]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.5;   // CMO-117 p.663, measured on the drawing
CAR_TRUCK_CTR = 60.12;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p663";
CAR = "AM-10-P663 Domecoachleg Rest p663";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.63, 2.81, 0, 7.39, 9.04],
    [11.08, 6.06, 0, 7.39, 9.1],
    [17.35, 2.81, 0, 7.45, 9.16],
    [26.25, 2.87, 0, 7.39, 8.73],
    [30.93, 2.81, 0, 7.39, 8.73],
    [35.61, 2.87, 0, 7.39, 8.73],
    [40.25, 2.87, 0, 7.39, 8.73],
    [46.28, 2.81, 0, 7.39, 9.1],
    [56.31, 5.87, 0, 7.39, 9.16],
    [64.08, 5.87, 0, 7.39, 9.1],
    [71.72, 5.75, 0, 7.39, 9.1],
    [81.2, 1.71, 0, 8.43, 10.38]];
PANELS = [
    ];
SPLICE_WIN = [7.39, 10.38];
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
