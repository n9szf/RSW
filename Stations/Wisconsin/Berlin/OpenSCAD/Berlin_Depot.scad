// =====================================================================
//  MILWAUKEE ROAD - BERLIN, WI DEPOT (1909, Prairie style)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - REBUILT FROM PHOTOGRAPHS (rev 1 was a plain guessed box, kept in Notes).
//  Evidence: postcard "C. M. & St. Paul Depot, Berlin, Wis." about 1915 (WHS 29329, seen as the public Getty preview 1139696315);
//            Street View Aug 2026 and Sep 2015 (the depot is now the south part of a bank); satellite view for the footprint.  No drawing found.
//  The ridge runs ACROSS the track.  One broad low gable faces the track, with a smaller gable nested in its south slope.
//  Franklin Street (south) front: every opening placed from Street View, which matches the postcard.
//  Sizes scaled from the satellite view, +/- 3 ft: 54 ft deep along Franklin Street.  Width along the track 74 ft is an ESTIMATE:
//  the roof is taken as even about its ridge, because the postcard is cut off there and the bank has since rebuilt that part.
//  ESTIMATE: north and east walls, the exact five-window band, rooms, stone band heights +/- 0.5 ft.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track from the SOUTH end, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: brick and stone from Street View Aug 2026; trim is the default dark gray (today's green is the bank's)
COL_BRICK = "#7A5A52";
COL_STONE = "#BFAF97";
FLOOR = 1.2;
W = 74; D = 49; P = 5; S = 32;                    // width along the track, depth to the main track wall, how far the small gable steps out, its width
R = 0.36; OV = 5; EAVE = 13.7; PL = EAVE + OV * R;
depot(blocks = [[0, W, 0, D, PL, R, 5, OV, 2], [0, S, D - 2, P + 2, PL, R, 5, OV, 2]],
      wins  = [[36.6, 2, 3, 7.2, 3.6], [27.7, 2, 3, 7.2, 3.6], [23.3, 2, 3, 7.2, 3.6], [19, 2, 3, 7.2, 3.6], [11.6, 2, 3, 7.2, 3.6],          // Franklin Street front
               [6.5, 1, 2.6, 7.2, 3.6, 1], [10, 1, 2.6, 7.2, 3.6, 1],                                                                          // small gable
               [38, 1, 5.6, 7.2, 3.6], [44.6, 1, 5.6, 7.2, 3.6], [51.2, 1, 5.6, 7.2, 3.6], [57.8, 1, 5.6, 7.2, 3.6], [64.4, 1, 5.6, 7.2, 3.6], // five-window band
               [12, 0, 3, 7.2, 3.6], [22, 0, 3, 7.2, 3.6], [14, 3, 3, 7.2, 3.6], [35, 3, 3, 7.2, 3.6]],
      doors = [[45, 2, 3.6, 8.2, 0], [5.8, 2, 3.6, 8.2, 0], [27, 1, 3.8, 8.2, 0, 1], [60, 0, 8, 8.5, 2]],
      rooms = [[0, 34, 0], [34, 12, 1], [46, 28, 3]],
      plat  = [-10, W + 20, 17, 0.4]);
// stone bands under the windows and over them
module band(x, l, y, w, z, h) paint("stone") difference() { fbox(x - 0.12, y - 0.12, z, l + 0.24, w + 0.24, h); fbox(x + 0.1, y + 0.1, z - 0.1, l - 0.2, w - 0.2, h + 0.2); }
for (z = [[2.95, 0.6], [11.5, 1.1]]) { band(0, W, 0, D, z[0], z[1]); band(0, S, D - 2, P + 2, z[0], z[1]); }
// roofs: both on one south slope; wide flat-bottomed eaves
module cover(x, l, y0, y1, e) {
    paint("roof") roof_solid(x, l, y0, y1 - y0, e, R, 2, 0.5);
    for (y = [y0 - 0.05, y1 - 0.45]) paint("trim") translate([0, 0, -ft(0.75)]) roof_solid(x, l, y, 0.5, e, R, 2, 0.95);
    paint("trim") for (k = [x, x + l - 0.4]) fbox(k, y0, e - 0.75, 0.4, y1 - y0, 0.9);
}
if (DEPOT_ROOF) {
    cover(-OV, W + 2 * OV, -4.5, D + 4.5, EAVE);
    cover(-OV, S + 2 * OV, D - 14, D + P + 4.5, EAVE);
    paint("trim") { fbox(-OV, 0, EAVE - 0.7, OV, D + P, 0.4); fbox(W, 0, EAVE - 0.7, OV, D, 0.4); }              // soffits
    gable_ends(0, W, 0, D, PL, R, 2, 2);
    gable_ends(0, S, D - 2, P + 2, PL, R, 2, 2);
    for (x = [33, 37, 41]) translate([ft(x), ft(D) + 0.01, 0]) rotate([90, 0, 180]) window(2.8, 2.2, 21.8);         // three small windows high in the gable
    paint("stone") fbox(30.5, D - 0.1, 21.1, 13, 0.35, 0.45);
    paint("chimney") { fbox(32, 13, 24, 2.4, 2.4, 9); fbox(31.7, 12.7, 32.4, 3, 3, 0.6); }
    paint("trim") { fbox(36, 29, 28, 2, 2, 2.4); fbox(35.5, 28.5, 30.4, 3, 3, 0.3); }                              // ventilator
}
// station name board on the Franklin Street front
paint("trim") fbox(-0.2, 20.5, 12.7, 0.25, 6, 1.1);
