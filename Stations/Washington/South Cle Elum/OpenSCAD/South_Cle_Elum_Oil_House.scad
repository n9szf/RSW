// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH.  BRICK OIL HOUSE (1908) WITH OPEN SHED
//  NRHP 03000305 (South Cle Elum Yard, 2003), site 13 "Oil House Foundation", contributing.
//  Only the concrete foundation survives; the model shows the building as it stood.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (NRHP text): brick masonry with an iron roof "for fire safety"; 24 ft x 14 ft 8 in inside,
//    25 ft 8 in x 16 ft 4 in outside, walls 10 in thick, on a concrete foundation, no concrete floor
//    slab found. An open wood-frame shed was attached on the east (seen in historic photos).
//    It stood in the heart of the yard, about 370 ft south of the depot's SW corner, with the yard
//    spur running along its north side.
//  ESTIMATE: wall height, roof form and pitch (gable, corrugated iron), every door and window, the
//    shed's size and roof, the ridge vent, colours.
//  x along the track (east +x), y = 0 back (south), spur side +y (north), feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  SHED: true / false.
//  PART: "all", "body" (brick house), "roof" (iron roof, lifts off) or "shed" (open shed with its roof).
// =====================================================================
SCALE = 29;
PART  = "all";
SHED  = true;
include <../../../_common/rsw_depot.scad>
COL_ROOF = "#6E7173";   // weathered galvanised iron (overrides the builder's shingle colour)
FLOOR = 0.75;           // earth / plank floor just above the foundation

L = 25 + 8 / 12; W = 16 + 4 / 12;   // NRHP, outside
PLATE = 10;             // estimate
RISE  = 1 / 3;          // 4 in 12, estimate
OV = 0.75; RAKE = 0.5;
RIB = 0.5;              // corrugation pitch, drawn coarser than the real 2 2/3 in so it reads in HO
SL = 12;                // shed length east of the wall, estimate
B = [0, L, 0, W, PLATE, RISE, 5, OV, 2];

module ribbed_slope(x0, l, ya, za, yb, zb, t) {       // one roof slope from (ya,za) to (yb,zb), ribs down the slope
    paint("roof") {
        hull() { fbox(x0, ya, za, l, 0.1, t); fbox(x0, yb, zb, l, 0.1, t); }
        for (x = [x0 + RIB / 2 : RIB : x0 + l - 0.1]) hull() { fbox(x, ya, za + t, 0.12, 0.1, 0.06); fbox(x, yb, zb + t, 0.12, 0.1, 0.06); }
    }
}
module iron_roof() {
    t = 0.2; eave = PLATE - OV * RISE; ridge = PLATE + RISE * W / 2;
    ribbed_slope(-RAKE, L + 2 * RAKE, -OV, eave, W / 2 - 0.05, ridge, t);
    ribbed_slope(-RAKE, L + 2 * RAKE, W + OV - 0.1, eave, W / 2 - 0.05, ridge, t);
    paint("roof") {
        // ridge roll and a small ridge ventilator for the oil fumes
        translate([ft(-RAKE), ft(W / 2), ft(ridge + t)]) rotate([0, 90, 0]) cylinder(r = ft(0.25), h = ft(L + 2 * RAKE), $fn = 12);
        fbox(L / 2 - 1, W / 2 - 1, ridge, 2, 2, 1.6);
        fbox(L / 2 - 1.4, W / 2 - 1.4, ridge + 1.6, 2.8, 2.8, 0.25);
    }
}
module shed_roof() {                                     // lean-to, sloping down to the east
    paint("roof") {
        hull() { fbox(L, -0.6, PLATE - 0.9, 0.1, W + 1.2, 0.2); fbox(L + SL + 0.5, -0.6, PLATE - 2.4, 0.1, W + 1.2, 0.2); }
        for (y = [-0.6 + RIB / 2 : RIB : W + 0.6]) hull() { fbox(L, y, PLATE - 0.7, 0.1, 0.12, 0.06); fbox(L + SL + 0.5, y, PLATE - 2.2, 0.1, 0.12, 0.06); }
    }
}

// iron-clad door and the brick arch over it
module iron_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") cube([ft(w), ft(h), ft(0.12)]);
    paint("trim") {
        for (x = [-ft(0.3), ft(w)]) translate([x, 0, 0]) cube([ft(0.3), ft(h + 0.3), ft(0.2)]);
        translate([-ft(0.3), ft(h), 0]) cube([ft(w + 0.6), ft(0.3), ft(0.2)]);
        translate([ft(w) / 2 - ft(0.06), 0, 0]) cube([ft(0.12), ft(h), ft(0.2)]);
        for (z = [1.2, h - 1.4]) translate([0, ft(z), ft(0.12)]) cube([ft(w), ft(0.25), ft(0.06)]);   // strap hinges
    }
    paint("brick") translate([-ft(0.6), ft(h + 0.3), 0]) cube([ft(w + 1.2), ft(0.75), ft(0.12)]);
}
module win_dress(w, h, sill) {                           // concrete sill, brick soldier-course head, iron shutter bar
    paint("foundation") translate([-ft(w / 2 + 0.35), ft(sill) - ft(0.5), 0]) cube([ft(w + 0.7), ft(0.3), ft(0.25)]);
    paint("brick") translate([-ft(w / 2 + 0.45), ft(sill + h + 0.15), 0]) cube([ft(w + 0.9), ft(0.7), ft(0.12)]);
    paint("sash") for (x = [-ft(w / 2), ft(w / 6), -ft(w / 6)]) translate([x - ft(0.05), ft(sill), ft(0.12)]) cube([ft(0.1), ft(h), ft(0.1)]);   // window bars
}
WINS = [[6.5, 1, 2.5, 3, 4], [19.2, 1, 2.5, 3, 4],      // spur side (north)
        [6.5, 0, 2.5, 3, 4], [19.2, 0, 2.5, 3, 4],      // back (south)
        [W / 2, 2, 2.5, 3, 4]];                         // west end

module body() {
    depot(blocks = [B], wins = WINS);
    gable_ends(0, L, 0, W, PLATE, RISE, 1, 2);
    paint("brick") fbox(-0.12, -0.12, PLATE - 0.6, L + 0.24, W + 0.24, 0.35);   // corbelled course under the eave
    for (o = WINS) on_face(B, o[0], o[1]) win_dress(o[2], o[3], o[4]);
    on_face(B, 12.8, 1) iron_door(5, 7);                 // barrel door to the spur
    on_face(B, W / 2, 3) iron_door(4, 7);                // door into the open shed
}
module shed() {
    {
        paint("walls") for (y = [0.1, W / 2 - 0.25, W - 0.6]) fbox(L + SL - 0.5, y, 0.5, 0.5, 0.5, PLATE - 2.95 - 0.5);   // posts
        paint("trim") {
            fbox(L + SL - 0.6, -0.1, PLATE - 3.35, 0.7, W + 0.2, 0.7);                // plate beam on the posts
            fbox(L, -0.1, PLATE - 1.75, 0.5, W + 0.2, 0.6);                           // ledger on the brick wall
            for (y = [0.1 : 2 : W]) hull() { fbox(L + 0.4, y, PLATE - 1.4, 0.1, 0.3, 0.35); fbox(L + SL, y, PLATE - 2.9, 0.1, 0.3, 0.35); }   // rafters
        }
        paint("platform") fbox(L, 0, 0, SL, W, 0.6);    // plank floor of the shed
        paint("foundation") for (y = [0.1, W / 2 - 0.25, W - 0.6]) fbox(L + SL - 0.6, y - 0.1, 0, 0.7, 0.7, 0.5);   // post footings
        // oil barrels on the shed floor
        paint("doors") for (p = [[L + 4, 3], [L + 6.2, 3], [L + 5.1, 5.1], [L + 8, 12]]) translate([ft(p[0]), ft(p[1]), ft(0.6)]) cylinder(r = ft(1), h = ft(2.9), $fn = 20);
    }
}

if (PART == "all" || PART == "body") body();
if (PART == "all" || PART == "roof") iron_roof();
if (SHED && (PART == "all" || PART == "shed")) { shed(); shed_roof(); }
