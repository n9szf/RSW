// =====================================================================
//  MILWAUKEE ROAD - LANARK, ILL. DEPOT
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Western Union RR (Racine - Savanna) station, later the D&I Division main line; stood east of Broad St between the main line and a siding; train-order office with a two-blade semaphore by 1964; standing 1978, gone today (photos c.1910, 1939 aerial, 1964, 1970, 1978 on the towns-and-nature blog).
//  ESTIMATE: built year, all sizes (24 x 60), frame, plate 12, gable roof 8 in 12, bay, openings; RSW default colours; semaphore not drawn.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 60, 0, 24, 12, 0.67, 1, 2, 0]],
      pavs   = [],
      wins   = [[6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [24, 0, 2.8, 5.5, 4.0], [6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [24, 1, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [16, 2, 2.8, 5.5, 4.0]],
      doors  = [[19, 1, 3.5, 8, 0], [19, 0, 3.5, 8, 0], [45, 1, 7, 8, 2], [45, 0, 7, 8, 2]],
      bays   = [[28, 1, 9, 3]],
      chims  = [[28, 12, 21]],
      plat   = [-6, 72, 10, 0.4]);
