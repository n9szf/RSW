// =====================================================================
//  MILWAUKEE ROAD - TOMAH, WI PASSENGER DEPOT (about 1903)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - ICC photograph 138 of 1 Aug 1919 (MPL 7500); colour photographs of 1994, 2013 and 2023 showing all four sides; satellite view
//            for the footprint.  No drawing found.
//  Sizes: 75 x 26 ft over the walls, eaves reaching out 7.6 ft all round, eave edge about 12 ft, ridge about 26.5 ft (camera fitted to three photographs), +/- 1 ft.
//  Openings on the track side, town side and east end are measured from the photographs.
//  ESTIMATE: freight doors on the town side (modern garage doors there now), rooms, depth of the ticket bay.
//  OPEN: the 1919 photograph shows a second, taller peak behind the east end of the ridge.  It is gone today, and it is not drawn because one view
//        does not show whether it was part of this building.
//  x = 0 is the WEST (baggage) end.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_BRACKETS = false; FLOOR = 2.2; WAIN = 2.6;
L = 75.3; W = 26.1; OV = 7.6; R = 0.7; EZ = 12.1; PL = EZ + 1.2;        // flat soffit, so the wall stops just above the eave
module hip() roof_solid(-OV, L + 2 * OV, -OV, W + 2 * OV, EZ, R, 0);
depot(blocks = [[0, L, 0, W, PL, R, 5, OV, 0]],
  wins = [[21.5, 1, 2.8, 6.8, 5], [34.1, 1, 2.8, 6.8, 5], [54.6, 1, 2.8, 6.8, 5], [45, 1, 7, 6, 5.2], [61.6, 1, 2.8, 6.8, 5], [72.4, 1, 2.6, 6.8, 5],
          [70, 0, 3, 3.9, 8], [63, 0, 3, 3.9, 8], [56, 0, 2.9, 6.8, 5], [48.2, 0, 2.9, 6.8, 5], [34.5, 0, 2.9, 6.8, 5], [19, 3, 2.7, 6.8, 5]],
  doors = [[14, 1, 5.6, 8.4, 1], [27.7, 1, 3.2, 7.4, 0], [67.4, 1, 3.2, 7.4, 0], [26.6, 0, 7, 8.4, 2], [11.8, 0, 7, 8.4, 2]],
  rooms = [[0, 32, 2], [32, 21, 1], [53, 22.3, 0]],
  plat = [-20, 125, 14, 0.4]);
if (DEPOT_ROOF) {
    paint("roof") hip();
    paint("trim") { fbox(-OV, -OV, EZ - 0.6, L + 2 * OV, W + 2 * OV, 0.65); }
    paint("trim") for (x = [-OV + 20.65, L + OV - 20.65]) translate([ft(x), ft(W / 2), ft(EZ + R * 20.65 + 0.3)]) cylinder(h = ft(2), r1 = ft(0.45), r2 = ft(0.08), $fn = 10);   // finials, 1919
}
bay([38, 16, 0, W, EZ - 0.3, R, 5, OV, 0], 45, 1, 10.5, 2.4, EZ - 0.3, 0);          // ticket bay
module strut(d = 5.4) paint("trim") hull() { translate([-ft(0.2), 0, ft(EZ - 5)]) cube([ft(0.4), ft(0.4), ft(0.5)]); translate([-ft(0.2), ft(d), ft(EZ - 1)]) cube([ft(0.4), ft(0.5), ft(0.45)]); }
for (x = [0.3 : 7.45 : L]) { translate([ft(x), ft(W), 0]) strut(); translate([ft(x), 0, 0]) rotate([0, 0, 180]) strut(); }
for (y = [0.3, 6.6, 12.9, 19.3, 25.6]) { translate([0, ft(y), 0]) rotate([0, 0, 90]) strut(); translate([ft(L), ft(y), 0]) rotate([0, 0, -90]) strut(); }
paint("chimney") { fbox(54, W / 2 + 1, 12, 4, 3, 19); fbox(53.7, W / 2 + 0.7, 30.4, 4.6, 3.6, 0.8); }                                     // big brick stack, 1919
paint("platform") { fbox(18, W, 0, 58, 9, 1.2); fbox(18, W, 0, 58, 7.6, 1.7); fbox(18, W, 0, 58, 6.2, 2.15); }                          // plank steps along the track side, 1919
paint("platform") fbox(4, -7, 0, 30, 7, 2.1);
on_face([0, L, 0, W], W / 2, 2) { paint("trim") translate([-ft(2.8), ft(8.2), 0]) cube([ft(5.6), ft(1.5), ft(0.2)]);
    paint("glass") translate([0, ft(8.95), ft(0.18)]) linear_extrude(ft(0.1)) text("TOMAH", size = ft(0.85), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
