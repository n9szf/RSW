// =====================================================================
//  MILWAUKEE ROAD - SCRANTON, ND DEPOT (about 1907-08 (town founded 1907 on the Pacific Extension; MPL lists Scranton under the 1902 standard 24x60 plan))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: CM&StP standard 24' x 60' depot, J. U. Nettenstrom, 'Album of Depot Plans' (MPL plan dated 1902)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 60 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 60.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [5.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [46.0, 1, 8, 8, 2], [46.0, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[26.0, 1, 10, 3]],
      chims  = [[12.0, 12.0, 22.1], [26.0, 12.0, 22.1]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 20.0, 0], [20.0, 12.0, 1], [32.0, 28.0, 3]]);
