// =====================================================================
// RSW  AM-10-P683  Amtrak Bi-Level Coach 9611-9620   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P683 Bi-Level Coach 9611-9620\scad
//
// Prototype: Amtrak heritage bi-level coach 9611-9620, former ; CNW 700-7rB.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.683 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.84;   // CMO-117 p.683, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9611";
CAR = "AM-10-P683 Bi-Level Coach 9611-9620";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [8.53, 5.04, 0, 6.35, 7.81],
    [8.56, 5.1, 0, 12.06, 13.39],
    [15.48, 4.98, 0, 12.06, 13.39],
    [15.48, 4.98, 0, 6.35, 7.75],
    [22.4, 5.1, 0, 12.06, 13.39],
    [22.4, 5.1, 0, 6.35, 7.75],
    [29.35, 5.16, 0, 12.06, 13.39],
    [29.35, 5.04, 0, 6.35, 7.75],
    [39.09, 1.94, 0, 12.0, 13.39],
    [39.63, 1.34, 0, 6.35, 7.75],
    [41.27, 2.06, 0, 12.0, 13.33],
    [43.0, 1.52, 0, 6.35, 7.75],
    [43.52, 1.94, 0, 12.0, 13.33],
    [53.32, 5.16, 0, 6.29, 7.75],
    [53.35, 5.22, 0, 12.0, 13.33],
    [60.32, 5.1, 0, 6.29, 7.75],
    [60.35, 5.16, 0, 12.0, 13.33],
    [67.18, 5.1, 0, 6.35, 7.75],
    [74.22, 5.1, 0, 6.35, 7.75]];
PANELS = [
    ];
SPLICE_WIN = [6.29, 13.39];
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
