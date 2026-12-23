// =====================================================================
//  MILWAUKEE ROAD - LAKEFIELD, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1879 (first station).
//  Plan: none found for this town; stand-in: the company's 28 x 70 ft plan used at Guttenberg, Iowa (album sheet 10).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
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
