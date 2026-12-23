// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 95 FT DEPOT, COON RAPIDS (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 19. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 95 ft; two waiting rooms 17, office 11 with bay, baggage room 10, freight room 48 (low and high floors) with a high platform; hipped shingle roof with cresting, lap siding over drop siding.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6191); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// high platform at freight-car floor height; its ramps are left off
module high_platform() paint("platform") { fbox(-12.0, 0, 0, 12, 24, 3.5); fbox(-12.0, -6, 0, 37, 6.5, 3.5); }
high_platform();
depot(blocks = [[0.0, 95, 0, 24, 14.85, 0.55, 0, 6.7, 0]],
      pavs   = [],
      wins   = [[90.1, 1, 3, 5.9, 3.75], [63.6, 1, 3, 5.9, 3.75], [51.1, 1, 3, 5.9, 3.75], [86.4, 0, 3, 5.9, 3.75], [72.1, 0, 3, 5.9, 3.75], [51.0, 0, 3, 5.9, 3.75]],
      doors  = [[82.0, 1, 3, 7.45, 0], [57.6, 1, 3, 7.45, 0], [40.7, 1, 5.5, 8.0, 2], [27.7, 1, 6, 8.0, 2], [61.5, 0, 3, 7.45, 0], [38.5, 0, 6, 8.0, 2], [9.2, 2, 6, 8.0, 2]],
      bays   = [[72.9, 1, 8.8, 3]],
      chims  = [[77.0, 12, 24.4]],
      plat   = [-6, 107.0, 12, 0.6],
      rooms  = [[0.0, 48.7, 3], [48.7, 17.5, 4], [66.2, 11.3, 1], [77.5, 17.5, 0]]);
