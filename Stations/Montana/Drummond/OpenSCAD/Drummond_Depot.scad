// =====================================================================
//  MILWAUKEE ROAD - DRUMMOND, MT DEPOT
//  Rib Side Works, 22 Dec 2026.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan. Drummond is named on album sheet 62 (MPL 6235), the standard Class A passenger depot with
//  living rooms, drawn for Wakpala, S.D., 24 Dec 1906.  Built: about 1910 (museum).
//  Same model as Reeder, N.D.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. heights scaled from the sheet; the baggage room is 20 ft as drawn, but the sheet marks its length as variable; the office shares its strip with a bedroom on the sheet, drawn here with straight partitions.
//  CHECKED against photographs of the depot itself, which stands at the Historical Museum at Fort Missoula.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
LAP_Z0 = 3.9;       // the lap siding starts above the band of upright boards (24 Dec 2026)
// COLOURS: from the photographs of the restored depot at Fort Missoula
COL_BODY = "#C8693F";
COL_TRIM = "#5C3030";
COL_SASH = "#5C3030";
COL_DOOR = "#7A4030";
// "skirt" is the band of upright boards along the bottom
PAINTS = [["walls", COL_BODY], ["skirt", "#5C3030"], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
WAIN = 2.6;          // the belt sits on top of the band, below the window sills
// square office bay with two windows in front and a narrow one in each side, from the sheet
module bay(B, x, side, w, d, plate, sid) {
    top = bay_top(B, plate);  t = 0.45;  yb = side == 1 ? B[2] + B[3] : B[2];
    translate([ft(x), ft(yb), 0]) mirror([0, side == 1 ? 0 : 1, 0]) {
        paint("walls") difference() {
            fbox(-w / 2, 0, 0.5, w, d, top - 0.5);
            fbox(-w / 2 + t, -1, FLOOR, w - 2 * t, d + 1 - t, top - FLOOR + (DEPOT_ROOF ? -0.3 : 1));
            for (s = [-1, 1]) { fbox(s * 2.05 - 1.4, d - 1, 4.4, 2.8, 2, 6.4); fbox(s * w / 2 - 1, d / 2 - 0.65, 4.4, 2, 1.7, 6.4); }
        }
        paint("doors") fbox(-w / 2 + t, -0.75, FLOOR - 0.05, w - 2 * t, d + 0.75 - t, 0.07);
        for (s = [-1, 1]) {
            translate([ft(s * 2.05), ft(d) + 0.01, 0]) rotate([90, 0, 180]) window(2.8, 6.4, 4.4);
            translate([ft(s * w / 2) + s * 0.01, ft(d / 2 + 0.2), 0]) rotate([90, 0, s * 90]) window(1.7, 6.4, 4.4);
        }
        paint("skirt") difference() { fbox(-w / 2 - 0.07, 0, 0.9, w + 0.14, d + 0.07, 3); fbox(-w / 2, -1, 0, w, d + 1, 6); }
        paint("trim") {
            for (z = [[0.5, 0.4], [FLOOR + WAIN - 0.2, 0.35], [11, 0.3]]) difference() { fbox(-w / 2 - 0.15, 0, z[0], w + 0.3, d + 0.15, z[1]); fbox(-w / 2 + 0.1, -1, z[0] - 1, w - 0.2, d + 0.9, 3); }
            for (s = [0, 1]) fbox(s ? w / 2 - 0.15 : -w / 2 - 0.25, d - 0.15, 0.5, 0.4, 0.4, top - 0.5);
        }
    }
}
// the roof runs 4 ft 10 in past each end wall on the sheet; the shared builder stops at 1 ft
module long_ends(l = 63.5) if (DEPOT_ROOF) for (x = [-4.8, l + 0.9]) { e = 15.8 - 6 * 0.476;
    paint("roof") roof_solid(x, 3.9, -6, 36, e, 0.476, 1);
    paint("trim") for (y = [-6, 23.7]) fbox(x, y, e - 0.6, 3.9, 6.3, 0.6); }
long_ends();
if (DEPOT_ROOF) paint("trim") for (y = [0.3, 23.7], s = [0, 1]) translate([s ? ft(63.5) : 0, ft(y), ft(15.8 - 6 * 0.476 - 2.2)]) rotate([0, 0, s ? -90 : 90]) bracket(4, 1.6);
// the band itself and the frieze line under the eaves
module ring62(z, h, out, x0 = 0, l = 63.5, w = 24) difference() { fbox(x0 - out, -out, z, l + 2 * out, w + 2 * out, h); fbox(x0, 0, z - 1, l, w, h + 2); }
paint("skirt") ring62(0.9, 3, 0.07);
paint("trim") difference() { ring62(11, 0.3, 0.15); fbox(63.5 - 23 - 4.2, 23, 10, 8.4, 2, 3); }
depot(blocks = [[0, 63.5, 0, 24, 15.8, 0.476, 1, 6, 0]],
      pavs   = [],
      wins   = [[55.9, 1, 2.8, 6.4, 4.4], [33.1, 1, 2.8, 6.4, 4.4], [27.5, 1, 2.8, 6.4, 4.4], [53, 0, 2.8, 6.4, 4.4], [37, 0, 2.8, 6.4, 4.4], [28.8, 0, 2.8, 6.4, 4.4], [7, 3, 2.8, 6.4, 4.4], [17, 3, 2.8, 6.4, 4.4], [12, 2, 5.5, 2, 8]],
      doors  = [[50.5, 1, 2.9, 7.4, 0], [23.7, 0, 2.9, 7.4, 0], [9.9, 1, 5.8, 7.6, 1], [9.9, 0, 5.8, 7.6, 1]],
      bays   = [[40.5, 1, 9.2, 3.3]],
      chims  = [[43.5, 12, 25.01], [29, 12, 25.01]],
      plat   = [-6, 75.5, 16, 0.6],
      rooms  = [[0, 20, 2], [20, 16, 5], [36, 9, 1], [45, 18.5, 0]]);
