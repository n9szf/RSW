// =====================================================================
// RSW  AM-10-P289  Amtrak Heritage car 4460,4461   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P289 Car 4460,4461\scad
//
// Prototype: Amtrak heritage car 4460,4461, former SFE 2958, 2959, built BUOO 1938.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.289 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 77.54;   // CMO-117 p.289, measured on the drawing
CAR_TRUCK_CTR = 54.31;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "4460";
CAR = "AM-10-P289 Heritage car 4460,4461";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [7.87, 4.89, 0, 7.08, 8.85],
    [14.66, 4.89, 0, 7.14, 8.97],
    [21.51, 4.89, 0, 7.08, 8.91],
    [28.39, 4.95, 0, 7.08, 8.85],
    [35.24, 4.95, 0, 7.14, 8.97],
    [42.3, 4.89, 0, 7.08, 8.91],
    [49.09, 5.02, 0, 7.08, 8.91],
    [55.02, 2.69, 0, 7.08, 8.91],
    [62.36, 2.32, 0, 7.08, 8.85],
    [67.56, 2.2, 0, 7.02, 8.79],
    [75.21, 1.71, 0, 8.3, 10.26]];
PANELS = [
    ];
SPLICE_WIN = [7.02, 10.26];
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
