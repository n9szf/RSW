// =====================================================================
//  MILWAUKEE ROAD - MONTEVIDEO, MINN. PASSENGER DEPOT (1901)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 24 x 76 passenger depot, J. U. Nettenstrom, B&B Dept. 1901 (MPL 6212/6213); one storey frame with clapboard, hipped roof with metal cresting, track-side bay on the south, 1/1 and 2/2 sash, red brick platform (NRHP 88002079 nomination); freight house separate (razed 1972).
//  ESTIMATE: plate 12, roof pitch 7 in 12, 2.5 ft eaves, window spacing; cresting not drawn; RSW default colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README)
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 76, 0, 24, 12, 0.58, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [24, 0, 2.8, 5.5, 4.0], [30, 0, 2.8, 5.5, 4.0], [46, 0, 2.8, 5.5, 4.0], [52, 0, 2.8, 5.5, 4.0], [62, 0, 2.8, 5.5, 4.0], [70, 0, 2.8, 5.5, 4.0], [6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [24, 1, 2.8, 5.5, 4.0], [52, 1, 2.8, 5.5, 4.0], [62, 1, 2.8, 5.5, 4.0], [70, 1, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [16, 2, 2.8, 5.5, 4.0], [8, 3, 2.8, 5.5, 4.0], [16, 3, 2.8, 5.5, 4.0]],
      doors  = [[19, 1, 3.5, 8, 0], [19, 0, 3.5, 8, 0], [57, 1, 3.5, 8, 0], [57, 0, 3.5, 8, 0]],
      bays   = [[38, 1, 10, 3]],
      chims  = [[28, 12, 22], [50, 12, 22]],
      plat   = [-6, 88, 12, 0.4]);
