// =====================================================================
//  HO SCALE KIT (1:87) - made from OpenSCAD/South_Cle_Elum_Bunkhouse.scad
// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. TRAINMEN'S BUNKHOUSE (1909; moved and enlarged 1920)
//  NRHP 89000210 "Milwaukee Road Bunkhouse", 526 Marie Ave (listed 31 Mar 1989); resource 1 of the
//  South Cle Elum Yard district, NRHP 03000305. The only crew stop between Othello and Tacoma.
//  Moved about 1,000 ft in 1920 to clear the site for Substation No. 24, and the side-gabled wing
//  was added then. Railroad use to 1974; Moore House / Iron Horse Inn B&B from 1984; roof and second
//  floor burned 4 Nov 2018.  Modelled as it stood 1920-1974, with a full interior.
//  Rib Side Works, 9 Dec 2026.  Stand-alone file (no includes).  Replaces the 28 Nov first shape.
//
//  KNOWN (NRHP 89000210 text and 1988 photo by L. Garfield):
//    two-storey wood frame, L plan: front-gabled unit 51 ft along the sides, side-gabled wing
//    recessed behind it, 51 ft across its facade and 28 ft deep; post-and-pier foundation with a wood
//    skirt; drop siding with corner boards; brick chimney on the ridge of the front unit; 4/4 sash in
//    plain casings: five windows a floor on the wing facade and on the side of the front unit; three
//    across the upper front gable with a small four-light attic window; a centred single front door
//    with a pair of windows each side; a pair at the south-east corner; shed-roofed porch across the
//    front gable on plain posts with a railing, steps on the front and side.
//    INSIDE: ground floor lobby-living room at the front with the stair "against the corner" (large
//    newel post); tongue-and-groove siding and wainscot; upstairs DOUBLE-LOADED CORRIDORS with
//    "dormitory-style" rooms, typically 8 x 10 ft, T&G walls and ceilings, panelled doors.
//    32 rooms (NRHP) / 28 rooms (Seattle Times 1999).
//  MEASURED: see README (Google Earth 2026 roof outline, 1988 photo scaled from the 7 ft front door).
//  ESTIMATE: every height (floor 2 ft above grade, 9 ft storeys), roof pitches, the room plan, the
//    washrooms, furniture, rear and north-end windows, porch details, chimney place, colours.
//    Not modelled: post-1974 rear kitchen, deck in the crotch of the L, outside stair, metal roof.
//
//  Layout (feet): x along the front unit, x = 0 rear (west), x = L front gable (east, the street);
//  y = 0 south side, +y north (toward the yard). Front unit x 0..L, y 0..W.  Wing x 0..WD, y W..W+WP.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    walls  "gable_east", "gable_west", "wall_south", "wall_north", "wing_east", "wing_west", "wing_north"
//    inside "floor1_front", "floor1_wing", "floor2_front", "floor2_wing", "stair"
//    roof   "roof_main_s", "roof_main_n", "roof_wing" (print 2), "chimney"
//    porch  "porch", "porch_roof", "porch_posts"
//  SECTION: 0 = every piece of the part side by side; n = piece n only (pieces fit BED mm).
//  CUT (PART "all"): "none", "roof" (roof lifted off), "ground" (roof and upper floor lifted off),
//    "section" (dollhouse: roof, south wall and wing facade left off).
//  ERA: "railroad" (Milwaukee standard gray, estimate) or "inn" (blue and white, 1990s-2018).
// =====================================================================
SCALE    = 87;
PART     = "all";
SECTION  = 0;
BED      = 240;
CUT      = "none";
ERA      = "railroad";
INTERIOR = true;
PAINT    = "";

// ---- colours ----------------------------------------------------------------------------------------
PAINTS = [
    ["walls",     ERA == "inn" ? "#4D6C99" : "#BDBDB6"],
    ["skirt",     ERA == "inn" ? "#3E5A82" : "#55585A"],
    ["trim",      ERA == "inn" ? "#F2F2EE" : "#55585A"],
    ["sash",      ERA == "inn" ? "#F2F2EE" : "#55585A"],
    ["doors",     ERA == "inn" ? "#7A2A26" : "#4A2E1C"],
    ["glass",     "#3F5866"],
    ["roof",      ERA == "inn" ? "#C9C7BF" : "#4E4A46"],
    ["chimney",   "#8E4A36"],
    ["foundation","#8E8A84"],
    ["porchdeck", "#6E6458"],
    ["panelling", "#B9874F"],      // varnished tongue-and-groove fir
    ["floor",     "#7A5A3C"],
    ["bed",       "#3A3A3C"],      // iron bedsteads
    ["blanket",   "#7B2F2A"],      // red wool blankets
    ["linen",     "#E8E4DA"],
    ["furniture", "#5E3F24"],
    ["fixture",   "#EDEDE8"],      // tubs, basins
    ["stove",     "#232323"]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

module FT() scale(304.8 / SCALE) children();
function ft(v) = v * 304.8 / SCALE;
module box(x0, y0, z0, x1, y1, z1) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);

// ---- sizes (feet) -----------------------------------------------------------------------------------
L  = 51;          // front unit length (NRHP)
W  = 28;          // front unit width across the gable: NRHP types 21; 2013 Street View scales 28-30 from the door,
                  // Google Earth roof ~33 with eaves. 28 used (see README)
WD = 28;          // wing depth (NRHP)
WP = 51;          // wing length north of the front unit (NRHP "51 feet across the facade")
TW = 0.5;         // wall thickness
F1 = 2.0;         // ground floor above grade (ESTIMATE, three porch risers)
F2 = F1 + 9.0;    // upper floor (ESTIMATE; 1988 photo: upper sills 11.5 ft above the porch floor)
PLATE = F1 + 18.3;// wall plate (2013 Street View: eave 18.7 ft above the porch floor)
R  = 6.5 / 12;    A  = atan(R);     // main roof (2013 Street View)
RW = 4.5 / 12;    AW = atan(RW);    // wing roof: flatter, ridge below the main ridge
T  = 0.45;        OV = 1.25;  RAKE = 1.0;
RIDGE  = PLATE + R * W / 2;
RIDGEW = PLATE + RW * WD / 2;
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth (at least 0.2 mm)
CW = 4.5;  PT = 0.33;                        // corridor width, partition thickness
C0 = W / 2 - CW / 2;   C1 = W / 2 + CW / 2;  // front-unit corridor (along x)
K0 = WD / 2 - CW / 2;  K1 = WD / 2 + CW / 2; // wing corridor (along y)
LB = 31;                                     // lobby: x LB..L on the ground floor
STW = 3.4;                                   // stair in the lobby's south-west corner, rising north to the corridor
CHX = LB;                                    // chimney on the main ridge, over the lobby partition
GLASS = PART == "all";

// ---- openings: [p, sill, w, h, kind]  p = centre, measured from the LEFT end as seen from outside ----
//  kind 0 = 4/4 sash, 1 = pair of 4/4 sash in one casing, 2 = door, 3 = four-light attic sash
S1 = F1 + 2.4;  S2 = F2 + 2.5;  WH1 = 5.6;  WH2 = 5.5;  WWI = 2.4;
ATT = [W / 2, F1 + 20.8, 2.4, 3.2, 3];
OPS_EAST = [[W * 0.18, S2, WWI, WH2, 0], [W / 2, S2, WWI, WH2, 0], [W * 0.82, S2, WWI, WH2, 0], ATT,
            [W * 0.25, S1, 3.6, WH1, 1], [W * 0.75, S1, 3.6, WH1, 1], [W / 2, F1, 3.0, 7.0, 2]];
OPS_WEST = [[W * 0.18, S2, WWI, WH2, 0], [W / 2, S2, WWI, WH2, 0], [W * 0.82, S2, WWI, WH2, 0], ATT,
            [W * 0.18, S1, WWI, WH1, 0], [W * 0.82, S1, WWI, WH1, 0], [W / 2, F1, 3.0, 7.0, 2]];
OPS_SOUTH = concat([for (x = [5.1, 15.3, 25.5, 37.0]) each [[x, S1, WWI, WH1, 0], [x, S2, WWI, WH2, 0]]],    // 2013 Street View:
            [[46.6, S1, 3.8, WH1, 1], [46.6, S2, 3.8, WH2, 1]]);                                         // 4 singles + pair, both floors
OPS_NORTH = [for (o = [[33.5, S2, WWI, WH2, 0], [45.2, S2, WWI, WH2, 0], [33.5, S1, WWI, WH1, 0], [45.6, F1, 3.0, 7.0, 2]])
            [L - o[0], o[1], o[2], o[3], o[4]]];
WINGX = [5.1, 15.3, 25.5, 35.7, 45.9];       // room centres along the wing, from its south end
OPS_WINGE = concat([[4.6, S1, 3.6, WH1, 1], [4.6, S2, 3.6, WH2, 1]],
            [for (k = [1 : 4]) each [[WINGX[k], S1, WWI, WH1, 0], [WINGX[k], S2, WWI, WH2, 0]]]);
OPS_WINGW = [for (k = [0 : 4]) each [[WP - WINGX[k], S1, WWI, WH1, 0], [WP - WINGX[k], S2, WWI, WH2, 0]]];
OPS_WINGN = [[WD / 2, S2, WWI, WH2, 0], [WD - 5.5, S1, WWI, WH1, 0], [WD - 5.5, S2, WWI, WH2, 0],
             [5.5, S1, WWI, WH1, 0], [5.5, S2, WWI, WH2, 0], [WD / 2, F1, 3.0, 7.0, 2],
             [WD / 2, PLATE + 1.2, 2.0, 2.2, 3]];

// walls: [name, Px, Py, dx, dy, len, rise, ops, trim_start, trim_end]  (clockwise round the plan)
WALLS = [
    ["gable_west", 0, 0,            0,  1, W,  R,  OPS_WEST,  0, 0],
    ["wing_west",  0, W,            0,  1, WP, 0,  OPS_WINGW, 0, TW],
    ["wing_north", 0, W + WP,       1,  0, WD, RW, OPS_WINGN, 0, 0],
    ["wing_east",  WD, W + WP,      0, -1, WP, 0,  OPS_WINGE, TW, 0],
    ["wall_north", WD - TW, W,      1,  0, L - WD + TW, 0, OPS_NORTH, 0, TW],
    ["gable_east", L, W,            0, -1, W,  R,  OPS_EAST,  0, 0],
    ["wall_south", L, 0,           -1,  0, L,  0,  OPS_SOUTH, TW, TW]];

// ---- wall panels (local: u along the wall, v up, z = 0 outside face, +z into the building) ------------
module wall_outline(len, rise) {
    if (rise > 0) polygon([[0, 0], [len, 0], [len, PLATE], [len / 2, PLATE + rise * len / 2], [0, PLATE]]);
    else polygon([[0, 0], [len, 0], [len, PLATE], [0, PLATE]]);
}
module hole(o, len) let (u = len - o[0], w = o[2], kind = o[4])
    translate([u - w / 2, o[1], -1]) cube([w, o[3], TW + 2]);
module wall_body(len, rise, ops, t0, t1) difference() {
    intersection() {
        linear_extrude(TW) wall_outline(len, rise);
        translate([t0, -1, -1]) cube([len - t0 - t1, 80, TW + 2]);
    }
    for (o = ops) hole(o, len);
    for (v = [F1 + 0.5 : 0.5 : PLATE + rise * len / 2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // drop siding
    for (u = [0.5 : 0.5 : len - 0.2]) translate([u, 0.4, -0.01]) cube([0.05, F1 - 0.6, GROOVE]);                 // skirt boards
}
module sash(w, h, kind) {      // bars on the inner half of the wall (they print on the bed)
    b = 0.16;  z0 = TW / 2;  zt = TW / 2;
    module frame(x0, ww, nx, ny) {
        translate([x0, 0, z0]) {
            cube([ww, b, zt]); translate([0, h - b, 0]) cube([ww, b, zt]);
            cube([b, h, zt]); translate([ww - b, 0, 0]) cube([b, h, zt]);
            for (i = [1 : nx - 1]) translate([i * ww / nx - b / 2, 0, 0]) cube([b * 0.8, h, zt]);
            for (j = [1 : ny - 1]) translate([0, j * h / ny - (j * 2 == ny ? b * 0.75 : b / 2), 0]) cube([ww, j * 2 == ny ? b * 1.5 : b * 0.8, zt]);
        }
        if (GLASS) paint("glass") translate([x0, 0, z0 - 0.04]) cube([ww, h, 0.03]);
    }
    paint("sash") {
        if (kind == 0) frame(0, w, 2, 4);
        if (kind == 1) { frame(0, w / 2 - 0.08, 2, 4); frame(w / 2 + 0.08, w / 2 - 0.08, 2, 4);
                         translate([w / 2 - 0.1, 0, z0]) cube([0.2, h, zt]); }
        if (kind == 3) frame(0, w, 2, 2);
    }
}
module opening_dressing(o, len) let (u = len - o[0], w = o[2], h = o[3], kind = o[4], s = o[1]) {
    translate([u - w / 2, s, 0]) {
        if (kind != 2) sash(w, h, kind);
        if (kind == 2) paint("doors") difference() {                     // four-panel door, set in the frame
            translate([0, 0, TW * 0.55]) cube([w, h, TW * 0.45]);
            for (i = [0, 1], j = [0, 1]) translate([0.35 + i * (w / 2 - 0.1), 0.6 + j * (h / 2 - 0.2), TW * 0.55 - 0.01])
                cube([w / 2 - 0.6, h / 2 - 0.9, 0.06]);
        }
    }
    paint("trim") translate([u - w / 2, s, 0]) {                         // plain casings, head with drip cap, sill
        for (x = [-0.4, w]) translate([x, kind == 2 ? 0 : -0.1, -0.15]) cube([0.4, h + (kind == 2 ? 0 : 0.1), 0.15]);
        translate([-0.45, h, -0.18]) cube([w + 0.9, 0.5, 0.18]);
        translate([-0.55, h + 0.5, -0.24]) cube([w + 1.1, 0.1, 0.24]);
        if (kind != 2) translate([-0.45, -0.22, -0.25]) cube([w + 0.9, 0.18, 0.25]);
    }
}
module wall_panel(wl) let (len = wl[5], rise = wl[6], ops = wl[7], t0 = wl[8], t1 = wl[9]) {
    paint("skirt") intersection() { wall_body(len, rise, ops, t0, t1); translate([-1, -1, -1]) cube([len + 2, F1 + 1, TW + 2]); }
    paint("walls") intersection() { wall_body(len, rise, ops, t0, t1); translate([-1, F1, -1]) cube([len + 2, 80, TW + 2]); }
    for (o = ops) opening_dressing(o, len);
    paint("trim") {
        translate([t0, F1 - 0.2, -0.15]) cube([len - t0 - t1, 0.5, 0.15]);                     // water table
        if (rise == 0) translate([t0, PLATE - 0.9, -0.15]) cube([len - t0 - t1, 0.9, 0.15]);    // frieze under the eave
        if (rise > 0) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0, 0])   // rake boards
            rotate([0, 0, atan(rise)]) translate([0, -0.75, -0.15]) cube([len / 2 / cos(atan(rise)), 0.75, 0.15]);
        if (t0 == 0) translate([0, F1 - 0.2, -0.15]) cube([0.45, PLATE - F1 + 0.2, 0.15]);        // corner boards
        if (t1 == 0) translate([len - 0.45, F1 - 0.2, -0.15]) cube([0.45, PLATE - F1 + 0.2, 0.15]);
    }
}
module place_wall(wl) multmatrix([[wl[3], 0, wl[4], wl[1]], [wl[4], 0, -wl[3], wl[2]], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
OPEN = CUT == "section" ? ["wall_south", "wing_east"] : [];      // dollhouse: walls left off
module walls() FT() for (wl = WALLS) if (len([for (o = OPEN) if (o == wl[0]) 1]) == 0) place_wall(wl) wall_panel(wl);

// ---- interior: floors, partitions, rooms and furniture ------------------------------------------------
//  rooms: [x0, x1, y0, y1, corridor side "n"/"s"/"e"/"w", use "bed"/"wash"]
X5 = [TW, 10.2, 20.4, LB];
ROOMS1 = concat(
    [[TW, 10.2, TW, C0, "n", "bed"], [10.2, 20.4, TW, C0, "n", "bed"], [20.4, LB, TW, C0, "n", "wash"]],
    [[TW, K0, C1, W, "s", "bed"], [K1, WD, C1, W, "s", "bed"], [WD, LB, C1, W - TW, "s", "bed"]],
    [for (k = [0 : 4]) [TW, K0, W + k * WP / 5, W + (k + 1) * WP / 5 - (k == 4 ? TW : 0), "e", "bed"]],
    [for (k = [0 : 4]) [K1, WD - TW, W + k * WP / 5, W + (k + 1) * WP / 5 - (k == 4 ? TW : 0), "w", k == 0 ? "wash" : "bed"]]);
ROOMS2 = concat(
    [[TW, 10.2, TW, C0, "n", "bed"], [10.2, 20.4, TW, C0, "n", "bed"], [20.4, LB, TW, C0, "n", "bed"],
     [LB + STW + 0.3, 42.4, TW, C0, "n", "bed"], [42.4, L - TW, TW, C0, "n", "bed"]],
    [[TW, K0, C1, W, "s", "bed"], [K1, WD, C1, W, "s", "bed"], [WD, 39.5, C1, W - TW, "s", "bed"], [39.5, L - TW, C1, W - TW, "s", "bed"]],
    [for (k = [0 : 4]) [TW, K0, W + k * WP / 5, W + (k + 1) * WP / 5 - (k == 4 ? TW : 0), "e", "bed"]],
    [for (k = [0 : 4]) [K1, WD - TW, W + k * WP / 5, W + (k + 1) * WP / 5 - (k == 4 ? TW : 0), "w", k == 0 ? "wash" : "bed"]]);
function door_gap(r) = let (x0 = r[0], x1 = r[1], y0 = r[2], y1 = r[3], s = r[4])
    s == "n" ? [x1 - 3.4, y1 - 1, x1 - 0.7, y1 + 1] : s == "s" ? [x1 - 3.4, y0 - 1, x1 - 0.7, y0 + 1] :
    s == "e" ? [x1 - 1, y1 - 3.4, x1 + 1, y1 - 0.7] : [x0 - 1, y1 - 3.4, x0 + 1, y1 - 0.7];

// partition runs [x0, y0, x1, y1] (boxes PT thick, centred on the line), per floor
function parts(fl) = concat(
    [[TW, C0, LB, C0]], fl == 2 ? [[LB + STW + 0.3, C0, L - TW, C0]] : [],             // south corridor wall
    [[TW, C1, fl == 1 ? LB : L - TW, C1]],                                          // north corridor wall
    [for (x = fl == 1 ? [10.2, 20.4] : [10.2, 20.4, LB, LB + STW + 0.3, 42.4]) [x, TW, x, C0]],   // south room cross walls
    [[K0, C1, K0, W], [K1, C1, K1, W], [WD, C1, WD, W - TW]],                       // north rooms over the junction
    fl == 2 ? [[39.5, C1, 39.5, W - TW]] : [],
    [[TW, W, K0, W], [K1, W, WD - TW, W]],                                          // junction walls
    [[K0, W, K0, W + WP - TW], [K1, W, K1, W + WP - TW]],                           // wing corridor walls
    [for (k = [1 : 4], s = [0, 1]) s ? [K1, W + k * WP / 5, WD - TW, W + k * WP / 5] : [TW, W + k * WP / 5, K0, W + k * WP / 5]],
    fl == 1 ? [[LB, TW, LB, C0], [LB, C1, LB, W - TW]] : []);                       // lobby partition (corridor stays open)

function zf(fl) = fl == 1 ? F1 : F2;
function zt(fl) = fl == 1 ? F2 - 0.5 : PLATE - 0.05;

module partition(p, z0, z1) let (h = PT / 2)
    box(min(p[0], p[2]) - h, min(p[1], p[3]) - h, z0, max(p[0], p[2]) + h, max(p[1], p[3]) + h, z1);

// one unit's floor: "front" = the front unit (plus the junction strip), "wing" = y > W
function in_unit(unit, x, y) = unit == "front" ? y <= W + 0.01 : y >= W - 0.01;
module unit_clip(unit) intersection() {
    children();
    if (unit == "front") box(-1, -1, -1, L + 1, W + 0.001, 60); else box(-1, W + 0.001, -1, WD + 1, W + WP + 1, 60);
}

module floor_slab(fl, unit) {
    z = zf(fl);  c = 0.06;
    paint("floor") difference() {
        union() {
            if (unit == "front") { box(TW + c, TW + c, z - 0.5, L - TW - c, W - TW - c, z); box(TW + c, W - TW - 1, z - 0.5, WD - TW - c, W, z); }
            else box(TW + c, W, z - 0.5, WD - TW - c, W + WP - TW - c, z);
            if (fl == 1) {                                     // rim joists down to the base
                if (unit == "front") difference() { box(TW + c, TW + c, 0, L - TW - c, W - TW - c, z); box(TW + 0.6, TW + 0.6, -1, L - TW - 0.6, W - TW - 0.6, z); }
                else difference() { box(TW + c, W, 0, WD - TW - c, W + WP - TW - c, z); box(TW + 0.6, W + 0.4, -1, WD - TW - 0.6, W + WP - TW - 0.6, z); }
            }
        }
        if (fl == 2 && unit == "front") box(LB + PT / 2, TW, z - 1, LB + STW + 0.3 - PT / 2, C0 + 0.2, z + 1);   // stairwell
        for (k = [0.5 : 0.5 : (unit == "front" ? L : WD)]) translate([k, -1, z - 0.02]) cube([0.04, W + WP + 2, 0.1]);   // boards
    }
}
module partitions(fl, unit) paint("panelling") unit_clip(unit) difference() {
    union() for (p = parts(fl)) partition(p, zf(fl), zt(fl));
    for (r = fl == 1 ? ROOMS1 : ROOMS2) let (g = door_gap(r)) box(g[0], g[1], zf(fl) - 1, g[2], g[3], zf(fl) + 7);
    box(K0 + PT, C1 - 1, zf(fl) - 1, K1 - PT, C1 + 1, zt(fl) + 1);       // wing corridor opens to the front corridor
}
// room furniture: iron bed with blanket and pillow, a chair; washrooms get tubs and basins
module bed(x, y, along_y) {
    l = 6.4; w = 2.9; z = 0;
    if (along_y) bed_at(x, y, w, l, 1); else bed_at(x, y, l, w, 0);
}
module bed_at(x, y, lx, ly, ay) {
    paint("bed") {
        for (i = [0, 1], j = [0, 1]) box(x + i * (lx - 0.15), y + j * (ly - 0.15), 0, x + i * (lx - 0.15) + 0.15, y + j * (ly - 0.15) + 0.15, ay ? (j ? 3.0 : 2.4) : (i ? 2.4 : 3.0));
        box(x, y, 1.2, x + lx, y + ly, 1.4);
        if (ay) box(x, y + ly - 0.15, 2.0, x + lx, y + ly, 3.0); else box(x, y, 2.0, x + 0.15, y + ly, 3.0);
    }
    paint("blanket") box(x + 0.1, y + 0.1, 1.4, x + lx - 0.1, y + ly - 0.1, 1.95);
    paint("linen") if (ay) box(x + 0.4, y + ly - 1.4, 1.95, x + lx - 0.4, y + ly - 0.25, 2.25);
                   else box(x + 0.25, y + 0.4, 1.95, x + 1.4, y + ly - 0.4, 2.25);
}
module tub(x, y, lx, ly) difference() { box(x, y, 0, x + lx, y + ly, 2.0); box(x + 0.25, y + 0.25, 0.6, x + lx - 0.25, y + ly - 0.25, 2.1); }
module chair(x, y) paint("furniture") { box(x, y, 0, x + 1.3, y + 1.3, 1.5); box(x, y, 1.5, x + 0.2, y + 1.3, 3.0); }
module room_furniture(r, z) translate([0, 0, z]) let (x0 = r[0] + PT / 2 + 0.1, x1 = r[1] - PT / 2 - 0.1, y0 = r[2] + PT / 2 + 0.1, y1 = r[3] - PT / 2 - 0.1, s = r[4]) {
    if (r[5] == "bed") {
        if (s == "n") { bed(x0, y0, y1 - y0 > 6.6); chair(x1 - 1.4, y0 + 0.1); }
        if (s == "s") { bed(x0, y1 - (y1 - y0 > 6.6 ? 6.4 : 2.9), y1 - y0 > 6.6); chair(x1 - 1.4, y1 - 1.4); }
        if (s == "e") { bed(x0, y0, false); chair(x0 + 0.1, y1 - 1.4); }
        if (s == "w") { bed(x1 - 6.4, y0, false); chair(x1 - 1.4, y1 - 1.4); }
    } else paint("fixture") {
        if (s == "n") { for (i = [0, 1]) tub(x0 + 0.2 + i * 2.6, y0 + 0.2, 2.3, 5.0);                                  // tubs
                        for (i = [0 : 2]) box(x1 - 1.6, y0 + 0.3 + i * 2.0, 2.4, x1, y0 + 1.7 + i * 2.0, 2.9); }       // basins
        if (s == "w") { for (i = [0, 1]) tub(x1 - 5.2, y0 + 0.2 + i * 2.6, 5.0, 2.3);
                        for (i = [0 : 2]) box(x0 + 0.3 + i * 2.0, y1 - 1.6, 2.4, x0 + 1.7 + i * 2.0, y1, 2.9); }
    }
}
module furniture(fl, unit) unit_clip(unit) {
    for (r = fl == 1 ? ROOMS1 : ROOMS2) if (in_unit(unit, (r[0] + r[1]) / 2, (r[2] + r[3]) / 2)) room_furniture(r, zf(fl));
    if (fl == 1 && unit == "front") lobby();
}
module lobby() {
    z = F1;
    paint("furniture") {
        for (y = [C1 + 0.6, W - TW - 1.8]) if (y > 0) box(LB + 1.5, W - TW - 1.6, z, L - 5, W - TW - 0.1, z + 1.5);   // bench on the north wall
        box(LB + 1.5, W - TW - 0.35, z + 1.5, L - 5, W - TW - 0.1, z + 3.0);
        box(LB + 6, C1 - 1.5, z + 2.3, LB + 12, C1 + 1.5, z + 2.6);                                       // table
        for (i = [0, 1]) box(LB + 6.3 + i * 5.2, C1 - 1.2, z, LB + 6.6 + i * 5.2, C1 + 1.2, z + 2.3);
        for (x = [LB + 6.5, LB + 9.7]) { chair(x, C1 - 3.0); chair(x, C1 + 1.7); }
        box(L - TW - 0.15, W - TW - 5, z + 4, L - TW, W - TW - 2, z + 7);                              // call board
    }
    paint("stove") {                                                    // stove and pipe to the chimney
        translate([LB + 2, W / 2 + 2.6, z]) cylinder(r = 1.1, h = 3.2, $fn = 20);
        translate([LB + 2, W / 2 + 2.6, z + 3.2]) cylinder(r = 0.3, h = 3.6, $fn = 12);
        hull() { translate([LB + 2, W / 2 + 2.6, z + 6.8]) sphere(0.3, $fn = 8); translate([LB + 0.4, W / 2 + 2.6, z + 8.2]) sphere(0.3, $fn = 8); }
    }
}
// stair: 13 risers from the lobby floor up to the upper corridor, in the lobby's south-west corner against
// the lobby partition, rising north; big newel post at the foot (NRHP)
NR = 13;
module stair() {
    rise = (F2 - F1) / NR;  run = (C0 - TW - 0.3) / NR;  x0 = LB + PT / 2 + 0.05;  x1 = LB + STW + 0.25;
    paint("panelling") for (i = [0 : NR - 1]) box(x0, TW + 0.15 + i * run, F1, x1, TW + 0.15 + (i + 1) * run + 0.05, F1 + (i + 1) * rise);
    paint("furniture") {
        box(x1 - 0.7, TW + 0.15, F1, x1, TW + 0.85, F1 + 4.2);                                       // newel
        hull() { box(x1 - 0.5, TW + 0.5, F1 + 3.4, x1 - 0.2, TW + 0.6, F1 + 3.7);
                 box(x1 - 0.5, C0 - 0.3, F2 + 2.8, x1 - 0.2, C0 - 0.2, F2 + 3.1); }
    }
}
module interior_floor(fl, unit) { floor_slab(fl, unit); partitions(fl, unit); furniture(fl, unit); }

// ---- roofs ------------------------------------------------------------------------------------------
MS  = (W / 2 + OV) / cos(A);      MLR = L + 2 * RAKE;     // main panel slope length, length
WS  = (WD / 2 + OV) / cos(AW);
SW  = (W / 2) / cos(A);           // main north panel: slope length to the wall line (notch over the wing)
YR  = W - RW * WD / 2 / R;        // wing ridge meets the main north slope
YE  = W + OV * RW / R;            // wing eave meets the main north slope
WLY = W + WP + RAKE - YR;         // wing panel length along y (from the valley at the ridge)
module shingles(lx, ly) for (v = [0.45 : 0.45 : ly - 0.2]) translate([-1, v, T - 0.05]) cube([lx + 2, 0.06, 0.2]);
module panel(outline, lx, ly) {
    paint("roof") difference() { linear_extrude(T) polygon(outline); shingles(lx, ly); }
    paint("trim") intersection() {                                      // fascia along the eave edge
        translate([0, ly - 0.2, -0.5]) cube([lx, 0.2, 0.5 + T]);
        translate([0, 0, -1]) linear_extrude(T + 2) polygon(outline);
    }
}
function main_outline(north) = north ? [[0, 0], [MLR, 0], [MLR, MS], [WD + RAKE + 0.2, MS], [WD + RAKE + 0.2, SW], [0, SW]]
                                     : [[0, 0], [MLR, 0], [MLR, MS], [0, MS]];
module roof_main_panel(north) panel(main_outline(north), MLR, MS);
WING_OUT = [[0, 0], [WLY, 0], [WLY, WS], [YE - YR, WS]];
module roof_wing_panel() panel(WING_OUT, WLY, WS);
module main_roof() FT() for (s = [0, 1])
    translate([-RAKE, W / 2, RIDGE + T / cos(A)]) mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -T]) roof_main_panel(s == 1);
module wing_roof() FT() for (s = [0, 1])
    translate([WD / 2, YR, RIDGEW + T / cos(AW)]) mirror([s, 0, 0]) rotate([0, 0, 90]) rotate([-AW, 0, 0]) translate([0, 0, -T]) roof_wing_panel();
CHTOP = RIDGE + 3;
module chimney() FT() chimney_ft();
module chimney_ft() paint("chimney") difference() {
    union() { box(CHX - 0.9, W / 2 - 0.9, RIDGE - 2, CHX + 0.9, W / 2 + 0.9, CHTOP); box(CHX - 1.1, W / 2 - 1.1, CHTOP - 0.4, CHX + 1.1, W / 2 + 1.1, CHTOP); }
    translate([CHX - 2, W / 2, 0]) rotate([90, 0, 90]) linear_extrude(4)                 // seat on both slopes
        polygon([[-5, -1], [5, -1], [5, RIDGE + T / cos(A) - R * 5], [0, RIDGE + T / cos(A)], [-5, RIDGE + T / cos(A) - R * 5]]);
}

// ---- porch across the front gable ---------------------------------------------------------------------
PD = 7.5;  PE = F1 + 8.7;  PW = F1 + 10.0;      // depth, eave and wall-line heights (ESTIMATE)
POSTS = [0.35, W * 0.38, W * 0.62, W - 0.35];
STEP = [W * 0.38 + 0.6, W * 0.62 - 0.6];        // front steps between the middle posts, in front of the door
module porch_deck() FT() porch_deck_ft();
module porch_deck_ft() paint("porchdeck") difference() {
    union() {
        box(L, -0.3, F1 - 2.0, L + PD, W + 0.3, F1 - 0.15);
        box(L, -0.3, 0, L + PD, W + 0.3, 0.4);                                           // sill on the piers
        for (y = [0.3, W / 2, W - 1.3]) box(L + PD - 1, y, 0, L + PD, y + 1, F1);        // piers
        for (k = [1 : 2]) {
            box(L + PD + (k - 1), STEP[0], 0, L + PD + k, STEP[1], F1 - 0.15 - k * (F1 - 0.15) / 3);       // front steps
            box(L + PD - 4.3, -0.3 - k, 0, L + PD - 0.3, -0.3 - (k - 1), F1 - 0.15 - k * (F1 - 0.15) / 3); // south steps
        }
    }
    for (x = [L + 0.5 : 0.5 : L + PD]) translate([x, -1, F1 - 0.2]) cube([0.04, W + 2, 0.1]);
}
module porch_rail(a, b) {     // [x, y] to [x, y]: rails and square balusters
    d = norm(b - a);  n = max(1, floor(d / 0.55));
    translate([a[0], a[1], F1 - 0.15]) rotate([0, 0, atan2(b[1] - a[1], b[0] - a[0])]) {
        for (z = [0.3, 2.7]) translate([0, -0.12, z]) cube([d, 0.25, 0.25]);
        for (i = [0 : n]) translate([i * d / n - 0.07, -0.07, 0.3]) cube([0.15, 0.15, 2.5]);
    }
}
RAILS = [[[L + PD - 0.4, 0.8], [L + PD - 0.4, STEP[0] - 0.4]], [[L + PD - 0.4, STEP[1] + 0.4], [L + PD - 0.4, W - 0.8]],
         [[L + 0.3, W - 0.1], [L + PD - 0.8, W - 0.1]], [[L + 0.3, 0.05], [L + PD - 4.6, 0.05]]];
module porch_posts() FT() paint("trim") {
    for (y = POSTS) box(L + PD - 0.75, y - 0.3, F1 - 0.15, L + PD - 0.15, y + 0.3, PE);
    box(L + PD - 0.85, -0.3, PE - 0.75, L + PD - 0.05, W + 0.3, PE);                  // beam
    for (r = RAILS) porch_rail(r[0], r[1]);
}
module porch_roof() FT() {
    paint("roof") hull() { box(L, -0.8, PW, L + 0.1, W + 0.8, PW + 0.4); box(L + PD + 0.7, -0.8, PE - 0.15, L + PD + 0.8, W + 0.8, PE + 0.25); }
    paint("trim") box(L + PD + 0.6, -0.8, PE - 0.55, L + PD + 0.8, W + 0.8, PE + 0.2);
}

// ---- assembled -----------------------------------------------------------------------------------------
module base_sills() FT() paint("foundation") { box(0, 0, -0.01, L, W, 0.02); box(0, W, -0.01, WD, W + WP, 0.02); }
module assembled() {
    show_roof = CUT == "none";
    show_up   = CUT != "ground";
    module everything() {
        if (show_up) walls(); else intersection() { walls(); FT() box(-5, -5, -1, L + 5, W + WP + 5, F2 + 0.4); }
        if (INTERIOR) FT() {
            for (u = ["front", "wing"]) { interior_floor(1, u); if (show_up) interior_floor(2, u); }
            stair();
        }
        if (show_roof) { main_roof(); wing_roof(); chimney(); }
        porch_deck(); porch_posts(); porch_roof();
        base_sills();
    }
    everything();
}

// ---- kit: lay parts flat and cut them to the print bed ------------------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
function wall_by(n) = [for (w = WALLS) if (w[0] == n) w][0];
module flat_wall(n) let (wl = wall_by(n), len = wl[5], h = PLATE + wl[6] * len / 2 + 0.1)
    tiles(len, h) FT() translate([len, 0, TW]) rotate([0, 180, 0]) wall_panel(wl);
module flat_interior(fl, unit) let (x1 = unit == "front" ? L : WD, y0 = unit == "front" ? 0 : W, y1 = unit == "front" ? W : W + WP)
    tiles(x1, y1 - y0) FT() translate([0, -y0, -(fl == 1 ? 0 : F2 - 0.5)]) interior_floor(fl, unit);
module kit() {
    for (n = ["gable_east", "gable_west", "wall_south", "wall_north", "wing_east", "wing_west", "wing_north"]) if (PART == n) flat_wall(n);
    if (PART == "floor1_front") flat_interior(1, "front");
    if (PART == "floor1_wing")  flat_interior(1, "wing");
    if (PART == "floor2_front") flat_interior(2, "front");
    if (PART == "floor2_wing")  flat_interior(2, "wing");
    if (PART == "stair") FT() translate([-LB, -TW, -F1]) stair();
    if (PART == "roof_main_s") tiles(MLR, MS) FT() translate([0, MS, T]) rotate([180, 0, 0]) roof_main_panel(false);
    if (PART == "roof_main_n") tiles(MLR, MS) FT() translate([0, MS, T]) rotate([180, 0, 0]) roof_main_panel(true);
    if (PART == "roof_wing")   tiles(WLY, WS) FT() translate([0, WS, T]) rotate([180, 0, 0]) roof_wing_panel();
    if (PART == "chimney") FT() translate([0, 0, CHTOP]) rotate([180, 0, 0]) translate([-CHX, -W / 2, 0]) chimney_ft();
    if (PART == "porch") tiles(PD + 2, W + 3) FT() translate([-L, 2.3, 0]) porch_deck_ft();
    if (PART == "porch_roof") tiles(PD + 1, W + 1.6) FT() translate([0, 0.8, 0]) porch_roof_flat();
    if (PART == "porch_posts") FT() paint("trim") porch_posts_flat();
}
// porch roof printed flat, top up
module porch_roof_flat() {
    paint("roof") box(0, 0, 0, PD + 0.8, W + 1.6, 0.4);
    paint("trim") box(PD + 0.6, 0, 0, PD + 0.8, W + 1.6, 0.8);           // fascia (prints on top; roof upside down in place)
}
// posts, beam and railing panels laid flat
module porch_posts_flat() {
    for (i = [0 : len(POSTS) - 1]) box(i * 1.0, 0, 0, i * 1.0 + 0.6, PE - F1 + 0.15, 0.6);
    for (k = [0, 1]) translate([0, PE - F1 + 1 + k * 1.2, 0]) box(0, 0, 0, (W + 0.6) / 2, 0.75, 0.8);   // beam in two halves (join over the middle post pair)
    for (j = [0 : len(RAILS) - 1]) let (r = RAILS[j], d = norm(r[1] - r[0]), n = max(1, floor(d / 0.55)))
        translate([5, j * 3.6, 0]) {
            for (z = [0.3, 2.7]) box(0, z, 0, d, z + 0.25, 0.25);
            for (i = [0 : n]) box(i * d / n - 0.07, 0.3, 0, i * d / n + 0.08, 2.8, 0.15);
        }
}

if (PART == "all") assembled(); else kit();
