// =====================================================================
//  MILWAUKEE ROAD - SEYMOUR, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14818 (Iowa Heritage) https://www.iowaheritage.org/items/show/14818.
//  Rev 1 is kept as Notes/Seymour_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours; the photograph is of the older two-storey depot, not the small shelter that stood there in 1980.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#8E4A36";
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
// the sloping roof over the office bay
module bay_roof(x, y, w, d, z) if (DEPOT_ROOF) paint("roof") hull() { fbox(x - w / 2 - 0.5, y, z, w + 1, 0.1, 0.3); f = w - 1.4 * d;
    fbox(x - f / 2 - 0.7, y + d + 0.5, z, f + 1.4, 0.1, 0.3); fbox(x - w / 2, y, z + 0.45 * d, w, 0.1, 0.3); }
bay_roof(36.1, 24, 12, 3.5, 11.3);
depot(blocks = [[30, 30, 0, 24, 21.2, 0.667, 1, 3.3, 0], [0, 30, 0, 24, 13.3, 0.48, 1, 4.2, 0], [29.6, 13, 12, 12, 11.6, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[53.32, 1, 2.8, 6.5, 4.3], [52.81, 0, 2.8, 6.5, 4.3], [36.88, 0, 2.8, 6.5, 4.3], [7, 3, 2.8, 6.5, 4.3], [17, 3, 2.8, 6.5, 4.3], [53.32, 0, 2.8, 4, 13.9], [53.32, 1, 2.8, 4, 13.9], [45.1, 0, 2.8, 4, 13.9], [45.1, 1, 2.8, 4, 13.9], [36.06, 0, 2.8, 4, 13.9], [36.06, 1, 2.8, 4, 13.9], [7, 3, 2.8, 4, 13.9], [17, 3, 2.8, 4, 13.9]],
      doors  = [[44.7, 1, 3, 7.4, 0], [33.29, 0, 3, 7.4, 0], [14.2, 1, 6, 8, 2, 1], [12, 2, 6, 8, 2, 1]],
      bays   = [[36.1, 1, 12, 3.5, 2]],
      chims  = [[41.6, 12, 32.6]],
      plat   = [-12, 78, 14, 0.6],
      rooms  = [[0, 11.6, 1], [11.6, 18.4, 0]]);
