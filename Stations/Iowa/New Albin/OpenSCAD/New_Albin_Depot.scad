// =====================================================================
//  MILWAUKEE ROAD - NEW ALBIN, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown.
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size (worked out by eye from one small photograph); the far end, the town side and the rooms guessed.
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
bay_roof(28, 28, 9.5, 3, 11.3);
depot(blocks = [[0, 48, 0, 28, 21.6, 0.55, 1, 2.6, 0], [23, 10, 14, 14, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[43, 1, 2.8, 6.3, 3.9], [14, 1, 2.8, 6.3, 3.9], [6, 1, 2.8, 6.3, 3.9], [43, 1, 2.8, 5, 14], [34, 1, 2.8, 5, 14], [25, 1, 2.8, 5, 14], [16, 1, 2.8, 5, 14], [7, 1, 2.8, 5, 14], [42, 0, 2.8, 6.3, 3.9], [42, 0, 2.8, 5, 14], [30, 0, 2.8, 6.3, 3.9], [30, 0, 2.8, 5, 14], [18, 0, 2.8, 6.3, 3.9], [18, 0, 2.8, 5, 14], [6, 0, 2.8, 6.3, 3.9], [6, 0, 2.8, 5, 14], [4, 3, 2.8, 6.3, 3.9], [11, 3, 2.8, 6.3, 3.9], [24, 3, 2.8, 6.3, 3.9], [4, 3, 2.8, 5, 14], [10, 3, 2.8, 5, 14], [16, 3, 2.8, 5, 14], [24, 3, 2.8, 5, 14], [8, 2, 2.8, 5, 14], [20, 2, 2.8, 5, 14]],
      doors  = [[17.5, 3, 3, 7.4, 0], [36, 1, 3, 7.4, 0], [20, 1, 3, 7.4, 0], [14, 2, 6, 7.7, 2]],
      bays   = [[28, 1, 9.5, 3, 1]],
      chims  = [[23, 14, 33]],
      plat   = [-6, 60, 12, 0.5],
      rooms  = [[0, 22.5, 3], [22.5, 10.5, 1], [33, 15, 0]]);
