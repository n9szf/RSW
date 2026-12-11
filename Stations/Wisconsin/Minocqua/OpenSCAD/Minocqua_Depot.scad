// =====================================================================
//  MILWAUKEE ROAD - MINOCQUA, WIS. PASSENGER STATION (1912)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 79, drawing B-1095, Bridge and
//   Building Dept., Chicago, June 23 1912 (a duplicate print is also filed).
//  KNOWN (from the sheet): 94 x 24 ft frame station, lap siding with a V-board wainscot,
//   shingle hip roof; open platform shelters under hip roofs on paired columns on brick
//   piers, 40 ft at the waiting-room end and 20 ft at the freight end; general waiting
//   room 20 ft 3 x 23, office 12 x 15 with a bay to the track, passage and toilets,
//   smoking room 12 ft 6 x 23, boiler room, freight and baggage room 46 ft 3 x 23.
//  ESTIMATE: eave 13.8, main ridge 23.0, shelter ridge 20.4 ft above grade (scaled), roof
//   slopes, town-side openings (side not drawn - from the plan), column sizes, floor 1.5
//   ft; colours are the RSW default (light gray body, dark gray trim, dark roof) - no
//   colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 2.0;
L = 154;

BLKS  = [[40, 94, 0, 24, 15.12, 0.66, 0, 2.0, 0]];
PAVS  = [];
WINS  = [[45.4, 1, 2.6, 5.5, 4.2], [51.7, 1, 2.6, 5.5, 4.2], [83.0, 1, 2.6, 5.5, 4.2], [91.0, 1, 2.6, 5.5, 4.2], [108.5, 1, 2.6, 5.5, 4.2], [126.7, 1, 2.6, 5.5, 4.2], [46, 0, 2.6, 5.5, 4.2], [54, 0, 2.6, 5.5, 4.2], [64, 0, 2.0, 2.5, 7.0], [69, 0, 2.0, 2.5, 7.0], [79, 0, 2.6, 5.5, 4.2], [88, 0, 2.0, 2.5, 7.0], [105, 0, 4.0, 1.5, 8.0], [122, 0, 4.0, 1.5, 8.0], [6, 2, 2.6, 5.5, 4.2], [12, 2, 2.6, 5.5, 4.2], [18, 2, 2.6, 5.5, 4.2]];
DOORS = [[58.2, 1, 2.8, 7.0, 0], [76.4, 1, 2.8, 7.0, 0], [99.8, 1, 5.5, 7.5, 1], [117.3, 1, 5.5, 7.5, 1], [12, 3, 5.0, 7.5, 1]];
BAYS  = [[67.7, 1, 12, 3]];
CHIMS = [[61.9, 12, 25.5], [87.4, 12, 25.5]];
POSTS = [[2.5, 3, 12.8], [2.5, 21, 12.8], [20.5, 3, 12.8], [20.5, 21, 12.8], [151.5, 3, 12.8], [151.5, 21, 12.8]];   // [x, y, height] free-standing posts under roofs
ROOFS = [[0, 40, 0, 24, 14.74, 0.47, 0, 2.0], [134, 20, 0, 24, 14.74, 0.47, 0, 2.0]];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-4, 162, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
