// =====================================================================
// RSW  AM-10-P299  Amtrak Heritage car 4518-4548   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P299 Car 4518-4548\scad
//
// Prototype: Amtrak heritage car 4518-4548, former SFE 2912-2945 SEE ROSTER.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.299 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 83.14;   // CMO-117 p.299, measured on the drawing
CAR_TRUCK_CTR = 59.69;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "4518";
CAR = "AM-10-P299 Heritage car 4518-4548";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [3.13, 1.71, 0, 7.58, 9.48],
    [10.96, 2.94, 0, 7.58, 9.42],
    [18.51, 3.12, 0, 7.58, 9.48],
    [22.85, 3.0, 0, 7.65, 9.48],
    [27.29, 2.94, 0, 7.58, 9.48],
    [31.63, 2.94, 0, 7.65, 9.48],
    [35.91, 3.06, 0, 7.65, 9.48],
    [40.16, 3.12, 0, 7.58, 9.42],
    [41.57, 3.0, 0, 5.02, 5.93],
    [44.57, 3.12, 0, 7.65, 9.48],
    [48.82, 3.18, 0, 7.58, 9.42],
    [53.19, 3.12, 0, 7.65, 9.54],
    [57.44, 3.06, 0, 7.65, 9.48],
    [61.81, 3.12, 0, 7.65, 9.54],
    [69.27, 2.63, 0, 7.65, 9.48],
    [73.74, 2.51, 0, 7.89, 9.48],
    [80.93, 0.98, 0, 8.13, 9.91]];
PANELS = [
    ];
SPLICE_WIN = [5.02, 9.91];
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
