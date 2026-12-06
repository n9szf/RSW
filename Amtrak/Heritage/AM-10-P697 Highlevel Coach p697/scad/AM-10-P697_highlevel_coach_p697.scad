// =====================================================================
// RSW  AM-10-P697  Amtrak Highlevel Coach p697   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P697 Highlevel Coach p697\scad
//
// Prototype: Amtrak heritage highlevel coach p697, former SFE 725, 726; 731, 732 & 734-736.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.697 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 85.49;   // CMO-117 p.697, measured on the drawing
CAR_TRUCK_CTR = 59.88;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p697";
CAR = "AM-10-P697 Highlevel Coach p697";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.38, 3.12, 0, 10.66, 12.37],
    [7.75, 3.0, 0, 10.6, 12.37],
    [12.82, 3.12, 0, 10.6, 12.31],
    [16.16, 3.06, 0, 10.6, 12.31],
    [21.14, 3.12, 0, 10.6, 12.31],
    [24.41, 3.18, 0, 10.6, 12.31],
    [25.3, 1.41, 0, 4.91, 6.38],
    [29.46, 3.12, 0, 10.6, 12.31],
    [32.79, 2.94, 0, 10.6, 12.31],
    [37.81, 3.06, 0, 10.54, 12.25],
    [41.05, 2.94, 0, 10.54, 12.25],
    [44.35, 1.71, 0, 4.97, 6.93],
    [46.03, 3.24, 0, 10.54, 12.25],
    [49.4, 3.0, 0, 10.48, 12.25],
    [54.41, 3.24, 0, 10.48, 12.19],
    [55.02, 1.41, 0, 4.73, 6.38],
    [57.75, 2.81, 0, 10.48, 12.13],
    [62.73, 3.12, 0, 10.48, 12.13],
    [66.09, 3.0, 0, 10.48, 12.13],
    [71.08, 3.06, 0, 10.48, 12.13],
    [74.38, 2.94, 0, 10.48, 12.13],
    [78.91, 2.08, 0, 10.48, 12.13]];
PANELS = [
    ];
SPLICE_WIN = [4.73, 12.37];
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
