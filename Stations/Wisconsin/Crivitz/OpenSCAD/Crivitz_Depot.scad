// =====================================================================
//  MILWAUKEE ROAD - CRIVITZ (ELLIS JUNCTION), WIS. DEPOT (ABOUT 1883)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: frame depot at the junction of the Milwaukee & Northern main line and its Menominee branch (built 1883-84, the town was Ellis Junction); still stands beside the E&LS yard at Hall Ave (photos 2014, 2021).
//  ESTIMATE: all sizes (24 x 70), plate 12, gable roof 8 in 12 with 2 ft eaves, bay, freight room 30 ft at the north end, openings; RSW default colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 70, 0, 24, 12, 0.67, 1, 2, 0]],
      pavs   = [],
      wins   = [[6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [24, 0, 2.8, 5.5, 4.0], [32, 0, 2.8, 5.5, 4.0], [6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [24, 1, 2.8, 5.5, 4.0], [32, 1, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [16, 2, 2.8, 5.5, 4.0]],
      doors  = [[19, 1, 3.5, 8, 0], [19, 0, 3.5, 8, 0], [52, 1, 7, 8, 2], [52, 0, 7, 8, 2]],
      bays   = [[28, 1, 9, 3]],
      chims  = [[30, 12, 21]],
      plat   = [-6, 82, 10, 0.4]);
