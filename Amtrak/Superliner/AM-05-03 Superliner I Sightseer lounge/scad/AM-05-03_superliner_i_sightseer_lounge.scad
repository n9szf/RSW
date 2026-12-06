// =====================================================================
// RSW  AM-05-03  Amtrak Superliner I Sightseer lounge   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Superliner\AM-05-03 Superliner I Sightseer lounge\scad
//
// Prototype: Pullman-Standard 1980-81, cars 33000-33024 (later 33000-33024
// rebuilt); lounge up with big side and roof-edge windows, cafe below.
// Model number 33016 (the measured car).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Layout from a broadside photo of 33016 (actionroad.net), perspective-
// corrected (fit 1.3 px): upper level 11 pairs of tall panes, first starts
// 5.53 ft from the A end, pitch 6.75 ft, pair 5.27 ft wide, sill 8.9 ft,
// head 11.75 ft, with a second row of small panes above (12.85-13.75 ft).
// Lower: side door 26.4-29.8 ft, four windows (pitch 6.75) 32.7-58.0 ft,
// sill 3.4 head 6.2, grille 75.3-79.9 ft. Heights scaled from the photo
// (car 16 ft 2 in high) - ESTIMATE. Side B copied from side A - ESTIMATE.
// =====================================================================

include <../../../common/amtrak_common.scad>
include <../../../common/superliner_shell.scad>
include <../../../common/superliner_shell_splice.scad>

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "33016";
CAR = "AM-05-03 Superliner I Sightseer lounge";

// ---- shared Superliner I shell layout (photo-measured 5 Dec 2026, ESTIMATE) ----
// x in feet from the A end. A end = the end nearer the side door
// (door centre 47.45 ft from A = 36.2 ft from B). Side +1 = side A in
// claude/Amtrak photo measurements - Superliner (2026-12-05).md.
// Upper level: 11 windows a side, 5.62 ft wide, first starts 4.93 ft
// from the end, pitch 6.83 ft (coach-baggage 31013, sleeper 32065, coach 34050).
SL_UW_HEAD = 13.85;  // lounge: splice bands clear both window rows
SL_UW_SILL = 8.85;   // lounge: puts the paint band (sill - 1.6 to sill - 0.25) below the tall windows, as on 33016
LG_X0 = 5.53; LG_P = 6.75; LG_W = 5.27; LG_PANE = 2.55;
UPPER = concat(
    [for (i = [0 : 10]) for (d = [-1, 1]) [LG_X0 + LG_W/2 + i * LG_P + d * (LG_W - LG_PANE)/2, LG_PANE, 0, 8.9, 11.75]],
    [for (i = [0 : 10]) for (d = [-1, 1]) [LG_X0 + LG_W/2 + i * LG_P + d * (LG_W - LG_PANE)/2, LG_PANE, 0, 12.85, 13.75]]);
DOOR_X = 28.1;   DOORS = [[DOOR_X, 0]];          // lounge: door 26.4-29.8 ft (33016)
GRILLE_Z = [3.8, 7.5];                           // louvre grille sill / head (ft above rail)
GRILLES = [[77.6, 4.6, GRILLE_Z[0], GRILLE_Z[1],  1, 1],
           [77.6, 4.6, GRILLE_Z[0], GRILLE_Z[1], -1, 1]];   // side B copied, ESTIMATE

LOWER = [for (k = [4 : 7]) [LG_X0 + LG_W/2 + k * LG_P, 5.2, 0, 3.4, 6.2]];   // cafe windows 32.7-58.0 ft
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
