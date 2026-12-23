// =====================================================================
//  MILWAUKEE ROAD - ELK POINT, SD DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Album of Depot Plans (1919), sheet 22: private reference (in copyright), Research Library / RSW / Stations / Standard depots.
//  Built: plan dated 17 Nov 1899 (J. U. Nettenstrom); construction to this plan not confirmed.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  REV 2, 23 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet 22 (MPL MilwRoad 6194); same numbers as Standard_22_Depot.scad.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off; which waiting room was the women's; whether built to this plan.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
// high platform at freight-car floor height; its ramps are left off
module high_platform() paint("platform") { fbox(100.0, 0, 0, 12, 24, 3.5); fbox(56.0, -8, 0, 56, 8.5, 3.5); }
high_platform();
depot(blocks = [[0.0, 54.5, 0, 24, 16.52, 0.62, 3, 6.8, 0], [54.5, 45.5, 0, 24, 14.96, 0.39, 3, 6.8, 0]],
      pavs   = [],
      wins   = [[50.6, 1, 3, 6.6, 3.85], [6.5, 1, 3, 6.6, 3.85], [50.0, 0, 3, 6.6, 3.85], [41.4, 0, 3, 6.6, 3.85], [28.0, 0, 3, 6.6, 3.85], [15.2, 0, 3, 6.6, 3.85], [5.4, 0, 3, 6.6, 3.85], [5, 2, 3, 6.6, 3.85], [18.4, 2, 3, 6.6, 3.85]],
      doors  = [[41.8, 1, 3, 7.5, 0], [15.4, 1, 3, 7.5, 0], [87.0, 1, 6, 8.0, 2, 1], [60.4, 1, 6, 8.0, 2, 1], [73.0, 0, 6, 8.0, 2, 1], [12, 3, 7, 8.0, 2, 1]],
      bays   = [[28.0, 1, 12, 3.6]],
      chims  = [[21.2, 12, 31.8], [56.0, 12, 25.7]],
      plat   = [-6, 112.0, 12, 0.6],
      rooms  = [[0.0, 20.5, 4], [20.5, 16.5, 1], [37.0, 17.5, 0]]);
