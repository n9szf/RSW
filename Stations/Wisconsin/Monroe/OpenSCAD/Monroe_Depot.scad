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

depot(blocks = [[0, 62.5, 0, 20, 13, 1.0, 3, 4.5, 0]],
      pavs   = [],
      wins   = [[7.0, 1, 3, 6, 4.2], [17.0, 1, 3, 6, 4.2], [27.0, 1, 3, 6, 4.2], [37.0, 1, 3, 6, 4.2], [47.0, 1, 3, 6, 4.2], [57.0, 1, 3, 6, 4.2], [6.83, 0, 3, 6, 4.2], [16.5, 0, 3, 6, 4.2], [26.17, 0, 3, 6, 4.2], [35.83, 0, 3, 6, 4.2], [45.5, 0, 3, 6, 4.2], [55.17, 0, 3, 6, 4.2]],
      doors  = [[16, 1, 3.5, 8, 0], [37, 1, 3.5, 8, 0], [56, 1, 5, 8, 1]],
      bays   = [[25, 1, 11, 3.5]],
      chims  = [[25, 10, 36]],      // big brick chimney well above the peak (Tom's photo 15 Dec); was 29
      plat   = [-6, 75, 12, 0.8],
      rooms  = [[0, 19.5, 4], [19.5, 11, 1], [30.5, 20, 0], [50.5, 12, 2]]);   // sheet: two waiting rooms, octagonal office bay 11 ft, baggage 12 ft (waiting-room split ESTIMATE)
