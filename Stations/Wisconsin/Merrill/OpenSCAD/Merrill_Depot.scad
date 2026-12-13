// =====================================================================
//  MILWAUKEE ROAD - MERRILL, WIS. PASSENGER STATION (ABOUT 1901, FROST & GRANGER)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: passenger station drawn by Frost & Granger, Chicago, about 1901 (MPL 7743-7746: track, town and end elevations, section); line reached Merrill 18 May 1885 with no depot at first. Wisconsin AHI 21773 records a former depot at about 305 E. 3rd St, Craftsman, board and batten, wide bracketed eaves (railroad not named).
//  ESTIMATE: everything: 26 x 80, one storey, plate 12, hip roof 7 in 12 with 3 ft bracketed eaves, bay, openings; drawn frame per AHI 21773, which may not be this building; RSW default colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 80, 0, 26, 12, 0.58, 0, 3, 0]],
      pavs   = [],
      wins   = [[6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [26, 0, 2.8, 5.5, 4.0], [34, 0, 2.8, 5.5, 4.0], [46, 0, 2.8, 5.5, 4.0], [54, 0, 2.8, 5.5, 4.0], [6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [46, 1, 2.8, 5.5, 4.0], [54, 1, 2.8, 5.5, 4.0], [9, 2, 2.8, 5.5, 4.0], [17, 2, 2.8, 5.5, 4.0]],
      doors  = [[20, 1, 3.5, 8, 0], [20, 0, 3.5, 8, 0], [40, 0, 3.5, 8, 0], [66, 1, 6, 8, 1], [66, 0, 6, 8, 1]],
      bays   = [[32, 1, 10, 3]],
      chims  = [[30, 13, 23]],
      plat   = [-6, 92, 12, 0.4]);
