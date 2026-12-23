// =====================================================================
//  MILWAUKEE ROAD - MORAVIA, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12368 (Iowa Heritage) https://www.iowaheritage.org/items/show/12368.
//  Rev 1 is kept as Notes/Moravia_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 2.6;   // the roof runs this far past the end walls (ESTIMATE)
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(21, 24, 10, 3, 11.3);
depot(blocks = [[0, 42, 0, 24, 21.67, 0.56, 1, 2.8, 0], [14.5, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[38, 1, 2.8, 6.3, 3.9], [7, 1, 2.8, 6.3, 3.9], [36.12, 0, 2.8, 5, 14], [36.12, 1, 2.8, 5, 14], [25.2, 0, 2.8, 5, 14], [25.2, 1, 2.8, 5, 14], [14.28, 0, 2.8, 5, 14], [14.28, 1, 2.8, 5, 14], [5.04, 0, 2.8, 5, 14], [5.04, 1, 2.8, 5, 14], [36.12, 0, 2.8, 6.3, 3.9], [25.2, 0, 2.8, 6.3, 3.9], [5.04, 0, 2.8, 6.3, 3.9], [6.48, 3, 2.8, 6.3, 3.9], [6.48, 3, 2.8, 5, 14], [17.52, 3, 2.8, 6.3, 3.9], [17.52, 3, 2.8, 5, 14], [7.2, 2, 2.8, 5, 14], [16.8, 2, 2.8, 5, 14]],
      doors  = [[30.66, 1, 3, 7.4, 0], [12, 2, 6, 7.7, 2], [14.28, 0, 3, 7.4, 0]],
      bays   = [[21, 1, 10, 3, 1]],
      chims  = [[24.36, 12, 31.72]],
      plat   = [-8, 56, 12, 0.5],
      rooms  = [[0, 15, 3], [15, 12, 1], [27, 15, 0]]);
