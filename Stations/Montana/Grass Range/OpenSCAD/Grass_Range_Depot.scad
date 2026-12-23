// =====================================================================
//  MILWAUKEE ROAD - GRASS RANGE, MT DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: drawing WA-1461, Class A 1910 depot with living rooms, used at Plevna and Grass Range (MPL MilwRoad 9027).
//  Source: MPL MilwRoad 9027, drawing WA-1461, Class A 1910 depot with living rooms, used at Plevna and Grass Range (company drawing, private reference).
//  Rev 1 is kept as Notes/Grass_Range_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: length: the drawing gives the passenger end as 48 ft and the freight end as 40 ft "standard length", but Plevna's own may differ; the office bay is square on the drawing and slanted here; the band of upright boards left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 4.9;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 88, 0, 24, 14.4, 0.5, 1, 6, 0]],
      pavs   = [],
      wins   = [[82.5, 1, 2.8, 6.4, 4.1], [52.2, 1, 2.8, 6.4, 4.1], [44, 1, 2.8, 6.4, 4.1], [82.5, 0, 2.8, 6.4, 4.1], [74, 0, 2.8, 6.4, 4.1], [63, 0, 2.8, 6.4, 4.1], [52.5, 0, 2.8, 6.4, 4.1], [7.5, 3, 2.8, 6.4, 4.1], [16.5, 3, 2.8, 6.4, 4.1], [12, 2, 6.3, 2.3, 8]],
      doors  = [[73.7, 1, 3, 7.4, 0], [20, 1, 5.7, 7.7, 1], [42, 0, 3, 7.4, 0], [20, 0, 5.7, 7.7, 1]],
      bays   = [[62.7, 1, 11, 3]],
      chims  = [[69, 12, 23.8], [45, 12, 23.8]],
      plat   = [-6, 100, 16, 0.6],
      rooms  = [[0, 40, 3], [40, 16.6, 5], [56.6, 12.4, 1], [69, 19, 0]]);
