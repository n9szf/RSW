// =====================================================================
//  MILWAUKEE ROAD - CANNON FALLS, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: unknown.
//  Plan: none found for this town; stand-in: the company's 24 x 95 ft plan used at Coon Rapids, Iowa (album sheet 19).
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
module high_platform() paint("platform") { fbox(-12.0, 0, 0, 12, 24, 3.5); fbox(-12.0, -6, 0, 37, 6.5, 3.5); }
high_platform();
depot(blocks = [[0.0, 95, 0, 24, 14.85, 0.55, 0, 6.7, 0]],
      pavs   = [],
      wins   = [[90.1, 1, 3, 5.9, 3.75], [63.6, 1, 3, 5.9, 3.75], [51.1, 1, 3, 5.9, 3.75], [86.4, 0, 3, 5.9, 3.75], [72.1, 0, 3, 5.9, 3.75], [51.0, 0, 3, 5.9, 3.75]],
      doors  = [[82.0, 1, 3, 7.45, 0], [57.6, 1, 3, 7.45, 0], [40.7, 1, 5.5, 8.0, 2], [27.7, 1, 6, 8.0, 2], [61.5, 0, 3, 7.45, 0], [38.5, 0, 6, 8.0, 2], [9.2, 2, 6, 8.0, 2]],
      bays   = [[72.9, 1, 8.8, 3]],
      chims  = [[77.0, 12, 24.4]],
      plat   = [-6, 107.0, 12, 0.6],
      rooms  = [[0.0, 48.7, 3], [48.7, 17.5, 4], [66.2, 11.3, 1], [77.5, 17.5, 0]]);
