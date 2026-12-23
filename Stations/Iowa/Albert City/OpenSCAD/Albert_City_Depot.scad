// =====================================================================
//  MILWAUKEE ROAD - ALBERT CITY, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; the photograph closely matches the company's 24 x 60 ft depot with rooms upstairs of January 1900 (album sheets 14 and 15), used as the plan.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12565 (Iowa Heritage) https://www.iowaheritage.org/items/show/12565.
//  Rev 1 is kept as Notes/Albert_City_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 29.2, 0, 24, 22.12, 0.7, 1, 2.6, 0], [-0, 11.4, 12, 12, 21.8, 1.2, 2, 1.2, 4], [-30.8, 30.8, 0, 24, 13, 0.65, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[23, 1, 3, 6.1, 4.1], [23, 0, 3, 6.1, 4.1], [7.2, 0, 3, 6.1, 4.1], [23.2, 1, 3, 4.4, 14.7], [14.7, 1, 3, 4.4, 14.7], [23.2, 0, 3, 4.4, 14.7], [14.7, 0, 3, 4.4, 14.7], [6.2, 0, 3, 4.4, 14.7], [7, 3, 3, 6.1, 4.1], [7, 3, 3, 4.4, 14.7], [17, 3, 3, 6.1, 4.1], [17, 3, 3, 4.4, 14.7]],
      doors  = [[14.7, 1, 3, 7.3, 0], [18.2, 0, 3, 7.3, 0], [-15.8, 1, 6, 7.6, 2, 2], [-15.8, 0, 6, 7.6, 2, 2]],
      bays   = [[5.7, 1, 10, 3]],
      chims  = [[11.2, 12, 34.02]],
      plat   = [-36.8, 72, 12, 0.6],
      rooms  = [[0, 11.2, 1], [11.2, 18, 0]]);
