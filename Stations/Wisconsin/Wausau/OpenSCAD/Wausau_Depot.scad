// =====================================================================
//  MILWAUKEE ROAD - WAUSAU, WIS. PASSENGER STATION (1901-02, FROST & GRANGER)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Frost & Granger, Chicago, 1901 (MPL 7752); brick; gabled centre with lower hipped wings north and south, overhanging eaves on carved brackets, gabled entrance dormer on the west (town) side, continuous band of windows, bay on the east (track) side (Wisconsin AHI 51104); brick baggage building to the south added 1923-31 (not drawn - as built); 720 Grant St.
//  ESTIMATE: all sizes: centre 34 x 30 (plate 15, gable ridge across the track), wings 30 x 26 (plate 12, hip), roof pitches, the town-side dormer drawn as a gable over the door, brick colour (RSW brick red), openings. Not checked against the 1919 ICC photos (MPL 7502, 7513).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[30, 34, 0, 30, 15, 0.75, 2, 3, 2], [0, 30, 2, 26, 12, 0.6, 0, 3, 2], [64, 30, 2, 26, 12, 0.6, 0, 3, 2]],
      pavs   = [],
      wins   = [[4, 0, 3, 5, 4, 1], [9, 0, 3, 5, 4, 1], [14, 0, 3, 5, 4, 1], [19, 0, 3, 5, 4, 1], [24, 0, 3, 5, 4, 1], [4, 1, 3, 5, 4, 1], [9, 1, 3, 5, 4, 1], [14, 1, 3, 5, 4, 1], [19, 1, 3, 5, 4, 1], [24, 1, 3, 5, 4, 1], [70, 0, 3, 5, 4, 2], [75, 0, 3, 5, 4, 2], [80, 0, 3, 5, 4, 2], [85, 0, 3, 5, 4, 2], [90, 0, 3, 5, 4, 2], [70, 1, 3, 5, 4, 2], [75, 1, 3, 5, 4, 2], [80, 1, 3, 5, 4, 2], [85, 1, 3, 5, 4, 2], [90, 1, 3, 5, 4, 2], [36, 0, 3, 6, 4, 0], [58, 0, 3, 6, 4, 0], [36, 1, 3, 6, 4, 0], [41, 1, 3, 6, 4, 0], [53, 1, 3, 6, 4, 0], [58, 1, 3, 6, 4, 0]],
      doors  = [[47, 0, 5, 9, 1, 0], [47, 1, 3.5, 8, 0, 0], [15, 3, 6, 8, 1, 2]],
      bays   = [[47, 1, 12, 3, 0]],
      chims  = [[40, 15, 30], [78, 14, 24]],
      plat   = [-6, 106, 12, 0.4]);
