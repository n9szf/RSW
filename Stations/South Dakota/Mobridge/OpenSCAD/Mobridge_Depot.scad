// =====================================================================
//  MILWAUKEE ROAD - MOBRIDGE, SOUTH DAKOTA PASSENGER AND FREIGHT DEPOT (about 1907-09, as in the 1909 photo)
//  Rib Side Works, ST-10 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Mobridge laid out 1906 where the Milwaukee crossed the Missouri (rails in 9 Sep 1906, first lots
//     sold 3 Oct 1906 - web); division point of the Trans-Missouri Division: superintendent, dispatchers,
//     roundhouse, machine and car shops, general yardmaster from 1916, "depot park" (Employes' Magazine
//     1913-1919).
//   - Photo 1909 (Mobridge Tribune, via towns-and-nature blog): one-storey frame, gable roof on knee
//     brackets with a deep gable overhang, lap siding with a band of trim at the window heads, one
//     chimney on the ridge, MOBRIDGE board and an American Express Co. sign on the gable end.
//   - Company: a 1902 standard 24 x 60 ft depot plan (J. U. Nettenstrom) lists Mobridge among its
//     stations (MPL MilwRoad 6203 - private, in copyright, modelling only).  Size 24 x 60 from that title.
//
//  ESTIMATE: that Mobridge was built exactly to the 24 x 60 plan, plate 11 ft, pitch 0.55, eaves 3.5 ft
//   (gable ends 5 ft), room split, every opening, the track-side bay, chimney, platform, colours
//   (RSW default light gray / dark gray - black-and-white photo only).  Interior: waiting room with
//   benches and stove at the west end, agent's office with the bay, freight and baggage room east.
//   Later depots / changes (division offices, any rebuild) not found - TDQ.
//  x along the track (x = 0 west end), y = 0 town side, track +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
BLKS = [[0, 60, 0, 24, 11, 0.55, 1, 3.5, 0]];
WINS = [[6, 1, 3, 6, 3.5], [14, 1, 3, 6, 3.5], [32, 1, 3, 6, 3.5], [5, 0, 3, 6, 3.5], [15, 0, 3, 6, 3.5], [27, 0, 3, 6, 3.5],
        [7, 2, 3, 6, 3.5], [17, 2, 3, 6, 3.5], [12, 2, 2.5, 3, 10.5], [12, 3, 2.5, 3, 10.5]];
DOORS = [[20, 1, 3.5, 8, 0], [46, 1, 7, 8, 2], [20, 0, 3.5, 8, 0], [46, 0, 7, 8, 2]];
BAYS = [[27, 1, 8, 3]];
CHIMS = [[24, 12, 20.5]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-10, 80, 14, 0.4],
      rooms = [[0, 22, 0], [22, 12, 1], [34, 26, 3]]);
paint("trim") for (y = [-0.15, 24]) fbox(-0.15, y, 8.6, 60.3, 0.15, 0.5);          // band at the window heads (photo)
paint("trim") for (x = [-0.25, 59.95]) fbox(x, 8, 9.3, 0.3, 8, 1.2);               // MOBRIDGE name boards
// gable-end bracket extension: deep overhang on the ends (photo)
if (DEPOT_ROOF) paint("roof") for (s = [0, 1]) for (x = [-5, 60]) hull() {
    fbox(x, s ? 12 : -3.5, 11 - 3.5 * 0.55, 5, s ? 15.5 : 0.1, 0.4); fbox(x, 11.9, 11 + 12 * 0.55, 5, 0.2, 0.4); }
