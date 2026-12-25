// =====================================================================
//  MILWAUKEE ROAD - RICHLAND CENTER, WIS. PASSENGER DEPOT (1909)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 67, drawing B-616, Bridge and
//   Building Dept., Chicago, Nov 3 1909.
//  KNOWN (from the sheet): 64 x 20 ft depot drawn in frame (lap siding with paneled
//   wainscot and trim boards): baggage room 12 ft 6 x 19 (left on the track side), coal
//   room, smoking room 14 ft 1 x 19, ticket office 11 ft 10 x 9 with a bay to the track,
//   passage, men's and women's toilets in a town-side projection, women's waiting room 16
//   ft 1 x 19; hipped shingle roof with flared (bell-cast) eaves on knee braces,
//   diamond-pane upper sash, one chimney; section gives 12 ft ceilings.
//  ESTIMATE: eave 12.0 and ridge 20.4 ft above grade (scaled), roof slope, toilet
//   projection 14 x 3.5 ft, window sizes (diamond panes left off), floor 1.5 ft. WALLS
//   BRICK (Tom 10 Dec 2026, from SW Wis. NRHS) although the sheet draws lap siding;
//   RSW default brick, dark gray trim, dark roof - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 9; BRK_MAX = 3;

FLOOR = 1.5;
WAIN  = 2.0;
L = 64;

BLKS  = [[0, 64, 0, 20, 13.65, 0.55, 3, 3.0, 2], [32, 14, -3.5, 3.5, 11.0, 0.5, 0, 1.0, 2]];   // siding 2 = BRICK (Tom 10 Dec)
PAVS  = [];
WINS  = [[16.3, 1, 3.2, 6.0, 4.0], [21.8, 1, 3.2, 6.0, 4.0], [55.2, 1, 3.2, 6.0, 4.0], [60.6, 1, 3.2, 6.0, 4.0], [59.9, 0, 3.2, 6.0, 4.0], [53.1, 0, 3.2, 6.0, 4.0], [26.5, 0, 3.2, 6.0, 4.0], [20.4, 0, 3.2, 6.0, 4.0], [12.9, 0, 3.2, 6.0, 4.0], [6.1, 0, 3.2, 6.0, 4.0], [36, 0, 2.0, 2.5, 7.0, 1], [42, 0, 2.0, 2.5, 7.0, 1], [4, 3, 3.2, 6.0, 4.0], [16, 3, 3.2, 6.0, 4.0], [10, 2, 3.2, 6.0, 4.0]];
DOORS = [[8.9, 1, 4.5, 7.5, 1], [28.2, 1, 2.8, 7.0, 0], [48.6, 1, 2.8, 7.0, 0], [10, 3, 3.0, 7.0, 0]];
BAYS  = [[41, 1, 10.5, 3]];
CHIMS = [[20, 10, 24.5]];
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 76, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
    
}
