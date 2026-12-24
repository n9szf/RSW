// =====================================================================
//  MILWAUKEE ROAD - RENNER, S.D. DEPOT (standard plan of November 1898; stood in the town in 2008)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: album sheet 1, standard plan of November 1898, which lists Renner; same drawing as the model for Ortley, SD;
//   Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 29 March 2008.
//  ESTIMATE: heights scaled from the sheet, the name board size. The photograph shows the left-hand end and the town side, without the door and freight door of the plan, and is titled "top half"; it is not known what that leaves out.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#C9C3AE"; COL_TRIM = "#34403A";      // as in the 2008 photograph

// same numbers as the Ortley and Bell Center depots
GABLE_OUT = 4.5;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 24, 0, 16, 13.9, 0.69, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[16.7, 0, 3, 6.1, 4.05], [3.8, 3, 3, 6.1, 4.05]],
      doors  = [[8.8, 1, 5, 7.5, 2], [8.8, 0, 5, 7.5, 2], [8.2, 3, 3, 7.5, 0]],
      bays   = [[16.4, 1, 8, 2.8]],
      chims  = [[12.5, 8, 23]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
// name board on the left-hand end
if (DEPOT_ROOF) translate([ft(24) + 0.01, ft(8), 0]) rotate([90, 0, 90]) { paint("trim") translate([-ft(2.6), ft(12.2), 0]) cube([ft(5.2), ft(1.2), ft(0.25)]); paint("walls") translate([0, ft(12.45), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(4.4), ft(0.7)]) text("RENNER", size = 10, halign = "center"); }
