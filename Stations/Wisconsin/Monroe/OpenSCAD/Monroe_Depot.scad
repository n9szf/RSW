// =====================================================================
//  MILWAUKEE ROAD - MONROE, WIS. PASSENGER DEPOT (J. T. W. JENNINGS)
//  Source: Album sheet 144 (marked 14), drawing 2005, July 1888 (J. T. W. Jennings).  Drawings are private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 62 ft 6 in x 20 ft; two waiting rooms 24 ft 3, octagonal office bay 11 ft, baggage 12 ft; steep hipped roof with flared eaves, gabled dormer, iron cresting; lap siding with vertical boards below.
//  ESTIMATE: wall and ridge heights where not written, window count and spacing, colours.
//  HAND-BUILT since 15 Dec 2026 (in CUSTOM in _common/generator/make_depots.py): colours from Tom's late-1960s
//  colour photo (Milwaukee Road era) and the rooms from the sheet; the generator must not overwrite it.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (15 Dec 2026) from Tom's colour slide, winter, late 1960s (MILW caboose and 1960s cars in view), white-balanced
// on the snow: light tan body, dark maroon-brown trim, brackets and board wainscot, dark gray shingles, red brick chimney.
// Replaces the 24 Nov colours from the 1989 photo (pale yellow / maroon-brown / green shingles - a later repaint).
COL_BODY = "#BCA48F";
COL_TRIM = "#5E4A48";
COL_ROOF = "#4F5058";

// Rev 3 (16 Dec 2026, Tom said yes): hand-built additions from Tom's late-1960s photo - the gabled wall dormer over the
// office bay, the deep curved brackets under the flared eaves, one big brick chimney, and the gabled baggage / freight
// house to the west joined by a low flat canopy. Sizes of all of these are ESTIMATE (scaled from the photo).
// x = 0 is the west end of the depot (the photo looks west along the track side).
// Orientation (16 Dec): the photo, taken from the track side, shows the separate building at the LEFT end and the
// dormer (over the octagonal office bay) left of centre, with the chimney right of the dormer. The sheet's openings
// are mirrored end for end to match (x' = 62.5 - x); which way the sheet was drawn is not known - ESTIMATE.
WEST = [74.5, 32, 0, 20, 11, 0.6, 1, 1.2, 0];       // the separate gabled building: 32 x 20 ft, ridge along the track (ESTIMATE)

depot(blocks = [[0, 62.5, 0, 20, 13, 1.0, 3, 4.5, 0], WEST],
      pavs   = [[62.5, 12, 2, 18, 9.5, 0.1, 4, 1, 2, 2]],   // low flat canopy between the buildings (ESTIMATE)
      wins   = concat([for (x = [5.5 : 10 : 55.5]) [x, 1, 3, 6, 4.2]], [for (x = [6.83, 16.5, 26.17, 35.83, 45.5, 55.17]) [62.5 - x, 0, 3, 6, 4.2]]),
      doors  = [[46.5, 1, 3.5, 8, 0], [25.5, 1, 3.5, 8, 0], [6.5, 1, 5, 8, 1], [90.5, 1, 8, 8, 2, 1], [98.5, 0, 3, 7.5, 0, 1]],
      bays   = [[37.5, 1, 11, 3.5]],
      chims  = [[90.5, 10, 20.5]],   // the separate building's chimney; the depot's big chimney is drawn below
      plat   = [-6, 119, 12, 0.8],   // platform runs past the separate building (photo)
      rooms  = [[0, 12, 2], [12, 20, 0], [32, 11, 1], [43, 19.5, 4]]);   // sheet: baggage 12 ft, office bay 11 ft, two waiting rooms (split ESTIMATE)

// ---- west building interior (baggage / freight) --------------------------------------------------
if (DEPOT_INTERIOR) interior(WEST, [[0, 32, 3]]);

// ---- big brick chimney at the peak (photo: about 4 x 2.5 ft, well above the roof) ---------------
paint("chimney") { fbox(29.25, 8.75, 4, 4, 2.5, 32); fbox(28.95, 8.45, 35.5, 4.6, 3.1, 0.6); }

// ---- gabled wall dormer over the office bay (track side) ----------------------------------------
DX = 37.5; DW = 10; DY = 20;          // centre x, width, front face y  (ESTIMATE)
if (DEPOT_ROOF) {
    paint("walls") {
        fbox(DX - DW / 2, 10, 9, DW, DY - 10, 10.5);                                   // cheeks
        hull() { fbox(DX - DW / 2, 10, 19.5, DW, DY - 10, 0.01); fbox(DX - 0.05, 10, 25.5, 0.1, DY - 10, 0.01); }   // gable
    }
    paint("roof") for (s = [-1, 1]) hull() {                                            // dormer roof, 1 ft overhang
        fbox(DX + s * (DW / 2 + 0.9) - 0.15, 10, 18.9, 0.3, DY - 10 + 1, 0.35);
        fbox(DX - 0.15, 10, 25.9, 0.3, DY - 10 + 1, 0.35);
    }
    paint("trim") fbox(DX - DW / 2 - 0.2, DY, 19.3, DW + 0.4, 0.25, 0.35);              // frieze board
    paint("glass") { fbox(DX - 2.6, DY + 0.02, 13.5, 2, 0.1, 4); fbox(DX + 0.6, DY + 0.02, 13.5, 2, 0.1, 4); }
    paint("trim")  { fbox(DX - 2.9, DY + 0.05, 13.2, 5.8, 0.15, 0.3); fbox(DX - 2.9, DY + 0.05, 17.5, 5.8, 0.15, 0.3);
                     for (x = [DX - 2.9, DX - 0.3, DX + 2.6]) fbox(x, DY + 0.05, 13.2, 0.3, 0.15, 4.6); }
}

// ---- deep curved eave brackets (trim colour), every ~6 ft on both long sides and the ends -----------
function bp() = concat([[0, 4.7], [0, 10.8], [3.6, 8.9], [3.6, 8.3]],
                       [for (a = [90 : 10 : 180]) [3.6 + 3.6 * cos(a), 4.7 + 3.6 * sin(a)]]);
module deep_bracket() { rotate([90, 0, 90]) linear_extrude(ft(0.35), center = true) scale(ft(1)) polygon(bp()); }
paint("trim") {
    for (x = [1.5 : 6 : 61.5]) {
        if (x < 31.5 || x > 43.5) translate([ft(x), ft(20), 0]) deep_bracket();                 // track side (not on the bay)
        translate([ft(x), 0, 0]) mirror([0, 1, 0]) deep_bracket();                          // town side
    }
    for (y = [2, 7.5, 12.5, 18]) {
        translate([ft(62.5), ft(y), 0]) rotate([0, 0, -90]) deep_bracket();                 // canopy end
        translate([0, ft(y), 0]) rotate([0, 0, 90]) deep_bracket();                         // west end
    }
}
