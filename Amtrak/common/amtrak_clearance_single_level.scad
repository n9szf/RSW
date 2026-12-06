// =====================================================================
// Rib Side Works - Amtrak single-level clearance outline (1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\amtrak_clearance_single_level.scad
//
// SOURCE (full-size, Amtrak): Drawing D 05-1355 Rev E "Clearance Diagram",
// sheet 1 "Static Outline", revised 03/15/06 (Amtrak FOIA, 2025 Single
// Level Fleet Replacement RFP, Exhibit E-9). Copy in RSW\reference\Amtrak.
//
// Notes on the drawing: the static outline is the maximum static size of
// a vehicle; it applies to a vehicle up to 85 ft 0 in long with truck
// centres of 59 ft 6 in, on tangent and superelevated track. Sheet 2 is
// the dynamic outline, sheet 3 the lower-corner detail.
//
// Use: every single-level Amtrak car (Amfleet, Viewliner, Horizon,
// Venture, Heritage in Amtrak service) must fit inside this outline.
// Not for Superliners (bi-level outline, PRIIA 305-801).
// =====================================================================

// Corner points, one side: [half-width from track centre, height above
// top of rail], both in inches, read from the hexagon callouts on
// sheet 1, from the roof down.
SL_CLEARANCE_IN = [
    [30, 176],      // 2'-6"  x 14'-8"   roof flat
    [48, 164],      // 4'-0"  x 13'-8"
    [63, 150],      // 5'-3"  x 12'-6"   full width 10'-6"
    [63, 52],       // 5'-3"  x 4'-4"
    [60, 52],       // 5'-0"  x 4'-4"
    [60, 24],       // 5'-0"  x 2'-0"
    [58, 18],       // 4'-10" x 1'-6"
    [58, 13],       // 4'-10" x 1'-1"
    [52, 13],       // 4'-4"  x 1'-1"
    [52, 12],       // 4'-4"  x 1'-0"
    [50, 10],       // 4'-2"  x 10"
    [50, 6],        // 4'-2"  x 6"
    [43, 6],        // 3'-7"  x 6"
    [43, 4],        // 3'-7"  x 4"
    [30, 4],        // 2'-6"  x 4"
    [30, 2.75]      // 2'-6"  x 2.75"    lowest point between the rails
];

// Full closed outline (both sides), inches.
function sl_clearance_poly_in() =
    concat([for (p = SL_CLEARANCE_IN) [p[0], p[1]]],
           [for (i = [len(SL_CLEARANCE_IN) - 1 : -1 : 0])
               [-SL_CLEARANCE_IN[i][0], SL_CLEARANCE_IN[i][1]]]);

// 2D outline in model mm for a scale (needs inch() from amtrak_common.scad).
module amtrak_clearance_2d(s) {
    polygon([for (p = sl_clearance_poly_in()) [inch(p[0], s), inch(p[1], s)]]);
}

// Preview aid: a thin red outline frame at x (mm along the car), so a car
// body can be checked by eye. Not printed.
module amtrak_clearance_frame(s, x = 0, t = 0.6) {
    color("red", 0.6) translate([x, 0, 0]) rotate([90, 0, 90])
        linear_extrude(t) difference() {
            offset(delta = 0.6) amtrak_clearance_2d(s);
            amtrak_clearance_2d(s);
        }
}
