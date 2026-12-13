// =====================================================================
//  MILWAUKEE ROAD - DEERFIELD, ILL. PASSENGER DEPOT (1903, REBUILT 1917)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 24 x 100 passenger depot, J. U. Nettenstrom, B&B Dept. 1902 (MPL 6310 title); 1917 fire left only the freight room, rebuilt on the 1903 foundation (MPL 6272, 1918-19); hip roof with wide eaves (Prairie look); NRHP 98000066 (1998); restored 1974; today cream with black trim (2017 photos).
//  ESTIMATE: plate 12, roof pitch 6 in 12, 4 ft eaves, bay, openings, the freight room split (30 ft north end). Colours from the 2017 photos (cream body, black trim). Material drawn as lap siding.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README)
COL_BODY = "#E6DCC0";
COL_TRIM = "#232323";
COL_ROOF = "#3E3C3A";
COL_SASH = "#232323";

depot(blocks = [[0, 100, 0, 24, 12, 0.5, 0, 4, 0]],
      pavs   = [],
      wins   = [[36, 0, 2.8, 5.5, 4.0], [44, 0, 2.8, 5.5, 4.0], [54, 0, 2.8, 5.5, 4.0], [62, 0, 2.8, 5.5, 4.0], [72, 0, 2.8, 5.5, 4.0], [80, 0, 2.8, 5.5, 4.0], [90, 0, 2.8, 5.5, 4.0], [36, 1, 2.8, 5.5, 4.0], [44, 1, 2.8, 5.5, 4.0], [62, 1, 2.8, 5.5, 4.0], [72, 1, 2.8, 5.5, 4.0], [80, 1, 2.8, 5.5, 4.0], [90, 1, 2.8, 5.5, 4.0], [8, 3, 2.8, 5.5, 4.0], [16, 3, 2.8, 5.5, 4.0]],
      doors  = [[50, 1, 3.5, 8, 0], [50, 0, 3.5, 8, 0], [66, 0, 3.5, 8, 0], [15, 1, 7, 8, 2], [15, 0, 7, 8, 2]],
      bays   = [[56, 1, 10, 3]],
      chims  = [[44, 12, 22]],
      plat   = [-6, 112, 12, 0.4]);
