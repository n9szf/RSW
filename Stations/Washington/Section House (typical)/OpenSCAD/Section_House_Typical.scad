// =====================================================================
//  MILWAUKEE ROAD (C.M.&P.S.) - SECTION FOREMAN'S HOUSE, STANDARD 24 x 26 FT DWELLING, 1909
//  TYPICAL, labelled as such: one kit for the company house that stood beside the section
//  tool house at the small stations of the Puget Sound line (Coast Division, Washington).
//
//  SOURCE (exact, read off the blueprint): Chicago, Milwaukee & Puget Sound Ry. "24' x 26'
//    Agent's Dwelling", Seattle 1909, J.J. Harding; "This plan to be used at Kittitas, Beverly".
//    ICC structure 16-109. Milwaukee Public Library, Milwaukee Road Archives, MRAC 20, item
//    WA272 (content.mpl.org MilwRoad id 8615). Viewed through Shops 8 Dec 2026.
//  WHY A DWELLING PLAN: no Milwaukee Road section-house drawing for Washington is online. The
//    railroad's own standard section houses (two-room and four-room 1912, four-room 1925,
//    Montana two-storey 1909) are listed in the Lentzner collection, U. of Montana (Archives
//    West xv335219), not digitised. This 1909 Puget Sound standard four-room cottage (kitchen,
//    dining room, living room, bedroom + pantry, closet) is the company house the line built
//    for its small-station staff in Washington, so it is used as the typical section house.
//    TO CHECK against the 1912 standard four-room section house plan when one can be had.
//
//  KNOWN (blueprint): 24 ft front x 26 ft deep, front gable; 1/4 pitch (6 in 12) shingle roof,
//    2x4 rafters at 16 in, 2 ft eaves; 6 in bevel siding on 7/8 shiplap; 9 ft 0 in clear ceiling;
//    floor on 10 in pile heads, five in each row, skirt of "1st ceiling" (beaded boards) below the
//    floor; windows two lights over two, lights 16 x 24 in, sill 2 ft 6 in above the floor;
//    doors 2 ft 8 in x 6 ft 8 in, five panels (No. 8284); brick chimney with an 8 x 8 flue
//    beside the kitchen/bedroom wall; king-post truss in the front gable (3x6 S4S);
//    front porch (stoop) 8 x 4 ft at the right corner, rear porch 8 x 4 ft by the kitchen door,
//    3 ft 6 in steps. Front: windows 5 ft 6 in and 14 ft 6 in from the left, door 4 ft from the right.
//    Sides from the back: left (kitchen/dining) 5 ft 6 in and 18 ft 6 in; right (bedroom/living)
//    9 ft 6 in and 20 ft.
//  ESTIMATE: floor height above grade (2 ft), plate height (FLOOR + 9.6 ft), the rear wall
//    openings (kitchen door, small pantry and closet sash), rear gable ornament (drawn like the
//    front), chimney height, colours (RSW Milwaukee Road gray, not confirmed for dwellings).
//
//  x = across the front, y = 0 back (town side), +y front, facing the track. Feet. Seen from the
//  track the door is on the RIGHT, at small x: model x = 24 - (x on the blueprint plan, from its left).  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all", "body" (walls, skirt, openings), "roof" (roof, gable trusses, chimney top),
//        "porches" (both stoops with steps).
//  QX, QY: -1 = whole part; 0/1 = left/right (QX) or back/front (QY) half, cut at x = 12,
//        y = 13 (for the G scale print bed). Rib Side Works, 8 Dec 2026. FIRST SHAPE.
//  INTERIOR (added 16 Dec 2026, nightly buildings interior backfill): INTERIOR = true hollows the walls
//    (window and door openings cut), lays a wood floor and draws plaster partitions for the four rooms
//    named on the blueprint - kitchen (back, plan-left end), dining room (front, plan-left), bedroom (back,
//    plan-right), living room (front, plan-right) - with a kitchen range at the chimney, tables, bed,
//    dresser, parlour stove. Room sizes (two halves cut at x = 12 and y = 13) and furniture are ESTIMATE;
//    the pantry and closet are left out. DEPOT_ROOF = false leaves the roof part off to look in.
//    INTERIOR = false gives the old solid walls (print kits).
// =====================================================================
SCALE = 29;
PART  = "all";
QX = -1;  QY = -1;
include <../../../_common/rsw_depot.scad>
INTERIOR = true;                // rooms and furniture (Tom 13 Dec 2026: every building gets an interior)
DEPOT_INTERIOR = !INTERIOR;     // the builder's block() then draws solid walls only when INTERIOR is off

W = 24;  D = 26;                // front width (x) and depth (y)
FLOOR = 2.0;                    // ESTIMATE: floor above grade on pile heads
WAIN  = 0.6 - FLOOR;            // no belt course: the builder's belt drops onto the water table
PLATE = FLOOR + 9.6;            // 9 ft clear + ceiling joists
RISE  = 0.5;                    // 1/4 pitch = 6 in 12
OV    = 1.9;                    // 2 ft eaves (kept under 2 so the builder adds no brackets)
SW = 2.8;  SH = 4.6;  SILL = FLOOR + 2.5;   // 2/2 sash, 16 x 24 in lights
RIDGE = PLATE + RISE * W / 2;
B = [0, W, 0, D];
CX = 14;  CY = 11.3;           // chimney (8 x 8 flue, 1'-6" brick stack)

// ---- details -----------------------------------------------------------------
module win22(w = SW, h = SH, sill = SILL) {           // builder sash + centre muntin = 2/2
    window(w, h, sill);
    paint("sash") translate([-ft(0.06), ft(sill), 0]) cube([ft(0.12), ft(h), ft(0.18)]);
}
module door5(w = 2.67, h = 6.67) translate([-ft(w) / 2, ft(FLOOR), 0]) {      // five-panel door
    paint("doors") {
        cube([ft(w), ft(h), ft(0.15)]);
        for (k = [0 : 4]) translate([ft(0.4), ft(0.4 + k * (h - 0.8) / 5 + 0.08), ft(0.15)])
            cube([ft(w - 0.8), ft((h - 0.8) / 5 - 0.16), ft(0.05)]);
    }
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.25)]);
        translate([-ft(0.5), ft(h), 0]) cube([ft(w + 1), ft(0.45), ft(0.3)]);
    }
}
// king-post truss in a gable, drawn in the (u, z) plane, u = 0..W, z from the plate
module truss_2d() {
    zc = 3.2;  t = 0.25;                                    // collar tie height above the plate
    uc = W / 2 - (RISE * W / 2 - zc) / RISE;                // where the collar meets the rake
    function P(u, z) = [ft(u), ft(z)];
    polygon([P(uc, zc), P(W - uc, zc), P(W - uc, zc + t), P(uc, zc + t)]);                 // collar
    polygon([P(W / 2 - t, zc - 0.6), P(W / 2 + t, zc - 0.6), P(W / 2 + t, RISE * W / 2), P(W / 2 - t, RISE * W / 2)]);   // king post with drop
    for (s = [-1, 1]) let (u0 = W / 2, u1 = W / 2 + s * 2.6)
        hull() { translate(P(u0, zc + t)) square(ft(0.25), center = true); translate(P(u1, RISE * abs(u1 - u0) + zc + 1.4 - RISE * 1.2)) square(ft(0.25), center = true); }
    for (s = [-1, 1]) let (u0 = W / 2, u1 = W / 2 + s * 4.6)                                  // struts to the rakes
        hull() { translate(P(u0, zc + t)) square(ft(0.25), center = true); translate(P(u1, RISE * (W / 2 - abs(u1 - u0)) - 0.2)) square(ft(0.25), center = true); }
}

// ---- the parts ---------------------------------------------------------------
module body() {
    // walls via the builder: kind 5 = no roof (the roof is its own print part)
    block([0, W, 0, D, PLATE, RISE, 5, OV, 0]);
    if (INTERIOR) hollow_walls();
    if (DEPOT_ROOF) gable_ends(0, W, 0, D, PLATE, RISE, 2, 0);
    // skirt of beaded "ceiling" boards from grade to the floor, flush with the siding
    paint("walls") difference() {
        fbox(-0.05, -0.05, 0, W + 0.1, D + 0.1, FLOOR);
        for (x = [0.5 : 0.5 : W - 0.2]) for (y = [-0.08, D + 0.03]) fbox(x - 0.03, y, 0, 0.06, 0.05, FLOOR - 0.1);
    }
    paint("trim") fbox(-0.15, -0.15, FLOOR - 0.15, W + 0.3, D + 0.3, 0.3);   // water table at the floor
    // front (side 1, track side). on_face side 1 is drawn mirrored, so x is measured from x = 0 as usual
    for (x = [W - 5.5, W - 14.5]) on_face(B, x, 1) win22();
    on_face(B, 4, 1) door5();
    // back (side 0, town side): kitchen door, pantry and closet sash (ESTIMATE places)
    on_face(B, W - 6, 0) door5();
    on_face(B, W - 14.5, 0) window(1.3, 2.6, FLOOR + 4.2);     // "1-lt 15 x 30" pantry sash
    on_face(B, W - 21, 0) window(1.3, 2.6, FLOOR + 4.2);       // closet
    // x = 24 end (side 3, plan left): kitchen 5'6", dining 18'6" from the back;
    // x = 0 end (side 2, plan right): bedroom 9'6", living room 20' from the back
    for (y = [5.5, 18.5]) on_face(B, y, 3) win22();
    for (y = [9.5, 20])   on_face(B, y, 2) win22();
}
// ---- interior (16 Dec 2026, ESTIMATE layout from the blueprint's room names) ----------
WT = 0.6;                                                           // wall thickness
module cutout(x, side, w, h, sill) on_face(B, x, side) translate([-ft(w) / 2, ft(sill), -ft(WT + 0.5)]) cube([ft(w), ft(h), ft(WT + 0.6)]);
module hollow_walls() {
    wall_paint(0) difference() {
        fbox(0, 0, 0.5, W, D, PLATE - 0.5);
        fbox(WT, WT, FLOOR, W - 2 * WT, D - 2 * WT, PLATE);
        for (x = [W - 5.5, W - 14.5]) cutout(x, 1, SW, SH, SILL);
        cutout(4, 1, 2.67, 6.67, FLOOR);  cutout(W - 6, 0, 2.67, 6.67, FLOOR);
        for (x = [W - 14.5, W - 21]) cutout(x, 0, 1.3, 2.6, FLOOR + 4.2);
        for (y = [5.5, 18.5]) cutout(y, 3, SW, SH, SILL);
        for (y = [9.5, 20])   cutout(y, 2, SW, SH, SILL);
    }
    paint("doors") fbox(WT, WT, FLOOR - 0.05, W - 2 * WT, D - 2 * WT, 0.05);           // wood floor
    hi = PLATE - FLOOR - (DEPOT_ROOF ? 0.4 : -0.2);
    paint("stucco") {                                                                // plaster partitions with doorways
        fbox(12 - 0.2, WT, FLOOR, 0.4, 4.5, hi);  fbox(12 - 0.2, 7.5, FLOOR, 0.4, 10, hi);  fbox(12 - 0.2, 20.5, FLOOR, 0.4, D - WT - 20.5, hi);
        fbox(WT, 13 - 0.2, FLOOR, 3, 0.4, hi);    fbox(6.5, 13 - 0.2, FLOOR, 5.3, 0.4, hi);
        fbox(12.2, 13 - 0.2, FLOOR, 5.3, 0.4, hi); fbox(20.5, 13 - 0.2, FLOOR, W - WT - 20.5, 0.4, hi);
    }
    paint("trim")  { fbox(14.5, 8.8, FLOOR, 3, 2.2, 2.6); fbox(14.8, 10.2, FLOOR + 2.6, 0.5, 0.5, PLATE - FLOOR - 3.2); }   // kitchen range
    paint("doors") { fbox(20, 3, FLOOR, 3.2, 5, 2.5); fbox(13, WT + 0.1, FLOOR, 5, 2, 3); }                           // work table, sink cupboard
    paint("doors") { fbox(16, 17, FLOOR, 5, 3.5, 2.5); for (c = [[15, 18], [21.2, 18], [17.5, 15.7], [17.5, 20.7]]) fbox(c[0], c[1], FLOOR, 1.4, 1.4, 1.5);
                     fbox(22.6, 21, FLOOR, 1.6, 4, 3); }                                                             // dining table, chairs, sideboard
    paint("doors") { fbox(WT + 0.2, 2, FLOOR, 6.5, 4.5, 2); fbox(WT + 0.2, 2, FLOOR, 0.3, 4.5, 4); fbox(8, WT + 0.1, FLOOR, 3.5, 1.8, 3.2); }   // bed, dresser
    paint("trim")  { fbox(9, 15, FLOOR, 2, 2, 3.2); fbox(9.7, 15.7, FLOOR + 3.2, 0.6, 0.6, PLATE - FLOOR - 3.8); }    // parlour stove
    paint("doors") { fbox(WT + 0.2, 16, FLOOR, 2.4, 6, 2.6); fbox(4.5, 18, FLOOR, 3, 3, 2.5); fbox(5, 22.5, FLOOR, 2, 2, 3); }   // settee, table, rocker
}
module roofpart() {
    roof(0, W, 0, D, PLATE, RISE, 2, OV);
    // open rake: barge boards on both gables
    paint("trim") for (y = [-1.05, D + 0.8]) translate([0, ft(y + 0.25), ft(PLATE)]) rotate([90, 0, 0])
        linear_extrude(ft(0.25)) difference() {
            polygon([[-ft(OV), -ft(RISE * OV)], [ft(W / 2), ft(RISE * W / 2)], [ft(W + OV), -ft(RISE * OV)]]);
            polygon([[-ft(OV) + 1, -ft(RISE * OV) - 1], [ft(W / 2), ft(RISE * W / 2 - 0.8)], [ft(W + OV) - 1, -ft(RISE * OV) - 1]]);
        }
    // king-post trusses in the gables, just proud of the gable walls
    paint("trim") for (y = [-0.12, D + 0.12]) translate([0, ft(y) + (y < 0 ? 0 : ft(0.25)), ft(PLATE)]) rotate([90, 0, 0])
        linear_extrude(ft(0.25)) truss_2d();
    // chimney top: from the ceiling up through the roof, corbelled cap
    paint("chimney") {
        fbox(CX - 0.75, CY - 0.75, PLATE, 1.5, 1.5, RIDGE + 2.2 - PLATE);
        fbox(CX - 0.95, CY - 0.95, RIDGE + 1.8, 1.9, 1.9, 0.35);
    }
}
module stoop(x0, y0, dir) {                     // 8 x 4 ft porch deck with 3'6" steps; dir +1 front, -1 back
    yd = dir > 0 ? y0 : y0 - 4;
    paint("platform") {
        fbox(x0, yd, FLOOR - 0.35, 8, 4, 0.35);
        for (i = [0 : 1]) fbox(x0 + 2.25, dir > 0 ? y0 + 4 + i : y0 - 5 - i, 0, 3.5, 1, FLOOR - 0.35 - (i + 1) * (FLOOR / 3));
    }
    paint("foundation") for (x = [x0 + 0.2, x0 + 7.2]) fbox(x, dir > 0 ? y0 + 3 : y0 - 3.8, 0, 0.6, 0.6, FLOOR - 0.35);
}
module porches() { stoop(0, D, 1); stoop(W - 10, 0, -1); }

module cut() {
    if (QX < 0 && QY < 0) children();
    else intersection() {
        children();
        fbox(QX < 0 ? -20 : QX == 0 ? -20 : W / 2, QY < 0 ? -20 : QY == 0 ? -20 : D / 2, -1,
             QX < 0 ? W + 40 : W / 2 + 20, QY < 0 ? D + 40 : D / 2 + 20, 60);
    }
}
cut() {
    if (PART == "all" || PART == "body")    body();
    if ((PART == "all" && DEPOT_ROOF) || PART == "roof") roofpart();
    if (PART == "all" || PART == "porches") porches();
}
