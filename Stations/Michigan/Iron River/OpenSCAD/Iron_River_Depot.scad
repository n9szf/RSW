// =====================================================================
//  MILWAUKEE ROAD - IRON RIVER, MI DEPOT (1913 (NRHP significant years 1913 and 1914))
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee built the depot in 1913 when it extended a branch into Iron River [Iron Mountain Daily News 2017 (web); Wikipedia (web)]; Milwaukee reached Iron River from Crystal Falls 1913-14, on a tall viaduct over the river valley and the C&NW [michiganrailroads.com (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: order from the NRHP description (porch, waiting room, agent's office in the middle, freight room); lengths ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 70, 0, 24, 13, 0.4, 0, 2.5, 2]],
      pavs   = [[-16, 16, 0, 24, 11, 0.4, 0, 2, 3, 2]],
      wins   = [[6.48, 0, 2.8, 5.5, 3.0], [6.48, 1, 2.8, 5.5, 3.0], [17.52, 0, 2.8, 5.5, 3.0], [17.52, 1, 2.8, 5.5, 3.0], [31.0, 0, 2.8, 5.5, 3.0], [31.0, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[12.0, 1, 3.5, 8, 0], [12.0, 0, 3.5, 8, 0], [54.0, 1, 8, 8, 2], [54.0, 0, 8, 8, 2]],
      bays   = [],
      chims  = [[31.0, 12.0, 20.8], [12.0, 12.0, 20.8]],
      plat   = [-24, 102, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 14, 1], [38, 32, 3]]);
