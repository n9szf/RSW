// =====================================================================
// RSW  AM-10-P647  Amtrak Dome Car 9360-9365   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P647 Dome Car 9360-9365\scad
//
// Prototype: Amtrak heritage dome car 9360-9365, former BNG 1390-1395.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.647 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [2.4, 80.99, 15.76, [[7.38, 5.44, 13.01, 15.2], [13.62, 5.44, 13.01, 15.2], [19.86, 5.44, 13.01, 15.2], [26.1, 5.44, 13.01, 15.2], [32.34, 5.44, 13.01, 15.2], [38.58, 5.44, 13.01, 15.2], [44.82, 5.44, 13.01, 15.2], [51.06, 5.44, 13.01, 15.2], [57.3, 5.44, 13.01, 15.2], [63.54, 5.44, 13.01, 15.2], [69.78, 5.44, 13.01, 15.2], [76.02, 5.44, 13.01, 15.2]]]];   // full-length dome; 12 panes at 6.24 ft pitch (6 found by the scan, rest filled in)   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.08;   // CMO-117 p.647, measured on the drawing
CAR_TRUCK_CTR = 59.84;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9360";
CAR = "AM-10-P647 Dome Car 9360-9365";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [28.97, 4.1, 0, 5.24, 6.89],
    [34.78, 3.98, 0, 5.24, 6.89],
    [40.56, 4.04, 0, 5.18, 6.89],
    [46.28, 4.1, 0, 5.18, 6.89],
    [52.0, 4.16, 0, 5.18, 6.89],
    [65.02, 2.32, 0, 7.2, 8.91],
    [74.44, 2.32, 0, 8.11, 8.91],
    [74.44, 2.32, 0, 7.2, 7.87],
    [80.93, 1.83, 0, 8.3, 10.25]];
PANELS = [
    ];
SPLICE_WIN = [5.18, 10.25];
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
