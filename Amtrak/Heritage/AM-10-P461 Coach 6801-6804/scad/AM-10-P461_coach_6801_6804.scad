// =====================================================================
// RSW  AM-10-P461  Amtrak Coach 6801-6804   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P461 Coach 6801-6804\scad
//
// Prototype: Amtrak heritage coach 6801-6804, former BNG 1300, 1301 & 1303.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.461 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.11;   // CMO-117 p.461, measured on the drawing
CAR_TRUCK_CTR = 59.76;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "6801";
CAR = "AM-10-P461 Coach 6801-6804";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.7, 2.08, 0, 7.02, 8.73],
    [7.62, 3.24, 0, 6.96, 8.73],
    [14.14, 2.32, 0, 6.96, 8.73],
    [16.74, 2.26, 0, 7.02, 8.73],
    [20.86, 2.57, 0, 7.02, 8.73],
    [23.62, 2.57, 0, 7.02, 8.73],
    [27.84, 2.57, 0, 7.02, 8.73],
    [30.65, 2.45, 0, 7.02, 8.73],
    [34.84, 2.63, 0, 7.02, 8.73],
    [37.75, 2.69, 0, 7.02, 8.73],
    [41.94, 2.51, 0, 7.02, 8.73],
    [44.72, 2.57, 0, 7.02, 8.73],
    [48.94, 2.57, 0, 7.08, 8.73],
    [51.72, 2.63, 0, 7.08, 8.73],
    [56.0, 2.63, 0, 7.08, 8.73],
    [58.79, 2.45, 0, 7.08, 8.73],
    [62.98, 2.51, 0, 7.08, 8.73],
    [65.76, 2.57, 0, 7.08, 8.73],
    [69.86, 2.2, 0, 7.08, 8.73],
    [77.23, 2.14, 0, 7.08, 8.73],
    [80.93, 0.98, 0, 7.88, 9.59]];
PANELS = [
    ];
SPLICE_WIN = [6.96, 9.59];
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
