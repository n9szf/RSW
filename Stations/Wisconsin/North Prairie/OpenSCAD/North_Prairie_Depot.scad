// =====================================================================
//  MILWAUKEE ROAD - NORTH PRAIRIE, WI DEPOT (1883 (AHI record); first station 1852 when the Milwaukee & M)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee & Mississippi Railroad built a station at North Prairie in 1852 [Encyclopedia of Milwaukee, emke.uwm.edu (web)]; Depot at 132 Main St, wood, 'Astylistic Utilitarian', built 1883, surveyed 1979 as 'North Prairie RR Depot (Storage)' [Wisconsin AHI HI8353]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 50, 0, 22, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.4, 0, 2.8, 5.5, 3.0], [5.4, 1, 2.8, 5.5, 3.0], [14.6, 0, 2.8, 5.5, 3.0], [14.6, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [6.6, 2, 2.8, 5.5, 3.0], [15.4, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [40.0, 1, 8, 8, 2], [40.0, 0, 8, 8, 2]],
      bays   = [[25, 1, 10, 3]],
      chims  = [[25.0, 11.0, 21.6], [10.0, 11.0, 21.6]],
      plat   = [-8, 66, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 10, 1], [30, 20, 3]]);
