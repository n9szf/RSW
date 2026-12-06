// =====================================================================
// RSW  AM-10-P657  Amtrak Domecoach 9400,9401   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P657 Domecoach 9400,9401\scad
//
// Prototype: Amtrak heritage domecoach 9400,9401, former BNQ 3480 & 4714.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.657 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [18.42, 45.51, 16.49, [[19.67, 0.67, 13.61, 14.41], [21.81, 2.51, 13.55, 14.77], [24.87, 2.63, 13.55, 14.77], [27.96, 2.69, 13.55, 14.77], [31.14, 2.57, 13.55, 14.77], [34.35, 2.75, 13.55, 14.77], [37.56, 2.69, 13.55, 14.83], [39.76, 0.61, 13.61, 14.47]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 77.63;   // CMO-117 p.657, measured on the drawing
CAR_TRUCK_CTR = 54.43;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9400";
CAR = "AM-10-P657 Domecoach 9400,9401";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.85, 0.92, 0, 7.8, 9.02],
    [5.79, 1.77, 0, 7.8, 9.02],
    [10.93, 1.77, 0, 7.8, 9.02],
    [16.61, 4.22, 0, 7.31, 9.02],
    [23.59, 4.22, 0, 7.31, 9.09],
    [30.53, 4.28, 0, 7.31, 9.09],
    [37.56, 4.28, 0, 7.37, 9.09],
    [44.53, 4.28, 0, 7.37, 9.09],
    [51.45, 4.28, 0, 7.37, 9.09],
    [58.42, 4.28, 0, 7.37, 9.15],
    [66.03, 3.98, 0, 7.43, 9.15],
    [75.3, 1.71, 0, 8.6, 10.55]];
PANELS = [
    ];
SPLICE_WIN = [7.31, 10.55];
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
