// =====================================================================
//  MILWAUKEE ROAD - LEWISTOWN, MONT. PASSENGER STATION (1913-14)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: begun Nov 1913, opened 6 Aug 1914; Engineering Dept. drawings (MPL 7612, sheets 7578-7611, "J. A. Lindstraud"); two storeys with second-floor offices, baggage and express rooms, lunch counter, pavilion arch supports, cornice, mosaic signs; brick and concrete, "fireproof"; 1913 newspaper: 36 x 280 ft foundation; 22 ft cement platform 200 ft east; Yogo Inn from 1963, 211 E. Main St.
//  ESTIMATE: split of the 280 ft into a 120 ft two-storey station, 60 ft one-storey baggage and express and a 100 ft open pavilion; heights (plate 24 and 14), low hip roofs, openings, brick colour. Not checked against the MPL sheets.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 120, 0, 36, 24, 0.35, 0, 2, 2], [120, 60, 0, 36, 14, 0.35, 0, 2, 2]],
      pavs   = [[180, 100, 4, 28, 13, 0.3, 0, 1.5, 9, 2]],
      wins   = [[8, 0, 3.5, 6.5, 3.5], [16, 0, 3.5, 6.5, 3.5], [24, 0, 3.5, 6.5, 3.5], [32, 0, 3.5, 6.5, 3.5], [40, 0, 3.5, 6.5, 3.5], [48, 0, 3.5, 6.5, 3.5], [72, 0, 3.5, 6.5, 3.5], [80, 0, 3.5, 6.5, 3.5], [88, 0, 3.5, 6.5, 3.5], [96, 0, 3.5, 6.5, 3.5], [104, 0, 3.5, 6.5, 3.5], [112, 0, 3.5, 6.5, 3.5], [8, 1, 3.5, 6.5, 3.5], [16, 1, 3.5, 6.5, 3.5], [24, 1, 3.5, 6.5, 3.5], [32, 1, 3.5, 6.5, 3.5], [40, 1, 3.5, 6.5, 3.5], [48, 1, 3.5, 6.5, 3.5], [72, 1, 3.5, 6.5, 3.5], [80, 1, 3.5, 6.5, 3.5], [88, 1, 3.5, 6.5, 3.5], [96, 1, 3.5, 6.5, 3.5], [104, 1, 3.5, 6.5, 3.5], [112, 1, 3.5, 6.5, 3.5], [8, 0, 3.5, 5.5, 14], [16, 0, 3.5, 5.5, 14], [24, 0, 3.5, 5.5, 14], [32, 0, 3.5, 5.5, 14], [40, 0, 3.5, 5.5, 14], [48, 0, 3.5, 5.5, 14], [56, 0, 3.5, 5.5, 14], [64, 0, 3.5, 5.5, 14], [72, 0, 3.5, 5.5, 14], [80, 0, 3.5, 5.5, 14], [88, 0, 3.5, 5.5, 14], [96, 0, 3.5, 5.5, 14], [104, 0, 3.5, 5.5, 14], [112, 0, 3.5, 5.5, 14], [8, 1, 3.5, 5.5, 14], [16, 1, 3.5, 5.5, 14], [24, 1, 3.5, 5.5, 14], [32, 1, 3.5, 5.5, 14], [40, 1, 3.5, 5.5, 14], [48, 1, 3.5, 5.5, 14], [56, 1, 3.5, 5.5, 14], [64, 1, 3.5, 5.5, 14], [72, 1, 3.5, 5.5, 14], [80, 1, 3.5, 5.5, 14], [88, 1, 3.5, 5.5, 14], [96, 1, 3.5, 5.5, 14], [104, 1, 3.5, 5.5, 14], [112, 1, 3.5, 5.5, 14]],
      doors  = [[60, 0, 8, 10, 1], [60, 1, 6, 9, 1], [135, 1, 8, 10, 2, 1], [160, 1, 8, 10, 2, 1], [150, 0, 8, 10, 2, 1]],
      bays   = [],
      chims  = [[40, 18, 34], [90, 18, 34]],
      plat   = [-6, 200, 22, 0.4]);
