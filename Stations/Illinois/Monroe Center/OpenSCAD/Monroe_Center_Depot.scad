// =====================================================================
//  MILWAUKEE ROAD - MONROE CENTER, ILL. DEPOT (company plan of November 1898)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: album sheet 7, November 1898, drawn for Monroe Center (MPL MilwRoad 6179), measured for the standard model Sheet 07;
//   Lake States Railway Historical Association, F.R. Ritzman Collection: 27 Oct 1945 and 21 Feb 1954, which show it end for end from the sheet.
//  ESTIMATE: heights scaled from the sheet, openings on the town side, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; GABLE_OUT = 6;      // the roof runs this far past the end walls, from the sheet
blocks = [[0, 58, 0, 20, 14.31, 0.51, 1, 6.3, 0]];
wins  = [[12.7, 1, 3, 6, 3.5, 0], [8.8, 0, 3, 6, 3.5, 0], [10, 2, 3, 6, 3.5, 0]];
doors = [[5.9, 1, 3, 7.35, 0, 0], [43, 1, 6, 8, 2, 0], [9.9, 3, 6, 8, 2, 0]];
bays  = [[24, 1, 9, 2.8, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[29, 10, 22.4]], plat = [-6, 70, 12, 0.6], rooms = [[0, 17.5, 0], [17.5, 11.75, 1], [29.25, 28.75, 3]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13.4, 9.5, "MONROE CENTER");
board(3, 13.4, 9.5, "MONROE CENTER");
for (e = [2, 3]) x_rake(blocks[0], e);
