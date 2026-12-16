// =====================================================================
//  MILWAUKEE ROAD - MENOMINEE, MI DEPOT (1903 (opened 7 Dec 1903), architect J. U. Nettenstrom)
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: opened 7 Dec 1903 after the 1885 depot burned on 24 Oct 1903; architect J. U. Nettenstrom (NRHP 82002852); one storey frame, clapboard and vertical siding on a concrete foundation; gabled roof with wide eaves on metal brackets; hip-roofed open waiting shelter with Doric columns at one end; about 2,000 sq ft plus 500 sq ft of shelter; NRHP 1982; stands at 219 W 4th Ave.
//  ERA: as built 1903.
//  ESTIMATE: size 24 x 84, plate 13 ft, shelter 20 x 24 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (about 2,000 sq ft per Wikipedia):
//   women's waiting room 0-24 ft, agent's office 24-36 ft, waiting room 36-62 ft, baggage and express 62-84 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 84, 0, 24, 13, 0.5, 1, 4, 0]],
      pavs   = [[84, 20, -2, 28, 11, 0.5, 0, 2, 4, 3]],
      wins   = [[10.0, 0, 2.8, 5.5, 3.0], [10.0, 1, 2.8, 5.5, 3.0], [18.0, 0, 2.8, 5.5, 3.0], [18.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [46.5, 0, 2.8, 5.5, 3.0], [46.5, 1, 2.8, 5.5, 3.0], [55.5, 0, 2.8, 5.5, 3.0], [55.5, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [7.2, 3, 2.8, 4.5, 3.5], [16.8, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [40, 1, 3.5, 8, 0], [40, 0, 3.5, 8, 0], [73.0, 0, 6, 8, 2], [73.0, 1, 6, 8, 2]],
      bays   = [[30.0, 1, 9, 3]],
      chims  = [[12.0, 12.0, 22.0], [30.0, 12.0, 22.0]],
      plat   = [-8, 120, 12, 0.4],
      rooms  = [[0, 24, 4], [24, 12, 1], [36, 26, 0], [62, 22, 2]]);
