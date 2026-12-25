// =====================================================================
//  SEATTLE UNION STATION (Oregon & Washington Station), 4th Ave S and S Jackson St, Seattle
//  Built 1910-11 for the Union Pacific (O-W R&N), architect Daniel J. Patterson. Opened 20 May 1911.
//  The Milwaukee Road (C.M.&St.P., later C.M.St.P.&P.) ran its Olympian and Columbian from here
//  from 28 May 1911 under a lease, electric (EP-1 / EP-2) from 1927, last Milwaukee train 1961.
//  Survives: NRHP 74001960, restored 1999, now Sound Transit offices.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, Milwaukee-era (1911-1961) appearance.
//  Stand-alone (no includes).
//
//  KNOWN
//   - NRHP nomination (1974): essentially rectangular plan. Barrel-vaulted waiting room nearly
//     60 ft wide x 160 ft long, glazed lunette 45 ft across at its SOUTH (track) end. FOUR-storey
//     entrance lobby/office block at the NORTH end (Jackson St), offset forward, filling the
//     central half of the front; parapet gable with a clock centred above the third floor and a
//     flagpole at the apex. Shallow forward wall section with a stone balcony (balustrade) across
//     the front; flat awning on four curved brackets and chains over three sets of triple doors.
//     Two THREE-storey office wings along the long sides, set back slightly from front and rear,
//     the last bay at each end projecting; low hip roofs of ceramic tile. Long shallow roof between
//     wings and vault; gable roof over the vault with a continuous ridge skylight. One-storey
//     concourse across the south end. Reinforced concrete with dark red brick veneer, light
//     terra cotta / stone cornices and trim, heavy modillion cornice and frieze on all sides, a
//     sub-cornice band between the 3rd and 4th floors of the entrance block that carries on round
//     the wings, stone base courses, double-hung sash in vertical rows.
//   - Photos: MOHAI 11078 (1916, NE corner), Wikimedia Commons "Seattle - Union Station 01-03"
//     (north front, west side, south end with the lunette), Google Earth 3D (Jul 2024).
//   - Google Earth (Jul 2024, measured on Shops 9 Dec 2026): about 160 ft (E-W) x 220 ft (N-S)
//     over the roof edges; wings about 31 ft deep; entrance block about 100 x 42 ft.
//  ESTIMATE (no drawings found online; MPL has no drawings or photos of the building itself)
//   - All heights: wing cornice 46 ft, entrance-block cornice 60 ft, pediment top 73 ft,
//     vault eave 50 ft / ridge 72 ft, concourse 18 ft. Storey heights and every window size.
//   - Wing bay count (2 projecting end bays + 11 bays, ~16.4 ft) read from the 1916 photo.
//   - Lunette springing 24 ft, the concourse front (the 1999 concourse front is different),
//     the inside walls, roof pitches, all colours (brick #7E3427, trim cream, red tile roofs).
//   - Ground taken as level (the real site falls to track level at the south end).
//
//  MODE: "full" = real size (160 x 216 ft; HO 561 x 758 mm).
//        "compressed" = selective compression: 120 x 126 ft (HO 421 x 442 mm), wings of 2 + 6 bays,
//        narrower vault and entrance block, same heights and details.  (default)
//  x = 0 WEST face (4th Ave S side), x grows east; y = 0 NORTH face of the entrance block
//  (Jackson St), y grows south toward the tracks; feet.  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured), "flat" (front-only relief for a backdrop, printed face up),
//    or a kit part laid out for printing:
//    "eb_front", "eb_side" (print 2), "eb_back", "awning", "wing_out" (print 2), "wing_in" (2),
//    "wing_end_n" (2), "wing_end_s" (2), "vault_side" (2), "vault_end", "vault_end_n", "infill_s" (2),
//    "conc_front", "roof_wing" (2), "roof_vault", "roof_low" (2), "roof_eb", "roof_conc", "base".
//    Interior: "hall_floor", "hall_wall" (2), "hall_end_n", "hall_end_s", "hall_ceiling" (one bay,
//    print NBAY), "bench" (print NBENCH).
//  INTERIOR / ROOF / CEIL: switches for the Great Hall interior and lift-off roof / ceiling.
//  INTERIOR (from MOHAI 448, ca 1911, and Commons "Union Station (Seattle) interior, June 2025"):
//    barrel vault on a cornice over square pilasters, a transverse rib at every bay, a skylight in the
//    crown of every bay, an arched relief panel (with the O-W monogram) in each side bay, green tile
//    wainscot, cream plaster, white mosaic floor with a dark border, long double oak benches,
//    the 45 ft lunette at the south end with a clock at its foot, doors to the lobby and concourse.
//    ESTIMATE: bay length (~20 ft), springing 26.5 ft (crown 55 ft as published), skylight sizes,
//    panel sizes, door sizes and positions, bench size and layout, coffering left off.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  PAINT: "" = everything; a paint name = only that paint (used by the Blender render script).
// =====================================================================
SCALE   = 87;
MODE    = "compressed";
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
PAINT   = "";
INTERIOR = true;    // Great Hall interior (floor, wall linings, barrel ceiling, benches)
ROOF     = true;    // outer vault roof on (false = lifted off)
CEIL     = true;    // hall ceiling on (false = lifted out, for a cutaway)

// colours: ESTIMATE from present-day colour photos (brick dark red, cream terra cotta, red tile)
COL = [["brick", "#7E3427"], ["stone", "#DAD3C2"], ["granite", "#9C9A93"], ["tile", "#9A4530"],
       ["vroof", "#3B3F44"], ["glass", "#BFD6E0"], ["sash", "#2F4B3B"], ["doors", "#3A2A1E"],
       ["awning", "#26382E"], ["clock", "#EFEBDF"], ["hands", "#1E1E1E"], ["base", "#8E8A80"],
       ["flat", "#5A5650"], ["plaster", "#E4D9C2"], ["wainscot", "#3F6A55"], ["gilt", "#B39250"],
       ["floor", "#ECE8DE"], ["floorband", "#34312C"], ["oak", "#B98A4E"]];
PAINTS = COL;   // read by Blender/make_glb.py, so the 3D file is in colour (24 Dec 2026)
function col(n) = COL[search([n], COL)[0]][1];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) if (PAINT == "" || PAINT == n) color(col(n), n == "glass" ? GLASS_ALPHA : 1) children();
module FT() scale(304.8 / SCALE) children();

// ---- main sizes (feet) ------------------------------------------------------------------------
C = MODE == "full";
WD  = C ? 32 : 26;       // wing depth (E-W)
GP  = C ? 18 : 12;       // gap between wing and vault (low roof)
VW  = C ? 60 : 44;       // vault width
W   = 2 * WD + 2 * GP + VW;               // 160 / 120
EBW = C ? 100 : 76;      // entrance block width
EBD = C ? 40 : 34;       // entrance block depth
SB  = 4;                 // wings set back from the front of the entrance block
EBAY = 16;               // projecting end bay of each wing
NB  = C ? 11 : 6;        // ordinary bays between the end bays
BW  = C ? 16.4 : 15;     // ordinary bay width
LW  = 2 * EBAY + NB * BW;                 // wing length 212.4 / 122
L   = SB + LW;                            // overall length 216.4 / 126
CD  = C ? 16 : 14;       // concourse depth
VY0 = EBD;  VY1 = L - CD;                 // vault from the entrance block to the concourse
EB0 = (W - EBW) / 2;  EB1 = EB0 + EBW;
PJ  = 1.5;               // projection of the wing end bays
T   = 1.0;               // wall thickness (ft) - 3.5 mm HO, 10.5 mm G
// heights
HW  = 44;                // wing wall top (cornice 44-46.5)
HEB = 58;                // entrance-block wall top (cornice 58-61)
PED = 14;                // pediment rise above the entrance-block wall
HV  = 50;                // vault wall top / eave
VR  = C ? 18 : 14;       // vault roof rise
HC  = 18;                // concourse
HLOW = HW;               // low roof between wings and vault
FL  = 0;                 // ground level is the base top
SK  = max(0.4, 1.5 * SCALE / 304.8);     // roof skin thickness (ft)
DET = SCALE > 60;        // HO: leave the smallest details solid

// ---- openings: [u centre, width, z bottom, z top (spring line for arches), kind]
//      kind 0 window, 1 door, 2 arched window, 3 lunette (z = spring line), 6 arched door
function bays(n0, w0) = [for (i = [0 : n0 - 1]) w0 / 2 + i * w0];
WROWS = [[3.5, 12.5], [16.5, 25.0], [31.0, 38.5]];         // wing window rows (z)
function wing_ops(len, ebay, nb, bw, ww) =
    [for (u = concat([ebay / 2], [for (i = [0 : nb - 1]) ebay + bw / 2 + i * bw], [len - ebay / 2]),
          r = WROWS) [u, ww, r[0], r[1], 0]];
function end_ops(len, us) = [for (u = us, r = WROWS) [u, 5.5, r[0], r[1], 0]];

// ---- one flat wall: u along, v = height (z), w = thickness, w = T is the outside face -------
// bands: [z0, z1, out, modillions 0/1, ext left, ext right]
// proj:  [u0, u1, z top, out, balustrade 0/1] brick blocks on the outside face
module wall_flat(len, h, ops, bands, gab = 0, proj = [], clock = [], plinth = 3.0) {
    difference() {
        union() {
            paint("brick") cube([len, h, T]);
            if (gab > 0) paint("brick") linear_extrude(T) polygon([[0, h - 0.01], [len, h - 0.01], [len / 2, h + gab]]);
            for (p = proj) paint("brick") translate([p[0], 0, T - 0.01]) cube([p[1] - p[0], p[2], p[3] + 0.01]);
            paint("granite") translate([0, 0, T - 0.01]) cube([len, plinth, 0.35]);
            for (p = proj) paint("granite") translate([p[0] - 0.3, 0, T + p[3] - 0.01]) cube([p[1] - p[0] + 0.6, plinth, 0.35]);
        }
        for (o = ops) opening_cut(o, T + 6);
    }
    for (o = ops) opening_fill(o);
    for (o = ops) opening_trim(o, max([0, for (p = proj) if (o[0] > p[0] && o[0] < p[1] && o[2] < p[2]) p[3]]));
    for (b = bands) band(len, b);
    for (b = bands, p = proj) if (b[0] < p[2] - 1) translate([p[0], 0, p[3]]) band(p[1] - p[0], [b[0], b[1], b[2], b[3], b[2], b[2]]);
    for (p = proj) {          // cap and balustrade on top of a projection
        paint("stone") translate([p[0] - 0.4, p[2] - 0.8, T]) cube([p[1] - p[0] + 0.8, 0.8, p[3] + 0.4]);
        if (p[4] == 1) paint("stone") translate([p[0], p[2], T + p[3] - 1.2]) {
            cube([p[1] - p[0], 0.6, 1.2]);
            translate([0, 3.0, 0]) cube([p[1] - p[0], 0.6, 1.2]);
            for (u = [0.6 : (DET ? 1.6 : 1.1) : p[1] - p[0] - 0.4]) translate([u, 0.5, 0.3]) cube([0.5, 2.6, 0.6]);
            for (u = [0, p[1] - p[0] - 1.4]) translate([u, 0.5, 0]) cube([1.4, 2.6, 1.2]);   // end pedestals
        }
    }
    if (gab > 0) paint("stone") for (s = [0, 1]) hull() {   // raking cornice
        translate([s ? len - 1.0 : 0, h - 0.4, T]) cube([1.0, 1.4, 1.6]);
        translate([len / 2 - 0.5, h + gab - 0.6, T]) cube([1.0, 1.4, 1.6]);
    }
    if (len(clock) > 0) translate([clock[0], clock[1], T]) {
        paint("stone") cylinder(r = clock[2] + 0.8, h = 0.5, $fn = 48);
        paint("clock") cylinder(r = clock[2], h = 0.7, $fn = 48);
        paint("hands") translate([0, 0, 0.7]) {
            translate([-0.15, 0, 0]) cube([0.3, clock[2] * 0.75, 0.12]);
            rotate(-110) translate([-0.15, 0, 0]) cube([0.3, clock[2] * 0.55, 0.12]);
        }
    }
}
module opening_shape(o, grow = 0) {     // 2D in (u, v)
    if (o[4] == 0 || o[4] == 1) translate([o[0] - o[1] / 2 - grow, o[2] - grow]) square([o[1] + 2 * grow, o[3] - o[2] + 2 * grow]);
    if (o[4] == 2 || o[4] == 6) {
        translate([o[0] - o[1] / 2 - grow, o[2] - grow]) square([o[1] + 2 * grow, o[3] - o[2] + grow]);
        translate([o[0], o[3]]) intersection() {
            circle(r = o[1] / 2 + grow, $fn = 40);
            translate([-o[1], 0]) square([2 * o[1], o[1]]);
        }
    }
    if (o[4] == 3) translate([o[0], o[2]]) intersection() {
        circle(r = o[1] / 2 + grow, $fn = 72);
        translate([-o[1], -grow]) square([2 * o[1], o[1]]);
    }
}
module opening_cut(o, d) translate([0, 0, -1]) linear_extrude(d + 1) opening_shape(o);
module opening_fill(o) {
    gw = T * 0.35;                        // glass / sash plane, set in from the outside face
    top = o[4] == 3 ? o[2] + o[1] / 2 : o[4] == 2 || o[4] == 6 ? o[3] + o[1] / 2 : o[3];
    if (o[4] == 1 || o[4] == 6) {         // doors: dark panelled leaves, glazed transom / fanlight
        dt = o[4] == 6 ? o[3] - 0.2 : o[3];
        paint("doors") translate([o[0] - o[1] / 2, o[2], 0]) difference() {
            cube([o[1], dt - o[2], gw + 0.15]);
            for (k = [0 : 2]) translate([0.4 + k * (o[1] - 0.4) / 3, (dt - o[2]) * 0.45, gw]) cube([(o[1] - 0.4) / 3 - 0.4, (dt - o[2]) * 0.48, 1]);
        }
        if (o[4] == 6) {
            if (PART == "all") paint("glass") translate([0, 0, gw - 0.1]) linear_extrude(0.06) intersection() {
                opening_shape(o); translate([o[0] - o[1], o[3] - 0.2]) square([2 * o[1], o[1]]);
            }
            paint("sash") translate([0, 0, gw - 0.1]) linear_extrude(0.25) intersection() {
                opening_shape(o);
                union() {
                    translate([o[0] - o[1], o[3] - 0.4]) square([2 * o[1], 0.4]);
                    for (a = [45, 90, 135]) translate([o[0], o[3]]) rotate(a) translate([0, -0.12]) square([o[1], 0.24]);
                }
            }
        }
    } else {                              // windows: glass with sash bars
        if (PART == "all") paint("glass") translate([0, 0, gw - 0.1]) linear_extrude(0.06) opening_shape(o);
        paint("sash") translate([0, 0, gw - 0.1]) linear_extrude(0.25) intersection() {
            opening_shape(o);
            union() {
                difference() { opening_shape(o); opening_shape(o, -0.3); }
                if (o[4] == 3) {
                    for (u = [-o[1] / 2 : (DET ? 4.5 : 3) : o[1] / 2]) translate([o[0] + u - 0.15, o[2]]) square([0.3, o[1]]);
                    translate([o[0] - o[1], o[2] + o[1] * 0.22]) square([2 * o[1], 0.3]);
                } else {
                    translate([o[0] - 0.15, o[2]]) square([0.3, top - o[2]]);                    // mullion
                    translate([o[0] - o[1], (o[2] + (o[4] == 2 ? o[3] : o[3])) / 2 - 0.15]) square([2 * o[1], 0.3]);   // meeting rail
                }
            }
        }
    }
}
module opening_trim(o, po) {          // po = projection depth the opening sits in
    zf = T + po;
    if (o[4] == 0) paint("stone") {
        translate([o[0] - o[1] / 2 - 0.5, o[2] - 0.6, zf - 0.01]) cube([o[1] + 1.0, 0.6, 0.45]);     // sill
        translate([o[0] - o[1] / 2 - 0.4, o[3], zf - 0.01]) cube([o[1] + 0.8, 1.0, 0.3]);            // lintel
        translate([o[0] - 0.5, o[3], zf - 0.01]) cube([1.0, 1.3, 0.45]);                             // keystone
    }
    if (o[4] == 2 || o[4] == 6 || o[4] == 3) {
        ring = o[4] == 3 ? 2.6 : 1.1;
        paint(o[4] == 3 ? "brick" : "stone") translate([0, 0, zf - 0.01]) linear_extrude(o[4] == 3 ? 0.6 : 0.3) difference() {
            opening_shape(o, ring);
            opening_shape(o);
            translate([o[0] - o[1], (o[4] == 3 ? o[2] : o[3]) - 2 * o[1]]) square([2 * o[1], 2 * o[1] - 0.01]);
        }
        if (o[4] != 3) paint("stone") translate([o[0] - 0.6, o[3] + o[1] / 2 - 0.2, zf - 0.01]) cube([1.2, 1.6, 0.5]);
        if (o[4] == 2) paint("stone") translate([o[0] - o[1] / 2 - 0.5, o[2] - 0.6, zf - 0.01]) cube([o[1] + 1.0, 0.6, 0.45]);
    }
}
module band(len, b) paint("stone") {
    translate([-b[4], b[0], T - 0.01]) cube([len + b[4] + b[5], b[1] - b[0], b[2]]);
    if (b[3] == 1) for (u = [1.0 : (DET ? 3.2 : 2.4) : len - 0.6])           // modillions
        translate([u, b[0] - 0.9, T - 0.01]) cube([0.6, 0.9, b[2] * 0.75]);
}

// ---- the walls --------------------------------------------------------------------------------
CORN = [HW, HW + 2.5, 2.2, 1];             // main wing cornice
BELT = [28.0, 29.2, 0.5, 0];               // belt course between 2nd and 3rd floors
FRIEZE = [HW - 3.0, HW, 0.25, 0];          // frieze under the cornice
function bset(ext0, ext1) = [for (b = [CORN, BELT, FRIEZE]) concat(b, [b[2] * ext0, b[2] * ext1])];
function bx(b) = concat(b, [0, 0]);
PIER = C ? 12 : 9;                         // entrance block corner piers
DS = C ? 18 : 15;                          // door spacing
EBP = [[PIER, EBW - PIER, HW + 2.5, 3.0, 1]];            // forward wall section with balcony
EB_OPS = concat(
    [for (k = [-1 : 1]) [EBW / 2 + k * DS, 10, 0.4, 9.5, 6]],                     // three sets of triple doors
    [for (u = [PIER / 2, EBW - PIER / 2], r = [[3.5, 12.5], [18, 27], [31, 38.5], [48, 54]]) [u, 5, r[0], r[1], 0]],
    [for (k = [-1 : 1]) [EBW / 2 + k * DS, 9, 18, 27.5, 0]],                         // big second-floor windows
    [for (k = [-1 : 1]) [EBW / 2 + k * DS, 7, 32, 38.5, 0]],
    [for (u = [EBW / 2 - DS * 1.5 - 1, EBW / 2 + DS * 1.5 + 1]) [u, 4, 19, 27, 0]],
    [for (k = [-1.5, -0.5, 0.5, 1.5]) [EBW / 2 + k * (DS * 0.95), 4.5, 49, 54, 0]]);   // 4th floor over the balcony
EB_BANDS = [[HEB, HEB + 3, 2.4, 1, 2.4, 2.4], [HEB - 3.5, HEB, 0.25, 0, 0, 0], [HW, HW + 2.5, 2.2, 1, 2.2, 2.2]];
module w_eb_front() wall_flat(EBW, HEB, EB_OPS, EB_BANDS, PED, EBP, [EBW / 2, HEB + 3 + (PED - 3) * 0.42, C ? 3.2 : 2.7]);
module w_eb_side()  wall_flat(EBD - T, HEB, [for (u = [(EBD - T) * 0.35, (EBD - T) * 0.7]) [u, 4.5, 49, 54, 0]],
                              [[HEB, HEB + 3, 2.4, 1, 0, 2.4], [HW, HW + 2.5, 2.2, 1, 0, 0]]);
module w_eb_back()  wall_flat(EBW, HEB, [], [[HEB, HEB + 3, 2.4, 0, 2.4, 2.4]], PED);
module w_wing_out() wall_flat(LW, HW, wing_ops(LW, EBAY, NB, BW, 6),
                              bset(1, 1), 0, [[0, EBAY, HW, PJ, 0], [LW - EBAY, LW, HW, PJ, 0]]);
module w_wing_in()  wall_flat(LW - (EBD - SB) - T, HW, [], [bx(CORN)]);
module w_wing_end_n() wall_flat(EB0 + PJ + 2, HW, end_ops(EB0 + PJ + 2, [PJ + (EB0 - 2) * 0.3, PJ + (EB0 - 2) * 0.75]), bset(1, 0));
module w_wing_end_s() wall_flat(WD + PJ, HW, end_ops(WD + PJ, [PJ + WD * 0.28, PJ + WD * 0.72]), bset(1, 1));
module w_infill_s() wall_flat(GP, HLOW, [for (r = [[22, 28], [31, 38.5]]) [GP / 2, 5, r[0], r[1], 0]], [bx(CORN), bx(FRIEZE)], 0, [], [], 0);
module w_vault_side() wall_flat(VY1 - VY0, HV, [], [[HV - 2, HV, 1.2, 0, 0, 0]], 0, [], [], 0);
LUN = C ? 45 : 34;
module w_vault_end_n() wall_flat(VW, HV, [], [], VR, [], [], 0);
module w_vault_end() wall_flat(VW, HV, [[VW / 2, LUN, 24, 0, 3]], [[HV - 2, HV, 1.2, 0, 1.2, 1.2], [HC + 0.5, HC + 1.5, 0.4, 0, 0, 0]], VR, [], [], 0);
CB = C ? 7 : 5;
module w_conc_front() wall_flat(W - 2 * WD, HC, [for (i = [0 : CB - 1]) [(W - 2 * WD) / CB * (i + 0.5), 7, 0.4, 10, 6]],
                                [[HC - 2, HC, 1.2, 1, 1.2, 1.2], [HC, HC + 2.5, 0.6, 0, 0, 0]]);

// ---- placing a flat wall: wall_at(x, y, a): a = 0 runs +x with the outside to -y (north),
//      90 runs +y outside +x (east), 180 runs -x outside +y (south), 270 runs -y outside -x (west)
module wall_at(x, y, a, t = T) translate([x, y, 0]) rotate([0, 0, a]) translate([0, t, 0]) rotate([90, 0, 0]) children();

// ---- Great Hall interior ------------------------------------------------------------------------
HX0 = WD + GP + T;  HX1 = W - WD - GP - T;       // inside faces of the vault walls
HY0 = VY0 + T;      HY1 = VY1 - T;
LT  = 0.5;                                      // lining thickness
CT  = 0.5;                                      // ceiling shell thickness
RB  = (HX1 - HX0) / 2 - LT;                     // barrel radius
SPR = 55 - (C ? (30 - T - LT) : 28.5);          // springing: crown 55 ft (full); same springing compressed
NBAY = round((HY1 - HY0 - 2 * LT) / 20);
BAYL = (HY1 - HY0 - 2 * LT) / NBAY;
SKW = C ? 10 : 8;                               // skylight width across the crown
HCX = (HX0 + HX1) / 2;
module lining_side(len) {           // flat: u along, v up, face at w = LT
    paint("plaster") cube([len, SPR, LT]);
    paint("wainscot") cube([len, 4.5, LT + 0.15]);
    for (i = [0 : NBAY]) let(u = min(max(i * BAYL, 1.3), len - 1.3)) {
        paint("plaster") translate([u - 1.3, 4.5, LT - 0.01]) cube([2.6, SPR - 2.2 - 4.5, 0.9]);
        paint("wainscot") translate([u - 1.4, 0, LT - 0.01]) cube([2.8, 4.5, 1.0]);
        paint("plaster") translate([u - 1.6, SPR - 3.2, LT - 0.01]) cube([3.2, 1.0, 1.1]);           // capital
    }
    paint("plaster") translate([0, SPR - 2.2, LT - 0.01]) cube([len, 2.2, 1.4]);                    // cornice
    paint("gilt") translate([0, SPR - 1.4, LT + 1.38]) cube([len, 0.35, 0.05]);                        // key band
    for (i = [0 : NBAY - 1]) let(u = (i + 0.5) * BAYL, rr = BAYL / 2 - 2.4) {
        paint("plaster") translate([0, 0, LT - 0.01]) linear_extrude(0.35) difference() {             // arched panel
            union() { translate([u, 13]) circle(r = rr, $fn = 40); translate([u - rr, 4.5]) square([2 * rr, 8.5]); }
            union() { translate([u, 13]) circle(r = rr - 0.9, $fn = 40); translate([u - rr + 0.9, 4.4]) square([2 * rr - 1.8, 8.7]); }
            translate([u - rr - 1, 4.4]) square([2 * rr + 2, 0.01]);
        }
        paint("gilt") translate([u, 13 + rr * 0.45, LT]) cylinder(r = 1.2, h = 0.3, $fn = 24);          // monogram
        if (i % 2 == 0) {                                                                                // door
            paint("doors") translate([u - 2.75, 0, LT - 0.01]) cube([5.5, 9.5, 0.25]);
            paint("plaster") translate([u - 3.25, 9.5, LT - 0.01]) cube([6.5, 0.6, 0.4]);
        }
    }
}
module end_profile(len, r) union() { square([len, SPR]); translate([len / 2, SPR]) intersection() { circle(r = r, $fn = 72); translate([-r, 0]) square([2 * r, r]); } }
module lining_end(len, south) {
    difference() {
        union() {
            paint("plaster") linear_extrude(LT) end_profile(len, RB + CT);
            paint("wainscot") cube([len, 4.5, LT + 0.15]);
            paint("plaster") translate([0, SPR - 2.2, LT - 0.01]) cube([len, 2.2, 1.4]);
            paint("plaster") translate([0, 0, LT - 0.01]) linear_extrude(0.4) difference() {    // arch moulding round the vault
                translate([len / 2, SPR]) circle(r = RB - 0.2, $fn = 72);
                translate([len / 2, SPR]) circle(r = RB - 1.6, $fn = 72);
                translate([0, SPR - 2 * RB]) square([len, 2 * RB]);
            }
        }
        if (south) translate([len / 2, 24, -1]) intersection() { cylinder(r = LUN / 2, h = 5, $fn = 72); translate([-LUN, 0, -1]) cube([2 * LUN, LUN, 7]); }
    }
    if (!south) {
        paint("plaster") translate([len / 2, SPR + 0.5, LT - 0.01]) linear_extrude(0.3) difference() {   // monogram lunette panel
            intersection() { circle(r = RB * 0.42, $fn = 48); translate([-RB, 0]) square([2 * RB, RB]); }
            intersection() { circle(r = RB * 0.42 - 0.8, $fn = 48); translate([-RB, 0.8]) square([2 * RB, RB]); }
        }
        paint("gilt") translate([len / 2, SPR + 0.5 + RB * 0.18, LT]) cylinder(r = 2.0, h = 0.35, $fn = 24);
    } else translate([len / 2, 24 + 2.0, LT]) {                                                            // clock at the foot of the lunette
        paint("plaster") cylinder(r = 3.0, h = 0.5, $fn = 40);
        paint("clock") cylinder(r = 2.3, h = 0.7, $fn = 40);
        paint("hands") translate([0, 0, 0.7]) { translate([-0.12, 0, 0]) cube([0.24, 1.7, 0.1]); rotate(-120) translate([-0.12, 0, 0]) cube([0.24, 1.2, 0.1]); }
    }
    for (k = [-1 : 1]) {                                                                                   // three sets of doors
        paint("doors") translate([len / 2 + k * (C ? 13 : 10) - 3.5, 0, LT - 0.01]) cube([7, 10, 0.25]);
        paint("plaster") translate([len / 2 + k * (C ? 13 : 10) - 4, 10, LT - 0.01]) cube([8, 0.7, 0.45]);
    }
}
module ceiling_bay() {              // one bay of the barrel, y from 0 to BAYL, axis at x = 0, z = 0 (springing)
    rotate([-90, 0, 0]) difference() {
        union() {
            paint("plaster") difference() {
                cylinder(r = RB + CT, h = BAYL, $fn = 96);
                translate([0, 0, -1]) cylinder(r = RB, h = BAYL + 2, $fn = 96);
            }
            paint("plaster") for (z = [0, BAYL - 0.8]) translate([0, 0, z]) difference() {          // transverse ribs (half at each end)
                cylinder(r = RB + 0.01, h = 0.8, $fn = 96);
                translate([0, 0, -1]) cylinder(r = RB - 0.9, h = 3, $fn = 96);
            }
            paint("plaster") for (a = [-38, 38]) rotate([0, 0, -90 + a]) translate([RB - 0.5, -0.4, 0]) cube([0.51, 0.8, BAYL]);   // coffer ribs
        }
        translate([-50, 0.01, -1]) cube([100, 50, BAYL + 2]);              // keep the upper half (y < 0 after the turn)
        translate([-SKW / 2, -RB - 5, BAYL * 0.25]) cube([SKW, 6, BAYL * 0.5]);     // skylight
    }
    intersection() {                                                                 // skylight glass and bars, flush with the crown
        translate([-SKW / 2, BAYL * 0.25, RB - 0.6]) cube([SKW, BAYL * 0.5, CT + 0.6]);
        union() {
            if (PART == "all") paint("glass") translate([-SKW / 2, BAYL * 0.25, RB + CT * 0.4]) cube([SKW, BAYL * 0.5, 0.06]);
            paint("gilt") for (x = [-SKW / 2 : SKW / 6 : SKW / 2 + 0.01]) translate([x - 0.12, BAYL * 0.25, RB]) cube([0.24, BAYL * 0.5, CT]);
            paint("gilt") for (y = [0 : BAYL * 0.5 / 6 : BAYL * 0.5 + 0.01]) translate([-SKW / 2, BAYL * 0.25 + y - 0.12, RB]) cube([SKW, 0.24, CT]);
        }
    }
}
module bench() paint("oak") {       // long double bench, x along, centred
    BL = 16;
    translate([-BL / 2, -0.25, 0.3]) cube([BL, 0.5, 3.6]);                     // high back
    for (s = [-1, 1]) translate([-BL / 2, s > 0 ? 0.25 : -1.85, 1.3]) cube([BL, 1.6, 0.25]);   // seats
    translate([-BL / 2 + 0.3, -1.6, 0]) cube([BL - 0.6, 3.2, 1.3 - 0.01]);     // base
    for (e = [-BL / 2, BL / 2 - 0.4]) translate([e, -2.2, 0]) cube([0.4, 4.4, 3.2]);   // end panels
}
BENCHES = [for (j = [0 : NBAY - 2], s = [-1, 1]) [HCX + s * (C ? 11 : 8), HY0 + LT + (j + 1) * BAYL]];
module hall_floor() {
    paint("floor") translate([HX0, HY0, 0]) cube([HX1 - HX0, HY1 - HY0, 0.2]);
    paint("floorband") translate([HX0 + 2, HY0 + 2, 0.19]) linear_extrude(0.03) difference() {
        square([HX1 - HX0 - 4, HY1 - HY0 - 4]);
        translate([1.2, 1.2]) square([HX1 - HX0 - 6.4, HY1 - HY0 - 6.4]);
    }
}
module interior() {
    hall_floor();
    wall_at(HX0 + LT, HY0 + LT, 90, LT) lining_side(HY1 - HY0 - 2 * LT);
    wall_at(HX1 - LT, HY1 - LT, 270, LT) lining_side(HY1 - HY0 - 2 * LT);
    wall_at(HX1, HY0 + LT, 180, LT) lining_end(HX1 - HX0, false);
    wall_at(HX0, HY1 - LT, 0, LT) lining_end(HX1 - HX0, true);
    if (CEIL) for (i = [0 : NBAY - 1]) translate([HCX, HY0 + LT + i * BAYL, SPR]) ceiling_bay();
    for (b = BENCHES) translate([b[0], b[1], 0.2]) rotate(90) bench();
}

// ---- roofs -------------------------------------------------------------------------------------
module hip(x0, y0, x1, y1, z, rise, dz = 0) hull() {
    translate([x0, y0, z + dz]) cube([x1 - x0, y1 - y0, 0.01]);
    d = min(x1 - x0, y1 - y0) / 2;
    if (x1 - x0 < y1 - y0) translate([x0 + d - 0.01, y0 + d, z + rise + dz]) cube([0.02, y1 - y0 - 2 * d, 0.01]);
    else translate([x0 + d, y0 + d - 0.01, z + rise + dz]) cube([x1 - x0 - 2 * d, 0.02, 0.01]);
}
RW = 6 / 12;             // wing roof pitch, ESTIMATE
module roof_wing() {     // west wing; the east one is the mirror image
    x0 = -PJ - 1.6; x1 = WD + 0.6; y0 = SB - 1.6; y1 = L + 1.6; ze = HW + 2.5;
    paint("tile") difference() {
        hip(x0, y0, x1, y1, ze, (x1 - x0) / 2 * RW);
        hip(x0 + SK, y0 + SK, x1 - SK, y1 - SK, ze - 0.01, (x1 - x0) / 2 * RW - SK * 1.2);
        translate([EB0 - 0.01, -1, ze - 1]) cube([50, EBD + 1, 50]);          // cut where it meets the entrance block
    }
}
module roof_gable_y(x0, x1, y0, y1, ze, rise, skin) {      // gable, ridge along y
    difference() {
        hull() {
            translate([x0, y0, ze]) cube([x1 - x0, y1 - y0, 0.01]);
            translate([(x0 + x1) / 2 - 0.01, y0, ze + rise]) cube([0.02, y1 - y0, 0.01]);
        }
        hull() {
            translate([x0 + skin * 2, y0 - 1, ze - 0.02]) cube([x1 - x0 - skin * 4, y1 - y0 + 2, 0.01]);
            translate([(x0 + x1) / 2 - 0.01, y0 - 1, ze + rise - skin * 1.5]) cube([0.02, y1 - y0 + 2, 0.01]);
        }
    }
}
module roof_vault() {
    x0 = WD + GP - 1.5; x1 = W - WD - GP + 1.5; y0 = VY0; y1 = VY1 + 1.5;
    vr = VR + 1.5 * VR / (VW / 2);
    difference() {
        paint("vroof") roof_gable_y(x0, x1, y0, y1, HV, vr, SK);
        translate([(x0 + x1) / 2 - 7, y0 + 3, HV + vr - 4]) cube([14, y1 - y0 - 6, 10]);
    }
    intersection() {      // continuous ridge skylight
        paint("glass") roof_gable_y(x0, x1, y0, y1, HV, vr, SK);
        translate([(x0 + x1) / 2 - 7, y0 + 3, HV + vr - 4]) cube([14, y1 - y0 - 6, 10]);
    }
    paint("sash") for (y = [y0 + 3 : (DET ? 6 : 4) : y1 - 3]) intersection() {
        roof_gable_y(x0, x1, y0 + 0.05, y1, HV + 0.1, vr, SK);
        translate([(x0 + x1) / 2 - 7, y, HV + vr - 4]) cube([14, 0.4, 10]);
    }
}
module roof_low() paint("vroof") translate([WD, VY0, HLOW - 0.6]) cube([GP + 0.01, VY1 - VY0, 0.6 + 0.01]);
module roof_eb() paint("vroof") roof_gable_y(EB0 + 0.5, EB1 - 0.5, 0.5, EBD - 0.5, HEB, PED - 1, SK);
module roof_conc() paint("vroof") translate([WD, VY1, HC - 0.6]) cube([W - 2 * WD, CD - T, 0.6]);

// ---- awning: flat canopy on four curved brackets, hung on chains ------------------------------
AWW = 2 * DS + 14;  AWD = 10;  AWZ = 15.5;
module awning(tilt = -4, chains = true) {
    paint("awning") translate([EBW / 2 - AWW / 2, -AWD, AWZ]) {
        rotate([tilt, 0, 0]) {
            cube([AWW, AWD, 0.5]);
            translate([0, 0, -0.9]) cube([AWW, 0.3, 1.4]);       // fascia
            for (s = [0, AWW - 0.3]) translate([s, 0, -0.9]) cube([0.3, AWD, 1.4]);
        }
        for (k = [0 : 3]) translate([AWW * (k + 0.5) / 4 - 0.3, AWD - 4.5, -4.5]) rotate([90, 0, 90]) linear_extrude(0.6)
            difference() { square([4.5, 4.5]); translate([0, 0]) circle(r = 3.7, $fn = 32); }
        if (chains) for (k = [0 : 3]) hull() {                                            // chains (rods)
            translate([AWW * (k + 0.5) / 4 - 0.15, 1.0, 0.4]) cube([0.3, 0.3, 0.3]);
            translate([AWW * (k + 0.5) / 4 - 0.15, AWD + 0.2, 13.5]) cube([0.3, 0.3, 0.3]);
        }
    }
}

// ---- base slab with the Jackson Street front plaza ---------------------------------------------
PLZ = 14;   // plaza / sidewalk in front of the entrance block
module base(skin = false) paint("base") difference() {
    translate([-PJ - 4, -PLZ, -0.8]) cube([W + 2 * PJ + 8, L + PLZ + 4, 0.8]);
    for (x = [-PJ - 4 + 5 : 5 : W + PJ + 4]) translate([x, -PLZ - 1, -0.15]) cube([0.15, PLZ - SB + 1, 1]);   // plaza paving
}

// ---- assembly ------------------------------------------------------------------------------------
module wings_half() {        // west wing and its neighbours; the east side is mirrored about x = W/2
    wall_at(0, L, 270) w_wing_out();
    wall_at(WD, EBD, 90) w_wing_in();
    wall_at(-PJ, SB, 0) w_wing_end_n();
    wall_at(WD, L, 180) w_wing_end_s();
    wall_at(WD + GP, VY1, 180) w_infill_s();
    wall_at(WD + GP, VY1, 270) w_vault_side();
    roof_wing(); roof_low();
}
module assembled() {
    base();
    wings_half();
    translate([W, 0, 0]) mirror([1, 0, 0]) wings_half();
    translate([EB0, 0, 0]) { wall_at(0, 0, 0) w_eb_front(); awning(); }
    wall_at(EB0, EBD, 270) w_eb_side();
    translate([W, 0, 0]) mirror([1, 0, 0]) wall_at(EB0, EBD, 270) w_eb_side();
    wall_at(EB1, EBD, 180) w_eb_back();
    wall_at(W - WD - GP, VY1, 180) w_vault_end();
    wall_at(WD + GP, VY0, 0) w_vault_end_n();
    wall_at(W - WD, L, 180) w_conc_front();
    if (ROOF) roof_vault();
    roof_eb(); roof_conc();
    if (INTERIOR) interior();
    paint("stone") translate([W / 2 - 0.2, 0.5, HEB + PED - 0.5]) cylinder(r = 0.2, h = 22, $fn = 8);   // flagpole
}

// ---- kit layout: walls lie flat, outside face up -----------------------------------------------
BEDFT = BED * SCALE / 304.8 * 0.98;
GAPK = 10 * SCALE / 304.8;
// cut lines: uniform, but moved to the nearest preferred line (between windows, on a band) when every
// piece still fits the bed
function near(t, c) = len(c) == 0 ? t : [for (v = c) if (abs(v - t) == min([for (w = c) abs(w - t)])) v][0];
function edges(n, s0, sz, c) = let(u = [for (i = [0 : n]) i == 0 ? s0 : i == n ? s0 + sz : near(s0 + i * sz / n, c)],
                                   ok = min([for (i = [0 : n - 1]) u[i + 1] - u[i]]) > 0.5 &&
                                        max([for (i = [0 : n - 1]) u[i + 1] - u[i]]) <= BEDFT)
                               ok ? u : [for (i = [0 : n]) s0 + i * sz / n];
module split(sx, sy, x0 = 0, y0 = 0, xc = [], yc = []) {
    nx = ceil(sx / BEDFT);  ny = ceil(sy / BEDFT);
    ex = edges(nx, x0, sx, xc);  ey = edges(ny, y0, sy, yc);
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = 1 + i + j * nx;
        if (SECTION == 0 || SECTION == k) translate([i * GAPK, j * GAPK, 0]) intersection() {
            children();
            translate([ex[i], ey[j], -50]) cube([ex[i + 1] - ex[i], ey[j + 1] - ey[j], 300]);
        }
    }
}
YC = [HW + 2.5, 29.2, 15.8];                                      // preferred horizontal cuts
EBXC = [PIER, EBW / 2 - DS / 2, EBW / 2 + DS / 2, EBW - PIER];   // between the doors / at the piers
module kit() {
    if (PART == "eb_front")   split(EBW + 6, HEB + PED + 2, -3, 0, EBXC, YC) w_eb_front();
    if (PART == "eb_side")    split(EBD + 3, HEB + 3) w_eb_side();
    if (PART == "eb_back")    split(EBW + 6, HEB + PED + 2, -3, 0, EBXC, YC) w_eb_back();
    if (PART == "awning")     split(AWW + 2, AWD + 1, -1, -0.5) translate([-EBW / 2 + AWW / 2, 0, AWZ + 0.5]) rotate([180, 0, 0]) awning(0, false);
    if (PART == "wing_out")   split(LW + 4, HW + 3, -2, 0, [for (i = [0 : NB]) EBAY + i * BW], YC) w_wing_out();
    if (PART == "wing_in")    split(LW, HW + 3, 0, 0, [], YC) w_wing_in();
    if (PART == "wing_end_n") split(EB0 + PJ + 5, HW + 3, -2.5, 0, [], YC) w_wing_end_n();
    if (PART == "wing_end_s") split(WD + PJ + 5, HW + 3, -2.5, 0, [WD / 2 + PJ], YC) w_wing_end_s();
    if (PART == "infill_s")   split(GP + 1, HLOW + 3) w_infill_s();
    if (PART == "vault_side") split(VY1 - VY0, HV + 1) w_vault_side();
    if (PART == "vault_end_n") split(VW, HV + VR + 1) w_vault_end_n();
    if (PART == "vault_end")  split(VW + 3, HV + VR + 1, -1.5, 0) w_vault_end();
    if (PART == "conc_front") split(W - 2 * WD + 3, HC + 3, -1.5, 0, [for (i = [1 : CB - 1]) (W - 2 * WD) / CB * i]) w_conc_front();
    if (PART == "roof_wing")  split(WD + PJ + 3, L - SB + 4, -PJ - 2, SB - 2) translate([0, 0, -HW - 2.5]) roof_wing();
    if (PART == "roof_vault") split(VW + 4, VY1 - VY0 + 2, WD + GP - 2, VY0) translate([0, 0, -HV]) roof_vault();
    if (PART == "roof_low")   split(GP + 1, VY1 - VY0, WD, VY0) translate([0, 0, -HLOW + 0.6]) roof_low();
    if (PART == "roof_eb")    split(EBW, EBD, EB0, 0) translate([0, 0, -HEB]) roof_eb();
    if (PART == "roof_conc")  split(W - 2 * WD, CD, WD, VY1) translate([0, 0, -HC + 0.6]) roof_conc();
    if (PART == "hall_floor") split(HX1 - HX0, HY1 - HY0, HX0, HY0) hall_floor();
    if (PART == "hall_wall")  split(HY1 - HY0 - 2 * LT, SPR, 0, 0, [for (i = [1 : NBAY - 1]) i * BAYL], [4.5]) lining_side(HY1 - HY0 - 2 * LT);
    if (PART == "hall_end_n") split(HX1 - HX0, SPR + RB + 1, 0, 0, [(HX1 - HX0) / 2], [SPR]) lining_end(HX1 - HX0, false);
    if (PART == "hall_end_s") split(HX1 - HX0, SPR + RB + 1, 0, 0, [(HX1 - HX0) / 2], [SPR]) lining_end(HX1 - HX0, true);
    if (PART == "hall_ceiling") split(2 * RB + 2 * CT, RB + CT + 0.3, -RB - CT, -RB - CT - 0.2, [0]) rotate([90, 0, 0]) ceiling_bay();
    if (PART == "bench" && SECTION <= 1) bench();
    if (PART == "base")       split(W + 2 * PJ + 8, L + PLZ + 4, -PJ - 4, -PLZ) translate([0, 0, 0.8]) base();
}
// front-only relief for a backdrop: the first FLATD feet of the building, laid face up
FLATD = 10;
module flat() split(W + 2 * PJ + 10, HEB + PED + 24, -PJ - 5, -1, concat([EB0, EB1], [for (c = EBXC) EB0 + c]), YC) translate([0, 0, FLATD + 0.6]) rotate([-90, 0, 0]) {
    intersection() { assembled(); translate([-50, -AWD - 2, -1]) cube([W + 100, FLATD + AWD + 2, 200]); }
    paint("flat") translate([-PJ - 2.5, FLATD, -0.8]) cube([W + 2 * PJ + 5, 0.6, HEB + PED + 1]);
}
FT() if (PART == "all") assembled(); else if (PART == "flat") flat(); else kit();
