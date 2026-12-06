// =====================================================================
// RSW  AM-02-01  Amtrak Amfleet II coach   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Amfleet\AM-02-01 Amfleet II coach\scad
//
// Prototype: Budd Amfleet II long-distance coach, 1980-83. Model car 25069 (Phase VII).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Wikimedia Commons 'Amtrak Phase VII Amfleet II.jpg' (photo fit).
// Window size and height are ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
SG_FAM = "amfleet";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "25069";
CAR = "AM-02-01 Amfleet II coach";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [68.35, 5.2, 0, 6.9, 9.2],
    [61.7, 5.2, 0, 6.9, 9.2],
    [55.0, 5.2, 0, 6.9, 9.2],
    [48.3, 5.2, 0, 6.9, 9.2],
    [40.05, 5.2, 0, 6.9, 9.2],
    [33.6, 5.2, 0, 6.9, 9.2],
    [27.1, 5.2, 0, 6.9, 9.2],
    [20.65, 5.2, 0, 6.9, 9.2],
    [14.15, 5.2, 0, 6.9, 9.2]];
PANELS = [[2.25, 2.9, 3.4, 10.6, 0, 2]];
SPLICE_WIN = [6.9, 9.2];
BAND = [6.1, 6.8];   // paint band, ft above rail (ESTIMATE)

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
