// =====================================================================
//  MILWAUKEE ROAD - BEDFORD, IN DEPOT (1899 (Indiana Landmarks))
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1899 Southern Indiana Railway depot, carved limestone, one storey; original beadboard ceilings and windows; moved 4 blocks south and turned 90 degrees May 2016; reopened Oct 2019 as welcome center and museum at 14th and J Sts (Indiana Landmarks, IPM).
//  ERA: as built 1899 (form ESTIMATE).
//  ESTIMATE: size 28 x 70, hip roof, plate 14 ft, openings, rooms; limestone colour.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-30 ft, agent's office 30-42 ft, baggage and express 42-70 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#CFC6B0";   // Indiana limestone (ESTIMATE shade)
COL_PLAT = "#9A948A";

depot(blocks = [[0, 70, 0, 28, 14, 0.5, 0, 3, 3]],
      pavs   = [],
      wins   = [[9.7, 0, 2.8, 5.5, 3.0], [9.7, 1, 2.8, 5.5, 3.0], [17.0, 0, 2.8, 5.5, 3.0], [17.0, 1, 2.8, 5.5, 3.0], [24.3, 0, 2.8, 5.5, 3.0], [24.3, 1, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [8.4, 2, 2.8, 5.5, 3.0], [8.4, 3, 2.8, 4.5, 3.5], [19.6, 2, 2.8, 5.5, 3.0], [19.6, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [56.0, 0, 6, 8, 2], [56.0, 1, 6, 8, 2]],
      bays   = [[36.0, 1, 9, 3]],
      chims  = [[15.0, 14.0, 24.0], [36.0, 14.0, 24.0]],
      plat   = [-8, 86, 12, 0.4],
      rooms  = [[0, 30, 0], [30, 12, 1], [42, 28, 2]]);
