// =====================================================================
// RSW  AM-10-P677  Amtrak Dome Car 9540-9545   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P677 Dome Car 9540-9545\scad
//
// Prototype: Amtrak heritage dome car 9540-9545, former BNQ 4725-4727; NQ 5484 & 4730.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.677 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [21.91, 45.64, 16.27, [[22.73, 1.28, 13.58, 15.35], [25.24, 2.26, 13.58, 14.8], [25.24, 2.26, 15.17, 15.72], [28.36, 2.39, 13.52, 14.8], [28.36, 2.39, 15.17, 15.72], [31.45, 2.45, 13.52, 14.8], [31.48, 2.39, 15.17, 15.66], [34.57, 2.32, 13.52, 14.74], [34.6, 2.26, 15.17, 15.72], [37.84, 2.51, 15.11, 15.72], [37.87, 2.57, 13.52, 14.93], [41.08, 2.39, 13.58, 14.74], [41.08, 2.39, 14.99, 15.78], [43.65, 1.28, 13.58, 15.48]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.23;   // CMO-117 p.677, measured on the drawing
CAR_TRUCK_CTR = 60.0;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9540";
CAR = "AM-10-P677 Dome Car 9540-9545";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [6.09, 2.87, 0, 7.22, 8.93],
    [11.75, 5.38, 0, 7.22, 8.93],
    [17.32, 2.94, 0, 7.22, 8.93],
    [25.33, 4.04, 0, 7.22, 8.57],
    [30.71, 2.81, 0, 7.22, 8.57],
    [35.02, 2.87, 0, 7.22, 8.57],
    [40.62, 4.16, 0, 7.22, 8.57],
    [45.88, 2.08, 0, 7.22, 8.87],
    [54.57, 5.5, 0, 7.16, 8.87],
    [61.45, 5.57, 0, 7.16, 8.87],
    [68.3, 5.44, 0, 7.16, 8.87],
    [75.18, 5.5, 0, 7.16, 8.81],
    [80.93, 1.71, 0, 8.32, 10.28]];
PANELS = [
    ];
SPLICE_WIN = [7.16, 10.28];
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
