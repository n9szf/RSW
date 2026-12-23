// =====================================================================
//  MILWAUKEE ROAD - COLOGNE, MN DEPOT (first depot 1872 (Carver County Historical Society))
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown; MPL 7430 depot photo to see
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  PHOTO (Carver County Historical Society, email 22 Dec 2026, date of picture not given): one-storey
//   frame depot, narrow clapboard siding, light paint, gable roof with the ridge along the track
//   (pitch about 6.5 in 12 - fits 0.55), short eaves; the x-max (waiting-room) end has THREE 2-over-2
//   windows (were one), the COLOGNE name board and a Railway Express Agency sign; train-order signal
//   at the track-side corner of that end; no chimney near that end (the one at x 41.6 removed).
//   End width by window count scales to about 22-24 ft - 24 kept.
//  ESTIMATE: length 48 ft, width 24 ft, plate 12.5 ft, the other openings, room lengths, colours (light gray kept).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 48, 0, 24, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[26.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [40.0, 1, 2.8, 5.5, 3.0], [44.8, 0, 2.8, 5.5, 3.0], [44.8, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [5.0, 3, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 5.5, 3.0], [19.0, 3, 2.8, 5.5, 3.0]],   // x-max end: three windows (CCHS photo)
      doors  = [[10.0, 1, 8, 8, 2], [10.0, 0, 8, 8, 2], [35.5, 1, 3.5, 8, 0], [35.5, 0, 3.5, 8, 0]],
      bays   = [[26.0, 1, 8, 3]],
      chims  = [[26.0, 12.0, 21.6]],   // ESTIMATE; none near the x-max end (CCHS photo)
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0.0, 20.0, 3], [20.0, 12.0, 1], [32.0, 16.0, 0]]);
