// =====================================================================
//  MILWAUKEE ROAD - VAN HORNE, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: about 1881-82 (drawn for the Marion extension).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: places of the windows on the long sides (there is no drawing of them); on the plan a wall runs lengthwise between the ladies' and gents' waiting rooms, drawn here as one room; the freight floor was higher than the platform; upright boards on the upper floor and the gable trim left off; upstairs rooms not drawn.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(85.6, 32, 10.8, 2, 11.3);
depot(blocks = [[80, 35, 0, 32, 23.05, 0.48, 1, 2.4, 0], [0, 80, 0, 32, 12.85, 0.52, 1, 2.6, 0], [80, 11.5, 18, 14, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[110.5, 1, 3.3, 6.6, 3.8], [96.5, 1, 3.3, 6.6, 3.8], [108, 0, 3.3, 6.6, 3.8], [98, 0, 3.3, 6.6, 3.8], [82, 0, 2.6, 6.6, 3.8], [5.4, 3, 3.3, 6.6, 3.8], [19.3, 3, 3.3, 6.6, 3.8], [26.3, 3, 3.3, 6.6, 3.8], [5.4, 3, 3.3, 6, 14.8], [12.4, 3, 3.3, 6, 14.8], [19.3, 3, 3.3, 6, 14.8], [26.3, 3, 3.3, 6, 14.8], [105.9, 1, 3.3, 6, 14.8], [88, 1, 3.3, 6, 14.8], [23.3, 2, 2.4, 2.6, 19.6]],
      doors  = [[105, 1, 3.2, 7.6, 0], [12.4, 3, 3.2, 7.6, 0], [67.5, 1, 7.3, 7.7, 2, 1], [44.1, 1, 7.3, 7.7, 2, 1], [20, 1, 7.4, 7.7, 2, 1], [68, 0, 7.3, 7.7, 2, 1], [44, 0, 7.3, 7.7, 2, 1], [20, 0, 7.4, 7.7, 2, 1]],
      bays   = [[85.6, 1, 10.8, 2, 2]],
      chims  = [[92, 16, 34.5]],
      plat   = [-15, 140, 14, 0.6],
      rooms  = [[0, 11, 1], [11, 24, 0]]);
