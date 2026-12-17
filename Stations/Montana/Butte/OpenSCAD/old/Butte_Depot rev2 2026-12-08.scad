// =====================================================================
//  MILWAUKEE ROAD - BUTTE, MONT. PASSENGER STATION (1916-17)
//  1003 South Montana Street, Butte.  C.M.&St.P. passenger station with a 95 ft
//  clock tower, baggage & express annex, glass-roofed concourse and six stub tracks
//  under steel umbrella train sheds.  Built by Company forces: begun 1 Mar 1916,
//  opened 1 Feb 1917 (first train No. 33, 4:30 pm).  STANDS - home of KXLF-TV
//  since 1957; part of the Butte National Historic Landmark District.
//  Rib Side Works, 7 Dec 2026.  HAND-BUILT (not made by the generator).
//  FIRST SHAPE MODEL for review - not cut into print sections.  Rev 2, 8 Dec 2026: layout from
//  Google satellite and Street View (web) - head house along Montana St, annex along W 2nd St.
//  Era modelled: 1917 as built.
//
//  SOURCES (company first):
//   Milwaukee Railway System Employes' Magazine, March 1917, pp 13-15, "New Passenger
//   Station at Butte, Montana": text plus two photos (street view of the station from
//   the north-east; "The Only Umbrella Train Sheds in the State of Montana").
//   Research Library / Milwaukee Road Magazine / 1917 / 1917-03 March.pdf.
//   Web (to fill gaps, marked): historicmt.org item 2017 (St. Louis pressed brick,
//   head house + baggage/express building joined by a glass vestibule, 160 tons of steel).
//
//  KNOWN (Magazine 1917): tower at the front centre of the main building, 95 ft high,
//   sides perceptibly battered, illuminated "Milwaukee" trade-mark signs of tile and
//   illuminated clock dials on all four faces near the top; mottled brick about burnt
//   orange laid with chocolate brown mortar; roofs of red Spanish tile; all trains back
//   in; six tracks under steel umbrella sheds paved with concrete; glass-roofed concourse
//   reached through iron gates, leading to the street through the baggage checking office
//   or to the general waiting room by two vestibuled entrances; waiting room seats 160;
//   ornamental iron marquise over the entrance vestibule; elliptical concrete driveway
//   with grass plots; six verde antique lamp posts along the street sidewalk; offices on
//   the second floor; boilers under the baggage checking office; baggage & express annex
//   parallel to the tracks; Kasota stone wainscot (inside) - a pale stone base outside
//   in the photo.
//  ESTIMATE (no drawings found - scaled from the 1917 street photo, tower = 95 ft):
//   every plan dimension; which side of the building the tracks lie on (TDQ - the
//   model puts them on the SOUTH, with the annex along track 1); head house 96 x 60 ft,
//   eave 34 ft; tower 18.5 ft square; north wing, front-south wing, concourse and annex
//   sizes; shed length (480 ft), width and post spacing; track centres; window and door
//   layout; all colours; floor height.
//
//  Built on the shared depot builder ../../../_common/rsw_depot.scad.
//  Axes: x along the tracks, west to east (Montana St is the x-max end at x = 400);
//  y = 0 is the north (street) face of the head house, the tracks lie at +y; feet.
//  SCALE: 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// COLOURS (ESTIMATE from the 1917 text: burnt-orange mottled brick, red Spanish tile)
COL_BRICK = "#A9623C";   // mottled burnt-orange brick
COL_DOOR  = "#4E3020";   // dark oak doors, iron work
COL_TRIM  = "#E4DDCB";   // light soffits, brackets, cornices (pale in the 1917 photo)
COL_STONE = "#CDB39B";   // pinkish-tan stone base and bands (Kasota stone colour)
COL_FOUND = "#CDB39B";
COL_ROOF  = "#A6452E";   // red Spanish tile
COL_SASH  = "#5C4030";   // dark sash (ESTIMATE - dark in the 1917 photo)
COL_PLAT  = "#9C9890";   // concrete platforms and drive
COL_STUC  = "#6E8F5E";   // used here for grass plots (no stucco on this building)
FLOOR = 2;               // ESTIMATE

// ---- switches ----
TOWER   = true;   // 95 ft clock tower
SHEDS   = true;   // three umbrella train sheds over the island platforms
TRACKS  = true;   // six stub tracks with bumpers
SITE    = true;   // elliptical drive, grass plots, sidewalk, six lamp posts
MARQUEE = true;   // ornamental iron marquise over the entrance vestibule

// ---- dimensions (feet) ----
// Rev 2 (8 Dec 2026) from Google satellite (20 ft = 61 px, 2.38 px per ft) and Street View (web,
// modelling only): the head house runs NORTH-SOUTH along Montana St, about 147 x 57 ft over the
// eaves - a two-storey centre about 103 ft long with one-storey blocks at the north and south ends;
// the tower at the middle of the Montana St front; the flat-roofed annex runs WEST along W 2nd St;
// the six stub tracks came in from the west, south of the annex, ending at the concourse behind
// the head house (as in the 1917 shed photo, tower beyond the track ends).
// x = west to east (Montana St at x = HX0 + HL); y = 0 at the north (W 2nd St) face, south is +y.
HX0 = 304; HL = 48;                             // head house depth (E-W)  - ESTIMATE from the roof
CY0 = 20;  CL = 94;                             // two-storey centre, y 20..114
WN = 20;   WS = 20;                             // one-storey north and south end blocks
HY0 = 0;   HW = WN + CL + WS;                   // whole head house y 0..134
H_SOFF = 30; H_RISE = 0.35; H_OV = 4.5;         // eave (soffit) height, roof rise per ft, overhang
H_PLATE = H_SOFF + H_OV * H_RISE;
W_SOFF = 17;  W_OV = 3.5;                       // one-storey end blocks
W_PLATE = W_SOFF + W_OV * H_RISE;
SILL2 = 20.5; WIN2_H = 6.5;                     // 2nd floor windows
SILL1 = 4.5;  WIN1_H = 9.5;                     // 1st floor windows
// tower (Magazine: 95 ft, front centre, battered; satellite: cap about 23 ft square)
TB = 18.5; TT = 17.4;
TCY = CY0 + CL / 2;                             // tower centre y = middle of the front
TX1 = HX0 + HL + 12;                            // tower front face x (projects 12 ft)
TCX = TX1 - TB / 2;
T_SHAFT = 72; T_STAGE = 86; T_CAPEAVE = 87; T_TOP = 95;
CLOCK_Z = 79; CLOCK_D = 7.3;
SIGN_Z = 65.5; SIGN_W = 7; SIGN_H = 6.5;
// other parts - ESTIMATE
AN = [110, 184, HY0, 40];                       // baggage & express annex (flat roof) along W 2nd St, parallel to the tracks
LK = [294, 10, HY0, 40];                        // glass vestibule between annex and head house
CA = [262, 42, 40, 140];                        // concourse across the track ends (glass roof), behind the head house
TRK = [52, 82, 96, 126, 140, 170];              // track centres (y)
T_END = 258;                                    // bumpers
PLATS = [[59, 16], [103, 16], [147, 16]];       // island platforms [y0, wid]
SHED_L = 480; SHED_W = 26; SHED_BAY = 20; SHED_POST = 13.5; SHED_RIDGE = 16.5;

// ---- builder blocks ----
// [x0, len, y0, wid, plate_h, rise_per_ft, roof, overhang, siding]
BLK = [
    [HX0, HL, CY0, CL, H_PLATE, H_RISE, 0, H_OV, 2],                 // 0 two-storey centre
    [HX0, HL - 4, HY0, WN, W_PLATE, H_RISE, 0, W_OV, 2],             // 1 north end block
    [HX0, HL - 4, CY0 + CL, WS, W_PLATE, H_RISE, 0, W_OV, 2],        // 2 south end block (baggage checking office)
    [AN[0], AN[1], AN[2], AN[3], 18, 0, 4, 0, 2]                     // 3 annex (flat roof)
];
function pairs(xs) = [for (x = xs) for (d = [-2, 2]) x + d];
WINS = concat(
    [for (y = pairs([30, 46, 88, 104])) [y, 3, 3, WIN2_H, SILL2, 0]],             // front, 2nd floor
    [for (y = [31, 46, 88, 103]) [y, 3, 7, WIN1_H, SILL1, 0]],                     // front, 1st floor
    [for (y = pairs([30, 50, 84, 104])) [y, 2, 3, WIN2_H, SILL2, 0]],              // back (concourse side), 2nd floor
    [for (x = pairs([316, 336])) [x, 0, 3, WIN2_H, SILL2, 0]],                     // north end of the centre, 2nd floor
    [for (x = pairs([316, 336])) [x, 1, 3, WIN2_H, SILL2, 0]],                     // south end of the centre, 2nd floor
    [for (x = [312, 324, 336]) [x, 0, 6, 9, 4, 1]],                                 // north block
    [[10, 3, 6, 9, 4, 1]],
    [for (x = [314, 334]) [x, 1, 6, 8, 4, 2]],                                       // south block
    [for (x = [116 : 12 : 288]) [x, 0, 3.5, 5, 8, 3]]                               // annex, W 2nd St side
);
DOORS = concat(
    [[50, 2, 6, 8, 0, 0], [84, 2, 6, 8, 0, 0]],                                     // two vestibuled entrances from the concourse
    [[124, 3, 8, 9, 1, 2]],                                                          // baggage checking office to the street
    [for (x = [140, 200, 250]) [x, 0, 10, 10, 2, 3]],                               // annex, wagon doors to W 2nd St
    [for (x = [118 : 24 : 290]) [x, 1, 10, 10, 2, 3]]                               // annex, track side
);

// ---- details the builder does not draw (brick blocks get no brackets or bands) ----
module brackets(x0, l, y0, w, soff, ov) paint("trim") {
    d = ov * 0.8; h = 1.6;
    for (x = [x0 + 2 : 6 : x0 + l - 1], s = [0, 1])
        translate([ft(x), s ? ft(y0 + w) : ft(y0), ft(soff - 0.6 - h)]) rotate([0, 0, s ? 0 : 180]) bracket(d, h);
    for (y = [y0 + 2 : 6 : y0 + w - 1], s = [0, 1])
        translate([s ? ft(x0 + l) : ft(x0), ft(y), ft(soff - 0.6 - h)]) rotate([0, 0, s ? -90 : 90]) bracket(d, h);
}
module stone_base(b, h = 3.3) paint("stone") fbox(b[0] - 0.25, b[2] - 0.25, 0, b[1] + 0.5, b[3] + 0.5, h);
module band(b, z, t = 0.7) paint("stone") fbox(b[0] - 0.2, b[2] - 0.2, z, b[1] + 0.4, b[3] + 0.4, t);
module parapet(b, top) { paint("brick") difference() {
        fbox(b[0], b[2], top - 2.5, b[1], b[3], 2.5); fbox(b[0] + 0.8, b[2] + 0.8, top - 2.6, b[1] - 1.6, b[3] - 1.6, 3); }
    paint("stone") difference() { fbox(b[0] - 0.2, b[2] - 0.2, top, b[1] + 0.4, b[3] + 0.4, 0.5);
                                  fbox(b[0] + 0.8, b[2] + 0.8, top - 0.1, b[1] - 1.6, b[3] - 1.6, 0.8); } }

module details() {
    for (b = BLK) stone_base([b[0], b[1], b[2], b[3]]);
    band([HX0, HL, CY0, CL], SILL2 - 0.9);                                   // 2nd floor sill course
    band([HX0, HL, CY0, CL], SILL1 - 0.7, 0.5);
    brackets(HX0, HL, CY0, CL, H_SOFF, H_OV);
    brackets(HX0, HL - 4, HY0, WN, W_SOFF, W_OV);
    brackets(HX0, HL - 4, CY0 + CL, WS, W_SOFF, W_OV);
    parapet(AN, 18);
    // chimney (tall stack behind the head house in the 1917 photo; also in today's Street View)
    paint("brick") fbox(318, 30, 28, 5.5, 5.5, 34);
    paint("stone") fbox(317.6, 29.6, 61.5, 6.3, 6.3, 0.8);
}


// glass vestibule between the annex and the head house
module glass_link() {
    paint("trim") for (x = [LK[0], LK[0] + LK[1] - 0.8], y = [LK[2], LK[2] + LK[3] - 0.8]) fbox(x, y, 0, 0.8, 0.8, 21);
    paint("glass") { fbox(LK[0], LK[2] - 0.05, 3, LK[1], 0.2, 17); fbox(LK[0], LK[2] + LK[3] - 0.15, 3, LK[1], 0.2, 17); }
    paint("brick") fbox(LK[0], LK[2], 0, LK[1], LK[3], 3);
    paint("roof") fbox(LK[0] - 0.5, LK[2] - 0.5, 20.5, LK[1] + 1, LK[3] + 1, 1);
}

// glass-roofed concourse (ESTIMATE form: steel posts, low brick wall, glass gable roof)
module concourse(c, ridge_along_y) {
    x0 = c[0]; l = c[1]; y0 = c[2]; w = c[3]; eave = 15; ridge = 21;
    paint("trim") for (x = [x0, x0 + l - 0.8], y = [y0 : 12 : y0 + w - 0.8]) fbox(x, y, 0, 0.8, 0.8, eave);
    paint("trim") for (x = [x0 : 12 : x0 + l - 0.8], y = [y0, y0 + w - 0.8]) fbox(x, y, 0, 0.8, 0.8, eave);
    paint("trim") { fbox(x0, y0, eave - 1, l, 0.8, 1); fbox(x0, y0 + w - 0.8, eave - 1, l, 0.8, 1);
                    fbox(x0, y0, eave - 1, 0.8, w, 1); fbox(x0 + l - 0.8, y0, eave - 1, 0.8, w, 1); }
    paint("glass") if (ridge_along_y) for (s = [0, 1]) hull() {
            fbox(s ? x0 + l - 0.1 : x0, y0, eave, 0.1, w, 0.25); fbox(x0 + l / 2 - 0.05, y0, ridge, 0.1, w, 0.25); }
        else for (s = [0, 1]) hull() {
            fbox(x0, s ? y0 + w - 0.1 : y0, eave, l, 0.1, 0.25); fbox(x0, y0 + w / 2 - 0.05, ridge, l, 0.1, 0.25); }
    paint("trim") if (ridge_along_y) fbox(x0 + l / 2 - 0.4, y0, ridge, 0.8, w, 0.5); else fbox(x0, y0 + w / 2 - 0.4, ridge, l, 0.8, 0.5);
    paint("platform") fbox(x0, y0, 0, l, w, 1);
}
// iron gates between the train sheds and the concourse (west face of the concourse)
module gates() paint("doors") for (y = [CA[2] + 1 : 1.2 : CA[2] + CA[3] - 1]) fbox(CA[0] - 0.2, y, 1, 0.15, 0.15, 7.5);

// ---- the tower ----
module tower() {
    cx = TCX; cy = TCY;
    function half(z) = (TB - (TB - TT) * z / T_SHAFT) / 2;
    paint("brick") hull() { fbox(cx - TB / 2, cy - TB / 2, 0, TB, TB, 0.1); fbox(cx - TT / 2, cy - TT / 2, T_SHAFT - 0.1, TT, TT, 0.1); }
    paint("stone") fbox(cx - TB / 2 - 0.3, cy - TB / 2 - 0.3, 0, TB + 0.6, TB + 0.6, 3.3);
    for (z = [SILL2 - 0.9, H_SOFF - 0.4, T_SHAFT - 0.8]) let (h = half(z)) paint("stone") fbox(cx - h - 0.3, cy - h - 0.3, z, 2 * h + 0.6, 2 * h + 0.6, 0.8);
    // clock stage, cornice and hipped tile cap with brackets
    S = TT + 0.6;
    paint("brick") fbox(cx - S / 2, cy - S / 2, T_SHAFT, S, S, T_STAGE - T_SHAFT);
    paint("stone") fbox(cx - S / 2 - 0.4, cy - S / 2 - 0.4, T_STAGE - 0.8, S + 0.8, S + 0.8, 0.8);
    cap_ov = 3.5; cap_rise = (T_TOP - T_CAPEAVE) / (S / 2 + cap_ov);
    roof(cx - S / 2, S, cy - S / 2, S, T_CAPEAVE + cap_ov * cap_rise, cap_rise, 0, cap_ov);
    paint("trim") for (k = [0 : 3]) translate([ft(cx), ft(cy), 0]) rotate([0, 0, 90 * k])
        for (o = [-S / 2 + 1.5 : 3 : S / 2 - 1]) translate([ft(S / 2), ft(o), ft(T_CAPEAVE - 0.6 - 1.6)]) rotate([0, 0, -90]) bracket(cap_ov * 0.8, 1.6);
    paint("stone") translate([ft(cx), ft(cy), ft(T_TOP - 0.2)]) cylinder(r = ft(0.5), h = ft(1.2), $fn = 12);   // finial
    // dials, signs and windows on all four faces
    for (k = [0 : 3]) translate([ft(cx), ft(cy), 0]) rotate([0, 0, 90 * k]) {
        translate([ft(S / 2), 0, ft(CLOCK_Z)]) rotate([0, 90, 0]) {
            paint("trim")  cylinder(r = ft(CLOCK_D / 2), h = ft(0.25), $fn = 48);
            paint("stone") difference() { cylinder(r = ft(CLOCK_D / 2 + 0.5), h = ft(0.2), $fn = 48); translate([0, 0, -1]) cylinder(r = ft(CLOCK_D / 2), h = 5, $fn = 48); }
            paint("doors") { rotate([0, 0, 30]) translate([-ft(0.12), 0, ft(0.25)]) cube([ft(0.24), ft(2.2), ft(0.08)]);
                             rotate([0, 0, 200]) translate([-ft(0.12), 0, ft(0.25)]) cube([ft(0.24), ft(3.2), ft(0.08)]); }
        }
        let (h = half(SIGN_Z)) translate([ft(h), 0, 0]) {
            paint("stone") translate([0, -ft(SIGN_W / 2 + 0.4), ft(SIGN_Z - SIGN_H / 2 - 0.4)]) cube([ft(0.2), ft(SIGN_W + 0.8), ft(SIGN_H + 0.8)]);
            paint("roof")  translate([ft(0.1), -ft(SIGN_W / 2), ft(SIGN_Z - SIGN_H / 2)]) cube([ft(0.2), ft(SIGN_W), ft(SIGN_H)]);   // red tile trade-mark (lettering = decal)
        }
        for (z = [38, 50]) let (h = half(z)) translate([ft(h) - ft(0.15), -ft(1.25), ft(z)]) {
            paint("glass") cube([ft(0.3), ft(2.5), ft(7)]);
            paint("stone") translate([0, -ft(0.3), -ft(0.4)]) cube([ft(0.4), ft(3.1), ft(0.4)]);
        }
    }
    // entrance vestibule doorway in the tower front, under the marquise
    paint("doors") fbox(TX1 - 0.1, cy - 4, FLOOR, 0.3, 8, 9);
    paint("glass") fbox(TX1 - 0.05, cy - 4, FLOOR + 9.4, 0.3, 8, 2.4);
    paint("stone") fbox(TX1, cy - 4.8, FLOOR + 12, 0.5, 9.6, 0.8);
    if (MARQUEE) {
        paint("doors") fbox(TX1, cy - 8, 12.5, 9, 16, 0.6);                        // iron marquise deck
        paint("trim")  fbox(TX1 + 8.6, cy - 8, 12.2, 0.4, 16, 1.2);                // fascia
        paint("doors") for (y = [cy - 7.5, cy + 7.5]) hull() { fbox(TX1 + 8.6, y, 13, 0.15, 0.15, 0.1); fbox(TX1, y, 19, 0.15, 0.15, 0.1); }
    }
}

// ---- train sheds (umbrella: one row of posts, roof sloping down to both edges) ----
module umbrella(yc) {
    x0 = T_END - 4 - SHED_L;
    paint("trim") for (x = [x0 + 2 : SHED_BAY : T_END - 4]) {
        fbox(x - 0.4, yc - 0.4, 1, 0.8, 0.8, SHED_POST - 1);
        for (s = [-1, 1]) hull() { fbox(x - 0.2, yc - 0.2, SHED_POST - 2.5, 0.4, 0.4, 0.4); fbox(x - 0.2, yc + s * 5 - 0.2, SHED_RIDGE - 1.6, 0.4, 0.4, 0.4); }
    }
    edge = SHED_RIDGE - 2.5;
    paint("doors") for (s = [-1, 1]) hull() { fbox(x0, yc - 0.1, SHED_RIDGE, SHED_L, 0.2, 0.3); fbox(x0, yc + s * SHED_W / 2 - (s > 0 ? 0.2 : 0), edge, SHED_L, 0.2, 0.3); }
    paint("trim") for (s = [-1, 1]) fbox(x0, yc + s * SHED_W / 2 - 0.3, edge - 0.6, SHED_L, 0.6, 0.6);
}
module sheds() for (p = PLATS) umbrella(p[0] + p[1] / 2);

module tracks() {
    for (yc = TRK) {
        paint("doors") for (x = [T_END - 500 : 2 : T_END - 1]) fbox(x, yc - 4.25, 0, 0.7, 8.5, 0.5);          // ties
        paint("trim")  for (s = [-1, 1]) fbox(T_END - 500, yc + s * 2.354 - 0.12, 0.5, 500, 0.24, 0.5);     // rails
        paint("doors") fbox(T_END - 1.5, yc - 3.5, 0, 1.5, 7, 3.5);                                            // bumper
    }
    paint("platform") { for (p = PLATS) fbox(T_END - 500, p[0], 0, 500, p[1], 1);
                        fbox(AN[0], AN[2] + AN[3], 0, T_END - AN[0], 7, 1); }                                   // baggage platform along the annex                                   // baggage platform along the annex
}

module site() {
    ex = TX1 + 22; ey = TCY;                    // elliptical drive in front of the entrance (ESTIMATE size)
    translate([ft(ex), ft(ey), 0]) {
        paint("platform") difference() { scale([ft(18), ft(42)]) cylinder(r = 1, h = ft(0.3), $fn = 72);
                                         translate([0, 0, -1]) scale([ft(8), ft(30)]) cylinder(r = 1, h = 5, $fn = 72); }
        paint("stucco") scale([ft(8), ft(30)]) cylinder(r = 1, h = ft(0.35), $fn = 72);
    }
    paint("platform") fbox(ex + 18, -20, 0, 10, HW + 60, 0.4);                       // Montana St sidewalk
    for (y = [-5, 15, 35, 100, 120, 140]) {                                             // six verde antique lamp posts
        paint("stone") translate([ft(ex + 24), ft(y), 0]) cylinder(r1 = ft(0.6), r2 = ft(0.3), h = ft(11), $fn = 16);
        paint("trim")  translate([ft(ex + 24), ft(y), ft(11.6)]) sphere(r = ft(0.9), $fn = 18);
    }
}

// ---- the whole model ----
depot(blocks = BLK, wins = WINS, doors = DOORS);
details();
glass_link();
concourse(CA, true);
gates();
if (TOWER) tower();
if (SHEDS) sheds();
if (TRACKS) tracks();
if (SITE) site();
