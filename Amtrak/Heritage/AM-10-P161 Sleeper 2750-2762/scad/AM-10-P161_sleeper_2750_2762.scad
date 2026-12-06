// =====================================================================
// RSW  AM-10-P161  Amtrak Sleeper 2750-2762   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P161 Sleeper 2750-2762\scad
//
// Prototype: Amtrak heritage sleeper 2750-2762.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.161 (full-size diagram), openings measured from the scan
// at 16.39 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.81;   // CMO-117 p.161, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "2750";
CAR = "AM-10-P161 Sleeper 2750-2762";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [6.81, 3.23, 0, 7.51, 9.46],
    [13.06, 3.17, 0, 7.51, 9.46],
    [19.31, 3.23, 0, 7.51, 9.4],
    [25.81, 3.17, 0, 7.51, 9.4],
    [32.21, 3.17, 0, 7.51, 9.4],
    [40.26, 3.29, 0, 7.45, 9.4],
    [45.3, 3.23, 0, 7.45, 9.4],
    [51.76, 3.23, 0, 7.45, 9.4],
    [56.88, 3.35, 0, 7.45, 9.4],
    [64.75, 3.11, 0, 7.45, 9.4],
    [69.75, 3.23, 0, 7.45, 9.34],
    [75.79, 2.26, 0, 7.45, 9.4],
    [80.64, 0.98, 0, 7.94, 9.7]];
PANELS = [
    ];
SPLICE_WIN = [7.45, 9.7];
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
