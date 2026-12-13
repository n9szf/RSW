// =====================================================================
//  MILWAUKEE ROAD - WABASHA, MINN. PASSENGER DEPOT (1905)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: passenger depot drawn by J. U. Nettenstrom, B&B Dept., 1905 (MPL 6228, elevations and floor plan) after the earlier depot burned (Weekly Telegram 18 Jul 1905); torn down 1981 (west2k); SW end of Campbell Ave.
//  ESTIMATE: everything: 24 x 80 frame, plate 12, hip roof 7 in 12 with 2.5 ft eaves, bay, freight room 24 ft at the east end, openings; RSW default colours. Not checked against MPL 6228 or the 1918 ICC photo (MPL 7404).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 80, 0, 24, 12, 0.58, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [24, 0, 2.8, 5.5, 4.0], [32, 0, 2.8, 5.5, 4.0], [44, 0, 2.8, 5.5, 4.0], [50, 0, 2.8, 5.5, 4.0], [6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [24, 1, 2.8, 5.5, 4.0], [44, 1, 2.8, 5.5, 4.0], [50, 1, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [16, 2, 2.8, 5.5, 4.0]],
      doors  = [[19, 1, 3.5, 8, 0], [19, 0, 3.5, 8, 0], [66, 1, 7, 8, 2], [66, 0, 7, 8, 2]],
      bays   = [[34, 1, 10, 3]],
      chims  = [[30, 12, 22]],
      plat   = [-6, 92, 12, 0.4]);
