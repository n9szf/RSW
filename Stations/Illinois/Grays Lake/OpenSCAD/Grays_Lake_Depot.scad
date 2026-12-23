// =====================================================================
//  MILWAUKEE ROAD - GRAYS LAKE, IL DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Album of Depot Plans (1919), sheet 12: private reference (in copyright), Research Library / RSW / Stations / Standard depots.
//  Built: plan by J. U. Nettenstrom (Album of Depot Plans, 1919 copy); station opened about 1895-1899.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  REV 2, 23 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet 12 (MPL MilwRoad 6184); same numbers as Standard_12_Depot.scad.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off; whether this plan was built at Grays Lake is not confirmed.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[36.0, 40, 0, 20, 13.36, 0.69, 3, 4, 0], [50.3, 12, 8, 12.05, 13.9, 1.37, 2, 2.4, 0], [0.0, 16, 0, 20, 12.22, 0.4, 3, 4, 0]],
      pavs   = [[76.0, 20, 0, 20, 12.22, 0.4, 3, 4, 2, 2], [16.0, 20, 0, 20, 12.22, 0.4, 3, 4, 2, 2]],
      wins   = [[71.3, 1, 3, 5.0, 3.75], [41.4, 1, 3, 5.0, 3.75], [71.6, 0, 3, 5.0, 3.75], [41.7, 0, 3, 5.0, 3.75], [10, 3, 3, 5.0, 3.75], [10, 2, 3, 5.0, 3.75]],
      doors  = [[64.8, 1, 3, 6.85, 0], [47.6, 1, 3, 6.85, 0], [50.0, 0, 3, 6.85, 0], [8.0, 1, 5.3, 6.85, 1, 2]],
      bays   = [[56.3, 1, 11, 3.6]],
      chims  = [[56.3, 10, 26.9]],
      plat   = [-6, 108.0, 12, 0.6],
      rooms  = [[0.0, 14, 4], [14.0, 12.5, 1], [26.5, 13.5, 0]]);
