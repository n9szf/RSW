// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 x 48 FT FREIGHT HOUSE, as it could stand at SOUTH CLE ELUM
//  TYPICAL, NOT DOCUMENTED AT THIS SITE: South Cle Elum handled freight in the depot's
//  freight/baggage room (NRHP 03000305). Tom chose (28 Nov 2026) to add a standard freight
//  house to the set, labelled as typical.
//  Source: 1919 Album of Depot Plans sheet 125, drawing B-755, Sept 16 1910 (Walworth, Wis.,
//  also used at Mobridge, S.D. 1912) - same data as Wisconsin/Walworth. Refine against
//  album sheet 27 (24 x 48 standard freight house, 1900) when Tom saves it.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (sheet 125): 24 x 48 ft, floor 3 ft 6 in above rail on posts, 6 ft platform on the
//    track side, 14 ft walls, 1/3 pitch shingle roof, drop siding, class B rolling doors.
//  ESTIMATE: door widths, end details, colours.
//  x along the track, y = 0 town side, track side +y, feet.  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 3.5;

depot(blocks = [[0, 48, 0, 24, 17.5, 0.66, 1, 2, 0]],
      doors  = [[12, 1, 6, 8, 2], [36, 1, 6, 8, 2], [24, 0, 6, 8, 2]],
      wins   = [[12, 2, 2.5, 3, 9], [12, 3, 2.5, 3, 9]],
      plat   = [-6, 60, 6, 3.5]);
// end platform steps (town side) for wagons
paint("platform") fbox(-6, -6, 0, 6, 30, 3.5);
