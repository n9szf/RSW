// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. SUBSTATION OPERATOR'S BUNGALOW (1919)
//  Three were built for the Substation No. 24 operators (NRHP 03000305 resources 5-7); all
//  three survive, privately owned, with some alterations. One kit stands for all three.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN: Craftsman style, one and a half storeys, facade faces the railbed (south).
//  ESTIMATE: 28 x 36 ft, side-gable roof with a gabled front dormer, full-width front porch
//    on posts, window and door places, chimney, colours. Photograph the survivors - TDQ.
//  x along the street, y = 0 back, front (railbed side) +y, feet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 2.5;
COL_BODY = "#C9BE9E";   // estimate: Craftsman tan siding
COL_TRIM = "#4F4A3E";

depot(blocks = [[0, 36, 0, 28, 11, 0.75, 1, 2.5, 0]],             // main house, ridge along x
      pavs   = [[0, 36, 28, 8, 10, 0.25, 4, 1, 4, 2]],              // full-width front porch
      wins   = [[6, 1, 3, 5, 3.5], [11, 1, 3, 5, 3.5], [25, 1, 3, 5, 3.5], [30, 1, 3, 5, 3.5],
                [6, 0, 3, 5, 3.5], [18, 0, 2.5, 3.5, 5], [30, 0, 3, 5, 3.5],
                [8, 2, 3, 5, 3.5], [20, 2, 3, 5, 3.5], [14, 2, 2.5, 3, 12.5],
                [8, 3, 3, 5, 3.5], [20, 3, 3, 5, 3.5], [14, 3, 2.5, 3, 12.5]],
      doors  = [[18, 1, 3, 7, 0], [24, 0, 3, 7, 0]],
      chims  = [[4, 14, 25]],
      plat   = 0);
// porch deck and steps
paint("platform") { fbox(0, 28, 0, 36, 8, 2.3); fbox(15, 36, 0, 6, 2, 1.2); }
// gabled front dormer on the railbed slope, lifted onto the roof
DOR = [11, 14, 17, 9, 6.5, 0.9, 2, 1, 0];
translate([0, 0, ft(10.5)]) { block(DOR); on_face(DOR, 18, 1) window(7, 2.5, 1.5); }
