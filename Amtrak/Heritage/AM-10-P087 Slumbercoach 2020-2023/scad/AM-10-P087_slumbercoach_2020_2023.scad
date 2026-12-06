// =====================================================================
// RSW  AM-10-P087  Amtrak Slumbercoach 2020-2023   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P087 Slumbercoach 2020-2023\scad
//
// Prototype: Amtrak heritage slumbercoach 2020-2023, former BNQ 4900-4903, built BUDD 1951.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.87 (full-size diagram), openings measured from the scan
// at 16.39 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.57;   // CMO-117 p.87, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "2020";
CAR = "AM-10-P087 Slumbercoach 2020-2023";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.92, 2.13, 0, 6.99, 8.21],
    [9.03, 2.2, 0, 9.12, 10.16],
    [12.79, 2.01, 0, 7.05, 8.21],
    [16.69, 2.01, 0, 9.06, 10.22],
    [20.44, 2.07, 0, 7.05, 8.21],
    [24.34, 2.07, 0, 9.12, 10.22],
    [28.25, 2.07, 0, 7.05, 8.21],
    [32.09, 2.07, 0, 9.12, 10.28],
    [35.93, 2.07, 0, 7.05, 8.27],
    [39.96, 2.2, 0, 9.12, 10.28],
    [43.71, 2.01, 0, 7.11, 8.27],
    [47.58, 2.07, 0, 9.12, 10.22],
    [51.7, 3.11, 0, 7.11, 8.27],
    [58.75, 3.29, 0, 7.05, 8.15],
    [65.76, 3.05, 0, 6.99, 8.08],
    [72.68, 3.23, 0, 6.99, 8.08],
    [80.28, 1.71, 0, 8.27, 10.22]];
PANELS = [
    [81.98, 0.61, 3.4, 10.77, 0, 2]];
SPLICE_WIN = [6.99, 10.28];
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
