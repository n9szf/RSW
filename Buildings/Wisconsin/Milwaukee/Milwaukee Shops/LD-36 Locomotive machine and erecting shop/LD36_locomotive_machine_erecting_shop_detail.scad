// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-36 Locomotive machine and erecting shop (detailed)
//  LD36_locomotive_machine_erecting_shop_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//
//  rev 10 (15 Dec 2026) - rebuilt from the 1879 machine shop drawing (best guess from here on):
//   - The 1879 shop is the EAST 424 ft of the outline (x -834 to -410): one 112 ft clear span
//     (y -548 to -660) with a ridge monitor, ridge running east-west.
//   - 19 arched doors in the north wall on 22 ft centres, facing the locomotive transfer pit
//     (pit south edge y -549): 18 stall doors, each with a stall track and pit; the 19th, at the
//     east end, is the ground-floor door of the tower.
//   - North half of the span: 18 erecting stalls, each with a locomotive under repair (boiler and
//     cab on cribbing, drivers and rods on the floor) - 1947.  1975: diesels on some stalls.
//   - South half and the south aisle (y -660 to -716, lean-to): lathes, planers, drills and a
//     wheel lathe, driven by belts from line shafting (to 1950); a crane over the span.
//   - Tool room (wire-mesh crib) in the middle of the shop.
//   - East end: the 3-storey office block (x -410 to -370) and a 5-storey gabled tower in the
//     north-east corner (Gary Lenz photo 10).  An arched door in the east wall south of the office.
//   - South bump (x -682 to -596, y -716 to -744): boiler and foundry annex with a 150 ft chimney.
//   - West of x -834: later extension, kept from rev 9 (gabled bays, generic interior).
//  SOURCES (private reference only - never in GitHub, kits or the Exchange):
//   1879 machine shop drawing (LSRHA 2023.002.DWG.005); Gary Lenz photos 9-10 (Facebook);
//   R.A. Karske colour photos (Flickr); DNR c.2000 outline; 1975 map E-17822; 1944 plot plan.
//  ESTIMATES: wall heights (north 34 ft, aisle 22-29 ft), roof pitch, monitor size, door size
//   (14 ft wide, 17 ft to the springing), tower and office heights, chimney place, all interior
//   layout and machine types.
//  PART: all | cream | steel | concrete | roof | glass | track | stacks | cars | loco | brick
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

// ---- 1879 shop frame ----
L36_X0 = -834; L36_X1 = -410;        // east 424 ft
L36_YN = -548; L36_YS = -660;        // 112 ft span
L36_YA = -716;                       // south aisle outer wall
L36_H  = 34;                         // eaves of the main span (E)
L36_RISE = 16;                       // roof rise to the ridge (E)
L36_YC = (L36_YN + L36_YS) / 2;
L36_DOOR_W = 14; L36_DOOR_HS = 17;   // arched doors (E)
L36_DOORS = [for (k = [0:18]) -820 + k*22];          // 19 door centres, west to east
L36_STALLS = [for (k = [0:17]) L36_DOORS[k]];        // 18 stall tracks
L36_AISLE_H0 = 22; L36_AISLE_H1 = 29;               // lean-to roof, outer and inner (E)
L36_TOWER = [-436, -574, 24, 24, 70];                // x0, y0, L, W, H  (5 storeys, E)
L36_OFFICE = [-410, -640, 40, 63, 40];               // x0, y0, L, W, H  (3 storeys, E)
L36_ANNEX = [-682, -744, 86, 28, 26];                // boiler and foundry annex (E)
L36_CHIMNEY = [-606, -732, 150];                     // x, y, height (E)
L36_EAST_DOOR_Y = -650;

KIT_BOX = [-998, -370, -752, -544];                  // x0, x1, y0, y1 for tools/make_building_kits.py
L36_WEST = [[-998,-555],[-997,-671],[-991,-692],[-968,-692],[-966,-676],[-836,-674],[-834,-550],[-995,-552]];

function _sh(part, n) = (part == "all" || part == n);

// gable roof slab along x, ridge at yc; t = slab thickness, o = overhang
module l36_gable_slab(x0, x1, yc, W, z, rise, t=0.8, o=1.5) {
    s = rise / (W/2);
    translate([x0 - o, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0 + 2*o) difference() {
        polygon([[yc - W/2 - o, z - o*s], [yc + W/2 + o, z - o*s], [yc, z + rise]]);
        translate([0, -t]) polygon([[yc - W/2 - o, z - o*s], [yc + W/2 + o, z - o*s], [yc, z + rise]]);
    }
}
module l36_gable_end(x, yc, W, z, rise, th=1.5) {      // triangular wall infill
    translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(th) polygon([[yc - W/2, z], [yc + W/2, z], [yc, z + rise]]);
}

module l36_main(part, interior, era) {
    W = L36_YN - L36_YS; L = L36_X1 - L36_X0;
    // walls (north wall with arched doors, east gable wall, upper south wall = clerestory)
    if (_sh(part, "cream")) difference() {
        union() {
            translate([L36_X0, L36_YN - WALL, 0]) cube([L, WALL, L36_H]);                          // north
            translate([L36_X1 - WALL, L36_YS, 0]) cube([WALL, W, L36_H]);                          // east
            translate([L36_X0, L36_YS, L36_AISLE_H1 - 1]) cube([L, WALL, L36_H - L36_AISLE_H1 + 1]);   // south, above the aisle
            l36_gable_end(L36_X1 - WALL, L36_YC, W, L36_H, L36_RISE);
            l36_gable_end(L36_X0, L36_YC, W, L36_H, L36_RISE);                                    // west gable over the extension
            for (x = [L36_X0 + 11 : 22 : L36_X1 - 5]) translate([x - 1.5, L36_YN - 0.2, 0]) cube([3, 1.2, L36_H]);   // pilasters between doors
            translate([L36_X0 - 0.9, L36_YN - 0.6, L36_H - 1.8]) cube([L + 0.9, 1.5, 1.8]);        // corbelled cornice
            for (x = [L36_X0 + 11 : 22 : L36_X1 - 5]) translate([x - 0.7, L36_YN - WALL, L36_H]) cube([1.4, 2.6, 2.2]);   // parapet bumps
        }
        for (x = L36_DOORS) translate([x, L36_YN - 0.75, 0]) arch_cut(L36_DOOR_W, L36_DOOR_HS, 6);
        translate([L36_X1 - 0.75, L36_EAST_DOOR_Y, 0]) rotate([0, 0, 90]) arch_cut(L36_DOOR_W, L36_DOOR_HS, 6);
        for (x = [L36_X0 + 22 : 22 : L36_X1 - 11]) translate([x, L36_YS + 0.75, L36_AISLE_H1 + 0.5]) cube([16, 4, 3.6], center=false);  // clerestory openings
    }
    if (_sh(part, "glass")) {
        for (x = [L36_X0 + 22 : 22 : L36_X1 - 11]) translate([x, L36_YS + 0.55, L36_AISLE_H1 + 0.5]) cube([16, 0.4, 3.6]);
        for (x = L36_DOORS) translate([x - 4, L36_YN + 0.1, L36_DOOR_HS + 9.2]) cube([8, 0.4, 3.2]);            // transom lights above the arches
    }
    if (_sh(part, "steel")) for (x = L36_DOORS) {                                                    // door leaves folded back, iron straps
        for (s = [-1, 1]) translate([x + s*(L36_DOOR_W/2 + 0.2) - 0.2, L36_YN - 6.5, 0]) cube([0.4, 6, L36_DOOR_HS]);
    }
    if (_sh(part, "concrete")) {
        translate([L36_X0, L36_YN - 0.1, 0]) difference() { cube([L, 0.7, 3]); for (x = L36_DOORS) translate([x - L36_X0 - L36_DOOR_W/2, -1, -1]) cube([L36_DOOR_W, 3, 5]); }   // water table
        for (x = L36_DOORS) translate([x - L36_DOOR_W/2 - 0.6, L36_YN - 0.2, L36_DOOR_HS - 0.6]) cube([1, 0.9, 0.8]);   // springing stones
        for (x = L36_DOORS) translate([x + L36_DOOR_W/2 - 0.4, L36_YN - 0.2, L36_DOOR_HS - 0.6]) cube([1, 0.9, 0.8]);
    }
    // roof: gable slab with an opening along the ridge for the monitor
    MW = 24; MH = 9;
    if (_sh(part, "roof")) {
        difference() {
            l36_gable_slab(L36_X0, L36_X1, L36_YC, W, L36_H, L36_RISE);
            translate([L36_X0 + 6, L36_YC - MW/2, L36_H + L36_RISE - 8]) cube([L - 12, MW, 12]);
        }
        l36_gable_slab(L36_X0 + 6, L36_X1 - 6, L36_YC, MW + 2, L36_H + L36_RISE - 2 + MH, 3.5, 0.6, 1.5);   // monitor roof
    }
    if (_sh(part, "glass")) for (s = [-1, 1]) translate([L36_X0 + 6, L36_YC + s*MW/2 - 0.2, L36_H + L36_RISE - 4 + 0.5]) cube([L - 12, 0.4, MH - 3]);
    if (_sh(part, "steel")) {
        for (s = [-1, 1]) for (x = [L36_X0 + 6 : 11 : L36_X1 - 6]) translate([x - 0.2, L36_YC + s*MW/2 - 0.25, L36_H + L36_RISE - 4]) cube([0.4, 0.5, MH - 2]);   // monitor posts
        for (s = [-1, 1]) translate([L36_X0 + 6, L36_YC + s*MW/2 - 0.25, L36_H + L36_RISE - 4]) cube([L - 12, 0.5, 0.6]);
    }
    if (_sh(part, "cream")) for (e = [L36_X0 + 6, L36_X1 - 6.6]) translate([e, L36_YC - MW/2, L36_H + L36_RISE - 4]) cube([0.6, MW, MH - 2]);   // monitor ends
}

module l36_aisle(part, interior) {
    L = L36_X1 - L36_X0; D = L36_YS - L36_YA;
    if (_sh(part, "cream")) {
        difference() {
            translate([L36_X0, L36_YA, 0]) cube([L, WALL, L36_AISLE_H0]);
            translate([L36_ANNEX[0] + 6, L36_YA - 1, -1]) cube([L36_ANNEX[2] - 12, 4, 16]);     // opening into the annex
        }
        translate([L36_X1 - WALL, L36_YA, 0]) cube([WALL, D, L36_AISLE_H0]);
        translate([L36_X1 - WALL, 0, 0]) rotate([90, 0, 90]) linear_extrude(WALL) polygon([[L36_YA, L36_AISLE_H0], [L36_YS, L36_AISLE_H1], [L36_YS, L36_AISLE_H0]]);
    }
    if (!interior && _sh(part, "cream")) translate([L36_X0, L36_YS - 0.5, 0]) cube([L, 1, L36_AISLE_H1]);   // solid when there is no interior
    translate([L36_X0, L36_YA, 0]) dress_side(L, L36_AISLE_H0, floor((L - 12)/16), 6, "cream", part, -1);
    if (_sh(part, "glass")) for (j = [0 : floor((L - 12)/16) - 1])
        translate([L36_X0 + 6 + j*16 + 5, L36_YA - 0.5, L36_AISLE_H0*0.18]) cube([6, 1, L36_AISLE_H0*0.55]);
    if (_sh(part, "roof")) hull() {
        translate([L36_X0 - 1, L36_YA - 1.5, L36_AISLE_H0 - 0.3]) cube([L + 1, 0.1, 0.7]);
        translate([L36_X0 - 1, L36_YS, L36_AISLE_H1]) cube([L + 1, 0.1, 0.7]);
    }
    if (_sh(part, "concrete")) translate([L36_X0, L36_YA - 0.6, 0]) cube([L, 0.7, 3]);
}

module l36_annex(part, interior) {
    a = L36_ANNEX;
    rect_building(a[0], a[1] + a[3]/2, a[2], a[3], a[4], "gable", "cream", part, interior);
    dress_rect(a[0], a[1] + a[3]/2, a[2], a[3], a[4], "cream", part, ["N"]);
    if (_sh(part, "roof")) translate([a[0] + a[2]/2 - 8, a[1] + a[3]/2 - 3, a[4] + a[3]*0.25 - 1]) cube([16, 6, 4]);   // foundry vent cupola
    // 150 ft chimney: square brick base, round tapered shaft, corbelled cap
    c = L36_CHIMNEY;
    if (_sh(part, "stacks")) translate([c[0], c[1], 0]) {
        translate([-8, -8, 0]) cube([16, 16, 24]);
        translate([-8.8, -8.8, 22]) cube([17.6, 17.6, 2]);
        translate([0, 0, 24]) cylinder(d1=13, d2=8, h=c[2] - 28, $fn=24);
        translate([0, 0, c[2] - 5]) cylinder(d1=8, d2=10, h=3, $fn=24);
        translate([0, 0, c[2] - 2]) cylinder(d=10, h=2, $fn=24);
    }
}

module l36_office(part, interior) {
    o = L36_OFFICE;
    hip_tower(o[0], o[1] + o[3]/2, o[2], o[3], o[4], "cream", part, 3);
    if (_sh(part, "cream")) difference() {                       // corbelled cornice
        translate([o[0] - 0.9, o[1] - 0.9, o[4] - 1.8]) cube([o[2] + 1.8, o[3] + 1.8, 1.8]);
        translate([o[0], o[1], o[4] - 3]) cube([o[2], o[3], 5]);
    }
}

// 5-storey gabled tower in the north-east corner (gable ends north and south)
module l36_tower(part, interior) {
    t = L36_TOWER; x0 = t[0]; y0 = t[1]; L = t[2]; W = t[3]; H = t[4]; fh = (H - 4) / 5;
    if (_sh(part, "cream")) difference() {
        union() {
            translate([x0, y0, 0]) cube([L, W, H]);
            translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(L) polygon([[y0, H], [y0 + W, H], [y0 + W/2, H + W*0.45]]);
            translate([x0 - 0.9, y0 - 0.9, H - 1.8]) cube([L + 1.8, W + 1.8, 1.8]);
        }
        translate([x0 + WALL, y0 + WALL, 0.5]) cube([L - 2*WALL, W - 2*WALL, H + W]);
        translate([x0 + L/2, y0 + W - 0.75, 0]) arch_cut(L36_DOOR_W - 2, L36_DOOR_HS - 2, 6);       // the 19th north door
        for (f = [1:4]) for (i = [-1, 1]) {
            translate([x0 + L/2 + i*5, y0 + W, 4 + f*fh]) cube([3, 4, fh*0.55], center=true);
            translate([x0 + L/2 + i*5, y0, 4 + f*fh]) cube([3, 4, fh*0.55], center=true);
            translate([x0 + L, y0 + W/2 + i*5, 4 + f*fh]) cube([4, 3, fh*0.55], center=true);
        }
        translate([x0 + L/2, y0 + W, H + 6]) cube([4, 4, 7], center=true);                          // gable window
    }
    if (_sh(part, "glass")) for (f = [1:4]) for (i = [-1, 1]) {
        translate([x0 + L/2 + i*5, y0 + W - 0.6, 4 + f*fh]) cube([3, 0.3, fh*0.55], center=true);
        translate([x0 + L/2 + i*5, y0 + 0.6, 4 + f*fh]) cube([3, 0.3, fh*0.55], center=true);
        translate([x0 + L - 0.6, y0 + W/2 + i*5, 4 + f*fh]) cube([0.3, 3, fh*0.55], center=true);
    }
    if (_sh(part, "roof")) {
        s = 0.9;
        translate([x0 - 1.5, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 3) difference() {
            polygon([[y0 - 1.5, H - 1.5*s], [y0 + W + 1.5, H - 1.5*s], [y0 + W/2, H + W*0.45]]);
            translate([0, -0.8]) polygon([[y0 - 1.5, H - 1.5*s], [y0 + W + 1.5, H - 1.5*s], [y0 + W/2, H + W*0.45]]);
        }
    }
}

module l36_interior(part, era) {
    belt = era < 1950 ? 20 : 0;                                        // line shafting to 1950 (E)
    // floor: wood block over the whole 1879 shop and aisle
    if (_sh(part, "concrete")) translate([L36_X0 + 0.5, L36_YA + WALL, 0]) cube([L36_X1 - L36_X0 - 2, L36_YN - L36_YA - 2*WALL, 0.5]);
    // stall tracks and pits from the doors, 64 ft into the shop
    if (_sh(part, "track")) for (x = L36_STALLS) {
        for (s = [-1, 1]) translate([x + s*2.35 - 0.15, L36_YN - 66, 0.5]) cube([0.3, 66.5, 0.4]);
        translate([x - 2, L36_YN - 62, 0.52]) cube([4, 56, 0.06]);
    }
    // engines on the stalls: 1947 steam under heavy repair; 1975 diesels on every other stall
    if (_sh(part, "cars") || _sh(part, "steel") || _sh(part, "loco")) for (k = [0:len(L36_STALLS)-1]) {
        x = L36_STALLS[k];
        if (era < 1955) { if (k % 5 != 2) loco_on_blocks(x, L36_YN - 6, 82, -90, part); }       // a few stalls empty
        else if (k % 2 == 0 && _sh(part, "cars")) translate([x, L36_YN - 8, 0]) rotate([0, 0, -90]) diesel(0, 0, 55);
    }
    // overhead crane over the stalls (E): runway on the side walls, two bridges
    if (_sh(part, "steel")) {
        crane_bay(L36_X0 + 2, L36_X1 - 2, L36_YS + 3, 103, 28, [-760, -560]);
        for (x = [L36_X0 + 11 : 22 : L36_X1 - 5]) for (y = [L36_YS + 3, L36_YN - 3]) translate([x - 0.7, y - 0.7, 0]) cube([1.4, 1.4, 25]);   // runway posts
        for (x = [L36_X0 + 11 : 22 : L36_X1 - 5]) translate([x - 0.7, L36_YS - 0.7, 0]) cube([1.4, 1.4, L36_AISLE_H1]);   // iron columns, span to aisle
        // roof trusses on the pilaster lines (simple king-post, low polygon)
        for (x = [L36_X0 + 11 : 22 : L36_X1 - 5]) translate([x - 0.3, 0, 0]) {
            translate([0, L36_YS, L36_H - 0.6]) cube([0.6, L36_YN - L36_YS, 0.6]);
            translate([0, L36_YC - 0.3, L36_H]) cube([0.6, 0.6, L36_RISE - 1]);
        }
        for (x = [L36_X0 + 22 : 44 : L36_X1]) for (y = [L36_YN - 30, L36_YC - 20, L36_YS - 30]) hanging_lamp(x, y, y > L36_YS ? L36_H : L36_AISLE_H0, 8, part);
    }
    // south half of the span: machine bays (belt driven to 1950)
    MY = L36_YS + 14;
    kinds = ["lathe", "planer", "big_lathe", "drill", "lathe", "wheel_lathe", "lathe", "drill", "planer"];
    for (i = [0 : 14]) {                                               // last bay left clear: walkway to the east door
        x = L36_X0 + 20 + i*25;
        if (x < -658 || x > -602) machine_tool(kinds[i % len(kinds)], x, MY, 0, part, belt);   // gap for the tool room
    }
    for (i = [0 : 15]) machine_tool(kinds[(i + 4) % len(kinds)], L36_X0 + 26 + i*25, L36_YS - 20, 0, part, belt);   // aisle row
    if (belt > 0) {
        line_shaft(L36_X0 + 4, L36_X1 - 30, MY + 0.5, belt, part, L36_H);
        line_shaft(L36_X0 + 4, L36_X1 - 30, L36_YS - 19.5, belt, part, L36_AISLE_H0 + 1);
    }
    // tool room crib in the middle (E): low wall, mesh above (steel frame)
    if (_sh(part, "cream")) difference() { translate([-656, L36_YS + 4, 0]) cube([52, 22, 4]); translate([-655, L36_YS + 5, -1]) cube([50, 20, 6]); translate([-634, L36_YS + 25, 0.4]) cube([6, 3, 4]); }
    if (_sh(part, "steel")) {
        for (x = [-656 : 4 : -604]) for (y = [L36_YS + 4, L36_YS + 25.6]) translate([x, y, 4]) cube([0.2, 0.4, 6]);
        for (y = [L36_YS + 4 : 4 : L36_YS + 26]) for (x = [-656, -604.4]) translate([x, y, 4]) cube([0.4, 0.2, 6]);
        translate([-656, L36_YS + 4, 10]) cube([52.4, 22, 0.3]);
        for (i = [0:3]) parts_rack(-652 + i*12, L36_YS + 16, 9, 0, part, 8);
    }
    // benches along the aisle wall, racks, barrels
    for (i = [0 : 13]) workbench(L36_X0 + 12 + i*30, L36_YA + 3.5, 12, 0, part);
    for (i = [0 : 6]) parts_rack(L36_X0 + 30 + i*60, L36_YS - 40, 10, 0, part);
    for (x = [L36_X0 + 50 : 90 : L36_X1 - 40]) barrel_group(x, L36_YS + 32, 5, part);
    // annex: two boilers and the foundry cupola (E)
    if (_sh(part, "steel")) {
        for (i = [0:1]) translate([L36_ANNEX[0] + 10 + i*22, L36_ANNEX[1] + 14, 5]) rotate([0, 90, 0]) cylinder(d=7, h=18, $fn=14);
        translate([L36_ANNEX[0] + 68, L36_ANNEX[1] + 14, 0.5]) cylinder(d=6, h=22, $fn=12);
    }
}

module l36_west(part, interior, era) {
    poly_building(L36_WEST, 40, "none", "cream", part, interior, []);
    if (interior) {
        if (_sh(part, "steel")) {
            column_rows(-985, -845, [-610], 30, 38);
            crane_bay(-985, -840, -680, 70, 30, [-900]);
            for (mx = [-960 : 45 : -850]) machine(mx, -660, 14, 8, 6);
        }
        if (_sh(part, "track")) for (sx = [-950 : 48 : -850]) { floor_track([sx, -553], [sx, -660]); pit(sx, -560, 90, 4, -90); }
        if (_sh(part, "loco") || _sh(part, "steel")) if (era < 1955) loco_on_blocks(-902, -556, 82, -90, part);
        if (_sh(part, "cars") && era >= 1955) translate([-902, -560, 0]) rotate([0, 0, -90]) diesel(0, 0, 50);
    }
    dress_poly(L36_WEST, 40, "cream", part, interior);
    cut_ring([], 400) poly_trusses(L36_WEST, 40, 20, part, interior);
    poly_roof(L36_WEST, 40, 2, "y", "cream", part, 0.45, []);
}

module bldg_ld36_locomotive_machine_erecting_shop_detail(part="all", era=1947, interior=true) {
    if (era >= 1879 && era <= 1985) {
        l36_main(part, interior, era);
        l36_aisle(part, interior);
        l36_annex(part, interior);
        l36_office(part, interior);
        l36_tower(part, interior);
        if (interior) l36_interior(part, era);
        if (era >= 1882) l36_west(part, interior, era);
    }
}

bldg_ld36_locomotive_machine_erecting_shop_detail(PART, ERA, INTERIOR);
