// =====================================================================
//  MILWAUKEE ROAD - LAKE ANDES, SD DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: drawing 9881, "24 x 60 ft Passenger and Freight Depot, Type 1900", May 1900, which names Lake Andes and Tabor (MPL MilwRoad 7677).
//  Source: MPL MilwRoad 7677, drawing 9881, "24 x 60 ft Passenger and Freight Depot, Type 1900", May 1900, which names Lake Andes and Tabor (company drawing, private reference).
//  Rev 1 is kept as Notes/Lake_Andes_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: ridge cresting, finials, the band of upright boards between the floors and the fancy gable trim left off; upstairs rooms not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3.5;   // the roof runs this far past the end walls (drawing)
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(36.9, 24, 12, 3.5, 11.3);
depot(blocks = [[30.8, 29.2, 0, 24, 21.2, 0.667, 1, 3.3, 0], [0, 30.8, 0, 24, 13.3, 0.48, 1, 4.2, 0], [30.4, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[53.5, 1, 2.8, 6.5, 4.3], [53, 0, 2.8, 6.5, 4.3], [37.5, 0, 2.8, 6.5, 4.3], [7, 3, 2.8, 6.5, 4.3], [17, 3, 2.8, 6.5, 4.3], [53.5, 0, 2.8, 4, 13.9], [53.5, 1, 2.8, 4, 13.9], [45.5, 0, 2.8, 4, 13.9], [45.5, 1, 2.8, 4, 13.9], [36.7, 0, 2.8, 4, 13.9], [36.7, 1, 2.8, 4, 13.9], [7, 3, 2.8, 4, 13.9], [17, 3, 2.8, 4, 13.9], [7, 2, 2.8, 2, 17.7], [17, 2, 2.8, 2, 17.7]],
      doors  = [[45.5, 1, 3, 7.4, 0], [34, 0, 3, 7.4, 0], [15, 1, 6, 8, 2, 1], [12, 2, 6, 8, 2, 1]],
      bays   = [[36.9, 1, 12, 3.5, 2]],
      chims  = [[42.4, 12, 32.6]],
      plat   = [-12, 78, 14, 0.6],
      rooms  = [[-0, 11.6, 1], [11.6, 17.6, 0]]);
