// =====================================================================
//  MILWAUKEE ROAD - ELKHART LAKE, WI DEPOT (1897)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - 2013 (street side and northwest end), 2023 and 2024 (northwest end and veranda), Street View of the street side; satellite view for
//            the footprint.  No drawing found.
//  Shape: steep hip-roofed depot 43 x 20 ft with an octagonal dormer over the ticket bay; a veranda on posts along the whole track side and round the
//  northwest end, running on as a low hip roof over a detached-looking baggage room, 112 ft over the roofs.
//  Sizes +/- 1 ft for the depot (eave edge 13.7 ft, ridge 26.5 ft); +/- 3 ft for the veranda and baggage room.
//  ESTIMATE: openings on the track side, the baggage room's walls and doors, rooms.  Not known whether the baggage end is all of 1897.
//  x = 0 is the NORTHWEST end wall of the depot.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: dark red with white trim, as restored; the railroad-era colours are not known
COL_BODY = "#8A3138"; COL_TRIM = "#EDEBE4"; COL_DOOR = "#7A2A30"; COL_ROOF = "#45464C";
L = 43; W = 20.2; PL = 15.4; R = 1.09; OV = 1.6;
VE = 10.3; VY = 32.9; VX = -11.6; VL = 112;                     // veranda: eave height, track edge, first end, length
DX = 16.5;                                                      // ticket bay and octagon
BX = 70; BL = 25; BY = 17.4; BW = 11.5;                          // baggage room
depot(blocks = [[0, L, 0, W, PL, R, 0, OV, 0], [BX, BL, BY, BW, VE + 0.4, 0.3, 5, 3, 0]],
  wins = [[15.2, 0, 2.8, 5.9, 5.9, 0], [20, 0, 2.8, 5.9, 5.9, 0], [35.2, 0, 2.8, 5.9, 5.9, 0], [28, 1, 2.8, 5.2, 4.6, 0], [DX, 1, 7, 5, 4.6, 0], [10, 3, 2.8, 5.2, 4.6, 0],
          [77, 1, 2.6, 4.2, 5, 1]],
  doors = [[15.6, 2, 3.2, 6.8, 0, 0], [4.6, 1, 4.6, 6.8, 1, 0], [36, 1, 3.4, 6.8, 0, 0], [86, 1, 6, 7, 1, 1], [86, 0, 6, 7, 1, 1]],
  rooms = [[0, 27, 0], [27, 16, 1]],
  plat = 0);
bay([9, 15, 0, W, VE - 0.1, 0, 5, 3, 0], DX, 1, 11, 3.8, VE - 0.1, 0);                                 // ticket bay under the octagon
module mv(x, y, z) translate([ft(x), ft(y), ft(z)]) cube([0.2, 0.2, ft(0.4)]);
if (DEPOT_ROOF) {
    paint("roof") {
        difference() {                                          // veranda lean-to, hipped round the northwest end
            hull() { fbox(VX, 15.9, VE, 62, VY - 15.9, 0.4); mv(0, W + 0.3, VE + 3.9); mv(0, W + 1.4, VE + 3.9); mv(50, W + 1.4, VE + 3.9); mv(50, W + 0.3, VE + 3.9); }
            fbox(0.02, -1, VE - 1, L - 0.04, W + 1, 12); fbox(L - 0.1, 0, VE - 1, 30, VY + 2, 12);
        }
        intersection() { roof_solid(34, VX + VL - 34, 14.9, VY - 14.9, VE, 0.36, 0, 0.4); fbox(L - 0.1, 0, 0, 90, 60, 40); }
    }
    paint("trim") difference() { union() { fbox(VX, 15.9, VE - 0.7, 56, VY - 15.9, 0.72); fbox(L, 14.9, VE - 0.7, VX + VL - L, VY - 14.9, 0.72); }
        for (a = [[VX + 0.5, 16.4, -VX - 1, VY - 16.9], [1, W + 0.4, L - 1, VY - W - 0.9]]) fbox(a[0], a[1], VE - 1, a[2], a[3], 0.85);
        fbox(0.02, 0, VE - 2, L - 0.04, W, 4); }
    // octagonal dormer
    translate([ft(DX), ft(W - 1), 0]) {
        paint("walls") rotate([0, 0, 22.5]) translate([0, 0, ft(12)]) cylinder(r = ft(5), h = ft(6.8), $fn = 8);
        paint("trim") rotate([0, 0, 22.5]) { translate([0, 0, ft(18.2)]) cylinder(r1 = ft(5.2), r2 = ft(5.9), h = ft(0.6), $fn = 8); translate([0, 0, ft(15.1)]) cylinder(r = ft(5.12), h = ft(0.3), $fn = 8); }
        paint("roof") rotate([0, 0, 22.5]) translate([0, 0, ft(18.8)]) cylinder(r1 = ft(6.3), r2 = ft(0.2), h = ft(6.6), $fn = 8);
        paint("trim") translate([0, 0, ft(25.2)]) { cylinder(r1 = ft(0.35), r2 = ft(0.1), h = ft(1.8), $fn = 10); translate([0, 0, ft(0.9)]) sphere(r = ft(0.32), $fn = 10); }
        for (a = [90, 45, 135, 0, 180]) rotate([0, 0, a + 90]) translate([0, -ft(5 * cos(22.5)) - 0.02, 0]) rotate([90, 0, 0]) window(2.5, 2.1, 15.75);
    }
}
module post(x, y) paint("trim") { fbox(x - 0.33, y - 0.33, 0.4, 0.66, 0.66, VE - 1); 
    for (a = [0, 180]) translate([ft(x), ft(y), 0]) rotate([0, 0, a]) hull() { translate([ft(0.2), -ft(0.15), ft(VE - 3.3)]) cube([ft(0.3), ft(0.3), ft(0.4)]); translate([ft(2), -ft(0.15), ft(VE - 1.2)]) cube([ft(0.5), ft(0.3), ft(0.4)]); } }
for (i = [0 : 12]) post(VX + 1.7 + i * 9.05, VY - 1.8);
for (y = [17.6, 24.4]) post(VX + 1.7, y);
for (x = [48, 57, 66]) post(x, 16.6);
paint("platform") { fbox(VX - 2, W, 0, VL + 6, VY - W + 3, 0.4); fbox(VX - 2, 14.5, 0, 13.6, 6, 0.4); fbox(L, 14, 0, 60, 6.3, 0.4); }
paint("chimney") { fbox(24, 8.2, 16, 2, 2.4, 12.6); fbox(23.8, 8, 27.9, 2.4, 2.8, 0.5); }
