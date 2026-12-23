// =====================================================================
//  MILWAUKEE ROAD - HARPERS FERRY, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown.
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls (photograph or usual practice; ESTIMATE)
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(23.9, 24, 12, 3.5, 11.3);
depot(blocks = [[0, 30, 0, 24, 21.2, 0.667, 1, 3.3, 0], [30, 44, 0, 24, 13.3, 0.48, 1, 4.2, 0], [17.4, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[6.68, 1, 2.8, 6.5, 4.3], [7.19, 0, 2.8, 6.5, 4.3], [23.12, 0, 2.8, 6.5, 4.3], [7, 2, 2.8, 6.5, 4.3], [17, 2, 2.8, 6.5, 4.3], [6.68, 0, 2.8, 4, 13.9], [6.68, 1, 2.8, 4, 13.9], [14.9, 0, 2.8, 4, 13.9], [14.9, 1, 2.8, 4, 13.9], [23.94, 0, 2.8, 4, 13.9], [23.94, 1, 2.8, 4, 13.9], [7, 2, 2.8, 4, 13.9], [17, 2, 2.8, 4, 13.9]],
      doors  = [[15.3, 1, 3, 7.4, 0], [26.71, 0, 3, 7.4, 0], [45.4, 1, 6, 8, 2, 1], [64.32, 1, 6, 8, 2, 1], [12, 3, 6, 8, 2, 1]],
      bays   = [[23.9, 1, 12, 3.5, 2]],
      chims  = [[18.4, 12, 32.6]],
      plat   = [-6, 92, 14, 0.6],
      rooms  = [[0, 18.4, 0], [18.4, 11.6, 1]]);
