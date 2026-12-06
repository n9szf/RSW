// =====================================================================
// RSW  AM-10-P155  Amtrak Sleeper 2706-2708   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P155 Sleeper 2706-2708\scad
//
// Prototype: Amtrak heritage sleeper 2706-2708, former PC 4355; 4368 & 4372 TOTAL.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.155 (full-size diagram), openings measured from the scan
// at 16.25 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 84.87;   // CMO-117 p.155, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "2706";
CAR = "AM-10-P155 Sleeper 2706-2708";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [6.1, 3.26, 0, 6.74, 8.46],
    [11.49, 3.32, 0, 6.74, 8.53],
    [17.92, 3.14, 0, 6.86, 8.59],
    [23.21, 3.26, 0, 6.93, 8.65],
    [29.21, 3.08, 0, 6.99, 8.71],
    [34.22, 3.26, 0, 6.99, 8.77],
    [43.48, 3.32, 0, 7.11, 8.83],
    [49.85, 3.51, 0, 7.17, 8.89],
    [56.28, 3.57, 0, 7.23, 9.02],
    [63.05, 3.32, 0, 7.36, 9.02],
    [69.51, 3.32, 0, 7.42, 9.08],
    [74.99, 1.23, 0, 7.48, 9.2],
    [79.97, 1.72, 0, 8.71, 10.74]];
PANELS = [
    ];
SPLICE_WIN = [6.74, 10.74];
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
