// =====================================================================
// RSW  AM-10-P661  Amtrak Dome-Coach -Leg Rest 9450-9452   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P661 Dome-Coach -Leg Rest 9450-9452\scad
//
// Prototype: Amtrak heritage dome-coach -leg rest 9450-9452, former BNQ 4716, 4717 & 4718 TOTAL.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.661 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [21.84, 46.55, 16.21, [[22.64, 1.22, 13.58, 15.41], [25.09, 2.08, 13.52, 14.62], [25.09, 2.08, 15.11, 15.66], [28.14, 2.32, 13.52, 14.68], [28.2, 2.32, 15.11, 15.66], [31.35, 2.26, 15.11, 15.66], [31.38, 2.32, 13.52, 14.62], [34.41, 2.26, 15.11, 15.72], [34.5, 2.45, 13.33, 14.68], [37.65, 2.38, 13.52, 14.62], [37.65, 2.38, 15.05, 15.72], [40.8, 2.32, 13.46, 14.62], [40.8, 2.32, 15.05, 15.72], [43.34, 1.28, 13.52, 15.41]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.17;   // CMO-117 p.661, measured on the drawing
CAR_TRUCK_CTR = 59.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9450";
CAR = "AM-10-P661 Dome-Coach -Leg Rest 9450-9452";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.56, 3.12, 0, 7.16, 8.81],
    [10.89, 6.24, 0, 7.16, 8.81],
    [17.1, 3.12, 0, 7.16, 8.81],
    [26.15, 3.0, 0, 7.16, 8.5],
    [30.77, 3.18, 0, 7.1, 8.5],
    [34.9, 3.12, 0, 7.1, 8.5],
    [39.73, 3.12, 0, 7.1, 8.5],
    [46.18, 3.18, 0, 7.1, 8.75],
    [55.38, 6.3, 0, 7.04, 8.75],
    [63.27, 6.18, 0, 7.04, 8.75],
    [71.1, 6.18, 0, 7.1, 8.75],
    [80.39, 1.41, 0, 8.56, 10.4]];
PANELS = [
    [82.04, 0.67, 3.4, 11.25, 0, 2]];
SPLICE_WIN = [7.04, 10.4];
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
