// =====================================================================
// RSW  AM-10-P713  Amtrak Heritage car p713   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P713 Car p713\scad
//
// Prototype: Amtrak heritage car p713.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.713 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 85.58;   // CMO-117 p.713, measured on the drawing
CAR_TRUCK_CTR = 56.27;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p713";
CAR = "AM-10-P713 Heritage car p713";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.12, 1.83, 0, 7.32, 8.61, 13],
    [2.18, 2.81, 0, 9.4, 10.32],
    [2.18, 2.81, 0, 6.28, 9.28, 13],
    [6.16, 1.96, 0, 9.71, 10.44, 13],
    [10.25, 2.57, 0, 7.14, 8.48, 13],
    [12.98, 2.26, 0, 7.14, 8.48, 13],
    [16.86, 2.45, 0, 7.14, 8.48, 13],
    [19.52, 2.39, 0, 7.2, 8.48, 13],
    [23.46, 2.32, 0, 7.14, 8.48, 13],
    [25.42, 1.1, 0, 7.2, 8.48, 13],
    [26.31, 2.14, 0, 7.14, 8.42, 13],
    [30.19, 2.45, 0, 7.14, 8.48, 13],
    [32.88, 2.45, 0, 7.14, 8.48, 13],
    [52.3, 2.51, 0, 7.14, 8.48, 13],
    [54.99, 2.39, 0, 7.2, 8.48, 13],
    [58.97, 2.51, 0, 7.2, 8.48, 13],
    [61.69, 2.45, 0, 7.14, 8.48, 13],
    [65.67, 2.45, 0, 7.2, 8.54, 13],
    [68.39, 2.39, 0, 7.2, 8.54, 13],
    [72.06, 0.92, 0, 6.83, 7.75],
    [75.94, 1.83, 0, 9.77, 10.56, 13],
    [79.98, 2.81, 0, 9.52, 10.44],
    [79.98, 2.81, 0, 6.46, 9.46, 13],
    [79.98, 1.83, 0, 7.44, 8.79, 13]];
PANELS = [
    ];
SPLICE_WIN = [6.28, 10.56];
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
