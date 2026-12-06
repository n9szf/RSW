// =====================================================================
// RSW  AM-10-P633  Amtrak Dome-Sleeper-Lounge 9250-9252   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P633 Dome-Sleeper-Lounge 9250-9252\scad
//
// Prototype: Amtrak heritage dome-sleeper-lounge 9250-9252, former BNG 375-378.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.633 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [19.9, 45.73, 16.54,   // x0 set by hand: the scan merged the dome with the streamlined end
     [[22.88, 1.04, 13.79, 15.56], [25.27, 2.26, 13.72, 15.01], [25.27, 2.26, 15.38, 15.93], [28.39, 2.39, 13.66, 14.95], [28.39, 2.39, 15.38, 15.93], [31.51, 2.39, 13.66, 14.95], [31.51, 2.39, 15.38, 15.87], [34.63, 2.26, 13.72, 14.95], [34.63, 2.26, 15.31, 15.93], [37.87, 2.51, 15.38, 15.87], [37.9, 2.57, 13.72, 14.95], [41.11, 2.39, 13.72, 14.89], [41.11, 2.39, 15.19, 15.93], [43.71, 1.22, 13.72, 15.68]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.26;   // CMO-117 p.633, measured on the drawing
CAR_TRUCK_CTR = 59.94;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9250";
CAR = "AM-10-P633 Dome-Sleeper-Lounge 9250-9252";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.69, 2.57, 0, 7.55, 9.2],
    [5.42, 2.94, 0, 7.49, 9.2],
    [9.31, 2.87, 0, 7.49, 9.14],
    [15.45, 4.65, 0, 7.43, 9.14],
    [19.86, 2.08, 0, 7.55, 9.2],
    [30.35, 2.75, 0, 7.49, 8.89],
    [34.69, 2.87, 0, 7.49, 8.89],
    [40.19, 4.1, 0, 7.49, 8.83],
    [47.75, 4.77, 0, 7.43, 9.08],
    [56.19, 3.3, 0, 7.43, 9.08],
    [62.33, 3.12, 0, 7.36, 9.02],
    [67.29, 3.49, 0, 7.36, 9.02],
    [75.85, 1.28, 0, 7.36, 8.95],
    [80.93, 1.77, 0, 8.4, 10.36]];
PANELS = [
    ];
SPLICE_WIN = [7.36, 10.36];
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
