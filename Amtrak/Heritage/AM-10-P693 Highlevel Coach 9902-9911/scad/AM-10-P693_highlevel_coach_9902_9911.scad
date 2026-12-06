// =====================================================================
// RSW  AM-10-P693  Amtrak Highlevel Coach 9902-9911   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P693 Highlevel Coach 9902-9911\scad
//
// Prototype: Amtrak heritage highlevel coach 9902-9911, former SFE 528-537.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.693 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.1;   // CMO-117 p.693, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9902";
CAR = "AM-10-P693 Highlevel Coach 9902-9911";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.56, 3.12, 0, 10.42, 12.13],
    [7.92, 2.99, 0, 10.42, 12.19],
    [12.93, 3.12, 0, 10.42, 12.19],
    [16.29, 2.99, 0, 10.42, 12.19],
    [21.21, 3.05, 0, 10.42, 12.19],
    [24.41, 3.12, 0, 10.42, 12.19],
    [25.33, 1.41, 0, 4.8, 6.27],
    [29.45, 3.05, 0, 10.48, 12.13],
    [32.75, 2.93, 0, 10.42, 12.13],
    [37.79, 3.12, 0, 10.48, 12.13],
    [41.12, 2.93, 0, 10.48, 12.19],
    [44.48, 1.71, 0, 4.86, 6.88],
    [46.13, 3.18, 0, 10.42, 12.19],
    [49.43, 2.93, 0, 10.48, 12.13],
    [54.44, 3.18, 0, 10.48, 12.13],
    [55.08, 1.41, 0, 4.74, 6.33],
    [57.74, 2.81, 0, 10.48, 12.13],
    [62.75, 3.05, 0, 10.48, 12.13],
    [66.04, 2.93, 0, 10.48, 12.13],
    [71.02, 3.12, 0, 10.48, 12.13],
    [74.35, 2.93, 0, 10.48, 12.13],
    [78.81, 2.08, 0, 10.91, 12.13]];
PANELS = [
    ];
SPLICE_WIN = [4.74, 12.19];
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
