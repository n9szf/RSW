// =====================================================================
// RSW  AM-10-P669  Amtrak Dome- Coach-Leg Rest 9460-9475   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P669 Dome- Coach-Leg Rest 9460-9475\scad
//
// Prototype: Amtrak heritage dome- coach-leg rest 9460-9475, former BNG 1320, 1321; 1323-1335 TOTAL.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.669 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [24.07, 47.93, 16.15, [[25.26, 1.28, 13.52, 15.36], [27.74, 2.32, 13.46, 14.75], [27.77, 2.26, 15.11, 15.66], [30.86, 2.45, 15.05, 15.6], [30.89, 2.39, 13.4, 14.69], [33.98, 2.45, 13.4, 14.69], [33.98, 2.45, 15.05, 15.6], [37.1, 2.32, 13.4, 14.62], [37.1, 2.32, 14.99, 15.6], [40.34, 2.45, 14.99, 15.54], [40.34, 2.57, 13.4, 14.75], [43.52, 2.32, 14.87, 15.6], [43.55, 2.39, 13.4, 14.62], [46.09, 1.22, 13.46, 15.36]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 85.67;   // CMO-117 p.669, measured on the drawing
CAR_TRUCK_CTR = 60.0;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9460";
CAR = "AM-10-P669 Dome- Coach-Leg Rest 9460-9475";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [4.11, 1.65, 0, 5.08, 5.69],
    [6.83, 2.69, 0, 7.47, 8.87],
    [19.55, 2.69, 0, 7.47, 8.87],
    [31.32, 2.75, 0, 7.41, 8.51],
    [40.1, 2.81, 0, 7.41, 8.51],
    [47.68, 2.69, 0, 7.35, 8.81],
    [73.92, 5.63, 0, 7.28, 8.69],
    [83.34, 1.71, 0, 8.26, 10.28]];
PANELS = [
    ];
SPLICE_WIN = [5.08, 10.28];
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
