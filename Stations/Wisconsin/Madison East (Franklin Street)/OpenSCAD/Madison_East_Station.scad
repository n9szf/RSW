// =====================================================================
//  MILWAUKEE ROAD - EAST MADISON PASSENGER DEPOT (Franklin Street)
//  Madison, Wisconsin. Closed 1952, when all trains moved to West Madison.
//  Rib Side Works, G scale (1:29).  FIRST SHAPE MODEL for review.
//
//  Sources (private reference, RSW / reference / Stations / Wisconsin /
//  Madison East): Milwaukee Public Library drawings 16-1041-3 to -10 and
//  two valuation photos. The drawings are the 1917 job: a NEW BAGGAGE
//  ROOM BUILDING, the old baggage room turned into more waiting room,
//  and platform shelter sheds. The old depot itself appears only as a
//  floor plan and in outline on one small track-side elevation, so:
//
//  KNOWN (figures read): women's and men's waiting rooms about 22 ft 6 in
//    each with the ticket office between; depot about 62 ft 4 in long;
//    old baggage room 24 ft 11 in; new baggage building 46 ft; ceiling
//    15 ft 6 in; window openings 3 ft x 7 ft 6 in.
//  MEASURED (scaled off the 1/8 in elevation and the plan, +/- 1 ft):
//    all heights, depths, roof outlines, positions of dormers.
//  FROM THE PHOTOS / ESTIMATE: everything about how the old depot's
//    walls, dormers, frieze and awning actually look.
//  Valuation notes: slate roof, metal ridges and hips with finials,
//    common brick walls, stone water table and sills.
//
//  INTERIOR (19 Dec 2026, interior backfill): INTERIOR = true by default; ROOF = false takes roofs, deck,
//    dormers and awnings off to look in.  Room split from the 1917 plan; fittings ESTIMATE.
//
//  Layout: x = feet along the track from the far end of the new baggage
//  building. y = 0 is the track-side wall of the depot, the street side
//  is +y. z = 0 is the platform.
// =====================================================================

// Colours by paint, read by Blender/make_glb.py so the 3D file is in colour (24 Dec 2026).  PAINT = "" everything, a paint name = only that paint.
PAINT = "";
PAINTS = [["c_1b1b1b", "#1B1B1B"], ["c_b3261e", "#B3261E"], ["c_white", "#FFFFFF"], ["brick", "#B9AE98"], ["brick_dark", "#A59A84"], ["glass", "#BFD6E0"], ["iron", "#2A2A2A"], ["metal", "#5E6B5E"], ["pave", "#77706A"], ["plaster", "#E4DCC8"], ["sash", "#EDE7D6"], ["slate", "#4A4E52"], ["stone", "#D8D2C0"], ["stucco", "#8F8C84"], ["trim", "#2F4A3A"], ["wood", "#8A6440"]];
function pn(c) = let (k = [for (p = [["c_1b1b1b", "#1B1B1B"], ["c_b3261e", "#B3261E"], ["c_white", "white"], ["brick", "#B9AE98"], ["brick_dark", "#A59A84"], ["glass", "#BFD6E0"], ["iron", "#2A2A2A"], ["metal", "#5E6B5E"], ["pave", "#77706A"], ["plaster", "#E4DCC8"], ["sash", "#EDE7D6"], ["slate", "#4A4E52"], ["stone", "#D8D2C0"], ["stucco", "#8F8C84"], ["trim", "#2F4A3A"], ["wood", "#8A6440"]]) if (p[1] == c) p[0]]) k[0];
module paint(c, a = 1) if (PAINT == "" || PAINT == pn(c)) color(c, a) children();
SCALE = 29;
ERA   = 1945;      // 1925 = after the 1917 work: tall Victorian roof with gables, dormers and finials, shelter shed
                   // 1945 = as in the 1940s photo: plain hipped roof, awning on the track side only, no shed,
                   //        FRANKLIN ST sign and the railroad's sign board on the roof. (When the roof was
                   //        rebuilt is not known - between the two photos, about 1925 to 1940.)
SHOW  = "all";     // all, depot, addition, baggage, sheds, platform
INTERIOR = true;   // 19 Dec 2026 (interior backfill): hollow walls with the openings cut, wood floor, rooms and fittings
ROOF     = true;   // false = no roofs, deck, dormers, chimneys or awnings, to look into the rooms (roof-off view)
SHEDS = ERA < 1940;   // shelter shed at the depot end, toward the street (gone by the 1940s photo)
// Built 1886 (Victorian Gothic), replacing an 1869 station; demolished 1952. 501 East Wilson Street.
function f(ft) = ft * 304.8 / SCALE;

// ---------------- sizes in feet ----------------
bag_l = 46.7;  bag_w = 22;   bag_h = 14;      // 1917 baggage building: stucco, flat roof      KNOWN length, rest MEASURED
drive = 11.8;                                 // covered driveway ("pavilion") between          MEASURED
add_l = 24.9;  add_w = 17.6; add_eave = 14;  add_ridge = 22.5;   // old baggage room, made waiting room in 1917
dep_l = 62.3;  dep_w = 24.5;                  // the old depot                                  KNOWN / MEASURED
wall_h = 17;   deck_h = 27;                   // eave and the flat top of the main roof         MEASURED
hip_h  = 29;                                  // top of the plain 1940s roof                    ESTIMATE from the photo
gable_w = 16;  gable_h = 33.5;                // centre gables, track and street side           MEASURED
awn_h = 9.5;   awn_out = 6;                   // awning roof round the depot                    MEASURED / photo
x_add = bag_l + drive;   x_dep = x_add + add_l;   xc = x_dep + dep_l / 2;
y_add = (dep_w - add_w) / 2;

GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
brick = "#B9AE98"; brick2 = "#A59A84"; stucco = "#8F8C84"; stone = "#D8D2C0"; slate = "#4A4E52"; trim = "#2F4A3A"; glass = "#BFD6E0"; sash = "#EDE7D6"; pave = "#77706A"; metal = "#5E6B5E";

module box(x0, y0, z0, l, w, h) { translate([f(x0), f(y0), f(z0)]) cube([f(l), f(w), f(h)]); }
module on_wall(x, y, side) { translate([f(x), f(y), 0]) rotate([90, 0, side ? 180 : 0]) children(); }   // side 0 faces -y (track), 1 faces +y (street)
module on_end(x, y, side) { translate([f(x), f(y), 0]) rotate([90, 0, side ? 90 : -90]) children(); }    // side 0 faces -x, 1 faces +x
module win2d(w, h, arch = false) { if (arch) { translate([-w / 2, 0]) square([w, h - w / 2]); translate([0, h - w / 2]) circle(d = w, $fn = 48); } else translate([-w / 2, 0]) square([w, h]); }
module pane(w, h, sill, arch = false, nx = 2, ny = 2) {      // a window drawn at the origin of a wall, proud by a hair
    translate([0, f(sill), f(0.02)]) {
        paint(glass, GLASS_ALPHA) linear_extrude(f(0.1)) win2d(f(w), f(h), arch);
        paint(trim) linear_extrude(f(0.3)) difference() { win2d(f(w), f(h), arch); offset(-f(0.25)) win2d(f(w), f(h), arch); }
        paint(sash) for (k = [1 : 1 : nx - 1]) translate([-f(w) / 2 + k * f(w) / nx - f(0.1), 0, 0]) cube([f(0.2), f(h) - (arch ? f(w) * 0.07 : 0), f(0.25)]);
        paint(sash) for (k = [1 : 1 : ny - 1]) translate([-f(w) / 2, k * f(arch ? h - w / 2 : h) / ny - f(0.1), 0]) cube([f(w), f(0.2), f(0.25)]);
        paint(stone) translate([-f(w) / 2 - f(0.3), -f(0.5), 0]) cube([f(w) + f(0.6), f(0.5), f(0.6)]);
        if (!arch) paint(stone) translate([-f(w) / 2 - f(0.4), f(h), 0]) cube([f(w) + f(0.8), f(0.8), f(0.45)]);
    }
}
module finial(x, y, z) { paint(metal) translate([f(x), f(y), f(z)]) { cylinder(d = f(0.25), h = f(3.5), $fn = 10); translate([0, 0, f(1.2)]) sphere(d = f(0.8), $fn = 16); } }

// ---------------- the old depot ----------------
module wall_gable(side) {                    // centre gable rising through the eave, with the big arched window
    y = side ? dep_w : 0;
    on_wall(xc, y, side) {
        paint(brick) translate([0, 0, -f(1.2)]) linear_extrude(f(2)) polygon([[-f(gable_w) / 2, f(wall_h) - f(0.5)], [f(gable_w) / 2, f(wall_h) - f(0.5)], [f(gable_w) / 2, f(wall_h + 6.5)], [0, f(gable_h)], [-f(gable_w) / 2, f(wall_h + 6.5)]]);
        translate([0, 0, f(0.8)]) pane(9, 7.5, wall_h + 1.5, true, 4, 2);
        paint(stone) translate([0, 0, f(0.8)]) linear_extrude(f(0.3)) difference() { translate([0, f(wall_h + 1.5)]) win2d(f(10.4), f(8.4), true); translate([0, f(wall_h + 1.5)]) win2d(f(9), f(7.5), true); translate([-f(6), f(wall_h)]) square([f(12), f(1.5)]); }
        paint(stone) translate([0, 0, f(0.8)]) linear_extrude(f(0.2)) polygon([[-f(gable_w) / 2 - f(0.4), f(wall_h + 6.5)], [0, f(gable_h) + f(0.5)], [f(gable_w) / 2 + f(0.4), f(wall_h + 6.5)], [f(gable_w) / 2 + f(0.4), f(wall_h + 5.8)], [0, f(gable_h) - f(0.3)], [-f(gable_w) / 2 - f(0.4), f(wall_h + 5.8)]]);
    }
    // its roof, running back into the main roof
    paint(slate) translate([f(xc), f(side ? dep_w + 0.8 : -0.8), 0]) rotate([90, 0, side ? 180 : 0]) translate([0, 0, -f(dep_w / 2)])
        linear_extrude(f(dep_w / 2 - 1.5)) polygon([[-f(gable_w) / 2 + f(0.5), f(wall_h + 6)], [0, f(gable_h) - f(0.6)], [f(gable_w) / 2 - f(0.5), f(wall_h + 6)]]);
    finial(xc, side ? dep_w + 0.2 : -0.2, gable_h);
}
module dormer(x, side) {                     // small hip-roofed dormers either side of the gable
    y = side ? dep_w - 0.4 : 0.4;
    paint(brick) box(x - 3.5, side ? y - 5 : y, wall_h - 0.5, 7, 5, 5.5);
    for (d = [-1.4, 1.4]) on_wall(x + d, y, side) pane(2.2, 3.6, wall_h + 0.9, false, 1, 2);
    paint(slate) hull() { box(x - 4, side ? y - 5.5 : y - 0.5, wall_h + 5, 8, 6, 0.2); box(x - 0.2, side ? y - 2.7 : y + 2.3, wall_h + 9, 0.4, 0.4, 0.1); }
    finial(x, side ? y - 2.5 : y + 2.5, wall_h + 9);
}
module end_dormer(e) {                        // gabled dormer on each end slope of the roof, small square window (photos)
    x = e ? x_dep + dep_l - 0.2 : x_dep + 0.2;
    paint(brick2) translate([f(x), f(dep_w / 2), f(wall_h + 1)]) rotate([90, 0, e ? 90 : -90]) translate([0, 0, -f(1)]) linear_extrude(f(1.6)) polygon([[-f(4), 0], [f(4), 0], [0, f(6)]]);
    on_end(x + (e ? 0.6 : -0.6), dep_w / 2, e) pane(2.4, 2.2, wall_h + 2, false, 2, 2);
    paint(slate) translate([f(x + (e ? 0.9 : -0.9)), f(dep_w / 2), f(wall_h + 1)]) rotate([90, 0, e ? 90 : -90]) translate([0, 0, -f(7)]) linear_extrude(f(7.2)) polygon([[-f(4.6), -f(0.3)], [0, f(6.5)], [f(4.6), -f(0.3)], [f(4.6), f(0.2)], [0, f(7)], [-f(4.6), f(0.2)]]);
}
module depot() {
    paint(stone) ring(x_dep - 0.3, -0.3, 0, dep_l + 0.6, dep_w + 0.6, 2.5);                // stone water table
    if (!INTERIOR) paint(brick) box(x_dep, 0, 2.5, dep_l, dep_w, wall_h - 2.5);
    else { paint(brick) difference() { box(x_dep, 0, 2.5, dep_l, dep_w, wall_h - 2.5); dep_cuts(); }
           depot_inside(); }
    // decorated frieze band above the awning (shown as a raised band with blocks)
    paint(brick2) ring(x_dep - 0.25, -0.25, 13.2, dep_l + 0.5, dep_w + 0.5, 3.2);
    paint(stone) { ring(x_dep - 0.4, -0.4, 13, dep_l + 0.8, dep_w + 0.8, 0.4); ring(x_dep - 0.8, -0.8, wall_h - 0.6, dep_l + 1.6, dep_w + 1.6, 0.6);
        n = round(dep_l / 2); for (k = [0 : n], s = [0, 1]) box(x_dep + k * dep_l / n - 0.25, s ? dep_w + 0.2 : -0.5, 13.9, 0.5, 0.3, 1.8); }
    if (!ROOF) { }
    else if (ERA < 1940) {
        // main roof: steep hip with a flat deck, centre gables, dormers, finials
        paint(slate) hull() { box(x_dep - 1.2, -1.2, wall_h, dep_l + 2.4, dep_w + 2.4, 0.3); box(x_dep + 5, 5.5, deck_h - 0.1, dep_l - 10, dep_w - 11, 0.1); }
        paint(metal) box(x_dep + 4.8, 5.3, deck_h, dep_l - 9.6, dep_w - 10.6, 0.3);
        for (x = [x_dep + 5, x_dep + dep_l - 5], y = [5.5, dep_w - 5.5]) finial(x, y, deck_h);
        for (s = [0, 1]) { wall_gable(s); for (dx = [-17, 17]) dormer(xc + dx, s); }
        for (e = [0, 1]) end_dormer(e);
        paint(brick) { box(xc - 5.5, dep_w / 2 - 1.5, deck_h - 4, 3, 3, 12); box(x_dep + 9, dep_w / 2 - 1.2, deck_h - 3, 2.4, 2.4, 7); }
        paint(stone) { box(xc - 5.8, dep_w / 2 - 1.8, deck_h + 8, 3.6, 3.6, 0.6); box(x_dep + 8.7, dep_w / 2 - 1.5, deck_h + 4, 3, 3, 0.5); }
    } else {
        // 1940s: one plain hipped roof with a wide eave on brackets
        paint(slate) hull() { box(x_dep - 2.5, -2.5, wall_h, dep_l + 5, dep_w + 5, 0.3); box(x_dep + dep_w / 2, dep_w / 2 - 0.2, hip_h - 0.05, dep_l - dep_w, 0.4, 0.05); }
        paint(stone) { n = round(dep_l / 2.5); for (k = [0 : n], s = [0, 1]) box(x_dep + k * dep_l / n - 0.25, s ? dep_w : -2.2, wall_h - 1.3, 0.5, 2.2, 1.3);
            m = round(dep_w / 2.5); for (k = [0 : m]) box(x_dep + dep_l, k * dep_w / m - 0.25, wall_h - 1.3, 2.2, 0.5, 1.3); }
        // the railroad's sign board on the end slope of the roof, and the station name on the end wall
        translate([f(x_dep + dep_l + 0.3), f(dep_w / 2 + 4), f(wall_h + 4.6)]) rotate([90, 0, 90]) rotate([0, 0, -14]) {    // stands upright above the eave
            paint("#B3261E") translate([-f(3.6), -f(2.6), 0]) cube([f(7.2), f(5.2), f(0.3)]);
            paint("white") translate([0, 0, f(0.3)]) linear_extrude(f(0.08)) { translate([0, f(0.7)]) text("The", size = f(0.8), halign = "center", font = "Liberation Sans:style=Bold Italic"); translate([0, -f(0.6)]) text("MILWAUKEE", size = f(0.9), halign = "center", font = "Liberation Sans:style=Bold"); translate([0, -f(1.9)]) text("ROAD", size = f(0.9), halign = "center", font = "Liberation Sans:style=Bold"); }
        }
        translate([f(x_dep + dep_l + 0.05), f(dep_w / 2), f(11.3)]) rotate([90, 0, 90]) { paint("#1B1B1B") translate([-f(4.2), -f(0.65), 0]) cube([f(8.4), f(1.3), f(0.2)]); paint("white") translate([0, 0, f(0.2)]) linear_extrude(f(0.06)) text("FRANKLIN ST", size = f(0.75), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
    }
    // ticket office bay, track side
    translate([f(xc), 0, 0]) { paint(stone) linear_extrude(f(2.5)) polygon([[-f(6.5), 0], [f(6.5), 0], [f(3.6), -f(3.6)], [-f(3.6), -f(3.6)]]);
        paint(brick) translate([0, 0, f(2.5)]) difference() { linear_extrude(f(9)) polygon([[-f(6.5), 0], [f(6.5), 0], [f(3.6), -f(3.6)], [-f(3.6), -f(3.6)]]);
            if (INTERIOR) translate([0, 0, -f(2.3)]) linear_extrude(f(10.4)) polygon([[-f(5.6), f(0.5)], [f(5.6), f(0.5)], [f(3.2), -f(2.7)], [-f(3.2), -f(2.7)]]); }
        paint(glass, GLASS_ALPHA) translate([0, 0, f(4)]) linear_extrude(f(6)) polygon([[-f(6.1), -f(0.5)], [f(6.1), -f(0.5)], [f(3.5), -f(3.75)], [-f(3.5), -f(3.75)]]); }
    // ground floor openings, from the floor plan: 3 ft x 7 ft 6 in windows in pairs, a door to each waiting room
    for (s = [0, 1], sg = [-1, 1]) {
        for (c = [27, 11.3], d = [-1.9, 1.9]) on_wall(xc + sg * c + d, s ? dep_w : 0, s) pane(3, 7.5, 3.5, false, 1, 2);
        on_wall(xc + sg * 17.8, s ? dep_w : 0, s) pane(4.5, 9.5, 0.2, false, 2, 3);                           // doors, with a transom
    }
    for (d = [-3, 3]) on_wall(xc + d, dep_w, 1) pane(2.5, 4, 6.5, false, 1, 2);                               // toilets: high windows, street side
    for (y = [4.2, dep_w - 4.2]) on_end(x_dep + dep_l, y, 1) pane(3, 7.5, 3.5, false, 1, 2);                  // men's waiting room end: a window each side of the arch
    // men's waiting room end: half-round window in a stone arch, a tall window each side (1940s photo)
    on_end(x_dep + dep_l, dep_w / 2, 1) { translate([0, f(5.5), f(0.02)]) { paint(glass, GLASS_ALPHA) linear_extrude(f(0.1)) intersection() { circle(d = f(8.5), $fn = 60); translate([-f(5), 0]) square(f(10)); }
        paint(sash) { translate([-f(0.12), 0, 0]) cube([f(0.24), f(4.2), f(0.3)]); translate([-f(4.25), 0, 0]) cube([f(8.5), f(0.3), f(0.3)]); }
        paint(stone) linear_extrude(f(0.35)) intersection() { difference() { circle(d = f(11), $fn = 60); circle(d = f(8.5), $fn = 60); } translate([-f(6), -f(0.01)]) square(f(12)); }
        paint(stone) translate([-f(5.5), -f(0.7), 0]) cube([f(11), f(0.7), f(0.5)]); } }                                        // big arched window, men's waiting room end (photo)
    if (!ROOF) { }
    else if (ERA < 1940) {
        // awning roof on brackets, all round except where the addition joins
        paint(slate) difference() {
            hull() { box(x_dep - awn_out + 4, -awn_out, awn_h, dep_l + awn_out * 2 - 4, dep_w + 2 * awn_out, 0.3); box(x_dep, -0.2, awn_h + 3.4, dep_l + 0.2, dep_w + 0.4, 0.2); }
            box(x_dep + 0.05, 0.05, awn_h - 1, dep_l - 0.1, dep_w - 0.1, 6);
            box(x_dep - awn_out - 1, y_add, awn_h - 1, awn_out + 1, add_w, 6);
        }
        awn_brackets(x_dep + 1, x_dep + dep_l - 1, 8, 0);  awn_brackets(x_dep + 1, x_dep + dep_l - 1, 8, 1);
    } else {
        // 1940s: awning on the track side only, running on past the old baggage room to the baggage building
        paint(slate) hull() { box(bag_l, -awn_out, awn_h, x_dep + dep_l - bag_l, 0.3, 0.3); box(bag_l, -0.2, awn_h + 3.4, x_dep + dep_l - bag_l, 0.2, 0.2); }
        paint(slate) hull() { box(bag_l, -awn_out, awn_h, x_add + add_l - bag_l, 0.3, 0.3); box(bag_l, y_add, awn_h + 3.4, x_add + add_l - bag_l, 0.2, 0.2); }
        awn_brackets(x_dep + 1, x_dep + dep_l - 1, 8, 0);
    }
}

// ---------------- interior (19 Dec 2026, interior backfill) ----------------
// Rooms KNOWN from the 1917 floor plan: women's and men's waiting rooms about 22 ft 6 in each with the
// ticket office between (men's room at the arched-window end, +x); old baggage room = waiting room
// since 1917; 1917 baggage building (baggage room, office at the street end by the office door).
// Fittings, colours, floor level, toilet sizes and the doorways between rooms are ESTIMATE.
FLR = 0.3;                                    // floor above the platform (doors sit at 0.2)  ESTIMATE
wood = "#8A6440"; plaster = "#E4DCC8"; iron = "#2A2A2A";
module ring(x0, y0, z0, l, w, h) { if (!INTERIOR) box(x0, y0, z0, l, w, h);
    else difference() { box(x0, y0, z0, l, w, h); box(x0 + 1.05, y0 + 1.05, z0 - 0.1, l - 2.1, w - 2.1, h + 0.2); } }
module cut(x, y, side, w, h, sill) {           // opening through a 1 ft wall; side 0 track (-y), 1 street, 2 -x end, 3 +x end
    if (side < 2) box(x - w / 2, y - 1.5, sill, w, 3, h);
    else box(x - 1.5, y - w / 2, sill, 3, w, h); }
module dep_cuts() {
    box(x_dep + 1, 1, 2.4, dep_l - 2, dep_w - 2, wall_h - 2.4 - (ROOF ? 0.5 : -1));
    for (s = [0, 1], sg = [-1, 1]) { for (c = [27, 11.3], d = [-1.9, 1.9]) cut(xc + sg * c + d, s ? dep_w : 0, s, 3, 7.5, 3.5);
        cut(xc + sg * 17.8, s ? dep_w : 0, s, 4.5, 9.5, 0.2); }
    for (d = [-3, 3]) cut(xc + d, dep_w, 1, 2.5, 4, 6.5);
    for (y = [4.2, dep_w - 4.2]) cut(x_dep + dep_l, y, 3, 3, 7.5, 3.5);
    cut(x_dep + dep_l, dep_w / 2, 3, 8.5, 4.25, 5.5);
    cut(xc, 0, 0, 11, 6, 4);                                                   // into the bay
    cut(x_dep, dep_w / 2, 2, 5, 8, 0.2);                                       // doorway to the 1917 waiting room (old baggage room)  ESTIMATE
}
module add_cuts() {
    box(x_add - 1, y_add + 0.8, 0.2, add_l + 1, add_w - 1.6, add_eave);
    for (x = [x_add + 5, x_add + 12.5, x_add + 20]) { cut(x, y_add, 0, 3, 7.5, 3.5); cut(x, y_add + add_w, 1, 3, 7.5, 3.5); }
}
module bag_cuts() {
    y0 = y_add;
    box(0.8, y0 + 0.8, 0.2, bag_l - 1.6, bag_w - 1.6, bag_h - 0.2 - (ROOF ? 1.2 : -1));
    cut(7, y0, 0, 7, 2.6, 8.2); cut(20, y0, 0, 9, 9, 0.3); for (x = [30, 36]) cut(x, y0, 0, 3, 6.5, 4); cut(42.5, y0, 0, 3, 7.5, 0.3);
    cut(40, y0 + bag_w, 1, 3, 7.5, 0.3); cut(33, y0 + bag_w, 1, 3.5, 3, 7); cut(21, y0 + bag_w, 1, 9, 9, 0.3); cut(8, y0 + bag_w, 1, 7.5, 2.6, 8.2);
    for (y = [y0 + 6, y0 + 16]) cut(0, y, 2, 7, 2.6, 8.2);
}
module bench(x, y, l, along = true) { paint(wood) if (along) { box(x, y, FLR, l, 1.5, 1.4); box(x, y + 1.3, FLR, l, 0.2, 3.2); }
                                       else { box(x, y, FLR, 1.5, l, 1.4); box(x + 1.3, y, FLR, 0.2, l, 3.2); } }
module stove(x, y) { paint(iron) { translate([f(x), f(y), f(FLR)]) cylinder(d = f(2), h = f(3.5), $fn = 24); translate([f(x), f(y), f(FLR + 3.5)]) cylinder(d = f(0.6), h = f(6), $fn = 12); } }
module partition(x, door = true) { paint(plaster) difference() { box(x - 0.2, 1, FLR, 0.4, dep_w - 2, wall_h - FLR - (ROOF ? 0.5 : 0));
    if (door) box(x - 1, dep_w / 2 + 2, FLR - 0.1, 2, 3.5, 7.6); } }
module depot_inside() {
    xa = x_dep + 22.5; xb = x_dep + dep_l - 22.5;                              // office between xa and xb   KNOWN (plan)
    paint(wood) box(x_dep + 1, 1, 0, dep_l - 2, dep_w - 2, FLR);                // wood floor
    partition(xa); partition(xb);
    // women's waiting room (x_dep .. xa)
    bench(x_dep + 2, dep_w - 2.8, 8); bench(x_dep + 12, dep_w - 2.8, 8); bench(x_dep + 2, 1.2, 16, true);
    stove(x_dep + 11, dep_w / 2);
    // men's waiting room (xb .. end)
    bench(xb + 2, dep_w - 2.8, 8); bench(xb + 12, dep_w - 2.8, 8); bench(xb + 6, 1.2, 12, true);
    stove(xb + 11, dep_w / 2);
    // ticket office: counters with ticket windows into both waiting rooms, agent's desk in the bay, safe, ticket case
    paint(wood) { box(xa + 0.2, 3, FLR, 2, 9, 3.5); box(xb - 2.2, 3, FLR, 2, 9, 3.5);
        box(xc - 3, -1.5, FLR, 6, 2.5, 2.6);                                     // telegraph table in the bay
        box(xc - 2, 6, FLR, 4, 1.2, 6.5); }                                      // ticket case
    paint(iron) box(xc + 4, 9, FLR, 2.5, 2.5, 3.5);                              // safe
    // toilets on the street side of the office (high windows)  ESTIMATE
    paint(plaster) for (d = [-1, 1]) difference() { box(xc + (d < 0 ? -6.5 : 0.2), dep_w - 7, FLR, 6.3, 6, 8); box(xc + (d < 0 ? -6.1 : 0.6), dep_w - 6.6, FLR - 0.1, 5.5, 5.2, 9); box(xc + (d < 0 ? -4.5 : 2), dep_w - 7.5, FLR - 0.1, 2.4, 1, 7); }
    // 1917 waiting room in the old baggage room
    paint(wood) box(x_add, y_add + 0.8, 0, add_l, add_w - 1.6, FLR);
    for (x = [x_add + 1.5, x_add + 12]) bench(x, y_add + add_w - 2.5, 9);
    bench(x_add + 4, y_add + 1, 16);
}
module bag_inside() {
    y0 = y_add;
    paint(plaster) difference() { box(36.5, y0 + 0.8, 0.3, 0.4, bag_w - 1.6, bag_h - 1.5 - (ROOF ? 0.2 : 0)); box(36, y0 + bag_w / 2 - 1.5, 0.2, 1.5, 3, 7.5); }   // office partition  ESTIMATE
    paint(wood) { box(4, y0 + 2, 0.3, 7, 3, 1.2); box(4, y0 + 2, 1.5, 7, 0.3, 3); for (k = [0 : 3]) box(14 + k * 3.5, y0 + bag_w - 4, 0.3, 3, 2, 2.2);   // baggage cart, trunks
        box(39, y0 + 1.5, 0.3, 5, 2.5, 2.6); }                                   // office desk
    paint(iron) { box(28, y0 + 8, 0.3, 4, 3, 0.4); box(31.5, y0 + 8, 0.3, 0.4, 0.4, 4); }   // platform scale
}

module awn_brackets(x0, x1, n, s) {
    paint(trim) for (x = [x0 : (x1 - x0) / n : x1]) translate([f(x), f(s ? dep_w : 0), f(awn_h)]) rotate([90, 0, s ? -90 : 90]) translate([0, 0, -f(0.2)]) linear_extrude(f(0.4)) polygon([[0, 0], [f(awn_out - 0.5), 0], [f(awn_out - 0.5), -f(0.5)], [f(0.5), -f(5)], [0, -f(5)]]);
}

// ---------------- old baggage room, waiting room since 1917 ----------------
module addition() {
    paint(stone) ring(x_add, y_add - 0.3, 0, add_l, add_w + 0.6, 2.5);
    paint(stone) if (INTERIOR) box(x_add + 0.8, y_add + 0.8, 0, add_l, add_w - 1.6, 0.3);
    paint(brick) { difference() { box(x_add, y_add, 2.5, add_l, add_w, add_eave - 2.5); if (INTERIOR) add_cuts(); }
        translate([f(x_add), f(y_add), f(add_eave)]) rotate([90, 0, 90]) linear_extrude(f(0.8)) polygon([[0, 0], [f(add_w), 0], [f(add_w) / 2, f(add_ridge - add_eave)]]); }
    if (ROOF) paint(slate) translate([f(x_add - 0.8), f(y_add), f(add_eave)]) rotate([90, 0, 90]) linear_extrude(f(add_l + 0.8))
        polygon([[-f(1.5), -f(0.7)], [f(add_w) / 2, f(add_ridge - add_eave) + f(0.5)], [f(add_w) + f(1.5), -f(0.7)], [f(add_w) + f(1.5), -f(1.2)], [-f(1.5), -f(1.2)]]);
    for (x = [x_add + 5, x_add + 12.5, x_add + 20]) { on_wall(x, y_add, 0) pane(3, 7.5, 3.5, false, 1, 2); on_wall(x, y_add + add_w, 1) pane(3, 7.5, 3.5, false, 1, 2); }
    on_end(x_add, dep_w / 2, 0) pane(3, 2, add_eave + 3.5, false, 3, 1);                                      // louvre in the gable
}

// ---------------- 1917 baggage building ----------------
module baggage() {
    y0 = y_add;
    paint(stone) box(-0.2, y0 - 0.2, 0, bag_l + 0.4, bag_w + 0.4, INTERIOR ? 0.3 : 2.2);                    // concrete base (floor when INTERIOR)
    if (INTERIOR) paint(stone) ring(-0.2, y0 - 0.2, 0, bag_l + 0.4, bag_w + 0.4, 2.2);
    paint(stucco) difference() { box(0, y0, 2.2, bag_l, bag_w, bag_h - 2.2); if (INTERIOR) bag_cuts(); }
    paint(metal) { ring(-0.7, y0 - 0.7, bag_h - 0.9, bag_l + 1.4, bag_w + 1.4, 0.9); ring(-0.3, y0 - 0.3, bag_h - 1.5, bag_l + 0.6, bag_w + 0.6, 0.6); }   // metal cornice
    if (ROOF && INTERIOR) paint(metal) box(0.5, y0 + 0.5, bag_h - 1.2, bag_l - 1, bag_w - 1, 0.4);                  // flat roof deck
    if (INTERIOR) bag_inside();
    paint(brick2) { box(bag_l - 4.5, y0 + bag_w - 4, 0, 3.5, 3.5, 23); }  paint(stone) box(bag_l - 4.8, y0 + bag_w - 4.3, 23, 4.1, 4.1, 0.6);              // chimney
    // track side: high window strip, baggage doors, two windows, office door
    on_wall(7, y0, 0) pane(7, 2.6, 8.2, false, 4, 1);
    on_wall(20, y0, 0) pane(9, 9, 0.3, false, 2, 2);
    for (x = [30, 36]) on_wall(x, y0, 0) pane(3, 6.5, 4, false, 1, 2);
    on_wall(42.5, y0, 0) pane(3, 7.5, 0.3, false, 1, 3);
    // street side: door, small window, double doors, window strip
    on_wall(40, y0 + bag_w, 1) pane(3, 7.5, 0.3, false, 1, 3);
    on_wall(33, y0 + bag_w, 1) pane(3.5, 3, 7, false, 2, 1);
    on_wall(21, y0 + bag_w, 1) pane(9, 9, 0.3, false, 2, 2);
    on_wall(8, y0 + bag_w, 1) pane(7.5, 2.6, 8.2, false, 4, 1);
    for (y = [y0 + 6, y0 + 16]) on_end(0, y, 0) pane(7, 2.6, 8.2, false, 4, 1);
    // roof over the driveway between the two buildings
    if (ROOF) paint(slate) box(bag_l, y0 - 3, bag_h - 2.2, drive, bag_w + 3, 0.6);
    paint(trim) box(bag_l, y0 - 3, bag_h - 3.2, drive, 0.6, 1);
}

// ---------------- platform shelter sheds ----------------
module shed_bay(x, y, l) {                   // umbrella shed: one row of posts, roof sloping up both ways
    paint(trim) { box(x + l / 2 - 0.5, y - 0.5, 0, 1, 1, 10.5);
        for (s = [-1, 1]) hull() { box(x + l / 2 - 0.3, y - 0.3, 5.5, 0.6, 0.6, 0.6); box(x + l / 2 - 0.3, y + s * 7 - 0.3, 11, 0.6, 0.6, 0.4); }
        for (s = [-1, 1]) hull() { box(x + l / 2 - 0.3, y - 0.3, 6.5, 0.6, 0.6, 0.6); box(x + l / 2 + s * (l / 2 - 1) - 0.3, y - 0.3, 10.5, 0.6, 0.6, 0.4); }
        box(x, y - 0.4, 10.5, l, 0.8, 0.8); }
    paint(slate) translate([f(x), f(y), 0]) rotate([90, 0, 90]) linear_extrude(f(l)) polygon([[-f(9), f(11)], [0, f(13)], [f(9), f(11)], [f(9), f(11.4)], [0, f(13.4)], [-f(9), f(11.4)]]);
}
module sheds() { for (k = [0 : 3]) shed_bay(x_dep + dep_l + 2 + k * 18, -4, 18); }      // four bents seen in the 1920s photo; length ESTIMATE
module platform() { paint(pave) box(-6, -awn_out - 14, -0.5, x_dep + dep_l + (SHEDS ? 84 : 12), awn_out + 14 + dep_w + 8, 0.5); }

if (SHOW == "all") { depot(); addition(); baggage(); if (SHEDS) sheds(); platform(); }
else if (SHOW == "depot") depot();
else if (SHOW == "addition") addition();
else if (SHOW == "baggage") baggage();
else if (SHOW == "sheds") sheds();
else if (SHOW == "platform") platform();
