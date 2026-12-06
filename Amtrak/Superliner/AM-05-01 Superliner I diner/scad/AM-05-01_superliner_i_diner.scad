// =====================================================================
// RSW  AM-05-01  Amtrak Superliner I dining car   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Superliner\AM-05-01 Superliner I diner\scad
//
// Prototype: Pullman-Standard 1979-81, cars 38000-38069. Dining room up,
// kitchen below (no lower windows). Model number 38004 (the measured car).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Layout from a photo of 38004 (actionroad.net, 2024, slight angle): the
// same 11 upper window slots as the coach, each split into a pair of
// narrow panes; two slots near the middle (6 and 7 from the A end) are
// blanked. Side door at the same place as the coach; grille over the
// A-end truck on this side. Side B copied - ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
include <../../../common/superliner_shell.scad>
include <../../../common/superliner_shell_splice.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "38004";
CAR = "AM-05-01 Superliner I diner";

// ---- shared Superliner I shell layout (photo-measured 5 Dec 2026, ESTIMATE) ----
// x in feet from the A end. A end = the end nearer the side door
// (door centre 47.45 ft from A = 36.2 ft from B). Side +1 = side A in
// claude/Amtrak photo measurements - Superliner (2026-12-05).md.
// Upper level: 11 windows a side, 5.62 ft wide, first starts 4.93 ft
// from the end, pitch 6.83 ft (coach-baggage 31013, sleeper 32065, coach 34050).
UPPER_FULL = [for (i = [0 : 10]) [4.93 + 5.62/2 + i * 6.83, 5.62, 0]];
// diner: each slot is a pair of panes 2.6 ft wide; slots 6 and 7 (i = 5, 6) blanked
UPPER = [for (i = [0 : 10]) if (i != 5 && i != 6) for (d = [-1.5, 1.5]) [UPPER_FULL[i][0] + d, 2.6, 0]];
DOOR_X = 47.45;  DOORS = [[DOOR_X, 0]];          // side door both sides
GRILLE_Z = [3.8, 7.5];                           // louvre grille sill / head (ft above rail)
// diner: grille over the A-end truck (38004 photo); side B copied, ESTIMATE
GRILLES = [[SL_L_BODY - 78.0, 5.0, GRILLE_Z[0], GRILLE_Z[1],  1, 1],
           [SL_L_BODY - 78.0, 5.0, GRILLE_Z[0], GRILLE_Z[1], -1, 1]];

LOWER = [];   // kitchen level: no side windows (38004)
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
