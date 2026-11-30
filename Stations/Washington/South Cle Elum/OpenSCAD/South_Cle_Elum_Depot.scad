// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. PASSENGER AND FREIGHT DEPOT (1909)
//  Coast Division crew-change point, Kittitas County. Standard "Type V" depot.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN: 132 x 24 ft (HistoryLink 10642, quoting Borleske). Rectangular wood frame,
//    bell-cast hipped roof, deep sloped soffits, chamfered knee brackets, gabled dormers on
//    the north and south slopes, clapboard and bead board with a wood frieze, double-hung
//    sash, operator's bay on the south (track) side. West to east: ticket office / agency,
//    waiting room, beanery (middle), freight/baggage room (east end) with two large
//    diagonally boarded sliding doors (north and south). Later kitchen addition jutting
//    slightly from the north side. Main line runs SOUTH of the depot (NRHP 03000305).
//  ESTIMATE: wall and ridge heights, roof pitch, window count and spacing, dormer size and
//    places, addition size, chimneys, platform, colours. Album sheet 146 "Cle Elum, Wash.
//    1918" (1919 Album of Depot Plans) should settle these - TDQ.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  x = 0 WEST end, y = 0 town (north) side, track (south) side +y, feet).
//  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

L = 132; W = 24; PLATE = 12; RISE = 0.6; OV = 4;
BELL = 3;                     // bell-cast hip

// gabled dormer set into a hip slope (side 0 north, 1 south). Drawn as a small gable-
// roofed box from just inside the wall line up into the roof; the main roof hides the back.
module dormer(x, side, w = 7, h = 4.5, d = 8) {
    yf = side == 1 ? W - 1.5 : 1.5;              // face sits 1.5 ft in from the wall line
    y0 = side == 1 ? yf - d : yf;
    paint("walls") fbox(x - w / 2, y0, PLATE - 0.5, w, d, h + 0.5);
    paint("roof") for (s = [0, 1]) hull() {      // gable roof, ridge across the slope (along y)
        fbox(s ? x + w / 2 + 0.4 : x - w / 2 - 0.4 - 0.1, y0 - 0.4, PLATE + h, 0.1, d + 0.8, 0.4);
        fbox(x - 0.05, y0 - 0.4, PLATE + h + w * 0.45, 0.1, d + 0.8, 0.4);
    }
    paint("walls") translate([ft(x), ft(yf) + (side ? 0 : 0), ft(PLATE + h)]) rotate([90, 0, 0])
        linear_extrude(ft(0.4), center = true) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, ft(w * 0.45)]]);
    // a pair of small sash in the dormer face
    for (k = [-1, 1]) paint("glass") translate([ft(x + k * 1.4) - ft(1), side ? ft(yf) + 0.02 : ft(yf) - 0.02 - ft(0.08), ft(PLATE + 0.8)])
        cube([ft(2), ft(0.08), ft(2.8)]);
}

depot(blocks = [[0, L, 0, W, PLATE, RISE, BELL, OV, 0],
                [64, 16, -6, 6.2, 10, 0.5, 0, 2, 0]],          // kitchen addition, north side (estimate)
      wins   = concat(
                // track (south) side: agency, waiting room, beanery
                [[6, 1, 3, 6, 4.2], [26, 1, 3, 6, 4.2], [34, 1, 3, 6, 4.2], [44, 1, 3, 6, 4.2],
                 [56, 1, 3, 6, 4.2], [70, 1, 3, 6, 4.2], [80, 1, 3, 6, 4.2]],
                // town (north) side
                [[6, 0, 3, 6, 4.2], [14, 0, 3, 6, 4.2], [26, 0, 3, 6, 4.2], [40, 0, 3, 6, 4.2],
                 [52, 0, 3, 6, 4.2], [84, 0, 3, 6, 4.2]],
                // west end
                [[8, 2, 3, 6, 4.2], [16, 2, 3, 6, 4.2]],
                // freight room: high small sash each side of the sliding doors
                [[100, 1, 3, 3, 6.5], [126, 1, 3, 3, 6.5], [100, 0, 3, 3, 6.5], [126, 0, 3, 3, 6.5]],
                // kitchen addition, north face
                [[72, 0, 3, 5, 4.5, 1]]),
      doors  = [[20, 1, 3.5, 7.5, 0], [62, 1, 3.5, 7.5, 0], [48, 0, 3.5, 7.5, 0],   // waiting, beanery, town-side entry
                [113, 1, 8, 8.5, 2], [113, 0, 8, 8.5, 2],                            // freight/baggage sliders
                [12, 3, 3.5, 7.5, 0]],                                              // east end door into freight room
      bays   = [[12, 1, 12, 3]],                                                     // operator's bay, track side
      chims  = [[14, 12, 27], [60, 12, 27]],
      plat   = [-12, 156, 14, 0.8]);

for (x = [30, 74]) dormer(x, 1);      // south slope (track side)
for (x = [30, 74]) dormer(x, 0);      // north slope
