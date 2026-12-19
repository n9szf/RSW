// =====================================================================
//  CHICAGO, MILWAUKEE & PUGET SOUND RY. - SEATTLE CITY TICKET OFFICE, ca. 1912
//  Corner storefront in a light terra-cotta office block, downtown Seattle.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL. Stand-alone (no includes).
//
//  KNOWN (MPL MilwRoad photos, "Ticket Office Seattle Washington", ca. 1912, no known US copyright)
//   - 7138 exterior: corner store in a light terra-cotta office block. Dark sign band on BOTH
//     street faces: "Chicago, Milwaukee & Puget Sound Railway Co." in light serif letters, a
//     dentil cornice above it, terra-cotta piers, big plate-glass bays on panelled bulkheads,
//     a row of transom lights, one door each side of the square corner pier, CM&PS decals in
//     the windows, cluster-globe lamp posts at the curb. Upper floors: grouped windows, piers,
//     lozenge panels.
//   - 7150 interior: long dark-wood ticket counter with a curved end on a black-and-white marble
//     base, ticket case and desks behind it, Greek-key border in a terrazzo floor, globe
//     chandeliers, beamed ceiling, dark wainscot, big landscape paintings high on the walls,
//     clock over the end wall, display easels and folder racks along the window side.
//   - 7143 / 7126 / 7144 / 7128: other CM&PS Seattle offices (steamship-office block with
//     "Entrance 2nd Ave."; upstairs general office) - used only for fittings and style.
//  ESTIMATE (no plan, no address found for the 7138 building, Dec 2026)
//   - Size 66 ft (long face, 4 bays) x 36 ft (short face, 2 bays), from door and figure sizes.
//   - Heights: storefront head 14, sign band 14-16.5, cornice to 18, ceiling 16, upper storey
//     18-31 (only ONE upper floor is modelled; the real block was 6+ storeys).
//   - Interior arrangement is 7150 fitted to this plan (counter along the inner wall, public
//     side along the windows). That 7150 is the same room as 7138 is likely but not proven.
//   - All colours (the photos are black and white).
//
//  x along the LONG face (x = L is the corner), y = 0 the long street face, y grows into the
//  building, the SHORT street face is x = L. Seen from the street corner the long face is on
//  the left, as in MPL 7138. z = 0 sidewalk, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid out for printing:
//    "face_long", "face_short", "wall_back", "wall_end", "floor", "sidewalk",
//    "ceiling", "upper_long", "upper_short", "upper_party", "roof_cap",
//    "counter", "ticket_case", "desk", "easel", "bench", "rack", "lights", "lamppost".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  PAINT: "" = everything; a paint name = only that paint (used by the Blender render script).
//  ROOF: false leaves the removable top (ceiling + upper storey + roof cap) off, for cutaways.
//  INTERIOR: false leaves out the furniture.
// =====================================================================
SCALE    = 87;
PART     = "all";
SECTION  = 0;
BED      = 240;      // usable print bed, mm
PAINT    = "";
ROOF     = true;
INTERIOR = true;

// colours: ESTIMATE (photos are black and white)
COL = [["terracotta", "#E2DAC6"], ["granite", "#9C978E"], ["storefront", "#3A2D22"], ["doors", "#46352A"],
       ["glass", "#BFD6E0"], ["fascia", "#26221F"], ["letters", "#D9C27A"], ["sash", "#3A2D22"],
       ["floor", "#BDB5A5"], ["inlay", "#4E443A"], ["wainscot", "#4A3526"], ["plaster", "#8E8370"],
       ["ceiling", "#D6CCB4"], ["wood", "#4A3526"], ["marble", "#2B2826"], ["frame", "#A88A4A"],
       ["painting", "#61727A"], ["metal", "#2C2C2A"], ["globes", "#F2EEE4"], ["sidewalk", "#A9A59B"],
       ["party", "#7E6E5E"], ["roofing", "#3E3B38"], ["paper", "#E8E1CF"]];
function col(n) = COL[search([n], COL)[0]][1];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) if (PAINT == "" || PAINT == n) color(col(n), n == "glass" ? GLASS_ALPHA : 1) children();
module FT() scale(304.8 / SCALE) children();

// ---- main sizes (feet) ----------------------------------------------------------------------
L = 66;  D = 36;  T = 1.0;          // long face, short face, wall thickness (pier depth)
FL = 0.5;                           // floor above the sidewalk
CEIL = 16;  TOP0 = 18;  TOP1 = 31;  // ceiling, top of ground-storey cornice, top of upper storey
SF = 0.5;                           // storefront plane: frame w = SF-0.3 .. SF (pier face is w = T)
HEAD = 14;  SIGN1 = 16.5;           // storefront head, top of the sign band
G  = max(0.05, 0.22 * SCALE / 304.8);   // groove depth (ft)
GW = max(0.06, 0.30 * SCALE / 304.8);   // groove width
TXT = "Chicago, Milwaukee & Puget Sound Railway Co.";
FONT = "Liberation Serif:style=Bold";

// faces: piers [u0, u1], bays [u0, u1, door: 0 none, 1 at the right end, -1 at the left end]
P_LONG  = [[0, 2], [15, 17.5], [30.5, 33], [46, 48.5], [61.5, L]];
B_LONG  = [[2, 15, 0], [17.5, 30.5, 0], [33, 46, 0], [48.5, 61.5, 1]];
P_SHORT = [[T, 4.5], [17.5, 20], [33, D]];
B_SHORT = [[4.5, 17.5, -1], [20, 33, 0]];
XC = 1.0;   // cornice projection: the long face's cornice runs on past the corner by this much
DW = 3.6;   // door width

// ---- ground-storey street face, built flat: u along, v = height (z), w = thickness, w = T outside
module bay(b) {
    u0 = b[0]; u1 = b[1]; bw = u1 - u0;
    d0 = b[2] == 1 ? u1 - DW : (b[2] == -1 ? u0 : -99);          // door left edge (u)
    g0 = b[2] == -1 ? u0 + DW : u0;  g1 = b[2] == 1 ? u1 - DW : u1;   // the glass part of the bay
    nl = (g1 - g0) > 9 ? 2 : 1;  lw = (g1 - g0) / nl;
    nt = round(bw / 3.2);  tw = bw / nt;
    paint("storefront") difference() {
        translate([u0, 0, SF - 0.3]) cube([bw, HEAD, 0.3]);
        for (k = [0 : nl - 1]) translate([g0 + k * lw + 0.3, 2.6, -1]) cube([lw - 0.6, 10.0 - 2.6, 3]);      // plate glass
        for (k = [0 : nt - 1]) translate([u0 + k * tw + 0.25, 10.6, -1]) cube([tw - 0.5, 13.4 - 10.6, 3]);   // transoms
        if (d0 > -90) translate([d0, FL, -1]) cube([DW, 9.6 - FL, 3]);                                      // door way
        for (k = [0 : nl - 1]) translate([g0 + k * lw + 0.6, 0.9, SF - G]) difference() {                   // bulkhead panel
            cube([lw - 1.2, 1.4, 1]); translate([GW, GW, -1]) cube([lw - 1.2 - 2 * GW, 1.4 - 2 * GW, 3]);
        }
    }
    paint("storefront") {                                        // sill and transom bar stand out a little
        translate([g0, 2.45, SF]) cube([g1 - g0, 0.2, 0.15]);
        translate([u0, 10.0, SF]) cube([bw, 0.6, 0.12]);
    }
    if (d0 > -90) paint("doors") translate([d0 + 0.05, FL, SF - 0.25]) difference() {     // door with a big light
        cube([DW - 0.1, 9.6 - FL - 0.05, 0.2]);
        translate([0.45, 3.4, -1]) cube([DW - 1.0, 5.2, 3]);
        translate([0.45, 0.6, 0.15]) cube([DW - 1.0, 2.2, 1]);
    }
    if (PART == "all") paint("glass") {
        for (k = [0 : nl - 1]) translate([g0 + k * lw + 0.3, 2.6, SF - 0.16]) cube([lw - 0.6, 7.4, 0.04]);
        translate([u0, 10.6, SF - 0.16]) cube([bw, 2.8, 0.04]);
        if (d0 > -90) translate([d0 + 0.5, FL + 3.4, SF - 0.18]) cube([DW - 1.1, 5.2, 0.04]);
    }
}
module sign_band(u0, u1, txt_w, txt_size, ext) {
    paint("fascia") translate([u0, HEAD, 0]) cube([u1 - u0 + ext, SIGN1 - HEAD, T + 0.25]);
    paint("terracotta") {
        translate([u0, HEAD - 0.2, 0]) cube([u1 - u0 + ext, 0.25, T + 0.4]);          // bed moulding
        translate([u0, SIGN1, 0]) cube([u1 - u0 + ext, 0.3, T + 0.4]);
        for (u = [u0 + 0.3 : 0.7 : u1 + ext - 0.4]) translate([u, SIGN1 + 0.3, T + 0.4]) cube([0.35, 0.25, 0.5]);  // dentils
        translate([u0, SIGN1 + 0.55, 0]) cube([u1 - u0 + ext, 0.6, T + XC]);           // cornice
        translate([u0, SIGN1 + 1.15, 0]) cube([u1 - u0 + ext, TOP0 - SIGN1 - 1.15, T]);
    }
    paint("letters") translate([(u0 + u1) / 2, (HEAD + SIGN1) / 2, T + 0.25 - 0.01]) linear_extrude(0.12)
        resize([txt_w, 0], auto = true) text(TXT, size = txt_size, font = FONT, halign = "center", valign = "center");
}
module street_face(len, piers, bays, u_start, ext, txt_w) {
    for (b = bays) bay(b);
    for (p = piers) {
        paint("terracotta") difference() {
            translate([p[0], 0, 0]) cube([p[1] - p[0], HEAD, T]);
            for (v = [3 : 1.35 : HEAD - 1.4]) translate([p[0] - 1, v, T - G]) cube([p[1] - p[0] + 2, GW, 1]);   // block joints
        }
        paint("granite") translate([p[0] - (p[0] > u_start ? 0.12 : 0), 0, 0]) cube([p[1] - p[0] + (p[0] > u_start ? 0.12 : 0) + (p[1] < len ? 0.12 : 0), 1.6, T + 0.12]);
        paint("terracotta") translate([p[0] - (p[0] > u_start ? 0.15 : 0), HEAD - 0.8, 0])
            cube([p[1] - p[0] + (p[0] > u_start ? 0.15 : 0) + (p[1] < len ? 0.15 : 0), 0.6, T + 0.15]);   // capital
    }
    paint("storefront") for (b = bays) translate([b[0], 0, 0]) cube([b[1] - b[0], FL, SF]);     // threshold / kick
    sign_band(u_start, len, txt_w, 1.6, ext);
}
module face_long_flat()  street_face(L, P_LONG, B_LONG, 0, XC, L * 0.8);
module face_short_flat() street_face(D, P_SHORT, B_SHORT, T, 0, (D - T) * 0.9);

// ---- upper storey street face, flat, v = 0 at z = TOP0 -------------------------------------
UH = TOP1 - TOP0;
module upper_face(len, piers, bays, u_start, ext) {
    paint("terracotta") difference() {
        translate([u_start, 0, 0]) cube([len - u_start, UH, T - 0.25]);
        for (b = bays) translate([b[0] + 0.8, 2.4, -1]) cube([b[1] - b[0] - 1.6, 8.0, 3]);
        for (b = bays) translate([b[0] + 2, 10.9, T - 0.25 - G]) difference() {           // lozenge panel
            cube([b[1] - b[0] - 4, 1.3, 1]); translate([GW, GW, -1]) cube([b[1] - b[0] - 4 - 2 * GW, 1.3 - 2 * GW, 3]);
        }
    }
    paint("terracotta") for (b = bays) {
        translate([(b[0] + b[1]) / 2, 11.55, T - 0.25]) linear_extrude(0.12) scale([1.8, 0.5]) rotate(45) square(0.9, center = true);
        translate([b[0] + 0.5, 2.0, 0]) cube([b[1] - b[0] - 1.0, 0.4, T - 0.05]);         // sill
    }
    paint("terracotta") for (p = piers) translate([p[0], 0, 0]) cube([p[1] - p[0], UH - 0.6, T]);
    paint("terracotta") translate([u_start, UH - 0.6, 0]) cube([len - u_start + ext, 0.6, T + 0.3]);   // coping
    paint("terracotta") translate([u_start, 0, 0]) cube([len - u_start + ext, 0.35, T + 0.1]);         // sill course
    for (b = bays) {                                                                                     // 3-light window
        ww = b[1] - b[0] - 1.6;
        paint("glass") translate([b[0] + 0.8, 2.4, 0.2]) cube([ww, 8.0, 0.1]);
        paint("sash") translate([b[0] + 0.8, 2.4, 0.3]) difference() {
            cube([ww, 8.0, 0.2]);
            for (k = [0 : 2]) for (r = [0, 1]) translate([0.25 + k * (ww - 0.25) / 3, 0.25 + r * 3.9, -1]) cube([(ww - 0.25) / 3 - 0.25, 3.65, 3]);
        }
    }
}

// ---- party walls (flat; w = T is the room side) --------------------------------------------
PAINTINGS_BACK = [[12, 7.5], [27, 6], [43, 7.5]];          // [u centre, width] on the back wall
module party_wall(len, door_u, clock_u, paintings) {
    difference() {
        union() {
            paint("plaster") cube([len, CEIL, T]);
            paint("wainscot") translate([0, FL, T]) difference() {                         // panelled wainscot
                cube([len, 7.0, 0.15]);
                for (u = [0.4 : 2.6 : len - 2.4]) translate([u, 1.2, 0.15 - G]) difference() {
                    cube([2.2, 4.8, 1]); translate([GW, GW, -1]) cube([2.2 - 2 * GW, 4.8 - 2 * GW, 3]);
                }
            }
            paint("wainscot") translate([0, FL + 7.0, T]) cube([len, 0.3, 0.25]);           // cap
            paint("wainscot") translate([0, 12.4, T]) cube([len, 0.2, 0.12]);              // picture rail
            paint("plaster") translate([0, CEIL - 0.7, T]) cube([len, 0.7, 0.35]);         // cornice
            paint("wainscot") translate([0, FL, T]) cube([len, 0.6, 0.2]);                 // base
        }
        if (door_u > 0) translate([door_u - 1.6, FL, -1]) cube([3.2, 8.2, 3]);
    }
    if (door_u > 0) {
        paint("doors") translate([door_u - 1.6, FL, 0.35]) cube([3.2, 8.2, 0.3]);          // closed door to the private office
        paint("wainscot") translate([door_u - 2.0, FL, T]) difference() {                  // casing
            cube([4.0, 9.0, 0.2]); translate([0.4, -1, -1]) cube([3.2, 9.2, 3]);
        }
    }
    for (p = paintings) translate([p[0] - p[1] / 2, 8.8, T]) {
        paint("frame") difference() { cube([p[1], p[1] * 0.62, 0.3]); translate([0.4, 0.4, 0.15]) cube([p[1] - 0.8, p[1] * 0.62 - 0.8, 1]); }
        paint("painting") translate([0.4, 0.4, 0]) cube([p[1] - 0.8, p[1] * 0.62 - 0.8, 0.2]);
    }
    if (clock_u > 0) translate([clock_u, 10.2, T]) {
        paint("wood") translate([-1.0, -1.0, 0]) cube([2.0, 2.0, 0.3]);
        paint("paper") translate([0, 0, 0.3]) cylinder(r = 0.75, h = 0.05, $fn = 24);
    }
}
module wall_back_flat() party_wall(L - 2 * T, -1, -1, PAINTINGS_BACK);
module wall_end_flat()  party_wall(D - T, D - T - 5.5, 10, [[18, 5]]);

// ---- placing flat pieces -------------------------------------------------------------------
module at_long(z = 0)  multmatrix([[1, 0, 0, 0], [0, 0, -1, T], [0, 1, 0, z], [0, 0, 0, 1]]) children();
module at_short(z = 0) multmatrix([[0, 0, 1, L - T], [1, 0, 0, 0], [0, 1, 0, z], [0, 0, 0, 1]]) children();
module at_back(z = 0)  multmatrix([[1, 0, 0, T], [0, 0, -1, D], [0, 1, 0, z], [0, 0, 0, 1]]) children();
module at_end(z = 0)   multmatrix([[0, 0, 1, 0], [1, 0, 0, T], [0, 1, 0, z], [0, 0, 0, 1]]) children();

// ---- floor with the Greek-key border in front of the counter --------------------------------
CY = D - 11;              // public face of the counter
CX0 = 14;  CX1 = L - 16;  // straight run of the counter
module key_unit() {
    lw = 0.12;
    translate([0.1, 0.1]) square([lw, 0.8]);
    translate([0.1, 0.9 - lw]) square([0.7, lw]);
    translate([0.8 - lw, 0.4]) square([lw, 0.5]);
    translate([0.4, 0.4]) square([0.4, lw]);
    translate([0.4, 0.4]) square([lw, 0.3]);
    translate([0.1, 0.1]) square([1.0, lw]);
}
module greek_key(len) {
    for (u = [0 : 1 : len - 1]) translate([u, 0]) key_unit();
    translate([0, -0.15]) square([len + 0.22, 0.12]);
    translate([0, 1.03]) square([len + 0.22, 0.12]);
}
module floor_plate() {
    paint("floor") translate([T, T, 0]) cube([L - 2 * T, D - 2 * T, FL]);
    paint("inlay") translate([CX0 - 4, CY - 1.7, FL]) linear_extrude(0.03) greek_key(floor(CX1 - CX0 + 4));
    paint("inlay") translate([T + 1.5, T + 1.5, FL]) linear_extrude(0.03) difference() {        // plain border band
        square([L - 2 * T - 3, CY - 2.5 - T]); translate([0.3, 0.3]) square([L - 2 * T - 3.6, CY - 2.5 - T - 0.6]);
    }
}

// ---- sidewalk, curb and lamp posts ----------------------------------------------------------
SW = 12;
module sidewalk() paint("sidewalk") difference() {
    union() {
        translate([-6, -SW, -0.5]) cube([L + 6 + SW, SW, 0.5]);
        translate([L, 0, -0.5]) cube([SW, D + 6, 0.5]);
    }
    for (u = [-6 + 5 : 5 : L + SW - 1]) translate([u, -SW - 1, -G]) cube([GW, SW + 1 - (u > L ? 0 : 0), 1]);
    for (v = [5 : 5 : D + 5]) translate([L - 1, v, -G]) cube([SW + 2, GW, 1]);
    translate([-7, -SW + 0.6, -G]) cube([L + SW + 8, GW, 1]);          // curb line
    translate([L + SW - 0.6, -SW, -G]) cube([GW, D + SW + 7, 1]);
}
LAMPS = [[L - 16, -SW + 1.2], [L + SW - 1.2, 22]];
module lamppost() {
    paint("metal") {
        cylinder(r1 = 0.55, r2 = 0.4, h = 1.2, $fn = 16);
        cylinder(r1 = 0.22, r2 = 0.16, h = 12.2, $fn = 12);
        translate([0, 0, 2.2]) cylinder(r = 0.3, h = 0.3, $fn = 12);
        for (a = [0, 120, 240]) rotate(a) translate([0, 0, 11.4]) rotate([0, 90, 0]) cylinder(r = 0.08, h = 1.1, $fn = 8);
    }
    paint("globes") {
        translate([0, 0, 12.9]) sphere(r = 0.62, $fn = 16);
        for (a = [0, 120, 240]) rotate(a) translate([1.1, 0, 11.9]) sphere(r = 0.52, $fn = 16);
    }
}

// ---- removable top: ceiling with beams, upper storey ring, roof cap --------------------------
BEAMS_X = [L / 4, L / 2, 3 * L / 4];
module ceiling() paint("ceiling") {
    translate([T, T, CEIL]) cube([L - 2 * T, D - 2 * T, TOP0 - CEIL]);
    for (x = BEAMS_X) translate([x - 0.6, T, CEIL - 1.3]) cube([1.2, D - 2 * T, 1.3]);
    translate([T, CY - 0.6, CEIL - 1.3]) cube([L - 2 * T, 1.2, 1.3]);
}
module upper_party_flat(len) paint("party") cube([len, UH, T]);
module upper() {
    at_long(TOP0) upper_face(L, P_LONG, B_LONG, 0, XC);
    at_short(TOP0) upper_face(D, P_SHORT, B_SHORT, T, 0);
    at_back(TOP0) upper_party_flat(L - 2 * T);
    at_end(TOP0) upper_party_flat(D - T);
}
module roof_cap() paint("roofing") translate([T, T, TOP1 - 1.0]) cube([L - 2 * T, D - 2 * T, 0.5]);

// ---- furniture --------------------------------------------------------------------------------
module counter_2d(grow = 0) offset(delta = grow) union() {
    translate([CX0, CY]) square([CX1 - CX0, 2.5]);
    translate([CX0, CY + 4]) intersection() {                          // curved end, turns toward the wall
        difference() { circle(r = 4, $fn = 48); circle(r = 1.5, $fn = 48); }
        translate([-5, -5]) square(5);
    }
    translate([CX0 - 4, CY + 4]) square([2.5, D - T - CY - 4]);
    translate([CX1 - 2.5, CY]) square([2.5, D - T - CY - 3.2]);       // return toward the wall, 3 ft gate gap
}
module counter() {
    paint("marble") linear_extrude(0.7) counter_2d(0.08);
    paint("wood") translate([0, 0, 0.7]) linear_extrude(2.7) counter_2d();
    paint("wood") translate([0, 0, 3.4]) linear_extrude(0.2) counter_2d(0.25);
    paint("paper") translate([CX0 + 2, CY + 0.3, 3.6]) cube([3, 1.6, 0.04]);           // map / ledger on the counter
}
module ticket_case() translate([24, D - T - 1.6, FL]) {
    paint("wood") difference() {
        cube([8, 1.6, 6.2]);
        for (i = [0 : 7], j = [0 : 5]) translate([0.15 + i * 0.97, -0.1, 2.9 + j * 0.53]) cube([0.85, 1.4, 0.43]);
    }
    paint("wood") translate([-0.2, -0.4, 2.6]) cube([8.4, 2.0, 0.15]);                // writing shelf
}
module desk(x, y) translate([x, y, FL]) paint("wood") {
    difference() { cube([5, 2.6, 2.6]); translate([1.6, -0.1, -0.1]) cube([1.8, 2.8, 2.0]); }
    translate([-0.1, -0.1, 2.6]) cube([5.2, 2.8, 0.12]);
}
EASELS = [[20, 3.5], [33, 3.5], [46, 3.5]];
module easel(x, y) translate([x, y, FL]) {
    paint("wood") for (s = [-1, 1]) hull() { translate([s * 1.3, 0, 0]) cylinder(r = 0.1, h = 0.1, $fn = 6); translate([s * 0.5, 0.6, 5.5]) cylinder(r = 0.1, h = 0.1, $fn = 6); }
    paint("wood") hull() { translate([0, -0.9, 0]) cylinder(r = 0.08, h = 0.1, $fn = 6); translate([0, 0.6, 5.0]) cylinder(r = 0.08, h = 0.1, $fn = 6); }
    translate([0, 0.45, 2.6]) rotate([-12, 0, 0]) {
        paint("frame") translate([-1.9, 0, 0]) cube([3.8, 0.2, 2.9]);
        paint("painting") translate([-1.6, -0.05, 0.3]) cube([3.2, 0.1, 2.3]);
    }
    paint("wood") translate([-1.4, 0.2, 2.45]) cube([2.8, 0.5, 0.15]);
}
module bench() translate([T + 0.2, 12, FL]) paint("wood") {
    cube([1.6, 6, 0.15]); translate([0, 0, 1.4]) cube([1.6, 6, 0.15]);
    for (y = [0.1, 5.7]) translate([0, y, 0]) cube([1.6, 0.2, 2.6]);
    translate([0, 0, 1.55]) cube([0.15, 6, 1.6]);
}
module rack(x, y) translate([x, y, FL]) {
    paint("wood") { cube([2.2, 0.8, 0.3]); for (s = [0, 2.0]) translate([s, 0, 0]) cube([0.2, 0.8, 5.0]); }
    for (j = [0 : 5]) translate([0.2, 0.1 + j * 0.0, 0.8 + j * 0.7]) {
        paint("wood") cube([1.8, 0.7, 0.08]);
        paint("paper") translate([0.05, 0.25, 0.08]) rotate([-15, 0, 0]) cube([1.7, 0.08, 0.6]);
    }
}
CHAND = [[12, 11.5], [26, 11.5], [40, 11.5], [54, 11.5]];
PEND = [[20, CY + 5], [33, CY + 5], [46, CY + 5]];
module chandelier() {
    paint("metal") { translate([0, 0, -4.2]) cylinder(r = 0.07, h = 4.2, $fn = 8); translate([0, 0, -4.6]) rotate_extrude($fn = 24) translate([1.0, 0]) circle(r = 0.07, $fn = 8); }
    paint("globes") { translate([0, 0, -5.0]) sphere(r = 0.45, $fn = 14); for (a = [0 : 72 : 359]) rotate(a) translate([1.0, 0, -4.95]) sphere(r = 0.38, $fn = 14); }
}
module pendant() {
    paint("metal") translate([0, 0, -3.5]) cylinder(r = 0.05, h = 3.5, $fn = 8);
    paint("globes") translate([0, 0, -3.9]) sphere(r = 0.42, $fn = 14);
}
module lights() {
    for (c = CHAND) translate([c[0], c[1], CEIL]) chandelier();
    for (c = PEND) translate([c[0], c[1], CEIL]) pendant();
}
module furniture() {
    counter(); ticket_case(); desk(36, D - 6); desk(46, D - 6);
    for (e = EASELS) easel(e[0], e[1]);
    bench(); rack(T + 0.3, 4); rack(T + 0.3, 7);
}

// ---- assembly and kit layout ---------------------------------------------------------------
module assembled() {
    at_long() face_long_flat();  at_short() face_short_flat();
    at_back() wall_back_flat();  at_end() wall_end_flat();
    floor_plate();  sidewalk();
    for (p = LAMPS) translate([p[0], p[1], 0]) lamppost();
    if (INTERIOR) furniture();
    if (ROOF) { ceiling(); upper(); roof_cap(); if (INTERIOR) lights(); }
}
BEDFT = BED * SCALE / 304.8 * 0.98;
GAP = 10 * SCALE / 304.8;
module split(sx, sy, x0 = 0, y0 = 0) {
    nx = ceil(sx / BEDFT);  ny = ceil(sy / BEDFT);
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = 1 + i + j * nx;
        if (SECTION == 0 || SECTION == k) translate([i * GAP, j * GAP, 0]) intersection() {
            children();
            translate([x0 + i * sx / nx, y0 + j * sy / ny, -50]) cube([sx / nx, sy / ny, 200]);
        }
    }
}
module one() if (SECTION <= 1) children();      // small parts: one piece
module kit() {
    if (PART == "face_long")   split(L + XC, TOP0) face_long_flat();
    if (PART == "face_short")  split(D, TOP0) face_short_flat();
    if (PART == "wall_back")   split(L - 2 * T, CEIL) wall_back_flat();
    if (PART == "wall_end")    split(D - T, CEIL) wall_end_flat();
    if (PART == "floor")       split(L, D) floor_plate();
    if (PART == "sidewalk")    split(L + 6 + SW, D + 6 + SW, -6, -SW) translate([0, 0, 0.5]) sidewalk();
    if (PART == "ceiling")     split(L, D) translate([0, D, TOP0]) rotate([180, 0, 0]) ceiling();     // beams up
    if (PART == "upper_long")  split(L + XC, UH) upper_face(L, P_LONG, B_LONG, 0, XC);
    if (PART == "upper_short") split(D, UH) upper_face(D, P_SHORT, B_SHORT, T, 0);
    if (PART == "upper_party") split(L + D, UH) { upper_party_flat(L - 2 * T); translate([L - 2 * T + 2, 0, 0]) upper_party_flat(D - T); }
    if (PART == "roof_cap")    split(L, D) translate([0, 0, -(TOP1 - 1.0)]) roof_cap();
    if (PART == "counter")     split(CX1 - CX0 + 5, D - T - CY + 1, CX0 - 4.5, CY - 0.5) counter();
    if (PART == "ticket_case") one() translate([-24, -(D - T - 1.6), -FL]) ticket_case();          // stands upright
    if (PART == "desk")        one() for (k = [0, 1]) translate([k * 6, 0, -FL]) desk(0, 0);
    if (PART == "easel")       one() for (k = [0 : 2]) translate([k * 5, 0, -FL]) easel(0, 0);              // upright (resin)
    if (PART == "bench")       one() translate([-T - 0.2, -12, -FL]) bench();
    if (PART == "rack")        one() for (k = [0, 1]) translate([k * 3, 0, -FL]) rack(0, 0);
    if (PART == "lights")      one() { for (k = [0 : 3]) translate([k * 3, 0, 5.45]) chandelier();          // globes down, rod up
                                       for (k = [0 : 2]) translate([12 + k * 1.5, 0, 4.32]) pendant(); }
    if (PART == "lamppost")    one() for (k = [0, 1]) translate([k * 3, 0, 0]) lamppost();
}
FT() if (PART == "all") assembled(); else kit();
