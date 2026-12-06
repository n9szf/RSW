// =====================================================================
// Rib Side Works - Amtrak bi-level (Superliner) clearance outline
// RSW\export\Passenger cars\Amtrak\common\amtrak_clearance_bilevel.scad
//
// SOURCE (full-size, Amtrak): Drawing B 066-00050 Rev A "Clearance Diagram
// Bi-Level Pass. Car", sheet 1 "Static Outline", 10/23/06, rev A 05/15/07
// (supersedes A-06-7577). From the NGEC/PRIIA document library. Copy in
// RSW\reference\Amtrak.
//
// Drawing notes: horizontal dimensions are based on an 85'-0" car over
// buffers with 59'-6" truck centres; vertical dimensions are the maximum
// excursion (car construction outline must be reduced for worn wheels,
// suspension travel and full load); the hatched zone between 2.50" and
// 1'-1.50" above rail is for truck parts only.
// =====================================================================

// Car body outline, one side, inches: [half-width from track centre,
// height above top of rail], from the roof down. The roof between the
// centre line and 3'-11.68" is an arc of radius 16'-2" centred at rail
// level; the roof corner is R1'-6".
BL_ROOF_R    = 194;            // 16'-2"
BL_CORNER_R  = 18;             // 1'-6"
BL_HALF_W    = 61.25;          // 5'-1.25"  (10'-2.5" wide)
BL_SIDE_TOP  = 170.5;          // 14'-2.5"  bottom of the roof corner
BL_STEP_W    = 63;             // 5'-3"     (10'-6") between 4'-4" and 7'-0"
BL_STEP_Z    = [52, 84];       // 4'-4" to 7'-0"
BL_LOWER = [                   // below the side, outside the truck zone
    [61.25, 27.88],            // 5'-1.25" x 2'-3.88"
    [58.25, 15.88],            // 4'-10.25" x 1'-3.88"
    [56,    15.88],            // 4'-8"     x 1'-3.88"
    [56,    13.56],            // 4'-8"     x 1'-1.56"
    [38.75, 13.56],            // 3'-2.75"  x 1'-1.56"
    [35,     9.38],            // 2'-11"    x 0'-9.38"
    [0,      9.38]             // centre, lowest car body point
];
BL_TRUCK_ZONE_LOW = 2.5;       // 0'-2.50"  truck parts only

// 2D car body outline in inches (both sides, solid).
module bl_clearance_in() {
    union() {
        // upper body: roof arc clipped to the side width, corners rounded
        intersection() {
            offset(r = BL_CORNER_R) offset(delta = -BL_CORNER_R)
                intersection() {
                    circle(r = BL_ROOF_R, $fn = 720);
                    translate([-BL_HALF_W, -60]) square([2 * BL_HALF_W, BL_ROOF_R + 60]);
                }
            translate([-BL_HALF_W, 27.88]) square([2 * BL_HALF_W, BL_ROOF_R]);
        }
        // side step (10'-6" wide band)
        translate([-BL_STEP_W, BL_STEP_Z[0]]) square([2 * BL_STEP_W, BL_STEP_Z[1] - BL_STEP_Z[0]]);
        // lower part
        polygon(concat([for (p = BL_LOWER) p],
                       [for (i = [len(BL_LOWER) - 1 : -1 : 0]) [-BL_LOWER[i][0], BL_LOWER[i][1]]]));
    }
}

module amtrak_clearance_bilevel_2d(s) {
    scale([inch(1, s), inch(1, s)]) bl_clearance_in();
}

module amtrak_clearance_bilevel_frame(s, x = 0, t = 0.6) {
    color("red", 0.6) translate([x, 0, 0]) rotate([90, 0, 90])
        linear_extrude(t) difference() {
            offset(delta = 0.6) amtrak_clearance_bilevel_2d(s);
            amtrak_clearance_bilevel_2d(s);
        }
}
