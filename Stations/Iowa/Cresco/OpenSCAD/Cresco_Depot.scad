// =====================================================================
//  MILWAUKEE ROAD - CRESCO, IA DEPOT (probably about 1912-13 to the 1912 plan (MPL 6255, 1919 album sheet 83) - not confirmed; a depot and a separate freight house were photographed by the ICC in 1918)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: 1919 Album of Depot Plans sheet 83, 'Proposed Passenger Depot, Cresco, Ia.', C.M.&St.P. engineering department, Chicago, 18 Oct 1912 (MPL 6255) - probably built
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: heights (not written on the sheet), pavilion length 26 ft (drawn but not dimensioned), window sizes, colours (default gray); the baggage room block is 32 x 22.5 ft from the sheet.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 32, 0.75, 22.5, 11, 0.5, 0, 2, 0], [32.0, 72.5, 0, 24.0, 13, 0.5, 0, 2.5, 0]],
      pavs   = [[104.5, 26, 0, 24.0, 12, 0.4, 1, 1, 3, 2]],
      wins   = [[37.8, 0, 2.8, 5.5, 3.0], [37.8, 1, 2.8, 5.5, 3.0], [49.2, 0, 2.8, 5.5, 3.0], [49.2, 1, 2.8, 5.5, 3.0], [62.5, 0, 2.8, 5.5, 3.0], [75.8, 0, 2.8, 5.5, 3.0], [75.8, 1, 2.8, 5.5, 3.0], [87.2, 0, 2.8, 5.5, 3.0], [87.2, 1, 2.8, 5.5, 3.0], [98.8, 0, 2.8, 5.5, 3.0], [98.8, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0], [7.199999999999999, 3, 2.8, 5.5, 3.0], [16.799999999999997, 3, 2.8, 5.5, 3.0], [6, 1, 2.8, 5.5, 3.0, 0], [26, 1, 2.8, 5.5, 3.0, 0], [11.25, 2, 2.8, 5.5, 3.0, 0]],
      doors  = [[35.0, 1, 3.5, 8, 0], [73.0, 1, 3.5, 8, 0], [16, 1, 6, 8, 1, 0], [16, 0, 6, 8, 1, 0]],
      bays   = [[62.5, 1, 10, 3]],
      chims  = [[45.8, 12.0, 22.0], [62.5, 12.0, 22.0]],
      plat   = [-8, 146.5, 12, 0.4],
      rooms  = [[0, 23, 0], [23, 15, 1], [38, 34.5, 0]], main = 1);
