// =====================================================================
//  MILWAUKEE ROAD - BELLEVUE, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13300 (Iowa Heritage) https://www.iowaheritage.org/items/show/13300.
//  Rev 1 is kept as Notes/Bellevue_Depot_rev1.scad.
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
bay_roof(20, 28, 10, 3, 11.3);
depot(blocks = [[0, 40, 0, 28, 21.67, 0.56, 1, 2.8, 0], [13.5, 13, 14, 14, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[36, 1, 2.8, 6.3, 3.9], [7, 1, 2.8, 6.3, 3.9], [34.4, 0, 2.8, 5, 14], [34.4, 1, 2.8, 5, 14], [24, 0, 2.8, 5, 14], [24, 1, 2.8, 5, 14], [13.6, 0, 2.8, 5, 14], [13.6, 1, 2.8, 5, 14], [4.8, 0, 2.8, 5, 14], [4.8, 1, 2.8, 5, 14], [34.4, 0, 2.8, 6.3, 3.9], [24, 0, 2.8, 6.3, 3.9], [4.8, 0, 2.8, 6.3, 3.9], [7.56, 3, 2.8, 6.3, 3.9], [7.56, 3, 2.8, 5, 14], [20.44, 3, 2.8, 6.3, 3.9], [20.44, 3, 2.8, 5, 14], [8.4, 2, 2.8, 5, 14], [19.6, 2, 2.8, 5, 14]],
      doors  = [[29.2, 1, 3, 7.4, 0], [14, 2, 6, 7.7, 2], [13.6, 0, 3, 7.4, 0]],
      bays   = [[20, 1, 10, 3, 1]],
      chims  = [[23.2, 14, 32.84]],
      plat   = [-8, 54, 12, 0.5],
      rooms  = [[0, 14, 3], [14, 12, 1], [26, 14, 0]]);
