// =====================================================================
//  MILWAUKEE ROAD - PEMBINE, WIS. PASSENGER STATION (1914)
//  Rib Side Works, 10 Dec 2026; colours 20 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 85, Engineering Dept., Chicago
//   (built 1914).
//  KNOWN (from the sheet): a BENT plan - two wings meeting at the office in a shallow V that
//   follows a curve in the track (track side convex).  West wing 79 ft on the track side
//   (74 ft town side): express room 19 x 25 ft 4, baggage room 19 x 23 ft 6 with scale,
//   general waiting room 23 x 23 ft 3.  East wing 64 ft on the track side (60 ft town side):
//   smoking room 19 ft 6 x 23, warm room 15 ft 6 x 23, freight room 23 ft 6 x 23 ft 4.
//   Office 18 x 19 at the joint with the operator's table in a 15 ft bay to the track and the
//   ticket window to the passage.  Lap siding with a belt, composition-shingle hip roofs,
//   several chimneys and ventilators.  24 ft wide (20 ft at the west end).
//  ESTIMATE: the wing angle (about 19 degrees each way, measured off the plan); eave 11.0 and
//   ridge 17.8 ft above grade (scaled), roof about 5.6 in 12; both wings drawn 24 ft wide;
//   window and door positions from the unfolded elevations; town-side openings partly guessed;
//   floor 1.5 ft.
//  COLOURS (20 Dec 2026) from the June 2019 fire photos (Iron Mountain Daily News; smoke and
//   flame light corrected by eye): cream lap siding, dark red painted foundation / water table,
//   gray shingle roof, tall cream (buff) brick chimney.  ESTIMATE: trim and sash maroon-brown
//   (no clear view - same as Tom's Monroe slide), doors brown.
//  BURNED: arson, 17 June 2019, to the foundation.  Modelled as it stood before the fire.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  Each wing is built straight (x = 0 at the office joint, track-side corner at y = 24) and
//  turned about that corner; the model is mirrored so the track side reads like the sheet
//  (express room left, freight room right).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// Colours from the 2019 photos (see header); trim and sash ESTIMATE
COL_BODY  = "#D9CFB4";   // cream siding
COL_TRIM  = "#5E4440";   // maroon-brown trim ESTIMATE
COL_SASH  = COL_TRIM;
COL_FOUND = "#7A3B34";   // dark red painted foundation
COL_ROOF  = "#5A5A5C";   // gray shingles
COL_BRICK = "#C8B68C";   // cream (buff) brick chimneys
FLOOR = 1.5;
WAIN  = 1.8;
ANG = 19;                    // ESTIMATE each wing's turn from straight
W = 24;  RISE = 0.47;  OV = 2.5;  EAVE = 11.0;  PL = EAVE + OV * RISE;
WW = [-79, 79, 0, W, PL, RISE, 0, OV, 0];   // west wing (left on the sheet)
EW = [0, 64, 0, W, PL, RISE, 0, OV, 0];     // east wing

module west() depot(blocks = [WW],
    wins = [[-24.8, 1, 6.0, 5.5, 4.0], [-30, 0, 2.8, 5.5, 4.0], [-20, 0, 2.8, 5.5, 4.0], [-58, 0, 4.0, 1.5, 7.5], [-45, 0, 4.0, 1.5, 7.5],
            [10, 2, 4.0, 1.5, 7.5]],
    doors = [[-63.3, 1, 5.0, 7.5, 1], [-49.1, 1, 5.0, 7.5, 1], [-39.9, 1, 5.0, 7.5, 1], [-14.2, 1, 2.8, 7.0, 0], [-52, 0, 5.0, 7.5, 1]],
    chims = [[-50.3, 12, 21], [-6.4, 12, 21]], plat = [-82, 82, 12, 0.5]);
module east() depot(blocks = [EW],
    wins = [[19.8, 1, 6.0, 5.5, 4.0], [51, 1, 2.8, 5.5, 4.0], [8, 0, 2.8, 5.5, 4.0], [16, 0, 2.8, 5.5, 4.0], [28, 0, 4.0, 1.5, 7.5], [50, 0, 4.0, 1.5, 7.5],
            [12, 3, 4.0, 1.5, 7.5]],
    doors = [[12.7, 1, 2.8, 7.0, 0], [37.5, 1, 5.0, 7.5, 1], [42, 0, 5.0, 7.5, 1]],
    chims = [[23.4, 12, 21]], plat = [0, 70, 12, 0.5]);

module pembine() {
    translate([0, ft(W), 0]) rotate([0, 0,  ANG]) translate([0, -ft(W), 0]) west();
    translate([0, ft(W), 0]) rotate([0, 0, -ANG]) translate([0, -ft(W), 0]) east();
    // office bay with the operator's table at the joint, square to the track
    depot(blocks = [[-7.5, 15, W - 3, 6, EAVE - 0.6 + 1.5 * 0.5, 0.5, 0, 1.5, 0]],
          wins = [[0, 1, 6.0, 5.5, 4.0]]);
}
mirror([1, 0, 0]) pembine();
