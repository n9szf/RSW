// =====================================================================
//  MILWAUKEE ROAD - ADEL, IA DEPOT (1906)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Des Moines, Adel & Western narrow gauge opened Waukee-Adel 15 Oct 1878 [TrailLink trail history (web)]; Line became Des Moines North-Western 1880, Wabash 1881, Des Moines Northern & Western 1891 (standard gauged); Milwaukee control 1899 [TrailLink (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE, copied from the Jefferson model (Jefferson is said to be almost identical to Adel).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 66, 0, 24.5, 13, 0.55, 0, 3, 0], [19, 14, 0, 24.5, 13, 0.7, 2, 3, 0]],
      pavs   = [[-27.5, 27.5, 0, 24.5, 12, 0.55, 0, 3, 4, 2]],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [5.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [36.0, 1, 2.8, 5.5, 3.0], [44.0, 0, 2.8, 5.5, 3.0], [44.0, 1, 2.8, 5.5, 3.0], [7.35, 2, 2.8, 5.5, 3.0], [17.15, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [40.0, 1, 3.5, 8, 0], [40.0, 0, 3.5, 8, 0], [57.0, 1, 6, 8, 1], [57.0, 0, 6, 8, 1]],
      bays   = [[26.0, 1, 10, 3], [26.0, 0, 10, 3]],
      chims  = [[26.0, 12.25, 22.74], [10.0, 12.25, 22.74]],
      plat   = [-35.5, 109.5, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 16, 4], [48, 18, 2]]);
