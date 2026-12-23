// =====================================================================
//  MILWAUKEE ROAD - NEW GLARUS, WI DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1887.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: exact places of the openings (the National Register form gives their order, not their positions); wall heights taken from the similar Type 1900 plan; brackets simplified; the later windows and toilets left out.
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
bay_roof(57.6, 24, 12, 3.5, 11.3);
depot(blocks = [[51.5, 38.5, 0, 24, 21.2, 0.667, 1, 3.3, 0], [0, 51.5, 0, 24, 13.3, 0.48, 1, 4.2, 0], [51.1, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[81.43, 1, 2.8, 6.5, 4.3], [80.77, 0, 2.8, 6.5, 4.3], [60.33, 0, 2.8, 6.5, 4.3], [7, 3, 2.8, 6.5, 4.3], [17, 3, 2.8, 6.5, 4.3], [81.43, 0, 2.8, 4, 13.9], [81.43, 1, 2.8, 4, 13.9], [70.88, 0, 2.8, 4, 13.9], [70.88, 1, 2.8, 4, 13.9], [59.28, 0, 2.8, 4, 13.9], [59.28, 1, 2.8, 4, 13.9], [7, 3, 2.8, 4, 13.9], [17, 3, 2.8, 4, 13.9]],
      doors  = [[66.2, 1, 3, 7.4, 0], [55.72, 0, 3, 7.4, 0], [33.48, 1, 6, 8, 2, 1], [11.33, 1, 6, 8, 2, 1], [12, 2, 6, 8, 2, 1]],
      bays   = [[57.6, 1, 12, 3.5, 2]],
      chims  = [[63.1, 12, 32.6]],
      plat   = [-12, 108, 14, 0.6],
      rooms  = [[0, 11.6, 1], [11.6, 26.9, 0]]);
