// =====================================================================
//  MILWAUKEE ROAD - CEDAR FALLS, WASH. SUBSTATION No. 26 (1919-1920)
//  Coast Division electrification, west slope of Snoqualmie Pass: 100,000 V AC in from
//  the transmission line, 3,000 V DC out to the trolley through motor-generator sets.
//  Opened with the Coast Division electrification in 1920; torn down summer 1979.
//  Only the concrete foundation is left, at the east end of the old Cedar Falls yard
//  (Cedar River Watershed, near Rattlesnake Lake, King County).
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN (photos and Craig Magnuson's Cedar Falls history):
//   - brick, flat roofs behind parapets; two parts: a long, lower motor-generator (MG) room
//     and a taller high-tension (HT) block at the EAST end, where the 100 kV line comes in
//     from a lattice steel tower beside it, with entrance bushings on the HT roof;
//   - long walls in recessed brick panels between pilasters; in each panel a tall steel
//     multi-pane window low down and a shorter window high up, with a concrete belt
//     course between them; concrete water table; corbelled band and coping at the top;
//   - big wooden sliding doors for a spur in the north wall, in the MG bay next to the HT
//     block (1973 photo); DC feeder outlet frame high on the WEST end wall;
//   - a one-storey entrance annex with a flat roof on the SOUTH (main line) side at the
//     foot of the HT block (1920 photo);
//   - stood between the Everett branch (north, now the Snoqualmie Valley Trail) and the
//     main line (south), just east of Cedar Falls Road SE.
//  ESTIMATE (scaled from photos, people about 5 ft 8 in) - check against the ICC valuation
//   drawings, MPL drawings or the foundation in Google Earth:
//   - MG room 98 x 46 ft, 7 bays of 14 ft, parapet 31 ft; HT block 40 x 46 ft, parapet 43 ft;
//   - window sizes, belt course and sill heights; the annex 18 x 10 ft x 13 ft;
//   - the low roof behind the MG parapet; tower height (66 ft) and place; brick colour
//     taken from a Dec 1973 colour slide.
//
//  Shared builder ../../../_common/rsw_depot.scad gives ft(), fbox(), on_face(), paint().
//  x along the track, x = 0 at the WEST end; y = 0 the NORTH wall, main line to the south (+y).
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (default), "mg" (MG room walls), "ht" (HT block walls), "annex", "roof"
//        (roof slabs and roof steel), "tower", "yard" (spur rails, foundation pad),
//        "interior" (MG sets, switchboard, trusses, crane, transformers, bus frame).
//  INTERIOR = false leaves the inside out (and the wall lining); ROOF_SLABS = false lifts
//  the roofs off for a cutaway view. Interior added 9 Dec 2026 from the 1920 ERJ photos.
//  CUT = [x0, x1] (feet) keeps only that length of a part, for print sections.
//  Wall pieces are hollow shells (1 ft brick) open at the bottom; print upside down
//  or on their backs as you prefer.
// =====================================================================
SCALE = 29;
PART = "all";
CUT = [];
INTERIOR = true;               // draw the interior (PART "all" and "interior")
ROOF_SLABS = true;             // false leaves the roof slabs off, for a cutaway (roof steel stays)
COL_IRON  = "#4A4D4F";        // galvanised / painted steel
COL_INSUL = "#8A5A3C";        // brown glazed porcelain
include <../../../_common/rsw_depot.scad>

COL_BRICK = "#A2533B";        // red-orange common brick (Dec 1973 colour slide)
COL_STONE = "#BDB6A8";        // concrete belt courses, sills, coping, water table
COL_TRIM  = "#4C4F4F";
COL_SASH  = "#3B3D3C";        // dark steel sash
COL_DOOR  = "#6B5640";        // weathered wood doors
COL_ROOF  = "#3E3B38";        // tar and gravel
PAINTS = [["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH],
          ["iron", COL_IRON], ["insulator", COL_INSUL], ["rail", "#5A4A40"],
          ["plaster", "#D9D4C4"], ["dado", "#5E5A4E"], ["floor", "#9C988E"], ["machine", "#2F3A34"],
          ["copper", "#9A6A3A"], ["slate", "#2B2E2E"]];
// interior colours (estimates from the 1920 photos): whitewashed walls over a dark dado, concrete floor,
// dark green machines, black slate switchboard

WALL = 1.0;                    // brick wall thickness (ft)
// ---- estimated plan (feet) ----
MX = 0;  ML = 98; MW = 46; MH = 31;        // MG room: length, width, parapet top
NB = 7;  BAY = ML / NB;                    // 7 bays of 14 ft on the long walls
HX = ML; HL = 40; HH = 43;                 // HT block at the east end, same width
AX = 107; AL = 18; AW = 10; AH = 13;       // entrance annex on the south wall of the HT block
TWX = HX + HL + 22; TWY = MW / 2;          // transmission tower centre
TWH = 66;  TWB = 14;                       // tower height and base width

MG = [MX, ML, 0, MW];
HT = [HX, HL, 0, MW];
AN = [AX, AL, MW, AW];

function want(p) = PART == "all" || PART == p;
module cut() { if (len(CUT) == 2) intersection() { children(); fbox(CUT[0], -200, -10, CUT[1] - CUT[0], 400, 200); } else children(); }

// hollow brick shell open at the bottom, coped parapet and corbel band at the top
module shell(x0, l, y0, w, h, corbel_at) {
    paint("brick") difference() {
        fbox(x0, y0, 0, l, w, h);
        fbox(x0 + WALL, y0 + WALL, -1, l - 2 * WALL, w - 2 * WALL, h + 2);
        children();                                      // window and door openings
    }
    if (INTERIOR) {
        paint("plaster") difference() {                  // whitewashed lining (0.1 ft, standing on the brick face) above the dado
            fbox(x0 + WALL, y0 + WALL, 7, l - 2 * WALL, w - 2 * WALL, h - 7.5);
            fbox(x0 + WALL + 0.1, y0 + WALL + 0.1, -1, l - 2 * WALL - 0.2, w - 2 * WALL - 0.2, h + 2);
            children();
        }
        paint("dado") difference() {                     // dark dado band, 7 ft
            fbox(x0 + WALL, y0 + WALL, 0.3, l - 2 * WALL, w - 2 * WALL, 6.7);
            fbox(x0 + WALL + 0.1, y0 + WALL + 0.1, -1, l - 2 * WALL - 0.2, w - 2 * WALL - 0.2, 9);
            children();
        }
        paint("floor") fbox(x0 + WALL, y0 + WALL, 0, l - 2 * WALL, w - 2 * WALL, 0.3);
    }
    paint("stone") difference() {                        // coping
        fbox(x0 - 0.25, y0 - 0.25, h, l + 0.5, w + 0.5, 0.5);
        fbox(x0 + WALL, y0 + WALL, h - 1, l - 2 * WALL, w - 2 * WALL, 3);
    }
    paint("brick") for (k = [0 : 2]) difference() {      // corbelled band, three steps out
        fbox(x0 - 0.2 - k * 0.2, y0 - 0.2 - k * 0.2, corbel_at + k * 0.5, l + 0.4 + k * 0.4, w + 0.4 + k * 0.4, 0.5);
        fbox(x0 + 0.1, y0 + 0.1, corbel_at - 1, l - 0.2, w - 0.2, 4);
    }
    paint("stone") difference() {                        // concrete water table
        fbox(x0 - 0.3, y0 - 0.3, 0, l + 0.6, w + 0.6, 3);
        fbox(x0 + WALL, y0 + WALL, -1, l - 2 * WALL, w - 2 * WALL, 5);
    }
}
// pilasters (piers) standing 0.6 ft proud of a wall face at the given positions along it
module piers(B, side, xs, h, pw = 2) for (x = xs) on_face(B, x, side)
    paint("brick") translate([-ft(pw) / 2, ft(3), 0]) cube([ft(pw), ft(h - 3), ft(0.6)]);
// concrete belt course across one face
module belt(B, side, a, b, z) on_face(B, (a + b) / 2, side)
    paint("stone") translate([-ft(b - a) / 2, ft(z), 0]) cube([ft(b - a), ft(0.8), ft(0.45)]);

// steel multi-pane window, nx x ny lights, with a concrete sill
// $cut = true gives only the opening (through the wall and lining) to cut from the brick
$cut = false;
module sash_window(w, h, sill, nx = 4, ny = 6) translate([-ft(w) / 2, ft(sill), 0])
  if ($cut) translate([-ft(0.05), -ft(0.05), -ft(1.4)]) cube([ft(w + 0.1), ft(h + 0.1), ft(1.5)]);
  else {
    paint("glass") translate([0, 0, -ft(0.45)]) cube([ft(w), ft(h), ft(0.1)]);
    paint("sash") {
        difference() { translate([-ft(0.25), -ft(0.1), -ft(0.3)]) cube([ft(w + 0.5), ft(h + 0.35), ft(0.3)]);
                       translate([0, 0, -ft(1)]) cube([ft(w), ft(h), ft(2)]); }
        for (i = [1 : nx - 1]) translate([i * ft(w) / nx - ft(0.06), 0, -ft(0.3)]) cube([ft(0.12), ft(h), ft(0.2)]);
        for (j = [1 : ny - 1]) translate([0, j * ft(h) / ny - ft(0.06), -ft(0.3)]) cube([ft(w), ft(0.12), ft(0.2)]);
    }
    paint("stone") translate([-ft(0.5), -ft(0.5), 0]) cube([ft(w + 1), ft(0.5), ft(0.45)]);
  }

// ---------------- motor-generator room ----------------
module mg_openings() {
    for (i = [0 : NB - 1]) {
        x = MX + (i + 0.5) * BAY;
        // north wall: spur doors in the bay next to the HT block, windows elsewhere
        if (i == NB - 1) on_face(MG, x, 0) translate([-ft(6), 0, 0]) {
            if ($cut) translate([0, ft(0.5), -ft(0.5)]) cube([ft(12), ft(17), ft(1)]);
            else {
                paint("doors") translate([0, ft(0.5), -ft(0.45)]) cube([ft(12), ft(17), ft(0.3)]);
                paint("trim") for (k = [0 : 4]) translate([k * ft(3) - ft(0.1), ft(0.5), -ft(0.4)]) cube([ft(0.2), ft(17), ft(0.4)]);
                paint("iron") translate([-ft(0.5), ft(17.6), 0]) cube([ft(13), ft(0.4), ft(0.4)]);   // door track
            }
        } else on_face(MG, x, 0) sash_window(8, 13, 4.5, 4, 7);
        on_face(MG, x, 1) sash_window(8, 13, 4.5, 4, 7);
        for (s = [0, 1]) on_face(MG, x, s) sash_window(8, 4.5, 21, 4, 3);          // upper row
    }
    for (j = [0 : 2]) { on_face(MG, (j + 0.5) * MW / 3, 2) sash_window(8, 13, 4.5, 4, 7);   // west end
                        on_face(MG, (j + 0.5) * MW / 3, 2) sash_window(8, 4.5, 21, 4, 3); }
}
module mg_room() {
    shell(MX, ML, 0, MW, MH, MH - 3.2) let ($cut = true) mg_openings();
    mg_openings();
    xs = [for (i = [0 : NB]) MX + i * BAY];
    for (s = [0, 1]) { piers(MG, s, xs, MH - 3.2); belt(MG, s, MX, ML, 18.5); }
    ys = [for (j = [0 : 3]) j * MW / 3];
    piers(MG, 2, ys, MH - 3.2);
    belt(MG, 2, 0, MW, 18.5);
    // downspouts at the corners of the long walls
    paint("trim") for (x = [MX + 0.6, ML - 1.2], y = [-0.9, MW + 0.3]) fbox(x, y, 0, 0.6, 0.6, MH - 3);
    // iron ladder to the roof on the north wall, beside the pier west of the spur doors
    LX = MX + (NB - 1) * BAY - 3.2;
    paint("iron") { for (dx = [0, 1.5]) fbox(LX + dx, -0.9, 6, 0.15, 0.15, MH - 5);
                    for (z = [7 : 1 : MH - 1]) fbox(LX, -0.9, z, 1.65, 0.12, 0.12); }
}
module feeder_frame() paint("iron") {      // DC feeder outlet on the west wall
    for (y = [MW / 2 - 6, MW / 2 + 6]) { fbox(-5, y - 0.2, 22, 5, 0.4, 0.4); fbox(-5, y - 0.2, 26, 5, 0.4, 0.4);
                                          hull() { fbox(-5, y - 0.2, 26, 0.4, 0.4, 0.4); fbox(-0.4, y - 0.2, 20, 0.4, 0.4, 0.4); } }
    fbox(-5, MW / 2 - 6, 26, 0.4, 12.4, 0.4);
    paint("insulator") for (y = [MW / 2 - 4.5 : 3 : MW / 2 + 4.5]) translate([ft(-4.5), ft(y), ft(26.4)]) cylinder(r = ft(0.4), h = ft(1.6), $fn = 12);
}

// ---------------- high-tension block ----------------
module ht_openings() {
    for (i = [0 : 2], s = [0, 1]) {
        x = HX + (i + 0.5) * HL / 3;
        if (!(s == 1 && x > AX && x < AX + AL)) on_face(HT, x, s) sash_window(6, 11, 5, 3, 6);   // ground storey
        for (d = [-1.9, 1.9]) on_face(HT, x + (s == 1 ? -d : d), s) sash_window(3, 12, 25, 2, 6); // tall pair, upper storey
    }
    for (j = [0 : 2]) { y = (j + 0.5) * MW / 3;
        on_face(HT, y, 3) sash_window(6, 11, 5, 3, 6);
        for (d = [-1.9, 1.9]) on_face(HT, y + d, 3) sash_window(3, 12, 25, 2, 6);
        on_face(HT, y, 2) sash_window(6, 6, MH + 2.5, 3, 3); }                  // upper west face, over the MG roof
}
module ht_block() {
    shell(HX, HL, 0, MW, HH, HH - 3.2) let ($cut = true) ht_openings();
    ht_openings();
    xs = [for (i = [0 : 3]) HX + i * HL / 3];
    for (s = [0, 1]) { piers(HT, s, xs, HH - 3.2); belt(HT, s, HX, HX + HL, 18.5); }
    ys = [for (j = [0 : 3]) j * MW / 3];
    piers(HT, 3, ys, HH - 3.2);
    belt(HT, 3, 0, MW, 18.5);
    paint("trim") for (y = [-0.9, MW + 0.3]) fbox(HX + HL - 1.2, y, 0, 0.6, 0.6, HH - 3);
}

// ---------------- entrance annex ----------------
module annex() {
    paint("brick") difference() { fbox(AX, MW, 0, AL, AW, AH); fbox(AX + WALL, MW - 1, -1, AL - 2 * WALL, AW, AH + 2); }
    paint("stone") { fbox(AX - 0.4, MW, AH, AL + 0.8, AW + 0.4, 0.7);        // flat cornice / coping
                     difference() { fbox(AX - 0.3, MW, 0, AL + 0.6, AW + 0.3, 3); fbox(AX + WALL, MW - 1, -1, AL - 2 * WALL, AW, 5); } }
    on_face(AN, AX + AL / 2 - 3.5, 1) {                                       // door with transom
        paint("doors") translate([-ft(2), ft(0.5), -ft(0.2)]) cube([ft(4), ft(8), ft(0.3)]);
        paint("glass") translate([-ft(2), ft(8.8), -ft(0.2)]) cube([ft(4), ft(1.5), ft(0.1)]);
        paint("stone") translate([-ft(2.6), ft(10.4), 0]) cube([ft(5.2), ft(0.6), ft(0.5)]);
    }
    on_face(AN, AX + AL / 2 + 4, 1) sash_window(5, 6, 4, 3, 4);
    paint("stone") fbox(AX + AL / 2 - 6, MW + AW, 0, 5, 3, 0.5);             // step
}

// ---------------- roofs and roof steel ----------------
module roofs() {
    // MG room: low gable (ridge E-W) behind the parapet, its ridge just showing over it
    if (ROOF_SLABS) {
    paint("roof") hull() { fbox(MX + WALL, WALL, MH - 1.5, ML - WALL, MW - 2 * WALL, 0.4);
                           fbox(MX + WALL, MW / 2 - 0.2, MH + 1.3, ML - WALL, 0.4, 0.4); }
    paint("roof") fbox(HX + WALL, WALL, HH - 1.2, HL - 2 * WALL, MW - 2 * WALL, 0.6);   // HT block: flat
    paint("roof") fbox(AX + WALL, MW, AH - 0.5, AL - 2 * WALL, AW - WALL, 0.5);
    }
    // roof vents on the MG room (one per bay pair)
    if (ROOF_SLABS) paint("iron") for (x = [MX + BAY : 2 * BAY : ML - 1]) translate([ft(x), ft(MW / 2), ft(MH + 1)]) {
        cylinder(r = ft(1), h = ft(3), $fn = 16); translate([0, 0, ft(3)]) cylinder(r1 = ft(1.6), r2 = ft(0.3), h = ft(1), $fn = 16); }
    // 100 kV entrance: steel frame along the east parapet with a row of roof bushings
    paint("iron") {
        for (y = [8, MW - 8]) fbox(HX + HL - 4, y - 0.3, HH, 0.6, 0.6, 9);
        fbox(HX + HL - 4, 7.7, HH + 9, 0.6, MW - 15.4, 0.6);
        fbox(HX + HL - 4, 7.7, HH + 5, 0.6, MW - 15.4, 0.4);
    }
    paint("insulator") for (y = [11 : 4 : MW - 10]) translate([ft(HX + HL - 3.7), ft(y), ft(HH - 1)]) {
        cylinder(r1 = ft(0.9), r2 = ft(0.5), h = ft(6), $fn = 14);
        for (k = [1 : 5]) translate([0, 0, ft(k)]) cylinder(r = ft(1.0), h = ft(0.25), $fn = 14);
    }
}

// ---------------- 100 kV lattice tower ----------------
module member(a, b, t = 0.35) hull() { translate(a * 304.8 / SCALE) cube(ft(t), center = true); translate(b * 304.8 / SCALE) cube(ft(t), center = true); }
module tower() paint("iron") {
    top = 4;                                          // half-width at the top
    lvl = [0, 16, 30, 42, 52, 60, TWH];
    hw = function(z) TWB / 2 - (TWB / 2 - top / 2) * z / TWH;
    for (sx = [-1, 1], sy = [-1, 1]) member([TWX + sx * TWB / 2, TWY + sy * TWB / 2, 0], [TWX + sx * top / 2, TWY + sy * top / 2, TWH], 0.5);
    for (k = [0 : len(lvl) - 2]) let (z0 = lvl[k], z1 = lvl[k + 1], a = hw(z0), b = hw(z1)) {
        for (s = [-1, 1]) {
            member([TWX - a, TWY + s * a, z0], [TWX + b, TWY + s * b, z1]);        // x bracing on the faces
            member([TWX + a, TWY + s * a, z0], [TWX - b, TWY + s * b, z1]);
            member([TWX + s * a, TWY - a, z0], [TWX + s * b, TWY + b, z1]);
            member([TWX + s * a, TWY + a, z0], [TWX + s * b, TWY - b, z1]);
            member([TWX - b, TWY + s * b, z1], [TWX + b, TWY + s * b, z1]);        // horizontals
            member([TWX + s * b, TWY - b, z1], [TWX + s * b, TWY + b, z1]);
        }
    }
    for (z = [TWH - 1, TWH - 12]) member([TWX, TWY - 13, z], [TWX, TWY + 13, z], 0.6);   // crossarms
    paint("foundation") for (sx = [-1, 1], sy = [-1, 1]) fbox(TWX + sx * TWB / 2 - 1.5, TWY + sy * TWB / 2 - 1.5, 0, 3, 3, 1.5);
    // suspension strings on the crossarms
    paint("insulator") for (z = [TWH - 1, TWH - 12], y = [-12, 0, 12]) if (!(y == 0 && z == TWH - 12))
        translate([ft(TWX), ft(TWY + y), ft(z - 5)]) cylinder(r = ft(0.5), h = ft(5), $fn = 10);
}
// short drop leads from the tower to the roof bushings
module leads() paint("iron") for (y = [-12, 0, 12])
    member([TWX, TWY + y, (y == 0 ? TWH - 6 : TWH - 17)], [HX + HL - 3.7, TWY + y * 0.8, HH + 5], 0.15);


// ---------------- interior (from the 1920 Electric Railway Journal photos) ----------------
// MG room: two motor-generator sets on concrete bases, overhead DC cable runs, a slate
// switchboard on the west wall, steel roof trusses and a crane runway with its bridge.
// HT block: a row of transformers along the south wall under a steel bus frame, with
// rails set in the floor of the aisle. Machine sizes and counts are ESTIMATES.
MGY = MW / 2;                                       // machine centre line
module mg_set(x0) {                                 // one 2,000 kW set, about 34 ft long
    paint("stone") fbox(x0, MGY - 5, 0.3, 34, 10, 1.5);
    paint("machine") {
        for (m = [[x0 + 2, 7, 9], [x0 + 12, 10, 10.5], [x0 + 25, 7, 9]])        // generator, motor, generator
            translate([ft(m[0]), ft(MGY), ft(1.8 + m[2] / 2)]) rotate([0, 90, 0]) cylinder(d = ft(m[2]), h = ft(m[1]), $fn = 36);
        translate([ft(x0 + 32), ft(MGY), ft(1.8 + 4.5)]) rotate([0, 90, 0]) cylinder(d = ft(3.5), h = ft(1.6), $fn = 24);   // exciter
        for (x = [x0 + 0.6, x0 + 9.6, x0 + 22.6, x0 + 32.2]) fbox(x, MGY - 3, 1.8, 1.2, 6, 4.5);                       // bearing pedestals
        translate([ft(x0 + 0.5), ft(MGY), ft(6.3)]) rotate([0, 90, 0]) cylinder(d = ft(1.2), h = ft(33), $fn = 16);       // shaft
    }
    paint("copper") for (k = [0, 1]) let (x = x0 + 5.5 + k * 22) {                // DC leads up to the cable rack
        fbox(x - 0.3, MGY - 0.3, 10, 0.6, 0.6, 7.5);
        fbox(x - 0.3, MGY - 0.3, 17.2, 0.6, MGY - 1.3, 0.6);
    }
}
module switchboard() {
    paint("slate") fbox(WALL + 1, 9, 0.3, 1.2, 28, 7.5);                            // 14 panels, 2 ft each
    paint("copper") for (j = [0 : 13], k = [0 : 2]) fbox(WALL + 2.2, 10 + j * 2, 3 + k * 1.6, 0.2, 0.6, 0.6);   // meters and switches
    paint("trim") for (j = [0 : 14]) fbox(WALL + 2.2, 9 + j * 2 - 0.05, 0.3, 0.15, 0.1, 7.5);
    paint("doors") { fbox(10, 18, 0.3, 4, 2.5, 2.6); fbox(10, 18, 2.9, 4, 2.5, 0.2); }      // operator's desk
}
module truss(x, y0, w, z0, rise) {                  // Pratt truss across the room at x
    n = 8; d = w / n;
    zt = function(y) z0 + 0.6 + rise * (1 - abs(y - (y0 + w / 2)) / (w / 2));
    member([x, y0, z0], [x, y0 + w, z0], 0.5);                                      // bottom chord
    member([x, y0, zt(y0)], [x, y0 + w / 2, zt(y0 + w / 2)], 0.5);                  // top chords
    member([x, y0 + w / 2, zt(y0 + w / 2)], [x, y0 + w, zt(y0 + w)], 0.5);
    for (i = [0 : n]) let (y = y0 + i * d) member([x, y, z0], [x, y, zt(y)], 0.3);
    for (i = [0 : n - 1]) let (ya = y0 + i * d, yb = ya + d)
        if (ya + d / 2 < y0 + w / 2) member([x, yb, z0], [x, ya, zt(ya)], 0.3); else member([x, ya, z0], [x, yb, zt(yb)], 0.3);
}
module mg_interior() {
    mg_set(9); mg_set(52);
    switchboard();
    paint("iron") {
        for (i = [1 : NB - 1]) truss(MX + i * BAY, WALL, MW - 2 * WALL, MH - 4.5, 3.3);
        for (y = [WALL + 0.2, MW - WALL - 1.6]) {                                    // crane runway on brackets
            fbox(MX + WALL, y, 22, ML - 2 * WALL, 1.4, 1.6);
            for (i = [0 : NB]) fbox(max(MX + i * BAY - 0.5, WALL), y, 20.5, 1, 1.4, 1.5);
        }
        fbox(64, WALL + 0.4, 23.6, 2.2, MW - 2 * WALL - 0.8, 2);                      // crane bridge
        fbox(63.6, MGY - 2, 21.4, 3, 4, 2.2);                                         // trolley and hook block
        fbox(64.8, MGY - 0.1, 17.5, 0.2, 0.2, 4);
        fbox(MX + WALL + 1, MGY - 1.3, 17, ML - 2 * WALL - 2, 2.6, 0.5);              // cable rack over the machines
    }
    paint("rail") for (s = [-1, 1]) fbox(MX + (NB - 0.5) * BAY + s * 2.35 - 0.1, WALL, 0.3, 0.2, 14, 0.12);   // spur rails in the floor
}
module transformer(x, y) {
    paint("machine") {
        fbox(x, y, 0.3, 6, 7, 11);                                                    // tank
        for (i = [0 : 5]) fbox(x + 0.5 + i * 0.95, y - 0.8, 1.5, 0.4, 0.8, 8.5);    // cooling tubes on the aisle side
        fbox(x - 0.3, y - 0.3, 11.3, 6.6, 7.6, 0.5);                                  // cover
    }
    paint("insulator") for (k = [0, 1]) translate([ft(x + 1.8 + k * 2.4), ft(y + 3.5), ft(11.8)]) {
        cylinder(r1 = ft(0.6), r2 = ft(0.3), h = ft(4), $fn = 12);
        for (j = [1 : 3]) translate([0, 0, ft(j)]) cylinder(r = ft(0.75), h = ft(0.2), $fn = 12);
    }
}
module ht_interior() {
    TY = MW - WALL - 8.5;                                                               // transformer row by the south wall
    for (i = [0 : 4]) transformer(HX + WALL + 2.5 + i * 7, TY);
    paint("iron") {                                                                    // bus frame over the row
        for (i = [0 : 5]) let (x = HX + WALL + 1.5 + i * 7) { fbox(x, TY - 3, 0.3, 0.6, 0.6, 26); fbox(x, MW - WALL - 0.8, 0.3, 0.6, 0.6, 26); }
        for (z = [19, 25]) { fbox(HX + WALL + 1.5, TY - 3, z, 35.6, 0.6, 0.6); fbox(HX + WALL + 1.5, MW - WALL - 0.8, z, 35.6, 0.6, 0.6);
                             for (i = [0 : 5]) fbox(HX + WALL + 1.5 + i * 7, TY - 3, z, 0.6, MW - WALL - TY + 2.2, 0.6); }
        for (i = [0 : 4]) fbox(HX + WALL + 2.5 + i * 8.5, WALL, HH - 2.5, 0.8, MW - 2 * WALL, 1.2);   // roof beams
    }
    paint("copper") for (i = [0 : 4], k = [0, 1]) fbox(HX + WALL + 4.3 + i * 7 + k * 2.4 - 0.1, TY + 3.4, 15.8, 0.2, 0.2, 3.2);   // leads up to the bus
    paint("copper") for (z = [19.7, 25.7]) fbox(HX + WALL + 1.5, TY - 2, z, 35.6, 0.25, 0.25);
    paint("rail") for (s = [-1, 1]) fbox(HX + WALL, TY - 7 + s * 2.35 - 0.1, 0.3, HL - 2 * WALL, 0.2, 0.12);   // transfer rails in the aisle
    // oil switch cells along the north wall
    paint("plaster") for (i = [0 : 3]) fbox(HX + WALL + 3 + i * 8.5, WALL, 0.3, 7, 5, 9);
    paint("slate") for (i = [0 : 3]) fbox(HX + WALL + 3.5 + i * 8.5, WALL + 5, 3, 6, 0.15, 4);
}

// ---------------- yard ----------------
module yard() {
    paint("foundation") fbox(-2, -2, -0.5, HX + HL + 4, MW + 4, 0.5);
    // spur into the north doors, coming from the Everett branch side
    paint("rail") for (s = [-1, 1]) fbox(MX + (NB - 0.5) * BAY + s * 2.35 - 0.1, -40, 0, 0.2, 40 + 30, 0.5);
}

cut() {
    if (want("mg")) mg_room();
    if (want("mg") || PART == "all") feeder_frame();
    if (want("ht")) ht_block();
    if (want("annex")) annex();
    if (want("roof")) roofs();
    if (want("tower")) { tower(); if (PART == "all") leads(); }
    if (want("yard")) yard();
    if (INTERIOR && want("interior")) { mg_interior(); ht_interior(); }
}
