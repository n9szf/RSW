// =====================================================================
// RSW  AM-10-P643  Amtrak Dome-Parlor-Lounge p643   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P643 Dome-Parlor-Lounge p643\scad
//
// Prototype: Amtrak heritage dome-parlor-lounge p643, former BNQ 235 & 236 TOTAl.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.643 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [22.09, 45.76, 16.3, [[23.1, 0.92, 14.09, 15.38], [25.46, 2.2, 13.61, 14.83], [25.46, 2.2, 15.2, 15.75], [28.54, 2.39, 13.54, 14.83], [28.54, 2.39, 15.2, 15.75], [31.66, 2.39, 15.2, 15.69], [31.66, 2.51, 13.54, 14.83], [34.78, 2.26, 13.54, 14.77], [34.78, 2.26, 15.2, 15.75], [37.99, 2.45, 15.2, 15.75], [38.02, 2.51, 13.54, 14.95], [41.23, 2.32, 13.54, 14.77], [41.23, 2.32, 15.01, 15.81], [43.8, 1.22, 13.61, 15.5]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.38;   // CMO-117 p.643, measured on the drawing
CAR_TRUCK_CTR = 59.54;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p643";
CAR = "AM-10-P643 Dome-Parlor-Lounge p643";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.6, 5.26, 0, 7.18, 8.96],
    [11.57, 5.26, 0, 7.18, 8.96],
    [18.51, 5.2, 0, 7.18, 8.96],
    [31.35, 1.9, 0, 7.24, 8.47],
    [35.15, 2.87, 0, 7.24, 8.47],
    [39.83, 2.81, 0, 7.31, 8.47],
    [46.95, 4.34, 0, 7.12, 9.26, 13],
    [56.52, 5.02, 0, 7.24, 9.02],
    [62.91, 4.95, 0, 7.24, 9.02],
    [69.24, 4.89, 0, 7.24, 9.02],
    [74.66, 2.02, 0, 7.24, 8.96],
    [81.05, 1.71, 0, 8.28, 10.3]];
PANELS = [
    ];
SPLICE_WIN = [7.12, 10.3];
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
