// =====================================================================
//  MILWAUKEE ROAD - HASTINGS, MINN. DEPOT (1884, ALTERED 1909)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: brick depot; ICC valuation record (MPL 7418, 1921 photo) gives built 1884, altered 1909; west2k gives 1890, replacing the 1868 Hastings & Dakota frame union depot on the same site; 500 E. 2nd St.
//  ESTIMATE: all sizes (26 x 90), plate 13, hip roof 7 in 12 with 3 ft eaves, bay, openings; RSW default trim, brick body. Not checked against the 1921 ICC photo yet.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 90, 0, 26, 13, 0.58, 0, 3, 2]],
      pavs   = [],
      wins   = [[8, 0, 3, 6, 3.5], [16, 0, 3, 6, 3.5], [26, 0, 3, 6, 3.5], [34, 0, 3, 6, 3.5], [44, 0, 3, 6, 3.5], [8, 1, 3, 6, 3.5], [16, 1, 3, 6, 3.5], [26, 1, 3, 6, 3.5], [34, 1, 3, 6, 3.5], [44, 1, 3, 6, 3.5], [9, 2, 3, 6, 3.5], [17, 2, 3, 6, 3.5]],
      doors  = [[21, 1, 3.5, 8, 0], [21, 0, 3.5, 8, 0], [60, 1, 6, 8, 1], [75, 1, 7, 8, 2], [68, 0, 7, 8, 2]],
      bays   = [[34, 1, 10, 3]],
      chims  = [[26, 13, 24], [60, 13, 24]],
      plat   = [-6, 102, 12, 0.4]);
