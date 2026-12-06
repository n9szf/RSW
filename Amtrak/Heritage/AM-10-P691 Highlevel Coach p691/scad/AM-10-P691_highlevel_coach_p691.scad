// =====================================================================
// RSW  AM-10-P691  Amtrak Highlevel Coach p691   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P691 Highlevel Coach p691\scad
//
// Prototype: Amtrak heritage highlevel coach p691, former SFE 526 & 511.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.691 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 85.36;   // CMO-117 p.691, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p691";
CAR = "AM-10-P691 Highlevel Coach p691";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.0, 2.07, 0, 10.82, 12.17],
    [8.51, 2.93, 0, 10.58, 12.23],
    [11.86, 3.17, 0, 10.58, 12.23],
    [16.92, 2.93, 0, 10.58, 12.23],
    [20.25, 3.11, 0, 10.58, 12.23],
    [25.22, 2.8, 0, 10.52, 12.23],
    [25.34, 1.34, 0, 4.73, 6.25],
    [28.51, 3.17, 0, 10.52, 12.17],
    [28.63, 1.46, 0, 4.73, 6.31],
    [32.99, 1.4, 0, 4.67, 6.25],
    [33.45, 2.93, 0, 10.46, 12.17],
    [36.8, 3.17, 0, 10.46, 12.17],
    [38.11, 1.77, 0, 4.85, 6.86],
    [41.71, 2.99, 0, 10.4, 12.1],
    [45.09, 3.17, 0, 10.4, 12.1],
    [50.12, 3.23, 0, 10.4, 12.1],
    [53.5, 2.93, 0, 10.4, 12.1],
    [55.0, 1.4, 0, 4.67, 6.25],
    [58.44, 3.17, 0, 10.46, 12.1],
    [59.75, 1.52, 0, 4.67, 6.19],
    [61.76, 2.87, 0, 10.46, 12.1],
    [64.26, 2.01, 0, 10.21, 12.47, 13],
    [66.76, 3.11, 0, 10.46, 12.1],
    [70.05, 2.87, 0, 10.46, 12.1],
    [72.58, 2.19, 0, 10.15, 12.47, 13],
    [75.02, 3.17, 0, 10.46, 12.1],
    [78.41, 2.99, 0, 10.46, 12.1],
    [80.63, 4.02, 0, 10.09, 12.47, 13]];
PANELS = [
    ];
SPLICE_WIN = [4.67, 12.47];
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
