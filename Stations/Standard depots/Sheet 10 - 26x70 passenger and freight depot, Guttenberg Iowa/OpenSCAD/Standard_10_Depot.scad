// =====================================================================
//  MILWAUKEE ROAD - STANDARD 26 X 70 FT PASSENGER AND FREIGHT DEPOT, GUTTENBERG, IOWA (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 10. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 28 x 70 ft; two waiting rooms 17 ft 4, office 11 with bay, freight room 39 ft (low and high floors) with a high platform; hipped shingle roof with cresting, lap siding over drop siding.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6182); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// high platform at freight-car floor height; its ramps are left off
module high_platform() paint("platform") { fbox(-12.0, 0, 0, 12, 28, 3.5); fbox(17.5, -6, 0, 15, 6, 3.5); }
high_platform();
depot(blocks = [[0.0, 70, 0, 28, 15.27, 0.49, 0, 6.5, 0]],
      pavs   = [],
      wins   = [[65.5, 1, 3, 5.8, 4.1], [56.6, 1, 3, 5.8, 4.1], [65.0, 0, 3, 5.8, 4.1], [56.0, 0, 3, 5.8, 4.1], [46.5, 0, 3, 5.8, 4.1], [5.2, 3, 3, 5.8, 4.1], [22.7, 3, 3, 5.8, 4.1]],
      doors  = [[39.4, 1, 3, 7.5, 0], [24.1, 1, 6, 8.0, 2], [37.0, 0, 6, 8.0, 2], [11.9, 3, 3, 7.5, 0], [15.7, 3, 3, 7.5, 0], [8.5, 2, 5, 8.0, 2]],
      bays   = [[47.6, 1, 9, 3]],
      chims  = [[53.5, 14, 25.1]],
      plat   = [-6, 82.0, 12, 0.6],
      rooms  = [[0.0, 40.5, 3], [40.5, 11.5, 1], [52.0, 18, 0]]);
