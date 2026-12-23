// =====================================================================
//  MILWAUKEE ROAD - GUTTENBERG, IA DEPOT (standing by November 1898)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: the sheet, dated November 1898, says "as built at Guttenburg Iowa". The first station here was built in 1871 (NRHP MPDF 2004);
//  the guessed model of that one is kept as Notes/Guttenberg_Depot_1871_guess.scad.
//  ERA: as built.
//  REV 2, 23 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet 10 (MPL MilwRoad 6182); same numbers as Standard_10_Depot.scad.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan:
//   freight room 0-40.5 ft (high floor 0-20 ft), office 40.5-52 ft, two waiting rooms 52-70 ft (drawn as one) (x = 0 is the right-hand end seen from the track).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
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
