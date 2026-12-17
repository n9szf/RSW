// =====================================================================
//  MILWAUKEE ROAD - ALGONA, IA DEPOT (unknown (line reached Algona 1870; date of the depot in the )
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: The railroad from McGregor reached Algona in 1870 and halted there for several years [History of Kossuth County, Iowa (1913), part 60 (web)]; The Chicago, Milwaukee & St. Paul took over the land grant and extended the line west from Algona to Sheldon in 1878 [History of Kossuth County, Iowa (1913), 
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.94, 0, 2.8, 5.5, 3.0], [5.94, 1, 2.8, 5.5, 3.0], [16.06, 0, 2.8, 5.5, 3.0], [16.06, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [39.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [39.0, 1, 5, 8, 1], [54.0, 1, 8, 8, 2], [54.0, 0, 8, 8, 2]],
      bays   = [[28, 1, 10, 3]],
      chims  = [[28.0, 12.0, 22.6], [11.0, 12.0, 22.6]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 10, 2], [44, 20, 3]]);
