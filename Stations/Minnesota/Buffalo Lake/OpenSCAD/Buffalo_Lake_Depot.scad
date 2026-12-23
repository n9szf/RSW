// =====================================================================
//  MILWAUKEE ROAD - BUFFALO LAKE, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown (standing in 1918).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: sizes taken from the similar Type 1900 plan, since the photograph gives none; the town side is guessed; the open trusswork in the gable left off.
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
bay_roof(23.1, 24, 12, 3.5, 11.3);
depot(blocks = [[0, 29.2, 0, 24, 21.2, 0.667, 1, 3.3, 0], [29.2, 30.8, 0, 24, 13.92, 0.48, 1, 4.2, 0], [16.6, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[7, 0, 2.8, 6.5, 4.3], [22.5, 0, 2.8, 6.5, 4.3], [7, 2, 2.8, 6.5, 4.3], [17, 2, 2.8, 6.5, 4.3], [6.5, 0, 2.8, 4, 13.9], [6.5, 1, 2.8, 4, 13.9], [14.5, 0, 2.8, 4, 13.9], [14.5, 1, 2.8, 4, 13.9], [23.3, 0, 2.8, 4, 13.9], [23.3, 1, 2.8, 4, 13.9], [7, 2, 2.8, 4, 13.9], [17, 2, 2.8, 4, 13.9], [35.2, 1, 2.8, 6.5, 4.3, 1]],
      doors  = [[14.5, 1, 3, 7.4, 0], [26, 0, 3, 7.4, 0], [45, 1, 6, 8, 2, 1], [12, 3, 6, 8, 2, 1]],
      bays   = [[23.1, 1, 12, 3.5, 2]],
      chims  = [[17.6, 12, 32.6]],
      plat   = [-6, 78, 14, 0.6],
      rooms  = [[0, 17.6, 0], [17.6, 11.6, 1]]);
