// =====================================================================
// RSW  AM-10-P703  Amtrak High-Level Loun Ge 9970-9975   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P703 High-Level Loun Ge 9970-9975\scad
//
// Prototype: Amtrak heritage high-level loun ge 9970-9975.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.703 (full-size diagram), openings measured from the scan (automatic).
// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.6;   // CMO-117 p.703, measured on the drawing
CAR_TRUCK_CTR = 60.09;
include <../../../common/amtrak_common.scad>
SG_FAM = "hilevel";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9970";
CAR = "AM-10-P703 High-Level Loun Ge 9970-9975";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [7.38, 4.34, 0, 10.39, 12.1],
    [7.44, 4.34, 0, 12.9, 14.67],
    [13.1, 4.4, 0, 12.9, 14.67],
    [13.1, 4.4, 0, 10.45, 12.1],
    [18.82, 4.46, 0, 10.39, 12.1],
    [18.85, 4.4, 0, 12.9, 14.67],
    [24.57, 4.71, 0, 10.39, 12.1],
    [24.6, 4.65, 0, 12.9, 14.67],
    [30.35, 4.65, 0, 10.39, 12.04],
    [30.38, 4.59, 0, 12.84, 14.67],
    [31.17, 1.77, 0, 4.83, 6.78],
    [36.16, 4.53, 0, 4.7, 6.23],
    [36.19, 4.46, 0, 12.84, 14.67],
    [36.19, 4.59, 0, 10.39, 12.04],
    [41.97, 4.53, 0, 10.33, 12.04],
    [41.97, 4.53, 0, 4.7, 6.17],
    [42.0, 4.59, 0, 12.84, 14.61],
    [47.68, 4.59, 0, 4.64, 6.23],
    [47.72, 4.65, 0, 10.33, 12.04],
    [47.75, 4.59, 0, 12.84, 14.61],
    [53.53, 4.53, 0, 4.64, 6.23],
    [53.59, 4.53, 0, 10.33, 12.04],
    [53.62, 4.59, 0, 12.84, 14.61],
    [59.52, 4.65, 0, 12.84, 14.61],
    [59.52, 4.65, 0, 10.39, 12.04]];
PANELS = [
    ];
SPLICE_WIN = [4.64, 14.67];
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
