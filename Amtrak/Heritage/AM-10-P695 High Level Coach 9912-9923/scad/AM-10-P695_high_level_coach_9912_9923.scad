// =====================================================================
// RSW  AM-10-P695  Amtrak High Level Coach 9912-9923   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P695 High Level Coach 9912-9923\scad
//
// Prototype: Amtrak heritage high level coach 9912-9923, former SFE 538-549.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.695 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.08;   // CMO-117 p.695, measured on the drawing
CAR_TRUCK_CTR = 59.79;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9912";
CAR = "AM-10-P695 High Level Coach 9912-9923";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.38, 3.12, 0, 10.57, 12.28],
    [7.75, 3.0, 0, 10.51, 12.28],
    [12.76, 3.12, 0, 10.57, 12.28],
    [16.12, 3.0, 0, 10.51, 12.28],
    [21.02, 3.0, 0, 10.51, 12.22],
    [24.38, 3.0, 0, 10.51, 12.22],
    [25.21, 1.35, 0, 4.82, 6.29],
    [29.37, 3.06, 0, 10.51, 12.22],
    [32.67, 2.94, 0, 10.51, 12.22],
    [37.75, 3.18, 0, 10.51, 12.16],
    [41.08, 3.0, 0, 10.51, 12.22],
    [44.41, 1.71, 0, 4.88, 6.9],
    [46.06, 3.18, 0, 10.45, 12.16],
    [49.4, 3.0, 0, 10.45, 12.16],
    [54.38, 3.18, 0, 10.45, 12.16],
    [55.02, 1.41, 0, 4.76, 6.29],
    [57.68, 2.81, 0, 10.45, 12.1],
    [62.73, 3.12, 0, 10.45, 12.1],
    [66.0, 2.94, 0, 10.45, 12.1],
    [70.99, 3.12, 0, 10.45, 12.1],
    [74.32, 2.94, 0, 10.39, 12.1],
    [78.85, 2.08, 0, 10.82, 12.04]];
PANELS = [
    ];
SPLICE_WIN = [4.76, 12.28];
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
