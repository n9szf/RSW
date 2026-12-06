// =====================================================================
// RSW  AM-10-P159  Amtrak Sleeper 1 Sl J 2710-2733   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P159 Sleeper 1 Sl J 2710-2733\scad
//
// Prototype: Amtrak heritage sleeper 1 sl j 2710-2733, former SFE 1617-1632 SEE ROSTER, built BUDD 1950.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.159 (full-size diagram), openings measured from the scan
// at 16.3 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 85.28;   // CMO-117 p.159, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "2710";
CAR = "AM-10-P159 Sleeper 1 Sl J 2710-2733";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [6.42, 3.31, 0, 7.21, 8.93],
    [11.82, 3.31, 0, 7.21, 8.93],
    [18.23, 3.25, 0, 7.27, 8.93],
    [23.47, 3.44, 0, 7.21, 8.99],
    [29.55, 3.07, 0, 7.27, 8.99],
    [34.58, 3.31, 0, 7.34, 8.99],
    [43.87, 3.37, 0, 7.34, 9.05],
    [50.34, 3.31, 0, 7.34, 9.05],
    [56.75, 3.5, 0, 7.4, 9.18],
    [63.44, 3.25, 0, 7.46, 9.12],
    [69.94, 3.25, 0, 7.46, 9.18],
    [75.34, 1.29, 0, 7.52, 9.24],
    [80.43, 1.78, 0, 8.75, 10.71]];
PANELS = [
    ];
SPLICE_WIN = [7.21, 10.71];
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
