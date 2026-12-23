// =====================================================================
//  MILWAUKEE ROAD - PLEVNA, MT DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1910-1916 (Class A depot of 1910, drawing WA-1461).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: length: the drawing gives the passenger end as 48 ft and the freight end as 40 ft "standard length", but Plevna's own may differ; the office bay is square on the drawing and slanted here; the band of upright boards left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 4.9;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 88, 0, 24, 14.6, 0.5, 1, 6, 0]],
      pavs   = [],
      wins   = [[82.5, 1, 2.8, 6.4, 4.1], [52.2, 1, 2.8, 6.4, 4.1], [44, 1, 2.8, 6.4, 4.1], [82.5, 0, 2.8, 6.4, 4.1], [74, 0, 2.8, 6.4, 4.1], [63, 0, 2.8, 6.4, 4.1], [52.5, 0, 2.8, 6.4, 4.1], [7.5, 3, 2.8, 6.4, 4.1], [16.5, 3, 2.8, 6.4, 4.1], [12, 2, 6.3, 2.3, 8]],
      doors  = [[73.7, 1, 3, 7.4, 0], [20, 1, 5.7, 7.7, 1], [42, 0, 3, 7.4, 0], [20, 0, 5.7, 7.7, 1]],
      bays   = [[62.7, 1, 11, 3]],
      chims  = [[69, 12, 23.8], [45, 12, 23.8]],
      plat   = [-6, 100, 16, 0.6],
      rooms  = [[0, 40, 3], [40, 16.6, 5], [56.6, 12.4, 1], [69, 19, 0]]);
