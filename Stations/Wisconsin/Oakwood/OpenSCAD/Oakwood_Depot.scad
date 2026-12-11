// =====================================================================
//  MILWAUKEE ROAD - OAKWOOD, WIS. PASSENGER STATION
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 17 (small copy only - get the
//   full-size scan); Engineering Dept., Chicago.
//  KNOWN (from the sheet): about 49 ft 4 x 20 ft 4 frame station, lap siding over a
//   vertical-board wainscot, hip roof; waiting room 16 ft 6 x 18 ft 4, office 12 ft 6 x 18
//   ft 4 with operator's table in a bay to the track, baggage and freight room 18 ft 6 x
//   18 ft 4; one chimney.
//  ESTIMATE: EVERYTHING scaled from a 640 px copy: eave 10, ridge 18 ft, window and door
//   positions and sizes, the town side (not drawn), floor 1.5 ft; colours are the RSW
//   default (light gray body, dark gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 2.2;
L = 49.3;

BLKS  = [[0, 49.3, 0, 20.3, 11.57, 0.63, 0, 2.5, 0]];
PAVS  = [];
WINS  = [[7.1, 1, 2.6, 5.3, 3.8], [44.3, 1, 2.0, 2.5, 6.5], [6, 0, 2.6, 5.3, 3.8], [13, 0, 2.6, 5.3, 3.8], [24, 0, 2.6, 5.3, 3.8], [40, 0, 4.0, 1.5, 7.5], [10, 3, 4.0, 1.5, 7.5], [6, 2, 2.6, 5.3, 3.8], [14, 2, 2.6, 5.3, 3.8]];
DOORS = [[13.0, 1, 2.8, 7.0, 0], [35.8, 1, 5.0, 7.5, 2]];
BAYS  = [[21.4, 1, 10, 2]];
CHIMS = [[16.9, 10, 20.5]];
POSTS = [];   // [x, y, height] free-standing posts under roofs
ROOFS = [];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 62, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
