// =====================================================================
// RSW  AM-10-P701  Amtrak High-Level Coach 9940-9964   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P701 High-Level Coach 9940-9964\scad
//
// Prototype: Amtrak heritage high-level coach 9940-9964, former SFE 700-724.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.701 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.87;   // CMO-117 p.701, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9940";
CAR = "AM-10-P701 High-Level Coach 9940-9964";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [3.11, 3.1, 0, 10.45, 12.22],
    [6.45, 2.98, 0, 10.45, 12.22],
    [11.44, 3.1, 0, 10.45, 12.22],
    [14.75, 3.04, 0, 10.45, 12.16],
    [19.71, 3.1, 0, 10.45, 12.16],
    [23.02, 3.04, 0, 10.45, 12.22],
    [23.84, 1.4, 0, 4.8, 6.26],
    [28.01, 3.04, 0, 10.45, 12.16],
    [31.32, 2.98, 0, 10.45, 12.16],
    [36.4, 3.16, 0, 10.39, 12.09],
    [39.71, 2.98, 0, 10.39, 12.09],
    [43.0, 1.76, 0, 4.8, 6.8],
    [44.64, 3.22, 0, 10.33, 12.09],
    [47.98, 2.98, 0, 10.33, 12.09],
    [52.94, 3.16, 0, 10.33, 12.03],
    [53.52, 1.4, 0, 4.62, 6.2],
    [56.25, 2.86, 0, 10.33, 11.97],
    [61.3, 3.1, 0, 10.33, 11.97],
    [64.58, 2.86, 0, 10.27, 11.97],
    [69.51, 3.1, 0, 10.27, 11.91],
    [72.85, 2.98, 0, 10.27, 11.91],
    [77.32, 2.07, 0, 10.27, 11.91]];
PANELS = [
    ];
SPLICE_WIN = [4.62, 12.22];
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
