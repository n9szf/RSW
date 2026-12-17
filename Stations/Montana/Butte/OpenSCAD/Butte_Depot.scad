// =====================================================================
//  MILWAUKEE ROAD - BUTTE, MONT. PASSENGER STATION (1916-17)  -  REV 3 FROM THE DRAWINGS
//  1003 South Montana Street, Butte.  C.M.&St.P. Ry. (Puget Sound Lines) passenger station:
//  head house with a clock tower, glass-roofed concourse, baggage & express building and six
//  stub tracks under umbrella train sheds.  Built by Company forces: begun 1 Mar 1916, opened
//  1 Feb 1917.  STANDS - KXLF-TV since 1957.  Rib Side Works.  HAND-BUILT (not made by the generator).
//  Rev 1 (7 Dec 2026) and rev 2 (8 Dec 2026) were scaled from photos and satellite.
//  REV 3 (16 Dec 2026): rebuilt from the C.M.&St.P. Engineering Department drawing set,
//  B-1701 to B-1750, B-1851 to B-1900, B-2026, B-2027, D-3678 (H. C. Lothholz, Engr. of Design;
//  C. F. Loweth, Chief Engineer, 1916).  Reference copies from the Butte-Silver Bow Public Archives;
//  the originals are at the Milwaukee Public Library.  PRIVATE: used only to model from.
//  See Notes / Butte drawings index.md.
//  Era modelled: 1917 as built.
//
//  AXES (changed in rev 3 - rev 2 was a mirror image): x = EAST, y = NORTH, z = up, feet.
//   x = 0 is the front (Montana St) building line of the two-storey centre; y = 0 is the
//   centre line of the building and tower; z = 0 is grade at the front, EL 5481.75
//   (first floor EL 5483.0 = 1.25 ft).  Elevations below are given as EL (company datum) or z.
//
//  KNOWN (from the drawings):
//   B-1711 first floor: building line 146'-4" = 24'-2" + 98'-0" + 24'-2"; end wings 37'-0" +
//     22'-4" deep; concourse 95'-10" wide; room table (waiting room 94'-9" x 33', lunch room
//     22'-6" x 34'-6", kitchen 21'-8" x 21', ticket office 17' x 10', women's rest room 22'-6" x 13',
//     smoking room 22' x 20'-8", men's toilet 22' x 12'-4", entrance vestibule 14'-6" x 20'-6").
//   B-1701 location plan: centre block 41'-3" deep; concourse column line 36'-9" behind; tracks at 7 deg 30 min to the building (B-1713);
//     baggage & express building 185' + 15' + 15' = 215' long, 29'-4 5/8" wide, behind a 16'-0"
//     baggage check passage; elliptical drive (sizes partly read).
//   B-1713 platforms and sheds: track centres 13'-0" in pairs, 28'-0" between pairs; island platforms
//     19'-6" wide, edge 4'-3" from the track centre; butterfly umbrella roofs 9'-4" each side of the
//     post, 15'-9 3/8" (gutter) and 16'-5 5/8" (edges) above the platform; posts 40'-0" apart;
//     baggage platform 22'-3" from the B&E wall to track 1, lean-to canopy (Section BB).
//   B-1714 / 1715 / 1716 elevations, B-1720 / 1721 sections, B-1746 clock tower:
//     main wall top EL 5519.67 (36'-8" above the floor); wing wall top EL 5501 (18'-0");
//     second floor EL 5505; waiting room ceiling 22'-0"; Spanish tile roofs at 1/4 pitch (6 in 12);
//     tower 19'-0" at the second floor plan, walls battered over 51'-0 3/4" to 13'-9 3/4" at the
//     clock stage base EL 5553.21; clock stage to EL 5571.67 (18'-5 1/2"); clock openings 6'-6"
//     dia; tile panel 7'-11 1/4" high, 2'-5 1/4" below the clock stage; 30'-0" wrought iron pipe
//     flag pole with an 8" copper ball; chimney top EL 5548 with a stone cap.
//   B-1719 baggage & express building: tile coping top EL 5504.0, flat roof, wagon doors.
//  ESTIMATE (marked in the code): eave overhangs and roof plates (set so the eaves and ridges match
//   the elevations); window and door widths and positions where not dimensioned (scaled from the
//   1/8 in elevations); marquise size; elliptical drive and lamp posts; concourse roof heights
//   (scaled from B-1721); south island shed length (north island 560 ft read; south taken the same);
//   platform lengths beyond the sheds; tracks beyond the platforms (shown straight, 1000 ft);
//   B&E door positions; colours (1917 Magazine text: burnt-orange mottled brick, chocolate mortar,
//   red Spanish tile); all interior furniture except what B-1711 draws.
//
//  Built on the shared depot builder ../../../_common/rsw_depot.scad.  SCALE: 29 G, 48 O, 87 HO.
//  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// COLOURS (ESTIMATE from the 1917 text)
COL_BRICK = "#A9623C";   // mottled burnt-orange brick
COL_DOOR  = "#4E3020";   // dark oak doors, iron work, settees
COL_TRIM  = "#E4DDCB";   // light wood cornices, brackets, soffits; steel painted light
COL_STONE = "#CDB39B";   // stone base, sills, belt courses, copings
COL_FOUND = "#CDB39B";
COL_ROOF  = "#A6452E";   // red Spanish tile and tile copings
COL_SASH  = "#5C4030";   // dark sash
COL_PLAT  = "#9C9890";   // concrete platforms, concourse floor and drive
COL_STUC  = "#E6DCC6";   // interior plaster
COL_BODY  = "#6E8F5E";   // "walls" paint is not used by this brick building: grass plots
FLOOR = 1.25;            // first floor EL 5483.0 above grade EL 5481.75
// extra paints for the interior (Tom 12/16, movie): marble wainscot, art marble floor and its green and red bands,
// burlap panels, lamp bowls.  The GLB / render scripts list these names too.
// (colours written into PAINTS directly: a reassigned PAINTS is evaluated where the builder first sets it)
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["marble", "#E6E1D4"], ["floor", "#D9D1BE"], ["floorgreen", "#5E7058"],
          ["floorred", "#8A4A3A"], ["burlap", "#6A5E45"], ["lamp", "#FFF1D0"]];

// ---- switches ----
TOWER   = true;   // clock tower with flag pole
SHEDS   = true;   // two butterfly umbrella sheds and the B&E lean-to canopy
TRACKS  = true;   // six stub tracks (TDQ-927: on the 7 deg 30 min skew)
SITE    = true;   // drive, grass, walks, lamp posts
MARQUEE = true;   // cast iron marquise at the Montana St entrance
CONCOURSE = true; // glass concourse, iron fence and ticket bay
TRACK_L = 1000;   // track length from the bumpers (ft) - TDQ-928: full length
// DEPOT_INTERIOR (from the builder, default true): hollow walls, floors and the B-1711 rooms

// ---- head house (B-1701, B-1711) ----
MD = 41.25;  ML = 98;                 // two-storey centre: depth (E-W), length (N-S)
WW = 24.17;  WD = 37;  ED = 22.33;    // end wings: width, front part depth, rear part depth
HE = ML / 2 + WW;                     // 73.17: half the building line length
M_EAVE = 30.25; M_OV = 4.5;          // eave drip 29'-0" above the floor, measured on B-1714 (overhang ESTIMATE)
W_EAVE = 17.45;  W_OV = 3;            // wing eave drip 16'-2" above the floor (B-1714)
W_DECK = 5;                           // wing roofs: hip and deck, deck about 5 ft above the eave (B-1714, B-1748)
F_TOP = 19.25;                        // flat roofs of the wing rear parts (wall top EL 5501)
RISE = 0.5;                           // 1/4 pitch = 6 in 12
// the builder takes a hip's rise from the y side; the centre is long in y, so scale the rise to keep 6 in 12
M_RISE = RISE * (MD + 2 * M_OV) / (ML + 2 * M_OV);
M_PLATE = M_EAVE + M_OV * M_RISE;
Z2 = 20.39;                           // second floor line EL 5502.14 (B-1714, B-1721)
// baggage & express building and baggage check passage (B-1701, B-1719)
BE = [-75.33 - 215, 215, 54, 29.4];   // x0, len, y0, wid   (y0 ESTIMATE, scaled from B-1701)
BE_TOP = 21.5;  BE_COPE = 22.25;      // roof / tile coping EL 5504.0
BC = [-75.33, 16, 54, 29.4];          // baggage check passage, 16'-0"
// tower (B-1714, B-1721)
T_FRONT = 12.25;                      // front face about 12'-3" ahead of the building line (scaled on B-1711 and B-1716; ESTIMATE)
T_W0 = 19.3;   T_Z0 = 20.45;          // vertical to the second floor belt (EL 5502.14)
T_W1 = 13.81;  T_Z1 = 71.46;          // battered to the clock stage base (EL 5553.21)
T_Z2 = 89.92;                         // clock stage top (EL 5571.67)
T_OV = 2.5;                           // ESTIMATE cornice overhang (B-1721: 2'-6")
CLOCK_Z = 80.6; CLOCK_D = 6.5;        // centre about 9'-1" above the clock floor
SIGN_Z = 64.3;  SIGN_S = 7.94;        // tile panel centre, frame size
TCX = T_FRONT - T_W0 / 2;             // tower centre x
// concourse (B-1711, B-1721)
C_X0 = -41.25 - 36.75;                // column line
C_TIP = C_X0 - 12;                    // roof overhangs the columns 12'-0"
C_HW = 95.83 / 2;
C_COLS = [-47.4, -28.5, -9.4, 9.4, 28.5, 47.4];   // ESTIMATE from the bay dimensions
C_Z_WALL = 23; C_Z_TIP = 13.5;        // ESTIMATE (scaled from B-1721)
// tracks (B-1701, B-1713)
SKEW = 7.5;                           // degrees: the tracks run west and bend south
P0 = [-93, -11.5];                    // track layout centre line at the bumper line (ESTIMATE position)
T_OFF = [47.5, 34.5, 6.5, -6.5, -34.5, -47.5];   // tracks 1..6, ft north of the layout centre line
ISL = [[20.5, 560, 763], [-20.5, 560, 931]];      // island platforms: [offset, shed length, platform length]
BEP_L = 681;                                      // baggage platform length (ESTIMATE)

// track frame: local x along the tracks westward, local y = -(offset north)
module trackframe() translate([ft(P0[0]), ft(P0[1]), 0]) rotate([0, 0, 180 + SKEW]) children();
// t where offset o crosses world x = xw
function t_at(xw, o) = (P0[0] - o * sin(SKEW) - xw) / cos(SKEW);

// ---- builder blocks: [x0, len, y0, wid, plate_h, rise_per_ft, roof, overhang, siding] ----
BLK = [
    [-MD, MD, -ML / 2, ML, M_PLATE, M_RISE, 0, M_OV, 2],          // 0 two-storey centre (hip, ridge about 42.8)
    [-WD, WD, -HE, WW, W_EAVE + 0.6, 0, 5, 0, 2],                  // 1 south wing (lunch room), roof drawn below
    [-WD, WD, ML / 2, WW, W_EAVE + 0.6, 0, 5, 0, 2],               // 2 north wing (women's, smoking room)
    [-WD - ED, ED, -HE, WW, F_TOP, 0, 4, 0, 2],                    // 3 south rear part (kitchen), flat
    [-WD - ED, ED, ML / 2, WW, F_TOP, 0, 4, 0, 2],                 // 4 north rear part (men's toilet), flat
    [BC[0], BC[1], BC[2], BC[3], F_TOP, 0, 4, 0, 2],               // 5 baggage check passage, flat
    [BE[0], BE[1], BE[2], BE[3], BE_TOP, 0, 4, 0, 2]               // 6 baggage & express building, flat
];
// ---- windows [pos, side, w, h, sill, blk]  side 0 south, 1 north, 2 west (rear), 3 east (front) ----
function pm(v) = [for (a = v) for (s = [-1, 1]) s * a];
WINS = concat(
    [for (y = pm([19.5, 37.63])) [y, 3, 10.67, 12.9, 4.6, 0]],                          // front, waiting room (B-1711 openings 10'-8"; B-1714 heights)
    [for (y = pm([16.55, 22.45, 34.68, 40.58])) [y, 3, 3.3, 5.4, 22, 0]],               // front, second floor, pairs over the big windows (B-1714)
    [for (y = pm([8, 18.3, 28.2, 37.9])) [y, 2, 3.3, 5.4, 22, 0]],                       // rear, second floor (B-1715)
    [for (y = pm([17.3, 34])) [y, 2, 8.5, 6.8, 10.6, 0]],                                // rear, waiting room windows over the doors (B-1715)
    [for (x = [-12, -18, -28, -34]) [x, 0, 3.3, 5.4, 22, 0]],                            // south end of the centre, second floor
    [for (x = [-12, -18, -28, -34]) [x, 1, 3.3, 5.4, 22, 0]],                            // north end of the centre, second floor
    [[-HE + WW / 2, 3, 10.67, 9.1, 4.6, 1], [HE - WW / 2, 3, 10.67, 9.1, 4.6, 2]],     // wing fronts
    [for (x = [-9, -18.5, -28]) [x, 0, 5.5, 9.1, 4.6, 1]],                               // lunch room, south side (B-1716)
    [for (x = [-17, -28]) [x, 1, 5.5, 9.1, 4.6, 2]],                                     // smoking room, north side
    [[-44, 0, 4, 6, 7, 3], [-53, 0, 4, 6, 7, 3], [-48, 2, 4, 6, 7, 3]],                 // kitchen
    [[-44, 1, 3, 4, 10, 4], [-53, 1, 3, 4, 10, 4], [-48, 2, 3, 4, 10, 4]],              // men's toilet (high sills)
    [for (x = [BE[0] + 12 : 21 : BE[0] + BE[1] - 6]) [x, 0, 4, 3, 14.5, 6]],              // B&E, track side, pivoted sash over the doors
    [for (x = [BE[0] + 22 : 21 : BE[0] + BE[1] - 6]) [x, 1, 4, 3, 14.5, 6]],              // B&E, driveway side
    [[BE[2] + 9, 2, 4, 3.5, 12, 6], [BE[2] + 20, 2, 4, 3.5, 12, 6]],                     // B&E west end (B-1719)
    [[-67, 1, 4, 5, 8, 5]]
);
// ---- doors [pos, side, w, h, type, blk]  type 0 single, 1 double, 2 slider ----
DOORS = concat(
    [[0, 3, 14.4, 12, 1, 0]],                                                            // opening in the front wall inside the vestibule
    [for (y = pm([17.3, 34])) [y, 2, 6, 8.5, 1, 0]],                                    // waiting room to the concourse (B-1715)
    [[-6, 1, 3.5, 7.5, 0, 2]],                                                           // north side entrance (small marquise)
    [[-10, 0, 5, 8, 1, 0], [-10, 1, 5, 8, 1, 1], [-10, 1, 5, 8, 1, 0], [-10, 0, 5, 8, 1, 2]],   // waiting room <-> wings (both wall faces)
    [[-HE + WW / 2, 2, 3.5, 7.5, 0, 1], [-HE + WW / 2, 3, 3.5, 7.5, 0, 3],              // lunch room <-> kitchen
     [HE - WW / 2, 2, 3.5, 7.5, 0, 2], [HE - WW / 2, 3, 3.5, 7.5, 0, 4]],               // smoking room <-> men's toilet
    [[-49, 1, 3.5, 7.5, 0, 3]],                                                          // kitchen to the concourse
    [for (x = [BE[0] + 12 : 21 : BE[0] + BE[1] - 6]) [x, 0, 6, 10, 1, 6]],                // B&E, track side
    [for (x = [BE[0] + 22 : 42 : BE[0] + BE[1] - 6]) [x, 1, 8, 10, 1, 6]],                // B&E, driveway (wagon) doors
    [[-67, 1, 6, 8.5, 1, 5], [BC[2] + BC[3] - 4, 3, 5, 8, 1, 5]]                          // baggage check
);

// ---- details the builder does not draw for brick blocks ----
module brackets(x0, l, y0, w, soff, ov, step = 5) paint("trim") {
    d = ov * 0.8; h = 1.6;
    for (x = [x0 + 2 : step : x0 + l - 1], s = [0, 1])
        translate([ft(x), s ? ft(y0 + w) : ft(y0), ft(soff - h)]) rotate([0, 0, s ? 0 : 180]) bracket(d, h);
    for (y = [y0 + 2 : step : y0 + w - 1], s = [0, 1])
        translate([s ? ft(x0 + l) : ft(x0), ft(y), ft(soff - h)]) rotate([0, 0, s ? -90 : 90]) bracket(d, h);
}
module ring(x0, y0, l, w, z, h, t = 0.8, o = 0.25) difference() {
    fbox(x0 - o, y0 - o, z, l + 2 * o, w + 2 * o, h); fbox(x0 + t, y0 + t, z - 0.1, l - 2 * t, w - 2 * t, h + 0.2); }
module parapet(b, top, base) {                                  // brick parapet with tile coping (B-1715 details)
    paint("brick") ring(b[0], b[2], b[1], b[3], base, top - base, 0.8, 0);
    paint("roof")  ring(b[0], b[2], b[1], b[3], top, 0.6, 0.6, 0.25);
}
// wing roof: Spanish tile hip at 1/4 pitch on the front, outer end and rear, rising W_DECK to a flat deck;
// no eave against the centre block (B-1714, B-1716, B-1748)
module wing_roof(b) {
    x0 = b[0]; l = b[1]; y0 = b[2]; w = b[3]; south = y0 < 0;
    ya = south ? y0 - W_OV : y0; yb = south ? y0 + w : y0 + w + W_OV;
    inset = W_DECK / RISE;
    paint("roof") hull() {
        fbox(x0 - W_OV, ya, W_EAVE, l + 2 * W_OV, yb - ya, 0.5);
        fbox(x0 - W_OV + inset, south ? ya + inset : ya, W_EAVE + W_DECK, l + 2 * W_OV - 2 * inset, yb - ya - inset, 0.5);
    }
    paint("trim") fbox(x0 - W_OV, ya, W_EAVE - 0.6, l + 2 * W_OV, yb - ya, 0.6);
    paint("roof") let (iy = south ? ya + inset : ya, iw = yb - ya - inset) ring(x0 - W_OV + inset, iy, l + 2 * W_OV - 2 * inset, iw, W_EAVE + W_DECK, 0.6, 0.6, 0);   // tile coping round the deck
}
module details() {
    paint("stone") for (k = [0 : 6]) let (b = BLK[k]) ring(b[0], b[2], b[1], b[3], 0, 3.3, 0.8, 0.2);   // stone base / water table
    paint("stone") {
        ring(-MD, -ML / 2, MD, ML, 21.2, 0.8, 0.8, 0.3);                       // stone sill course under the second floor windows
        for (k = [1, 2]) let (b = BLK[k]) ring(b[0], b[2], b[1], b[3], 13.8, 0.6, 0.8, 0.2);   // stone lintel course, wings
    }
    brackets(-MD, MD, -ML / 2, ML, M_EAVE - 0.6, M_OV, 6);
    for (k = [1, 2]) let (b = BLK[k]) brackets(b[0], b[1], b[2], b[3], W_EAVE - 0.6, W_OV, 5);
    if (DEPOT_ROOF) for (k = [1, 2]) wing_roof(BLK[k]);
    for (k = [3, 4, 5]) parapet(BLK[k], F_TOP + 1.4, F_TOP - 0.2);
    parapet(BE, BE_COPE - 0.6, BE_TOP - 0.2);
    // chimney (B-1715): rear north corner of the centre, top EL 5548 with a stone cap
    paint("brick") fbox(-MD - 4.5, 41, 0, 5, 5.5, 64.8);
    paint("stone") fbox(-MD - 4.9, 40.6, 64.8, 5.8, 6.3, 1.4);
    // small cast iron marquise over the north side door (B-1714, B-1716)
    paint("doors") fbox(-10, HE, 10.5, 8, 4.5, 0.5);
}

// ---- the tower (B-1705, B-1714, B-1721, B-1746, B-1871, B-1885) ----
function tw_at(z) = z <= T_Z0 ? T_W0 : T_W0 - (T_W0 - T_W1) * (z - T_Z0) / (T_Z1 - T_Z0);
module tsq(w, z, h) fbox(TCX - w / 2, -w / 2, z, w, w, h);
module tower() {
    S = T_W1;
    difference() {
        paint("brick") union() {
            tsq(T_W0, 0, T_Z0);
            hull() { tsq(T_W0, T_Z0, 0.01); tsq(T_W1, T_Z1 - 0.01, 0.01); }
        }
        if (DEPOT_INTERIOR) fbox(T_FRONT - 1.5 - 20.5, -7.25, FLOOR, 20.5, 14.5, 18);     // entrance vestibule 14'-6" x 20'-6" (B-1711)
        fbox(T_FRONT - 3, -3.6, FLOOR, 4, 7.2, 10.5);                                        // entrance doorway
    }
    paint("stone") { tsq(T_W0 + 0.5, 0, 3.3); tsq(tw_at(T_Z0) + 0.6, T_Z0 - 0.4, 0.8); tsq(T_W1 + 0.7, T_Z1 - 0.9, 0.9); }
    // clock stage: brick, a 6'-6" round opening with the dial in each face
    paint("brick") difference() {
        tsq(S, T_Z1, T_Z2 - T_Z1);
        for (k = [0 : 3]) translate([ft(TCX), 0, ft(CLOCK_Z)]) rotate([0, 0, 90 * k]) rotate([0, 90, 0])
            translate([0, 0, ft(S / 2 - 1.2)]) cylinder(r = ft(CLOCK_D / 2), h = ft(2), $fn = 48);
    }
    paint("stone") tsq(S + 0.4, T_Z1 + 2.2, 0.6);                                               // stone sill under the clocks
    paint("trim") tsq(S + 2 * T_OV, T_Z2 - 0.7, 0.7);                                         // wood cornice
    roof(TCX - S / 2, S, -S / 2, S, T_Z2 + T_OV * RISE, RISE, 0, T_OV);                      // Spanish tile, 1/4 pitch
    paint("trim") for (k = [0 : 3]) translate([ft(TCX), 0, 0]) rotate([0, 0, 90 * k])
        for (o = [-S / 2 + 1 : (S - 2) / 4 : S / 2 - 0.9]) translate([ft(S / 2), ft(o), ft(T_Z2 - 0.7 - 2)]) rotate([0, 0, -90]) bracket(T_OV * 0.8, 2);
    apex = T_Z2 + RISE * (S / 2 + T_OV);
    paint("trim") translate([ft(TCX), 0, ft(apex - 0.5)]) cylinder(r = ft(0.22), h = ft(30.5), $fn = 10);   // 30 ft wrought iron flag pole
    paint("roof") translate([ft(TCX), 0, ft(apex + 30.2)]) sphere(r = ft(0.33), $fn = 12);                  // 8" copper ball (copper = red-brown)
    for (k = [0 : 3]) translate([ft(TCX), 0, 0]) rotate([0, 0, 90 * k]) {
        translate([ft(S / 2 - 0.9), 0, ft(CLOCK_Z)]) rotate([0, 90, 0]) {                       // dials set in the openings
            paint("trim") cylinder(r = ft(CLOCK_D / 2 - 0.1), h = ft(0.2), $fn = 48);
            paint("doors") { rotate([0, 0, 30]) translate([-ft(0.12), 0, ft(0.2)]) cube([ft(0.24), ft(1.9), ft(0.08)]);
                             rotate([0, 0, 200]) translate([-ft(0.12), 0, ft(0.2)]) cube([ft(0.24), ft(2.8), ft(0.08)]); }
        }
        let (h = tw_at(SIGN_Z) / 2) translate([ft(h), 0, 0]) {                                    // tile panel (lettering = decal)
            paint("stone") translate([-ft(0.1), -ft(SIGN_S / 2), ft(SIGN_Z - SIGN_S / 2)]) cube([ft(0.3), ft(SIGN_S), ft(SIGN_S)]);
            paint("roof")  translate([ft(0.1), -ft(3.65), ft(SIGN_Z - 3.65)]) cube([ft(0.2), ft(7.3), ft(7.3)]);
        }
        let (h = tw_at(47) / 2) translate([ft(h) - ft(0.15), -ft(1.1), ft(44)]) {                // slit window in the recessed panel
            paint("glass") cube([ft(0.3), ft(2.2), ft(6)]);
            paint("stone") translate([0, -ft(0.3), -ft(0.4)]) cube([ft(0.4), ft(2.8), ft(0.4)]);
        }
    }
    for (y = [-2.6, 2.6]) translate([ft(TCX + tw_at(31) / 2) + 0.01, ft(y), 0]) rotate([90, 0, 90]) window(2.2, 6.4, 27.8);   // over the marquise
    // entrance: three-leaf door with transom (B-1743), concrete steps
    translate([ft(T_FRONT - 2.4), 0, 0]) rotate([90, 0, 90]) door(6.8, 8.8, 1);
    if (DEPOT_INTERIOR) translate([ft(TCX - T_W0 / 2) - 0.01, 0, 0]) rotate([90, 0, -90]) door(6.8, 8.8, 1);   // vestibule doors into the waiting room
    paint("platform") for (i = [0 : 1]) fbox(T_FRONT, -6 + i * 0.6, 0, 3 - i * 1.4, 12 - i * 1.2, (i + 1) * 0.6);
    if (MARQUEE) {                                                                               // cast iron marquise (B-1885), ESTIMATE size
        paint("doors") { fbox(T_FRONT - 3, -13.15, 13.2, 13, 26.3, 0.5); fbox(T_FRONT + 9.6, -13.15, 11.3, 0.4, 26.3, 2.6); }   // deck and deep cast iron frieze
        paint("doors") for (y = [-13.15, 12.75]) fbox(T_FRONT - 3, y, 11.3, 13, 0.4, 2.6);
        paint("trim")  fbox(T_FRONT + 9.5, -13.3, 13.7, 0.6, 26.6, 0.6);                    // cresting
        paint("doors") for (y = [-10, 10]) hull() { fbox(T_FRONT + 8, y, 13.6, 0.12, 0.12, 0.1); fbox(T_FRONT - 0.1, y, 23, 0.12, 0.12, 0.1); }   // chains
        paint("glass") for (y = [-8, 8]) translate([ft(T_FRONT + 5), ft(y), ft(11.3)]) sphere(r = ft(0.6), $fn = 12);   // pendant lamps
    }
}

// ---- concourse (B-1711, B-1721, B-1886), ticket bay (B-1859), iron fence and gates ----
function cz(x) = C_Z_WALL + (C_Z_TIP - C_Z_WALL) * (-MD - x) / (-MD - C_TIP);
module concourse() {
    paint("platform") fbox(C_TIP, -C_HW, 0, -MD - C_TIP, 2 * C_HW, 0.5);
    // glass roof: one slope from the head house wall down over the columns to the tip
    paint("glass") hull() { fbox(-MD - 0.2, -C_HW, cz(-MD), 0.2, 2 * C_HW, 0.25); fbox(C_TIP, -C_HW, cz(C_TIP), 0.2, 2 * C_HW, 0.25); }
    paint("doors") for (y = [-C_HW, C_HW - 3]) hull() { fbox(-MD - 0.2, y, cz(-MD) + 0.05, 0.2, 3, 0.3); fbox(C_TIP, y, cz(C_TIP) + 0.05, 0.2, 3, 0.3); }   // asbestos roofing strips
    paint("trim") fbox(C_TIP - 0.3, -C_HW, cz(C_TIP) - 0.8, 0.5, 2 * C_HW, 1);           // galvanised cornice at the tip
    // columns, arched ribs from the wall to each column, cantilever brackets
    paint("trim") for (y = C_COLS) {
        fbox(C_X0 - 0.4, y - 0.4, 0.5, 0.8, 0.8, 11.5);
        pts = [[-MD, 12.4], [-MD - 9, 15.8], [-MD - 18.4, 16.9], [-MD - 28, 15.6], [C_X0, 12]];
        for (i = [0 : len(pts) - 2]) hull() { fbox(pts[i][0] - 0.2, y - 0.2, pts[i][1], 0.4, 0.4, 0.5); fbox(pts[i + 1][0] - 0.2, y - 0.2, pts[i + 1][1], 0.4, 0.4, 0.5); }
        for (x = [-MD - 9, -MD - 18.4, -MD - 28]) fbox(x - 0.1, y - 0.1, 15.5, 0.2, 0.2, cz(x) - 15.5);
        hull() { fbox(C_X0 - 0.2, y - 0.2, 11.5, 0.4, 0.4, 0.5); fbox(C_TIP + 0.5, y - 0.2, cz(C_TIP) - 0.8, 0.4, 0.4, 0.4); }
        hull() { fbox(C_X0 - 0.2, y - 0.2, 11.5, 0.4, 0.4, 0.5); fbox(C_X0 - 0.2, y - 0.2, cz(C_X0) - 0.5, 0.4, 0.4, 0.4); }
    }
    // iron fence with gates on the column line (B-1711), wood lattice fence at the ends (B-1892)
    // gates standing open at two bays (camera route)
    function gate(y) = (y > 10 && y < 16) || (y > -16 && y < -10);
    paint("doors") for (y = [-C_HW + 0.5 : 0.75 : C_HW - 0.5]) if (!gate(y)) fbox(C_X0 - 0.1, y, 0.5, 0.12, 0.12, 6.5);
    paint("doors") for (r = [[-C_HW, -16], [-10, 10], [16, C_HW]], z = [1, 6.6]) fbox(C_X0 - 0.12, r[0], z, 0.16, r[1] - r[0], 0.2);
    paint("doors") for (y = [10, -16]) for (i = [0 : 7]) fbox(C_X0 - 0.3 - i * 0.68, y - 0.06, 0.5, 0.12, 0.12, 6.5);   // open gate leaves
    // concourse lamps hung from the ribs (B-1721 "concourse light")
    for (y = C_COLS, x = [-MD - 14, C_X0 + 6]) {
        paint("trim") fbox(x - 0.05, y - 0.05, 12.2, 0.1, 0.1, cz(x) - 12.6);
        paint("lamp") translate([ft(x), ft(y), ft(12)]) sphere(r = ft(0.8), $fn = 20);
    }
    paint("trim") for (y = [-C_HW, C_HW - 0.3]) fbox(C_X0, y, 0.5, -MD - C_X0 - 18, 0.3, 8);
    // ticket office bay into the concourse (B-1711: 17'-0 1/2" wide), stone coping and ornament (B-1859)
    paint("brick") fbox(-MD - 4.25, -8.5, 0, 4.3, 17, 13);
    paint("stone") { fbox(-MD - 4.55, -8.8, 13, 4.6, 17.6, 0.8); fbox(-MD - 4.55, -8.8, 0, 4.6, 17.6, 3.3);
                     fbox(-MD - 4.75, -2, 13.8, 0.6, 4, 1.6); }
    for (y = [-5, 0, 5]) translate([ft(-MD - 4.25) - 0.01, ft(y), 0]) rotate([90, 0, -90]) window(3.2, 4.5, 5);   // ticket windows (grilles, B-1869)
}

// ---- tracks, platforms and sheds (B-1701, B-1713, B-1725) ----
module tracks() {
    trackframe() for (o = T_OFF) let (yl = -o, t0 = t_at(-92, o)) {
        paint("doors") for (t = [t0 + 1 : 2 : TRACK_L]) fbox(t, yl - 4.25, 0, 0.7, 8.5, 0.5);       // ties
        paint("trim")  for (s = [-1, 1]) fbox(t0, yl + s * 2.354 - 0.12, 0.5, TRACK_L - t0, 0.24, 0.5);   // rails (centre 4'-8 1/2")
        paint("doors") fbox(t0 - 1.5, yl - 3.5, 0, 1.5, 7, 3.5);                                       // bumper
    }
}
module clip_west() intersection() { children(); fbox(-3000, -3000, -1, 3000 + C_TIP, 6000, 100); }
module platforms() {
    paint("platform") {
        for (p = ISL) clip_west() trackframe() fbox(-20, -p[0] - 9.75, 0, p[2] + 20, 19.5, 0.5);
        // baggage platform: from the B&E wall to 4'-3" off track 1 (a wedge, wider to the west)
        e = T_OFF[0] + 4.25;
        clip_west() intersection() {
            trackframe() fbox(-20, -e - 60, 0, BEP_L + 20, 60, 0.5);
            fbox(-3000, -100, -1, 3000, 100 + BE[2], 3);
        }
    }
}
module umbrella(o, L) {                 // butterfly roof: posts on the platform centre, gutter over the posts
    clip_west() trackframe() {
        yl = -o; t0 = t_at(C_TIP, o) + 2;
        paint("trim") for (t = [t0 + 2 : 40 : t0 + L]) {
            fbox(t - 0.4, yl - 0.4, 0.5, 0.8, 0.8, 15.3);
            for (s = [-1, 1]) hull() { fbox(t - 0.2, yl - 0.2, 12, 0.4, 0.4, 0.4); fbox(t - 0.2, yl + s * 8.6 - 0.2, 16.2, 0.4, 0.4, 0.3); }
        }
        paint("doors") for (s = [-1, 1]) hull() { fbox(t0, yl - 0.2, 15.8, L, 0.4, 0.3); fbox(t0, yl + s * 9.33 - 0.2, 16.47, L, 0.4, 0.3); }   // asbestos roofing (dark)
        paint("trim") for (s = [-1, 1]) fbox(t0, yl + s * 9.33 - 0.3, 16.2, L, 0.6, 0.7);              // galvanised cornice
        paint("trim") fbox(t0, yl - 1, 15.5, L, 2, 0.4);                                                 // centre gutter
    }
}
// lean-to along the B&E track side (B-1713 Section BB): posts 14'-0" off track 1 (so a variable distance
// from the wall), roof edge 4'-8" beyond the posts, gutter at the wall. Extent 6 @ 22'-10" + 4 @ 16'-4" (ESTIMATE where it starts)
// platform lamp posts beyond the sheds (B-1713 Sections CC and DD: standard post B-903, 13'-2", two globes)
module platform_lamps() clip_west() trackframe() {
    for (p = ISL) for (t = [t_at(C_TIP, p[0]) + p[1] + 30 : 80 : p[2] - 10]) {
        paint("trim") translate([ft(t), -ft(p[0]), 0]) cylinder(r1 = ft(0.35), r2 = ft(0.18), h = ft(13.2), $fn = 12);
        paint("trim") translate([ft(t), -ft(p[0]), ft(12.4)]) rotate([90, 0, 0]) translate([0, 0, -ft(1.3)]) cylinder(r = ft(0.08), h = ft(2.6), $fn = 6);
        paint("lamp") for (s = [-1, 1]) translate([ft(t), -ft(p[0]) + s * ft(1.3), ft(12.4)]) sphere(r = ft(0.6), $fn = 16);
    }
}
module be_canopy() {
    op = T_OFF[0] + 14; oe = T_OFF[0] + 9.33;
    ta = t_at(C_TIP, op); tb = ta + 137 + 65.3;
    intersection() {
        trackframe() {
            paint("trim") for (t = concat([for (i = [0 : 6]) ta + 1 + i * 22.83], [for (i = [1 : 4]) ta + 1 + 137 + i * 16.33]))
                fbox(t - 0.4, -op - 0.4, 0.5, 0.8, 0.8, 15.8);
            paint("doors") hull() { fbox(ta, -oe - 0.2, 16.9, tb - ta, 0.2, 0.3); fbox(ta, -oe - 45, 14.6, tb - ta, 0.2, 0.3); }
            paint("trim") fbox(ta, -oe - 0.5, 16.5, tb - ta, 0.5, 0.7);
        }
        fbox(BE[0], -100, 0, C_TIP - BE[0], 100 + BE[2] - 0.05, 30);
    }
}

// ---- site (B-1701, B-1724): drive, grass island, walks, six lamp posts - ESTIMATE layout ----
module site() {
    ex = 96; rx = 29; ry = 39.2;                          // grass island: straight side on Montana St, curved toward the station
    paint("platform") {
        fbox(0, -HE, 0, T_FRONT + 10, 2 * HE, 0.25);                          // brick walk along the front
        translate([ft(ex), 0, 0]) intersection() {                            // drive round the island
            scale([ft(rx + 18 + 10), ft(ry + 18)]) cylinder(r = 1, h = ft(0.2), $fn = 90);
            translate([-ft(200), -ft(200), 0]) cube([ft(200), ft(400), ft(1)]); }
        fbox(ex, -110, 0, 12, 220, 0.3);                                     // Montana St sidewalk
    }
    paint("walls") translate([ft(ex), 0, 0]) intersection() {                 // grass
        scale([ft(rx), ft(ry)]) cylinder(r = 1, h = ft(0.35), $fn = 90);
        translate([-ft(200), -ft(200), 0]) cube([ft(200), ft(400), ft(1)]); }
    for (y = [-90, -60, -30, 30, 60, 90]) {                                   // six verde antique lamp posts
        paint("stone") translate([ft(ex + 6), ft(y), 0]) cylinder(r1 = ft(0.8), r2 = ft(0.5), h = ft(2.5), $fn = 16);
        paint("trim")  translate([ft(ex + 6), ft(y), 0]) cylinder(r = ft(0.25), h = ft(12), $fn = 10);
        paint("glass") translate([ft(ex + 6), ft(y), ft(12.6)]) sphere(r = ft(0.8), $fn = 16);
    }
}

// ---- interior (B-1711 first floor plan, room table) ----
module part(x0, y0, l, w, z0 = FLOOR, h = 15.4) paint("stucco") fbox(x0, y0, z0, l, w, h);
module settee(x0, y0, l) paint("doors") { fbox(x0, y0, FLOOR, l, 3.2, 1.4); fbox(x0, y0 + 1.45, FLOOR, l, 0.3, 3.2); }
// ---- waiting room finish (photo MPL 6689; B-1733 marble, B-1735 plaster, B-1875 burlap, B-1878 ticket office) ----
WR_X0 = -MD + 0.75; WR_X1 = -0.75; WR_Y = ML / 2 - 0.75;            // inside faces of the centre block
WR_CEIL = Z2 - 1.0;                                                  // plaster ceiling under the second floor
PIL_Y = pm([10.7, 28.6]);                                            // pilasters and ceiling beams, on the window piers (B-1733)
// openings of one block, as cut by the builder (so the linings can have the same holes)
module openings(k) {
    for (o = WINS) if (o[5] == k) on_face(BLK[k], o[0], o[1]) translate([-ft(o[2]) / 2, ft(o[4]), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
    for (o = DOORS) if (o[5] == k) on_face(BLK[k], o[0], o[1]) translate([-ft(o[2]) / 2, ft(FLOOR), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
}
module lining(k, z0, h, t = 0.15) let (b = BLK[k]) difference() {
    fbox(b[0] + WALL, b[2] + WALL, z0, b[1] - 2 * WALL, b[3] - 2 * WALL, h);
    fbox(b[0] + WALL + t, b[2] + WALL + t, z0 - 0.1, b[1] - 2 * WALL - 2 * t, b[3] - 2 * WALL - 2 * t, h + 0.2);
    openings(k); if (k == 0) for (j = [1, 2]) openings(j);
}
module ticket_office() {                                             // B-1878: 14'-2 1/2" inside, curved marble counter 3'-0" wide
    part(-MD + 0.75, -7.85, 13.15, 0.5, FLOOR, 10.5); part(-MD + 0.75, 7.35, 13.15, 0.5, FLOOR, 10.5);
    R = 23.83; xc = -27.4 - R;                                       // arc centre (behind); front of the counter at x = -27.4
    module arcband(r0, r1, z0, h) translate([ft(xc), 0, ft(z0)]) linear_extrude(ft(h)) intersection() {
        difference() { circle(r = ft(r1), $fn = 240); circle(r = ft(r0), $fn = 240); }
        translate([0, -ft(10.6)]) square([ft(R + 2), ft(21.2)]); }
    paint("marble") { arcband(R - 3, R, FLOOR, 3.6); arcband(R - 3.2, R + 0.15, FLOOR + 3.6, 0.25); arcband(R - 0.6, R, FLOOR + 3.85, 5); arcband(R - 0.9, R + 0.2, FLOOR + 8.85, 1.65); }
    paint("glass") arcband(R - 0.4, R - 0.3, FLOOR + 4.6, 3.8);
    paint("trim") for (a = [-22 : 7.33 : 22]) translate([ft(xc), 0, 0]) rotate([0, 0, a]) translate([ft(R - 0.55), -ft(0.2), ft(FLOOR + 3.85)]) cube([ft(0.4), ft(0.4), ft(5)]);   // bronze grille mullions (B-1880)
    paint("trim") for (z = [FLOOR + 4.9 : 0.5 : FLOOR + 8.2]) arcband(R - 0.42, R - 0.36, z, 0.04);
    paint("stucco") fbox(-MD + 0.75, -7.6, FLOOR + 10.5, 13, 15.2, 0.4);
}
module waiting_room_finish() {
    // art marble floor: light Tennessee field, green and Red Champlain bands round three panels (B-1733 plan)
    paint("floor") fbox(WR_X0, -WR_Y, FLOOR, WR_X1 - WR_X0, 2 * WR_Y, 0.04);
    for (p = [[-46.5, -13], [13, 46.5]]) {
        paint("floorred") difference() { fbox(-33.3, p[0], FLOOR, 31.8, p[1] - p[0], 0.06); fbox(-32.3, p[0] + 1, FLOOR - 0.1, 29.8, p[1] - p[0] - 2, 0.3); }
        paint("floorgreen") difference() { fbox(-31.8, p[0] + 1.5, FLOOR, 28.8, p[1] - p[0] - 3, 0.06); fbox(-31.3, p[0] + 2, FLOOR - 0.1, 27.8, p[1] - p[0] - 4, 0.3); }
    }
    paint("floorgreen") difference() { fbox(-24, -11.5, FLOOR, 22.5, 23, 0.06); fbox(-23.5, -11, FLOOR - 0.1, 21.5, 22, 0.3); }
    // marble wainscot 8 ft, plaster above, plaster ceiling, all with the window and door holes
    paint("marble") lining(0, FLOOR, 8);
    paint("stucco") lining(0, FLOOR + 8, WR_CEIL - FLOOR - 8);
    if (DEPOT_ROOF) paint("stucco") fbox(WR_X0, -WR_Y, WR_CEIL - 0.1, WR_X1 - WR_X0, 2 * WR_Y, 0.12);
    paint("marble") for (y = [-WR_Y + 0.15, WR_Y - 0.25]) fbox(WR_X0 + 0.2, y, FLOOR + 8, WR_X1 - WR_X0 - 0.4, 0.1, 0.35);   // marble cap
    // burlap panels on the end walls over the wainscot, between plaster stiles (photo; B-1875)
    paint("burlap") for (s = [-1, 1], x = [-31, -21, -11]) fbox(x - 4, s * (WR_Y - 0.2) - (s > 0 ? 0.1 : 0), FLOOR + 9, 8, 0.1, 7.5);
    // pilasters with caps on the front and rear walls, deep beams across the room, cornice round the ceiling
    paint("stucco") for (y = PIL_Y) {
        for (x = [WR_X1 - 0.9, -34.6 - 0.9]) { fbox(x, y - 1.1, FLOOR, 0.9, 2.2, WR_CEIL - FLOOR - 2.6); fbox(x - 0.25, y - 1.4, WR_CEIL - 3.2, 1.4, 2.8, 0.6); }
        if (DEPOT_ROOF) fbox(WR_X0, y - 1, WR_CEIL - 2.6, WR_X1 - WR_X0, 2, 2.6);
    }
    if (DEPOT_ROOF) paint("stucco") for (x = [-34.6 - 0.5, -4.5]) fbox(x - 0.9, -WR_Y, WR_CEIL - 2.2, 1.8, 2 * WR_Y, 2.2);   // beams along the room
    if (DEPOT_ROOF) paint("stucco") difference() { fbox(WR_X0, -WR_Y, WR_CEIL - 1.1, WR_X1 - WR_X0, 2 * WR_Y, 1.1); fbox(WR_X0 + 0.7, -WR_Y + 0.7, WR_CEIL - 1.2, WR_X1 - WR_X0 - 1.4, 2 * WR_Y - 1.4, 1.4); }
    // bowl pendant lamps on chains (photo; B-1723 lighting plan) and the 12" x 24" ceiling grilles
    for (y = [-38, -19.5, 0, 19.5, 38]) {
        paint("trim") translate([ft(-17), ft(y), ft(FLOOR + 13.2)]) cylinder(r = ft(0.05), h = ft(WR_CEIL - FLOOR - 13.2), $fn = 6);
        paint("lamp") translate([ft(-17), ft(y), ft(FLOOR + 13.2)]) scale([1, 1, 0.55]) sphere(r = ft(1.5), $fn = 32);
        paint("trim") translate([ft(-17), ft(y), ft(FLOOR + 13.05)]) cylinder(r1 = ft(0.3), r2 = ft(1.4), h = ft(0.3), $fn = 32);
    }
    paint("doors") for (y = [-30, -10, 10, 30]) fbox(-24, y - 1, WR_CEIL - 0.16, 2, 1, 0.08);
    // radiators under the front windows, bulletin board and clock by the train doors
    paint("trim") for (y = pm([19.5, 37.63])) for (i = [0 : 13]) fbox(-1.75, y - 3.3 + i * 0.5, FLOOR + 0.3, 0.8, 0.3, 3);
    paint("doors") { fbox(-35.2, 22, FLOOR + 4, 0.3, 5, 4); fbox(-35.2, -24.5, FLOOR + 4, 0.3, 4, 3); }
    paint("trim") translate([ft(-35.2), ft(0), ft(FLOOR + 11.5)]) rotate([0, -90, 0]) cylinder(r = ft(1.2), h = ft(0.3), $fn = 32);
    // wings: burlap dado to 7'-10", plaster above (B-1720); lunch room and smoking room
    for (k = [1, 2]) { paint("burlap") lining(k, FLOOR, 6.6); paint("stucco") lining(k, FLOOR + 6.6, 16.7 - FLOOR - 6.6); }
    for (k = [3, 4]) paint("stucco") lining(k, FLOOR, 16.7 - FLOOR);
    for (k = [1, 2]) let (b = BLK[k]) for (x = [b[0] + 9, b[0] + 27]) {
        paint("trim") translate([ft(x), ft(b[2] + b[3] / 2), ft(FLOOR + 11)]) cylinder(r = ft(0.05), h = ft(4.5), $fn = 6);
        paint("lamp") translate([ft(x), ft(b[2] + b[3] / 2), ft(FLOOR + 11)]) scale([1, 1, 0.55]) sphere(r = ft(1.1), $fn = 24);
    }
}
module interior_b1711() {
    // second floor (offices, B-1712 - not fitted out yet, TDQ-931) and wing ceilings
    if (DEPOT_ROOF) paint("doors") fbox(-MD + 0.75, -ML / 2 + 0.75, Z2 - 0.9, MD - 1.5, ML - 1.5, 0.9);
    waiting_room_finish();
    if (DEPOT_ROOF) paint("stucco") for (k = [1, 2, 3, 4]) let (b = BLK[k]) fbox(b[0] + 0.75, b[2] + 0.75, 16.7, b[1] - 1.5, b[3] - 1.5, 0.4);
    // general waiting room 94'-9" x 33': rear strip with ticket office, vestibules, news stand
    zH = Z2 - 0.9 - FLOOR;
    // rear strip (vestibules, news stand, telephone booths, passage): 10'-6" partition with a plaster ceiling;
    // the waiting room rises over it to the rear wall windows (B-1733 west elevation)
    for (s = [[-48.25, -36.5], [-31.5, -19.8], [-14.8, -10.6], [10.6, 14.8], [19.8, 31.5], [36.5, 48.25]])
        part(-34.6, s[0], 0.5, s[1] - s[0], FLOOR, 10.5);
    paint("stucco") fbox(-MD + 0.75, -ML / 2 + 0.75, FLOOR + 10.5, MD - 0.75 - 34.6 + 0.5, ML - 1.5, 0.4);
    paint("doors") fbox(-34.1, -30.5, FLOOR, 1, 10, 3.2);                      // news stand counter (B-1883)
    ticket_office();
    for (c = pm([20.3, 30.1, 39.9])) settee(-26, c - 1.6, 17.83);              // six settees, 17'-10" (B-1711)
    paint("trim") translate([ft(-16), ft(0), 0]) cylinder(r = ft(0.6), h = ft(FLOOR + 3.3), $fn = 12);   // drinking fountain
    // south wing: lunch room 22'-6" x 34'-6" with a U counter; kitchen & pantry in the rear part
    paint("doors") {
        difference() { fbox(-29, -67, FLOOR, 18, 11.5, 3.4); fbox(-27, -64.5, FLOOR - 0.1, 16.1, 6.5, 4); }
        for (i = [0 : 6]) translate([ft(-28 + i * 2.8), ft(-68.4), 0]) cylinder(r = ft(0.7), h = ft(FLOOR + 2.4), $fn = 10);
        for (i = [0 : 6]) translate([ft(-28 + i * 2.8), ft(-54.1), 0]) cylinder(r = ft(0.7), h = ft(FLOOR + 2.4), $fn = 10);
        for (x = [-34, -24, -14]) fbox(x, -55.8, FLOOR, 3, 3, 2.5);           // lunch room tables at the front
        fbox(-57, -70, FLOOR, 7, 3, 3);                                         // range
        fbox(-50, -64, FLOOR, 6, 3, 3); fbox(-50, -58, FLOOR, 3, 6, 3);         // tables, pastry cabinet
    }
    paint("trim") fbox(-57, -71.3, FLOOR, 7, 1.5, 6);                          // range hood back
    // north wing: women's rest room (front), women's toilet & janitor, smoking room; men's toilet behind
    part(-14.25, ML / 2 + 0.75, 0.5, 9, FLOOR, 15.4);   part(-14.25, ML / 2 + 13.25, 0.5, 9.15, FLOOR, 15.4);
    part(-22.75, ML / 2 + 0.75, 0.5, 9, FLOOR, 15.4);   part(-22.75, ML / 2 + 13.25, 0.5, 9.15, FLOOR, 15.4);
    for (y = [ML / 2 + 2, HE - 4.5]) settee(-35.5, y, 12);                      // smoking room settees
    settee(-12.5, HE - 4.5, 10);                                               // women's rest room
    paint("trim") for (i = [0 : 4]) fbox(-58 + i * 3.6, HE - 2.5, FLOOR, 2.6, 1.6, 5);   // men's toilet stalls
    // main stair up the tower to the second floor (B-1876), ESTIMATE run
    paint("doors") for (i = [0 : 15]) fbox(-1.5 + i * 0.85 - 0, 4.25, FLOOR + i * 0.6, 0.85, 3, 0.6);
}

// ---- the whole model ----
depot(blocks = BLK, wins = WINS, doors = DOORS, rooms = [[0, 1, 6]]);
details();
if (DEPOT_INTERIOR) interior_b1711();
if (TOWER) tower();
if (CONCOURSE) concourse();
if (TRACKS) { tracks(); platforms(); }
if (SHEDS) { for (p = ISL) umbrella(p[0], p[1]); be_canopy(); }
if (TRACKS) platform_lamps();
if (SITE) site();
