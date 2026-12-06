// =====================================================================
// RSW  AM-10-P595  Amtrak Diner-Bar-Lounge. p595   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P595 Diner-Bar-Lounge. p595\scad
//
// Prototype: Amtrak heritage diner-bar-lounge. p595, former S P 10407- 10411.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.595 (full-size diagram), openings measured from the scan
// at 16.35 px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_L_BODY = 82.89;   // CMO-117 p.595, measured on the drawing
CAR_TRUCK_CTR = 59.72;
include <../../../common/amtrak_common.scad>
SG_FAM = "heritage";
include <../../../common/single_level_shell.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "p595";
CAR = "AM-10-P595 Diner-Bar-Lounge. p595";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.81, 2.81, 0, 9.43, 10.47],
    [1.81, 2.81, 0, 6.55, 9.0],
    [4.72, 1.28, 0, 7.65, 9.73],
    [27.72, 1.9, 0, 7.47, 10.22],
    [34.5, 5.32, 0, 6.8, 8.76],
    [46.98, 4.83, 0, 6.98, 8.69],
    [53.22, 4.95, 0, 6.98, 8.69],
    [59.52, 4.83, 0, 6.98, 8.69],
    [65.7, 4.95, 0, 7.04, 8.69],
    [72.91, 4.83, 0, 7.04, 8.76]];
PANELS = [
    ];
SPLICE_WIN = [6.55, 10.47];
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
