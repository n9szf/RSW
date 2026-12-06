// =====================================================================
// RSW  AM-10-P511  Amtrak Coach-Articulated 7529-7533   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P511 Coach-Articulated 7529-7533\scad
//
// Prototype: Amtrak heritage coach-articulated 7529-7533, former SP 2464, 2468, 2470 (articulated pair with 7528-7532).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.511 (full-size diagram, drawn at a larger scale than most pages), measured by hand from the scan.
// Articulated: the shared truck is under the plain end; the model puts its trucks symmetric (ESTIMATE).
// =====================================================================

// car size: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 62.33;   // CMO-117 p.511
CAR_TRUCK_CTR = 47.5;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "7529";
CAR = "AM-10-P511 Coach-Articulated 7529-7533";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [2.13, 1.77, 0, 6.9, 9.3],
    [6.24, 1.87, 0, 6.9, 9.3],
    [10.3, 1.87, 0, 6.9, 9.3],
    [15.82, 4.58, 0, 6.9, 9.3],
    [22.01, 4.68, 0, 6.9, 9.3],
    [28.15, 4.68, 0, 6.9, 9.3],
    [34.18, 4.68, 0, 6.9, 9.3],
    [40.32, 4.68, 0, 6.9, 9.3],
    [46.25, 4.68, 0, 6.9, 9.3],
    [51.87, 3.85, 0, 6.9, 9.3]];
PANELS = [[60.3, 3.64, 3.4, 11.0, 0, 2]];
SPLICE_WIN = [6.9, 9.3];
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
