// =====================================================================
// RSW  AM-05-02  Amtrak Superliner II diner   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Superliner\AM-05-02 Superliner II diner\scad
//
// Prototype: Bombardier 1993-96, cars 38050-38068 (S2 diners).
// Model number 38061 (the measured car).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Layout from a broadside photo of 38061 (actionroad.net), perspective-
// corrected (fit 1.4 px): 11 upper slots, single windows 5.46 ft wide on
// 6.81 ft, first 5.11 ft from the end, slots 6 and 7 blanked; kitchen
// below, no lower windows; side door 47.45 ft from the A end; grille
// over the B-end truck. Side B copied - ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
include <../../../common/superliner_shell.scad>
include <../../../common/superliner_shell_splice.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "38061";
CAR = "AM-05-02 Superliner II diner";

// ---- shared Superliner I shell layout (photo-measured 5 Dec 2026, ESTIMATE) ----
// x in feet from the A end. A end = the end nearer the side door
// (door centre 47.45 ft from A = 36.2 ft from B). Side +1 = side A in
// claude/Amtrak photo measurements - Superliner (2026-12-05).md.
// Upper level: 11 windows a side, 5.62 ft wide, first starts 4.93 ft
// from the end, pitch 6.83 ft (coach-baggage 31013, sleeper 32065, coach 34050).
UPPER = [for (i = [0 : 10]) if (i != 5 && i != 6) [5.11 + 5.46/2 + i * 6.81, 5.46, 0]];
DOOR_X = 47.45;  DOORS = [[DOOR_X, 0]];          // side door both sides
GRILLE_Z = [3.8, 7.5];                           // louvre grille sill / head (ft above rail)
GRILLES = [[78.0, 4.6, GRILLE_Z[0], GRILLE_Z[1], 1, 1], [78.0, 4.6, GRILLE_Z[0], GRILLE_Z[1], -1, 1]];

LOWER = [];   // kitchen
PANELS = GRILLES;

OPENINGS = concat([for (u = UPPER) [u[0], u[1]]], [for (l = LOWER) [l[0], l[1]]],
                  [[DOOR_X, SL_DOOR_W]], [for (p = PANELS) [p[0], p[1]]]);

L  = sl_L(SCALE);
J  = section_plan(L, sl_piers(SCALE, OPENINGS));      // body joints, between openings
JF = section_plan(L, [], len(J) + 1);                 // floor joints, offset from the body's
Z0 = ft(SL_WELL_BOT, SCALE);                          // lowest point of the body

module body()  superliner_body(SCALE, UPPER, LOWER, DOORS, PANELS);
module floor_() superliner_floor(SCALE);

amtrak_print_report(str(CAR, " ", CAR_NUMBER), L, sl_W(SCALE), ft(SL_H, SCALE) - Z0, SCALE, joints = J);
echo(str("body joints mm: ", [for (j = J) round(j)], "  floor joints mm: ", [for (j = JF) round(j)],
         "  splice bands: ", len(J)));

if (PART == "all") {
    color("#B0B4B8") body();
    color("#777") floor_();
    superliner_truck_ghost(SCALE);
    for (sd = [-1, 1]) phase_band(L, ft(SL_BAND_Z0, SCALE), ft(SL_BAND_Z1, SCALE), PHASE, y = sd * (sl_W(SCALE)/2 + 0.2) - (sd < 0 ? 0.05 : 0));  // paint band, both sides
}
else if (PART == "body") {
    translate([0, 0, -Z0])
        if (SECTION < 0) body(); else keep_section(SECTION, J, L) body();
}
else if (PART == "floor") {
    translate([0, 0, -min(sl_floor_z0(SCALE), ft(SL_END_BOT, SCALE) - max(inch(3, SCALE), 1.6))])
        if (SECTION < 0) floor_(); else keep_section(SECTION, JF, L) floor_();
}
else if (PART == "splice") {
    superliner_splice(SCALE);
}
