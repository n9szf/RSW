// =====================================================================
// RSW  AM-10-P631  Amtrak Dome-Sleeper 9220-9225   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P631 Dome-Sleeper 9220-9225\scad
//
// Prototype: Amtrak heritage dome-sleeper 9220-9225, former BNP 375-379 & BNQ 380.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.631 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [22.09, 45.51, 16.3, [[22.95, 1.22, 13.61, 15.45], [25.45, 2.2, 15.26, 15.81], [25.48, 2.26, 13.61, 14.83], [28.6, 2.39, 13.55, 14.83], [28.6, 2.39, 15.2, 15.75], [31.75, 2.45, 13.43, 14.83], [31.75, 2.45, 15.2, 15.75], [34.87, 2.32, 13.49, 14.77], [34.87, 2.32, 15.2, 15.75], [38.14, 2.51, 15.14, 15.69], [38.21, 2.63, 13.49, 14.96], [41.32, 2.39, 13.55, 14.77], [41.36, 2.32, 15.02, 15.81], [43.95, 1.28, 13.61, 15.57]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.32;   // CMO-117 p.631, measured on the drawing
CAR_TRUCK_CTR = 60.0;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9220";
CAR = "AM-10-P631 Dome-Sleeper 9220-9225";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [9.89, 3.36, 0, 7.31, 8.96],
    [16.37, 3.24, 0, 7.25, 8.9],
    [28.11, 2.87, 0, 7.31, 8.6],
    [37.93, 2.94, 0, 7.31, 8.6],
    [46.8, 3.18, 0, 7.25, 8.96],
    [58.66, 3.3, 0, 7.19, 8.96],
    [71.08, 3.43, 0, 7.13, 9.02],
    [81.17, 1.83, 0, 8.41, 10.37]];
PANELS = [
    ];
SPLICE_WIN = [7.13, 10.37];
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
