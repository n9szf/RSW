// =====================================================================
//  MILWAUKEE ROAD - OXFORD JUNCTION, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown (standing in 1920).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size and all the rooms (worked out by eye from the 1920 photograph); the town side and the end away from the camera.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(41.5, 27, 16, 4.6, 13.9);
depot(blocks = [[0, 31, 0, 20, 13.9, 0.55, 1, 3.4, 0], [31, 21, 0, 27, 14.2, 0.62, 2, 3.4, 0]],
      pavs   = [],
      wins   = [[21, 1, 2.8, 6.3, 3.9], [6, 1, 2.8, 6.3, 3.9], [10, 2, 2.6, 5, 4.6], [24, 0, 2.8, 6.3, 3.9], [12, 0, 2.8, 6.3, 3.9], [47, 0, 2.8, 6.3, 3.9, 1], [36, 0, 2.8, 6.3, 3.9, 1], [8, 3, 2.8, 6.3, 3.9, 1], [21, 3, 2.8, 6.3, 3.9, 1]],
      doors  = [[26, 1, 3, 7.4, 0], [13.5, 1, 3.4, 7.4, 0]],
      bays   = [[41.5, 1, 16, 4.6, 1]],
      chims  = [[39, 13.5, 25.5], [3, 10, 23], [16, 10, 22.5]],
      plat   = [-8, 66, 14, 0.5],
      rooms  = [[0, 17, 2], [17, 14, 0]]);
