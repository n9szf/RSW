// =====================================================================
//  MILWAUKEE ROAD - JEFFERSON, IA DEPOT (about 1906-1909)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: NRHP 1994: hip roof with central cross gable, mirror-image bays track side and back, wide eaves on scrolled brackets, drop siding over V-notch boards, open pavilion 27.5 x 24 ft at the north end; rooms waiting / ticket office / waiting / baggage-freight with coal room.
//  ERA: as built.
//  ESTIMATE: main body length 66 (NRHP gives width 24.5 and pavilion 27.5 x 24), plate 13 ft, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from description (NRHP 1994), lengths ESTIMATE:
//   waiting room 0-20 ft, agent's office 20-32 ft, women's waiting room 32-48 ft, baggage and express 48-66 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 66, 0, 24.5, 13, 0.55, 0, 3, 0], [19, 14, 0, 24.5, 13, 0.7, 2, 3, 0]],
      pavs   = [[-27.5, 27.5, 0, 24.5, 12, 0.55, 0, 3, 4, 2]],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [5.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [36.0, 1, 2.8, 5.5, 3.0], [44.0, 0, 2.8, 5.5, 3.0], [44.0, 1, 2.8, 5.5, 3.0], [7.35, 2, 2.8, 5.5, 3.0], [17.15, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [40.0, 1, 3.5, 8, 0], [40.0, 0, 3.5, 8, 0], [57.0, 1, 6, 8, 1], [57.0, 0, 6, 8, 1]],
      bays   = [[26.0, 1, 10, 3], [26.0, 0, 10, 3]],
      chims  = [[26.0, 12.25, 22.74], [10.0, 12.25, 22.74]],
      plat   = [-35.5, 109.5, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 16, 4], [48, 18, 2]]);
