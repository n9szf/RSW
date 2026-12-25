// =====================================================================
//  MILWAUKEE ROAD - EVERSON, WA DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1932: one storey, with a bay on the Bellingham & Northern (south-east) side, a small lean-to at the north-east end and a 6 ft high platform with an incline on the other side.
//  The version before it is kept as Notes/Everson_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
// lean-to at the north-east end, and the high platform on the side away from the track
module leanto() { paint("walls") fbox(-5.95, 9, 0, 6, 8, 7.5); if (DEPOT_ROOF) paint("roof") hull() { fbox(-6.8, 8.4, 7.4, 0.1, 9.2, 0.4); fbox(-0.1, 8.4, 9.6, 0.1, 9.2, 0.4); }
    paint("doors") fbox(-4.6, 16.95, 1, 3, 0.15, 6); }
leanto();
paint("platform") fbox(0, -10, 0, 55, 9.9, 3.5);
blocks = [[0, 55, 0, 25, 13.3, 0.6, 1, 3, 0]];
wins   = [[38, 0, 2.8, 5.8, 4], [52.8, 0, 2.8, 5.8, 4], [52.8, 1, 2.8, 5.8, 4], [7.5, 3, 2.8, 5.8, 4], [17.5, 3, 2.8, 5.8, 4]];
doors  = [[16, 0, 6.5, 7.6, 2], [16, 1, 6.5, 7.6, 2], [46.64, 0, 3.2, 7.2, 0], [46.64, 1, 3.2, 7.2, 0]];
bays   = [[38, 1, 10, 3]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[44, 12.5, 24]], plat = [-8, 71, 12, 0.6], rooms = [[0, 32, 3], [32, 12, 1], [44, 11, 0]]);
