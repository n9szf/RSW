// =====================================================================
//  MILWAUKEE ROAD - CRIVITZ (ELLIS JUNCTION), WI DEPOT (about 1883, Milwaukee & Northern)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - six colour and black-and-white photographs, about 2010-2021, showing all four sides; satellite view for the footprint.
//            No drawing found.
//  T plan: the passenger end is a gabled block set ACROSS the main line, 21 ft along the track and 43 ft deep; the freight room, 41 x 20 ft, runs back from
//  it along the track.  Sizes +/- 1 ft; eave edge about 12.7 ft and ridge about 21 ft, scaled from square-on photographs of the south wall and north end.
//  ESTIMATE: rooms, openings of the east gable.  The big overhead door cut into the north end is modern and is left out.
//  x = 0 is the SOUTH end (Hall Ave); the main line is on the west (track) side, the Menominee branch leaves to the southeast.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#E2E0D8";                          // white, as in the photographs; the railroad-era colour is not known
DEPOT_BRACKETS = false; FLOOR = 2.6; WAIN = 2.6; GABLE_OUT = 1.6;
HL = 21; HW = 43; WX = 62; WY = 10.3; WW = 20; PL = 14; R = 0.667; OV = 2;
module under_house() translate([0, ft(HW + 3), 0]) rotate([90, 0, 0]) linear_extrude(ft(HW + 6)) polygon([for (p = [[-3, 0], [HL + OV, 0], [HL + OV, PL - OV * R + 0.3], [HL / 2, PL + R * HL / 2 + 0.3], [-3, PL]]) [ft(p[0]), ft(p[1])]]);
depot(blocks = [[0, HL, 0, HW, PL, R, 2, OV, 0], [HL - 1, WX - HL + 1, WY, WW, PL, R, 5, OV, 0]],
  wins = [[37.7, 2, 2.6, 6, 5.5, 0], [4.8, 2, 2.6, 6, 5.5, 0], [21.2, 2, 5, 5.2, 5.6, 0], [5.2, 1, 2.6, 6, 5.5, 0], [14.4, 1, 6, 5.2, 5.6, 0], [6, 0, 2.6, 6, 5.5, 0], [15, 0, 2.6, 6, 5.5, 0], [4.9, 3, 2.6, 6, 5.5, 0]],
  doors = [[11.8, 2, 3.4, 7.4, 0, 0], [45, 1, 4.6, 7, 1, 1], [43, 0, 4.6, 7, 1, 1]],
  chims = [[HL / 2, 14.9, 24.6]],
  rooms = [[0, HL, 0]],
  plat = [-12, 80, 10, 0.4]);
// ticket bay on the south wall
translate([0, ft(21.2), 0]) rotate([0, 0, 90]) bay([-5, 10, -9, 9, 12, 0, 5, 0, 0], 0, 1, 7.8, 2.2, 12.4, 0);
bay([9, 11, 20, HW - 20, 11.8, 0, 5, 0, 0], 14.4, 1, 8.6, 2.6, 11.8, 0);                          // bay in the track-side gable
module on_bay_roof() paint("roof") hull() { fbox(9.6, HW, 11.4, 9.6, 3.4, 0.3); fbox(9.6, HW, 13.2, 9.6, 0.1, 0.3); }
if (DEPOT_ROOF) {
    on_bay_roof();
    paint("roof") difference() { roof_solid(HL / 2, WX - HL / 2 + 1.6, WY - OV, WW + 2 * OV, PL - OV * R, R, 1); under_house(); }
    gable_ends(HL + 2, WX - HL - 2, WY, WW, PL, R, 1, 0);
    paint("trim") for (y = [WY - OV, WY + WW - 0.3]) fbox(HL + 1.5, y, PL - OV * R - 0.6, WX - HL + 0.1, OV + 0.3, 0.6);
    paint("trim") translate([0, 0, -ft(0.7)]) roof_solid(WX + 1.15, 0.5, WY - OV, WW + 2 * OV, PL - OV * R, R, 1, 1);
    paint("trim") for (y = [-1.05, HW + 0.55]) translate([0, 0, -ft(0.7)]) roof_solid(-OV, HL + 2 * OV, y, 0.5, PL - OV * R, R, 2, 1);
}
paint("platform") { fbox(HL, WY + WW, 0, 47, HW - WY - WW + 0.1, 0.4); fbox(-4, 8, 0, 4, 8, 1.7); fbox(-2.6, 9, 0, 2.6, 6, 2.4); fbox(36, 2, 0, 18, 8.3, 2.5); }                            // south steps, east loading deck
on_face([0, WX, WY, WW], WY + WW / 2, 3) { paint("trim") translate([-ft(3), ft(13.6), 0]) cube([ft(6), ft(0.9), ft(0.2)]);
    paint("glass") translate([0, ft(14.05), ft(0.18)]) linear_extrude(ft(0.1)) text("CRIVITZ", size = ft(0.6), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
