// =====================================================================
//  MILWAUKEE ROAD - COLEMAN, WIS. PASSENGER STATION (1915)
//  Rib Side Works, 10 Dec 2026; colours from the 1940s postcard 19 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 37, Engineering Dept., Chicago
//   (built 1915).
//  KNOWN (from the sheet): 102 x 20 ft frame station, lap siding over a vertical-board
//   wainscot, wood-shingle gable roof with a wood ridge; freight and baggage room 19 x 55
//   (left on the track side), smoking room 12 x 19, ticket office 12 ft 6 x 16 with a
//   three-sided bay, waiting room 19 x 20 ft 6, passage; two brick chimneys.
//  PHOTO (19 Dec 2026): MNRHS postcard ca. 1940s (reference / Station photos web / Coleman /
//   01 depot-Coleman1ws.jpg): white (or very pale) body and trim, dark shingle roof, two brick
//   chimneys, raised floor.  Black-and-white, so the white could be a pale cream - ESTIMATE.
//   The end wall in the photo does NOT match either end on the sheet (different windows) and
//   its gable has a king post and collar tie the sheet does not show.  Shape kept to the
//   sheet (Tom's rule); see README.  Depot gone - no road trip possible.
//  ESTIMATE: eave 12.2 and ridge 20.4 ft above grade (scaled), roof about 8.8 in 12, eave
//   overhang 1.2 ft, window sizes, floor 1.5 ft; exact white shade.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// Colours from the ca. 1940s postcard (black-and-white - ESTIMATE shade)
COL_BODY = "#E8E5DC";   // white siding
COL_TRIM = "#DCD8CD";   // white trim, a shade darker so the belt and corner boards read
COL_SASH = "#E8E5DC";   // white sash
COL_ROOF = "#45423F";   // dark shingles
FLOOR = 1.5;
WAIN  = 2.5;
L = 102;

BLKS  = [[0, 102, 0, 20, 13.08, 0.73, 1, 1.2, 0]];
PAVS  = [];
WINS  = [[43.7, 1, 5.0, 1.5, 8.5], [58.7, 1, 2.8, 5.5, 4.0], [92.7, 1, 2.8, 5.5, 4.0], [98.6, 1, 2.8, 5.5, 4.0], [96.9, 0, 2.8, 5.5, 4.0], [86.1, 0, 2.8, 5.5, 4.0], [74.8, 0, 2.8, 5.5, 4.0], [65.4, 0, 2.8, 5.5, 4.0], [59.5, 0, 2.8, 5.5, 4.0], [44.2, 0, 5.0, 1.5, 8.5], [10, 2, 5.0, 1.5, 8.5], [5, 3, 2.8, 5.5, 4.0], [15, 3, 2.8, 5.5, 4.0]];
DOORS = [[27.0, 1, 5.5, 8.0, 2], [64.6, 1, 2.8, 7.0, 0], [86.5, 1, 2.8, 7.0, 0], [27.7, 0, 5.5, 8.0, 2]];
BAYS  = [[74.6, 1, 12.3, 2.5]];
CHIMS = [[55, 10, 23], [80, 10, 23]];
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 115, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
