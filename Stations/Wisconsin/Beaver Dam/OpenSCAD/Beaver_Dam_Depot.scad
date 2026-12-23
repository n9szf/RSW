// =====================================================================
//  MILWAUKEE ROAD - BEAVER DAM, WI DEPOT (1900, Frost & Granger, Chicago)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - REBUILT FROM PHOTOGRAPHS (rev 1 was a plain guessed box, kept in Notes).
//  Evidence: ICC photographs 200 and 205 of 26 Sep 1919 (MPL 7508); old track-side postcard; Street View Sep 2023 and Jul 2024 (street and track side); satellite view for the footprint;
//            National Register form 81000039 (plan shape, materials, room order).  No drawing found.
//  Elbow plan: main block with a steep tiled gable roof, and a lower hip-roofed baggage wing turned about 35 degrees to follow the curved track.
//  Sizes scaled from the satellite view, +/- 2 ft: main 53 x 26 ft, wing 44 x 18 ft.  Heights scaled from the photographs, +/- 1 ft.
//  ESTIMATE: room lengths, wing openings on the track side, chimney sizes.  Segmental brick arches are drawn as flat heads; the agent's bay
//            really hangs on brackets above the ground (1919 photo), here it runs down to grade.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track from the NORTH end, y = 0 street side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: from the 2023 Street View picture (red brick, red tile, near-black trim, green doors)
COL_BRICK = "#7E4A3C";
COL_ROOF  = "#8F5F4C";
COL_TRIM  = "#3E4146";
COL_STONE = "#C9C0AE";
COL_DOOR  = "#2F4A3C";
L = 53; W = 26; EAVE = 10.8; RISE = 0.85; OV = 3; PL = EAVE + OV * RISE; RIDGE = PL + RISE * W / 2;   // main block
WL = 44; WW = 18; WR = 0.52; WOV = 2.5; WPL = EAVE + WOV * WR; ANG = 35; BACK = 16;                    // wing
G1 = [3.6, 14]; G2 = [33, 14]; GPL = 14.6; GR = 1.1;                                                   // the two street-side gables: x0, width

module slope_roof() difference() {                       // main roof, cut away where the two gables stand
    roof_solid(-1.5, L + 3, -OV, W + 2 * OV, EAVE, RISE, 1);
    fbox(G1[0], -4, 0, G1[1], 4 + W / 2 - 3, GPL + 0.5);
    translate([ft(G1[0]), 0, ft(GPL)]) gable_void(G1[1], -4, W / 2 + 4);
    translate([ft(G2[0]), 0, ft(GPL)]) gable_void(G2[1], 0, W / 2);
    fbox(G2[0], 0.02, PL - 2, G2[1], W / 2 - 3, GPL + 2 - PL + 0.01);
}
module gable_void(w, y, d) translate([0, ft(y + d), 0]) rotate([90, 0, 0]) linear_extrude(ft(d)) polygon([[0, 0], [ft(w), 0], [ft(w / 2), ft(GR * w / 2)]]);
// a street-side gable: roof, dark raking boards, brick gable wall
module street_gable(g, yf) {
    x = g[0]; w = g[1]; o = 1.7; top = GPL - o * GR;
    back = W / 2;                                         // roof runs back into the main slope
    paint("roof") difference() { roof_solid(x - o, w + 2 * o, yf - 1.2, back - yf + 1.2, top, GR, 2, 0.5); under_main(); }
    paint("trim") translate([0, 0, -ft(1.0)]) roof_solid(x - o, w + 2 * o, yf - 1.3, 0.6, top, GR, 2, 1.3);
    paint("brick") translate([ft(x), ft(yf + 0.75), ft(GPL)]) rotate([90, 0, 0]) linear_extrude(ft(0.75)) polygon([[0, -0.01], [ft(w), -0.01], [ft(w / 2), ft(GR * w / 2)]]);
    paint("stone") { fbox(x + w / 2 - 0.4, yf - 0.12, 17.6, 0.8, 0.3, 2.2); fbox(x + w / 2 - 1.5, yf - 0.2, 14.2, 3, 0.4, 0.5); }
    translate([ft(x + w / 2), ft(yf) - 0.01, 0]) rotate([90, 0, 0]) window(1.9, 2.4, 14.7);
}
module under_main() translate([-ft(5), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(L + 10))        // the space below the main roof
    polygon([[ft(0.8), 0], [ft(W / 2 + 1), 0], [ft(W / 2 + 1), ft(RIDGE)], [ft(W / 2), ft(RIDGE)], [ft(0.8), ft(PL + 0.8 * RISE)]]);
module belts(x, l, y, w) paint("brick") for (z = [3.0, 3.45]) difference() { fbox(x - 0.13, y - 0.13, z, l + 0.26, w + 0.26, 0.22); fbox(x + 0.1, y + 0.1, z - 0.1, l - 0.2, w - 0.2, 0.5); }

module main_part() {
    depot(blocks = [[0, L, 0, W, PL, RISE, 5, OV, 2], [G1[0], G1[1], -2, 10, GPL, GR, 5, 0, 2],
                     [36, 15, 10, 16, EAVE - 0.2, RISE, 5, OV, 2]],            // hidden low block: stops the bay under the eave
      wins  = [[7.4, 1, 2.9, 6.3, 3.7], [10.8, 1, 2.9, 6.3, 3.7], [35.5, 1, 2.2, 2.4, 7],                           // track side
               [20, 2, 2.7, 6, 3.7], [6.5, 2, 2.7, 6, 3.7],                                                           // north end
               [8.8, 0, 3.3, 6.6, 3.7, 1], [12.4, 0, 3.3, 6.6, 3.7, 1], [22.3, 0, 3, 5.6, 3.7], [25.7, 0, 3, 5.6, 3.7], [49.8, 0, 1.6, 4.6, 5]],
      doors = [[21, 1, 5, 7.4, 1], [40, 0, 5, 7.2, 1]],
      bays  = [[44, 1, 10, 3, 2]],
      rooms = [[0, 34, 0], [34, 19, 1]],
      plat  = [-14, L + 14, 14, 0.4]);
    difference() { belts(0, L, 0, W); fbox(39.2, W - 1, 2, 9.6, 5, 3); }
    for (x = [G2[0], G2[0] + 10.4]) paint("brick") fbox(x, -2, 0.5, 3.6, 2.2, EAVE - 0.6);      // brick piers each side of the street door
    paint("stone") { fbox(G1[0] + 1.6, -2.25, 3.2, 10.8, 0.4, 0.5); fbox(20.4, -0.25, 3.2, 7.2, 0.4, 0.5); fbox(5.5, W - 0.1, 3.2, 7.2, 0.4, 0.5); }
    if (DEPOT_ROOF) {
        paint("roof") slope_roof();
        gable_ends(0, L, 0, W, PL, RISE, 1, 2);
        for (x = [-1.55, L + 1.0]) paint("trim") translate([0, 0, -ft(0.9)]) roof_solid(x, 0.55, -OV, W + 2 * OV, EAVE, RISE, 1, 1.2);   // raking boards
        paint("trim") { fbox(-1.5, W - 0.3, EAVE - 0.5, L + 3, OV + 0.3, 0.5);                                                // eaves
                        fbox(-1.5, -OV, EAVE - 0.5, G1[0] + 1.5, OV + 0.3, 0.5); fbox(G1[0] + G1[1], -OV, EAVE - 0.5, L + 1.5 - G1[0] - G1[1], OV + 0.3, 0.5); }
        street_gable(G1, -2); street_gable(G2, 0);
        paint("roof") fbox(-1.5, W / 2 - 0.35, RIDGE + 0.4, L + 3, 0.7, 0.5);                                                 // ridge tiles
    }
    paint("chimney") { fbox(0.1, W / 2 - 1.9, 12, 2.4, 3.8, 17); fbox(-0.1, W / 2 - 2.1, 28.2, 2.8, 4.2, 0.8); }                // big waiting-room chimney
    paint("stone") fbox(-0.2, W / 2 - 2.2, 29, 3, 4.4, 0.35);
}
module wing() {                                            // wing in its own frame: x from the elbow, y 0 street side
    B = [-BACK, WL + BACK, 0, WW, WPL, WR, 0, WOV, 2];
    depot(blocks = [B],
      wins  = [[17.5, 0, 3, 5.8, 3.7], [20.9, 0, 3, 5.8, 3.7], [28, 0, 2.6, 5.8, 3.7], [6, 1, 2.8, 5.8, 3.7], [12, 1, 2.8, 5.8, 3.7], [9, 3, 2.8, 5.8, 3.7]],
      doors = [[36.5, 0, 6.5, 7.6, 1], [19, 1, 3.4, 7.4, 0], [35, 1, 6.5, 7.6, 1]],
      rooms = [[0, BACK + 14, 0], [BACK + 14, 11, 6], [BACK + 25, WL - 25, 2]]);
    belts(-BACK, WL + BACK, 0, WW);
    paint("chimney") { fbox(26, WW / 2 - 1.5, 10, 3.2, 3, 12.4); fbox(25.8, WW / 2 - 1.7, 21.8, 3.6, 3.4, 0.7); }     // boiler stack, 1919 photo
}
main_part();
intersection() {                                           // only what lies beyond the main block's south wall
    translate([ft(L), ft(W - 1), 0]) rotate([0, 0, -ANG]) translate([0, -ft(WW), 0]) wing();
    translate([ft(L - 0.2), -ft(80), -1]) cube([ft(120), ft(160), ft(60)]);
}
paint("platform") translate([ft(L), ft(W - 1), 0]) rotate([0, 0, -ANG]) difference() { fbox(-9, 0, 0, WL + 20, 14, 0.4); translate([0,0,-1]) rotate([0, 0, ANG]) translate([-ft(60), -ft(30), 0]) cube([ft(60), ft(60), ft(5)]); }
