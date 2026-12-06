// =====================================================================
// RSW  AM-10-02  Amtrak ex-Milwaukee Road coach 5294   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-02 ex-MILW coach 5294-5298\scad
//
// Prototype: Milwaukee Shops 1948 coach 482-500, Amtrak 5294-5298. Same carbody as AM-10-01.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.355 (full-size diagram):
// 85'0" over couplers, 59'6" truck centres, 13'6.5" high; window layout matches p.277. Window heights ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.83;   // CMO-117 p.277
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "5294";
CAR = "AM-10-02 ex-Milwaukee Road coach 5294";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.14, 2.17, 0, 7.5, 9.67, 13],
    [5.61, 2.17, 0, 7.5, 9.67, 13],
    [12.41, 3.67, 0, 7.6, 9.8, 13],
    [69.77, 3.67, 0, 7.6, 9.8, 13],
    [20.07, 2.17, 0, 7.4, 9.9],
    [23.64, 2.17, 0, 7.4, 9.9],
    [27.24, 2.17, 0, 7.4, 9.9],
    [30.87, 2.17, 0, 7.4, 9.9],
    [34.4, 2.17, 0, 7.4, 9.9],
    [38.0, 2.17, 0, 7.4, 9.9],
    [41.66, 2.17, 0, 7.4, 9.9],
    [45.26, 2.17, 0, 7.4, 9.9],
    [48.92, 2.17, 0, 7.4, 9.9],
    [52.46, 2.17, 0, 7.4, 9.9],
    [56.06, 2.17, 0, 7.4, 9.9],
    [59.78, 2.17, 0, 7.4, 9.9],
    [63.62, 2.17, 0, 7.4, 9.9],
    [80.62, 2.17, 0, 7.5, 9.67, 13]];
PANELS = [[80.62, 3.6, 3.4, 10.6, 0, 2]];
SPLICE_WIN = [7.4, 9.9];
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
