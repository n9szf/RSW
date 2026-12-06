// =====================================================================
// RSW  AM-10-P627  Amtrak Dome-Sleeper 9200-9202   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P627 Dome-Sleeper 9200-9202\scad
//
// Prototype: Amtrak heritage dome-sleeper 9200-9202, former SCL 6800, 6801 & 6802.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.627 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [23.16, 48.29, 15.94, [[27.9, 3.24, 13.13, 14.59], [28.39, 2.51, 15.14, 15.63], [31.11, 3.18, 13.06, 14.65], [31.63, 2.51, 15.14, 15.63], [34.35, 3.06, 13.06, 14.65], [34.87, 2.39, 15.14, 15.63], [37.62, 3.24, 13.13, 14.65], [38.11, 2.51, 15.14, 15.63], [40.95, 3.3, 13.13, 14.59], [41.47, 2.63, 15.14, 15.57], [44.17, 3.0, 13.06, 14.59], [44.78, 2.51, 15.08, 15.57], [46.43, 1.16, 13.13, 14.35]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.55;   // CMO-117 p.627, measured on the drawing
CAR_TRUCK_CTR = 59.94;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9200";
CAR = "AM-10-P627 Dome-Sleeper 9200-9202";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [7.26, 3.43, 0, 7.5, 9.27],
    [13.77, 3.36, 0, 7.5, 9.27],
    [20.31, 3.49, 0, 7.5, 9.27],
    [28.24, 2.69, 0, 7.5, 8.78],
    [33.19, 2.69, 0, 7.5, 8.78],
    [42.79, 2.57, 0, 7.5, 8.84],
    [50.19, 4.77, 0, 7.44, 9.21],
    [63.95, 4.77, 0, 7.5, 9.21],
    [71.45, 4.71, 0, 7.44, 9.21],
    [83.22, 1.71, 0, 8.48, 10.43]];
PANELS = [
    ];
SPLICE_WIN = [7.44, 10.43];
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
