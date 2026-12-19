// =====================================================================
//  MILWAUKEE ROAD - HYAK, WASH. SUBSTATION No. 25 (built 1917-19, last used 1971)
//  Coast Division electrification at the summit of Snoqualmie Pass, just east of the
//  Snoqualmie Tunnel east portal. 100,000 V AC in, 3,000 V DC out to the trolley through
//  General Electric motor-generator sets (three-unit station, two units installed, 1919).
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE KIT MODEL - stand-alone, no libraries.
//
//  KNOWN
//   - 1919 Journal of Electricity ("Railway Electrification in Washington", 1 Apr 1919):
//     all eight Coast Division substations are brick, T-shaped, a 50 x 84 ft high-tension
//     room in the rear and a 40 x 60 ft motor-generator room in front; roofs flat "with two
//     exceptions ... where the snow fall is heavy" (Hyak and Cle Elum have gabled roofs).
//     Hyak: GE equipment, three-unit station with two units installed.
//   - Photos (railpictures.net 401510 c.1975 and 601775 Feb 1979; Flickr brownlg34 album
//     "HYAK,WA_Substation and Operators houses", 1977-78): red brick, steep gabled roofs,
//     stands SOUTH of the main line a short way east of the tunnel; the tall rear block has
//     its gable to the west with an arched window in the gable; the lower front block has
//     its ridge across the track; a spur with boxcars along the west side; a dense line of
//     wood poles (feeders and 100 kV line) on the track side; chimneys; a small white
//     shed-roofed entry at the base of the west gable.
//   - Its GE twin at Cle Elum (MPL Milwaukee Road Archives MRN_08066_001, c.1920) shows the
//     detail language used here: pilasters and recessed brick panels, corbelled belt
//     courses, tall steel multi-pane windows, big wood double doors, an oculus and a hooded
//     high-tension line entrance high on a gable, a steel feeder frame on a gable end.
//   - "No. 25" follows the numbering 21 Taunton ... 24 Cle Elum, 25 Hyak (order in the 1919
//     article). No source found that prints "25" for Hyak - TO CONFIRM.
//
//  ESTIMATE (flag - check against photos or ICC valuation drawings)
//   - Which room is which, and that the 84 ft room runs along the track.
//   - Wall heights (rear 27 ft, front 22 ft to the plate) and roof pitch (0.6 rise per ft,
//     about 7 in 12; overall height about 42 ft, as the NRHP gives 40 ft for Cle Elum).
//   - Window count, sizes and places; the big door; the hood on the east gable; the
//     arched window size; chimneys; the roof ventilator; the porch.
//   - Brick colour, trim colours. Spur and pole places.
//
//  Units: the model is drawn in FEET and scaled by 304.8 / SCALE to mm.
//  x along the track, x = 0 is the WEST end; y = 0 is the rear (south) wall,
//  the main track side is +y (north). z = 0 is grade.
//
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87)
//  PART : "all"      everything in place (renders, checking) - not for printing
//         "walls"    brick shell with floor, windows, doors, pilasters (print upright)
//         "roof_ht"  rear (high-tension room) roof (print upside down)
//         "roof_mg"  front (motor-generator room) roof (print upside down)
//         "details"  chimneys, roof ventilator, line-entrance hood, porch, feeder frame
//         "hframe"   wood H-frame for the 100 kV line (print flat, make 2)
//         "pole"     wood feeder pole with three crossarms (print flat, make 5)
//         interior (9 Dec 2026), each printed on its own:
//         "mgset" (make 2), "transformer" (make 3), "breaker" (make 6), "switchboard" (operating board,
//         gallery and stair, 1), "crane" (bridge crane, 1), "runway" (crane runway beam, make 2),
//         "busframe" (100 kV bus structure, on its side, 1)
//  INTERIOR / ROOF: true/false - equipment and roofs in PART "all" (ROOF=false for cutaways)
//  TILE : [i, j] cuts the chosen part into bed-sized pieces (BED mm square); [-1,-1] = whole.
//         The console echoes how many tiles a part needs.
//  PAINT: "" draws everything; a paint name draws only that colour (Blender script).
// =====================================================================
SCALE = 29;
PART  = "all";
PAINT = "";
TILE  = [-1, -1];
BED   = 240;          // printer bed, mm (pieces are cut to this square)

S = 304.8 / SCALE;    // mm per foot

// ---- colours (estimates) ----
COL_BRICK = "#9A4B35";   // red pressed brick (photos)
COL_TRIM  = "#6E5A4A";   // brick corbels read darker in photos; concrete sills set below
COL_STONE = "#B0A898";   // concrete sills, caps and water table
COL_SASH  = "#3B3D3C";   // dark steel sash
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_DOOR  = "#5B4128";
COL_ROOF  = "#4A4744";   // dark composition / tar roofing
COL_STEEL = "#555B5E";
COL_WOOD  = "#6B5B4A";   // creosoted poles
COL_WHITE = "#D9D6CC";   // painted wood entry
COL_FOUND = "#A8A398";
COL_RAIL  = "#5A4A3E";
PAINTS = [["brick", COL_BRICK], ["trim", COL_TRIM], ["stone", COL_STONE], ["sash", COL_SASH],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["roof", COL_ROOF], ["steel", COL_STEEL],
          ["wood", COL_WOOD], ["white", COL_WHITE], ["foundation", COL_FOUND], ["rail", COL_RAIL],
          ["machine", "#3F4A45"], ["tank", "#5C6360"], ["slate", "#2B2B2D"], ["concrete", "#9C978C"],
          ["crane", "#7A6A2E"], ["copper", "#9A6A44"]];   // interior colours (estimates)
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

$fn = 32;

// ---- plan (feet) ----
WT   = 1.5;                       // brick wall (1 ft 6 in, estimate; >= 2 mm in HO)
// rear: high-tension room 84 x 50, ridge along the track, gables west and east
HX0 = 0;  HL = 84; HY0 = 0;  HW = 50; HPL = 27; HR = 0.6;    // ridge 27 + 0.6*25 = 42 ft
// front: motor-generator room 40 x 60, ridge across the track, gable to the track
MX0 = 22; ML = 40; MY0 = 50; MW = 60; MPL = 23; MR = 0.6;    // ridge 23 + 0.6*20 = 35 ft
OV  = 1.5;                        // eave and rake overhang
RT  = 0.8;                        // roof thickness
FLOOR_T = 1.0;                    // printed floor / base slab
TRACK_Y = MY0 + MW + 22;          // main track centre (estimate)

H_RIDGE = HPL + HR * HW / 2;
M_RIDGE = MPL + MR * ML / 2;

// ---------------------------------------------------------------------
// face placement: child drawn in local x (along wall) / y (up), local +z = outward
// face 0 south (y = y0), 1 north (y = y1), 2 west (x = x0), 3 east (x = x1)
module at(face, u, B) {
    x0 = B[0]; x1 = B[0] + B[1]; y0 = B[2]; y1 = B[2] + B[3];
    if (face == 0) translate([u, y0, 0]) rotate([90, 0, 0]) children();
    if (face == 1) translate([u, y1, 0]) rotate([90, 0, 180]) children();
    if (face == 2) translate([x0, u, 0]) rotate([90, 0, -90]) children();
    if (face == 3) translate([x1, u, 0]) rotate([90, 0, 90]) children();
}
HB = [HX0, HL, HY0, HW];
MB = [MX0, ML, MY0, MW];

// ---- solids ----
// gabled prism: footprint x0..x0+l, y0..y0+w, walls to plate, ridge along x (ax 0) or y (ax 1)
module gable_solid(x0, l, y0, w, plate, rise, ax, z0 = 0) {
    span = ax == 0 ? w : l;
    if (ax == 0) translate([x0, y0, 0]) rotate([90, 0, 90]) linear_extrude(l)
        polygon([[0, z0], [w, z0], [w, plate], [w / 2, plate + rise * w / 2], [0, plate]]);
    else translate([x0, y0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(w)
        polygon([[0, z0], [l, z0], [l, plate], [l / 2, plate + rise * l / 2], [0, plate]]);
}
// roof shell, vertical thickness RT, with overhangs
module roof_shell(x0, l, y0, w, plate, rise, ax) {
    span = ax == 0 ? w : l;
    e = plate - OV * rise;                       // eave line drops with the overhang
    tri = [[-OV, e], [span + OV, e], [span / 2, plate + rise * span / 2]];
    if (ax == 0) translate([x0 - OV, y0, 0]) rotate([90, 0, 90]) linear_extrude(l + 2 * OV)
        difference() { polygon(tri); translate([0, -RT]) polygon(tri); }
    else translate([x0, y0 - OV, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(w + 2 * OV)
        difference() { polygon(tri); translate([0, -RT]) polygon(tri); }
}

// ---- openings and wall detail (local face coordinates, feet) ----
module win_cut(w, h, sill, d = 0.6) translate([-w / 2, sill, -d]) cube([w, h, d + 0.2]);
module win_fill(w, h, sill, d = 0.6, nx = 4, ny = 6) translate([-w / 2, sill, -d]) {
    paint("glass") translate([0, 0, -0.05]) cube([w, h, 0.15]);
    paint("sash") {
        for (i = [0 : nx]) translate([i * w / nx - 0.09, 0, 0]) cube([0.18, h, 0.3]);
        for (j = [0 : ny]) translate([0, j * h / ny - 0.09, 0]) cube([w, 0.18, 0.3]);
    }
    paint("stone") translate([-0.4, -0.5, 0]) cube([w + 0.8, 0.5, d + 0.4]);    // concrete sill
}
module arch_cut(w, h, sill, d = 0.6) translate([0, sill, -d]) {
    translate([-w / 2, 0, 0]) cube([w, h - w / 2, d + 0.2]);
    translate([0, h - w / 2, 0]) cylinder(r = w / 2, h = d + 0.2);
}
module arch_fill(w, h, sill, d = 0.6) translate([0, sill, -d]) {
    paint("glass") translate([0, 0, -0.05]) intersection() { translate([-w / 2, 0, 0]) cube([w, h, 0.15]);
        union() { translate([-w / 2, 0, 0]) cube([w, h - w / 2, 0.15]); translate([0, h - w / 2, 0]) cylinder(r = w / 2, h = 0.15); } }
    paint("sash") intersection() {
        union() { translate([-w / 2, 0, 0]) cube([w, h - w / 2, 0.3]); translate([0, h - w / 2, 0]) cylinder(r = w / 2, h = 0.3); }
        union() { for (i = [-1 : 1]) translate([i * w / 4 - 0.09, 0, 0]) cube([0.18, h, 0.3]);
                  for (j = [0 : 7]) translate([-w / 2, j * h / 8 - 0.09, 0]) cube([w, 0.18, 0.3]); }
    }
    paint("brick") translate([0, h - w / 2, d - 0.2]) difference() {            // brick arch ring
        cylinder(r = w / 2 + 0.9, h = 0.5); cylinder(r = w / 2, h = 1); translate([-w, -w - 1, -1]) cube([2 * w, w + 1, 3]); }
}
module door_cut(w, h, d = 0.6) translate([-w / 2, FLOOR_T, -d]) cube([w, h, d + 0.2]);
module door_fill(w, h, d = 0.6) translate([-w / 2, FLOOR_T, -d]) {
    paint("doors") cube([w, h, 0.25]);
    paint("glass") for (k = [0, 1]) translate([k * w / 2 + 0.6, h - 3.2, 0.2]) cube([w / 2 - 1.2, 2.6, 0.1]);
    paint("sash") for (k = [0, 1]) for (i = [1 : 2]) translate([k * w / 2 + 0.6 + i * (w / 2 - 1.2) / 3, h - 3.2, 0.2]) cube([0.15, 2.6, 0.2]);
    paint("trim") { translate([w / 2 - 0.1, 0, 0]) cube([0.2, h, 0.4]);                       // meeting stile
        for (k = [0, 1]) hull() { translate([k * w / 2 + 0.3, 0.3, 0.25]) cube([0.3, 0.3, 0.1]);   // Z braces
                                   translate([k * w / 2 + w / 2 - 0.6, h - 3.6, 0.25]) cube([0.3, 0.3, 0.1]); } }
    paint("stone") translate([-0.6, h, 0]) cube([w + 1.2, 0.9, d + 0.3]);           // lintel
}
module oculus_cut(r, z, d = 0.5) translate([0, z, -d]) cylinder(r = r, h = d + 0.2);
module oculus_fill(r, z, d = 0.5) translate([0, z, -d]) {
    paint("trim") difference() { cylinder(r = r, h = d); cylinder(r = r - 0.6, h = d + 1); }
    paint("brick") translate([0, 0, -0.05]) cylinder(r = r - 0.6, h = 0.25);                                     // blind brick round
}
// pilaster strip, proud of the wall
module pilaster(z0, z1, w = 2, d = 0.5) paint("brick") translate([-w / 2, z0, 0]) cube([w, z1 - z0, d]);
module panel_band(len, z, h = 0.7, d = 0.35) paint("trim") translate([-len / 2, z, 0]) cube([len, h, d]);

// window and door schedule: [face, u, kind, w, h, sill]  kind 0 window, 1 arched, 2 door, 3 oculus
// rear block (HT room)
H_OPEN = concat(
    [for (i = [0 : 5]) [0, HX0 + 7 + i * 14, 0, 7, 13, 4]],              // south: 6 tall lower windows
    [for (i = [0 : 5]) [0, HX0 + 7 + i * 14, 0, 7, 5, 19.5]],            // south: 6 upper windows
    [[1, 7, 0, 7, 13, 4], [1, 15.5, 0, 5, 13, 4], [1, 72, 0, 7, 13, 4],  // north, outside the front block
     [1, 7, 0, 7, 5, 19.5], [1, 77, 0, 7, 5, 19.5]],
    [[2, 13, 0, 7, 13, 4], [2, 37, 0, 7, 13, 4], [2, 25, 1, 8, 9, 28.5]],   // west: 2 tall + arched in gable
    [[3, 13, 0, 7, 13, 4], [3, 37, 0, 7, 13, 4], [3, 25, 3, 2.6, 0, 33]]   // east: 2 tall + oculus
);
// front block (MG room)
M_OPEN = concat(
    [[2, 62, 0, 7, 11, 4], [2, 76, 2, 12, 14, 0], [2, 91, 0, 7, 11, 4], [2, 103, 0, 7, 11, 4]],   // west, door to the spur
    [for (y = [62, 76, 91, 103]) [2, y, 0, 6, 3.5, 17]],                                                // west upper
    [for (y = [62, 76, 91, 103]) [3, y, 0, 7, 11, 4]], [for (y = [62, 76, 91, 103]) [3, y, 0, 6, 3.5, 17]],
    [[1, MX0 + 11, 0, 7, 11, 4], [1, MX0 + 29, 0, 7, 11, 4], [1, MX0 + 11, 0, 6, 3.5, 17], [1, MX0 + 29, 0, 6, 3.5, 17], [1, MX0 + 20, 1, 7, 8, 23.5]]
);

module cutters(L, B) for (o = L) at(o[0], o[1], B) {
    if (o[2] == 0) win_cut(o[3], o[4], o[5]);
    if (o[2] == 1) arch_cut(o[3], o[4], o[5]);
    if (o[2] == 2) door_cut(o[3], o[4]);
    if (o[2] == 3) oculus_cut(o[3], o[5]);
}
module fills(L, B) for (o = L) at(o[0], o[1], B) {
    if (o[2] == 0) win_fill(o[3], o[4], o[5], 0.6, o[3] > 6 ? 4 : 3, o[4] > 8 ? 8 : 3);
    if (o[2] == 1) arch_fill(o[3], o[4], o[5]);
    if (o[2] == 2) door_fill(o[3], o[4]);
    if (o[2] == 3) oculus_fill(o[3], o[5]);
}

// ---- walls ----
module wall_mass() {
    // brick stops under the roof boards (the roof shell sits on top)
    gable_solid(HX0, HL, HY0, HW, HPL - RT - 0.05, HR, 0);
    gable_solid(MX0, ML, MY0 - 0.01, MW, MPL - RT - 0.05, MR, 1);
}
module wall_void() {
    translate([HX0 + WT, HY0 + WT, FLOOR_T]) cube([HL - 2 * WT, HW - 2 * WT, 200]);
    translate([MX0 + WT, HY0 + WT, FLOOR_T]) cube([ML - 2 * WT, MY0 + MW - WT - HY0 - WT, 200]);
}
module walls() {
    // keep the gable triangles as solid wall thickness only, cut the voids up through the roof line
    paint("brick") difference() {
        wall_mass();
        // hollow inside, open at the top (the roofs lift off to show the interior)
        wall_void();
        cutters(H_OPEN, HB);
        cutters(M_OPEN, MB);
    }
    fills(H_OPEN, HB);
    fills(M_OPEN, MB);
    // pilasters at corners and between bays, corbelled belt courses
    for (i = [0 : 6]) at(0, HX0 + 0.75 + i * (HL - 1.5) / 6, HB) pilaster(0.5, HPL - 1.5, i == 0 || i == 6 ? 2.6 : 2);
    for (u = [0.75, 13, 21.25]) at(1, u, HB) pilaster(0.5, HPL - 1.5);
    for (u = [62.75, 71, 83.25]) at(1, u, HB) pilaster(0.5, HPL - 1.5);
    for (u = [0.75, 25, 49.25]) { at(2, u, HB) pilaster(0.5, HPL - 1.5); at(3, u, HB) pilaster(0.5, HPL - 1.5); }
    for (u = [55, 69, 84, 97, 109.25]) { at(2, u, MB) pilaster(0.5, MPL - 1.5); at(3, u, MB) pilaster(0.5, MPL - 1.5); }
    for (u = [MX0 + 0.75, MX0 + 20, MX0 + ML - 0.75]) at(1, u, MB) pilaster(0.5, MPL - 1.5);
    // belt course over the lower windows and corbel under the eaves
    module hbands(len) { panel_band(len, 18, 0.7, 0.7); panel_band(len, HPL - 1.6, 0.5, 0.6); panel_band(len + 0.6, HPL - 1.1, 0.5, 0.9); }
    at(0, HX0 + HL / 2, HB) hbands(HL + 0.6);
    for (f = [2, 3]) at(f, HY0 + HW / 2, HB) hbands(HW + 0.6);
    // north wall: only the two pieces outside the front block (inside it the wall is open)
    at(1, (HX0 + MX0) / 2 - 0.15, HB) hbands(MX0 - HX0 + 0.3);
    at(1, (MX0 + ML + HX0 + HL) / 2 + 0.15, HB) hbands(HX0 + HL - MX0 - ML + 0.3);
    for (f = [1, 2, 3]) {
        len = f == 1 ? ML : MW; mid = f == 1 ? MX0 + ML / 2 : MY0 + MW / 2;
        at(f, mid, MB) { panel_band(len + 0.6, 15.8, 0.7, 0.7); panel_band(len + 0.6, MPL - 1.6, 0.5, 0.6); panel_band(len + 1.2, MPL - 1.1, 0.5, 0.9); }
    }
    // concrete water table / foundation showing above grade
    paint("foundation") { translate([HX0 - 0.3, HY0 - 0.3, 0]) cube([HL + 0.6, HW + 0.6, 0.6]);
                          translate([MX0 - 0.3, MY0, 0]) cube([ML + 0.6, MW + 0.3, 0.6]); }
}

// ---- roofs ----
module roof_ht() paint("roof") roof_shell(HX0, HL, HY0, HW, HPL, HR, 0);
module roof_mg() paint("roof") difference() {
    // runs south into the rear roof and stops where it meets it (valley)
    roof_shell(MX0, ML, MY0 - 14, MW + 14, MPL, MR, 1);
    gable_solid(HX0 - OV - 1, HL + 2 * OV + 2, HY0 - OV, HW + 2 * OV, HPL - OV * HR, HR, 0, -1);
    translate([MX0 - 10, MY0 - 30, -1]) cube([ML + 20, 30 - OV, 100]);   // nothing south of the rear eave
}

// ---- details ----
// Each detail is drawn once in its own frame, then placed on the model (details) or laid
// out flat for printing (details_print).
H_UNDER = [HX0 - 5, HL + 10, HY0, HW, HPL, HR];       // solid under the rear roof's top surface
module under_ht() gable_solid(HX0 - 5, HL + 10, HY0, HW, HPL, HR, 0, -1);
CH = [[16, 40], [68, 40]];                             // chimney places (estimate)
CH_TOP = H_RIDGE - 1;
// chimney standing on the roof slope (base cut to the slope)
module chimney_at(x, y) difference() {
    union() { paint("brick") translate([x - 1.5, y - 1.5, HPL]) cube([3, 3, CH_TOP - HPL]);
              paint("stone") translate([x - 1.8, y - 1.8, CH_TOP]) cube([3.6, 3.6, 0.6]); }
    under_ht();
}
// louvred ventilator on the rear ridge
VX = 42;
module vent_at() difference() {
    union() {
        paint("trim") translate([VX - 3, HW / 2 - 3, H_RIDGE - 2]) cube([6, 6, 5.5]);
        paint("sash") for (k = [0 : 3]) translate([VX - 3.05, HW / 2 - 3.05, H_RIDGE + 0.2 + k * 0.9]) cube([6.1, 6.1, 0.25]);
        paint("roof") translate([VX, HW / 2, H_RIDGE + 3.5]) hull() {
            translate([-4.2, -4.2, 0]) cube([8.4, 8.4, 0.3]); translate([-0.3, -4.2, 2.2]) cube([0.6, 8.4, 0.3]); }
    }
    under_ht();
}
// line-entrance hood (local: back on z = 0, x across, y up)
module hood_local() {
    paint("roof") hull() { translate([-8, 5.5, 0]) cube([16, 0.4, 0.2]); translate([-8, 0.2, 4.5]) cube([16, 0.3, 0.3]); }
    paint("roof") for (s = [-1, 1]) translate([s * 8 - 0.15, 0, 0]) hull() { translate([0, 5.6, 0]) cube([0.3, 0.1, 0.2]); cube([0.3, 0.1, 4.7]); }
    paint("white") for (i = [-1 : 1]) translate([i * 5, 1.2, 0]) cylinder(r = 0.45, h = 3.8);   // wall bushings
}
// small white shed-roofed entry (local)
module porch_local() {
    paint("white") translate([-3.5, 0.5, 0]) cube([7, 9, 6]);
    paint("doors") translate([-1.5, 1, 6]) cube([3, 7, 0.15]);
    paint("roof") hull() { translate([-4.5, 9.6, 0]) cube([9, 0.3, 0.2]); translate([-4.5, 8.4, 7]) cube([9, 0.3, 0.2]); }
}
// steel DC feeder frame (local)
module frame_local() paint("steel") {
    for (s = [-1, 1]) translate([s * 9 - 0.3, -6, 0]) cube([0.6, 12, 0.8]);                 // two posts
    for (k = [0 : 2]) translate([-11, -4 + k * 4, 0]) cube([22, 0.5, 2.7]);                 // three crossarms
    for (k = [0 : 2], i = [-2 : 2]) translate([i * 4.5, -3.2 + k * 4, 2.7]) rotate([-90, 0, 0]) cylinder(r = 0.3, h = 1.2);   // insulators
}
module details() {
    if (ROOF) { for (c = CH) chimney_at(c[0], c[1]); vent_at(); }   // they sit on the roof
    at(3, HW / 2, HB) translate([0, HPL - 4, 0]) hood_local();      // east gable, as on the Cle Elum twin
    at(2, 25, HB) porch_local();                                     // west gable
    at(1, MX0 + ML / 2, MB) translate([0, MPL + 2, 0]) frame_local(); // track gable of the front block
}
// laid out for printing: chimneys upside down (cap on the bed), ventilator upright, the rest back down
module details_print() {
    for (k = [0, 1]) translate([6 + k * 6, 4, CH_TOP + 0.6]) mirror([0, 0, 1]) translate([-CH[k][0], -CH[k][1], 0]) chimney_at(CH[k][0], CH[k][1]);
    translate([24, 5, -(H_RIDGE - 1.8)]) translate([-VX, -HW / 2, 0]) vent_at();          // upright, supports under the ridge notch
    translate([10, 14, 0]) hood_local();
    translate([10, 24, 0]) rotate([0, 0, 0]) porch_local();
    translate([36, 14, 0]) frame_local();
}

// ---- poles (wood): 100 kV H-frames west of the building, DC feeder poles along the track ----
module wood_pole(h, arm = 8, nar = 1) paint("wood") {
    cylinder(r = 0.5, h = h);
    for (k = [0 : nar - 1]) translate([-arm / 2, -0.25, h - 1.5 - k * 2.5]) cube([arm, 0.5, 0.5]);
}
module hframe() {                      // local: legs along x at +-6 ft
    for (s = [-1, 1]) translate([0, s * 6, 0]) paint("wood") cylinder(r = 0.55, h = 45);
    paint("wood") translate([-0.4, -9, 40]) cube([0.8, 18, 0.9]);
    paint("wood") for (s = [-1, 1]) hull() { translate([0, s * 6, 30]) sphere(0.3); translate([0, -s * 6, 39.5]) sphere(0.3); }
    paint("white") for (i = [-1 : 1]) translate([0, i * 6.5, 37.5]) cylinder(r = 0.5, h = 2.5);
}
HF_X = [-18, -45];
FP_X = [-10, 20, 50, 80, 110];
module poles() {
    for (x = HF_X) translate([x, HW / 2, 0]) hframe();             // bring the 100 kV line in
    for (x = FP_X) translate([x, TRACK_Y - 14, 0]) wood_pole(38, 10, 3);   // feeder line along the track
}
// printed one at a time, lying on their sides: "hframe" (make 2) and "pole" (make 5)
module hframe_print() translate([0, 0, 0.55]) rotate([0, 90, 0]) mirror([0, 0, 1]) translate([0, 0, -45]) hframe();
module pole_print() translate([0, 0, 0.5]) rotate([0, 90, 0]) mirror([0, 0, 1]) translate([0, 0, -38]) rotate([0, 0, 90]) wood_pole(38, 10, 3);

// =====================================================================
// ---- INTERIOR (added 9 Dec 2026) ----
// Equipment from the 1918 Electric Railway Journal and 1919 Journal of Electricity articles:
// one oil-insulated, air-cooled transformer bank (2,500 kVA) per motor-generator set, a 3-pole
// type GA oil circuit breaker for each transformer and on the incoming line, motor-generator
// sets of a 14-pole 2,300 V synchronous motor driving two 1,000 kW, 1,500 V DC generators in
// series with direct-connected exciters, feeder breakers, and all breakers controlled "from a
// gallery above the operating board". Hyak: three-unit station, two sets installed (1919).
// ESTIMATE: every size and place below (no interior photo or plan found). Each piece is
// drawn at its own origin, placed by interior(), and printed by PART name.
// =====================================================================
COL_MACH  = "#3F4A45";   // GE machinery dark green-gray
COL_TANK  = "#5C6360";   // transformer and breaker tanks
COL_SLATE = "#2B2B2D";   // switchboard panels (black slate / marble)
COL_CONC  = "#9C978C";   // concrete floor and machine foundations
COL_CRANE = "#7A6A2E";   // crane (dull yellow)
COL_COPPER= "#9A6A44";
PAINTS_IN = [["machine", COL_MACH], ["tank", COL_TANK], ["slate", COL_SLATE], ["concrete", COL_CONC],
             ["crane", COL_CRANE], ["copper", COL_COPPER]];
INTERIOR = true;      // draw the equipment in PART "all"
ROOF     = true;      // false leaves the roofs off in PART "all" (cutaway renders)

// motor-generator set: axis along +y; exciter, generator, motor, generator, exciter (29 ft)
MG_AXIS = 6.5;
module mgset() {
    paint("concrete") translate([-5, 0, 0]) cube([10, 29, 1.5]);
    paint("machine") {
        segs = [[3, 1.3], [1.5, 0], [5, 3.6], [1.5, 0], [7, 5], [1.5, 0], [5, 3.6], [1.5, 0], [3, 1.3]];
        for (i = [0 : len(segs) - 1]) {
            y = [for (k = [0 : i]) segs[k][0]];
            y0 = (i == 0 ? 0 : sum_to(segs, i)); L = segs[i][0]; r = segs[i][1];
            if (r > 0) translate([0, y0, MG_AXIS]) rotate([-90, 0, 0]) cylinder(r = r, h = L, $fn = 40);
            if (r > 0 && r < 1.4) translate([-r * 0.6, y0 + 0.3, 1.45]) cube([r * 1.2, L - 0.6, MG_AXIS - 1.45]);   // exciter foot
            else translate([-1.6, y0 - 0.05, 1.45]) cube([3.2, L + 0.1, MG_AXIS - 1.5 + 0.85]);           // bearing pedestal
            if (r > 1.4) translate([-r * 0.8, y0 + 0.3, 1.5]) cube([r * 1.6, L - 0.6, MG_AXIS - 1.5 - r * 0.6]);  // frame feet
        }
        translate([0, 0, MG_AXIS]) rotate([-90, 0, 0]) cylinder(r = 0.45, h = 29);       // shaft
    }
    paint("copper") for (yy = [5.6, 20.4]) translate([0, yy, MG_AXIS]) rotate([-90, 0, 0]) cylinder(r = 2.4, h = 0.6, $fn = 30);   // commutators
}
function sum_to(v, n) = n <= 0 ? 0 : v[n - 1][0] + sum_to(v, n - 1);
module mgfoundation() paint("concrete") translate([-5, 0, 0]) cube([10, 29, 1.5]);   // the unfilled third unit

// 2,500 kVA oil transformer with tubular radiators
module transformer() {
    paint("concrete") translate([-4.5, -3.5, 0]) cube([9, 7, 0.6]);
    paint("tank") {
        translate([-3.5, -2.5, 0.6]) cube([7, 5, 10]);
        translate([-3.8, -2.8, 10.6]) cube([7.6, 5.6, 0.5]);
        for (x = [-3 : 1 : 3]) for (s = [-1, 1]) translate([x, s * 2.7, 1.2]) cylinder(r = 0.28, h = 8.8, $fn = 10);   // radiator tubes
        for (y = [-2 : 1 : 2]) for (s = [-1, 1]) translate([s * 3.7, y, 1.2]) cylinder(r = 0.28, h = 8.8, $fn = 10);
    }
    paint("white") {
        for (x = [-2.2, 0, 2.2]) translate([x, -1, 11.1]) cylinder(r = 0.45, h = 3.2, $fn = 16);   // 100 kV bushings
        for (x = [-1.5, 0, 1.5]) translate([x, 1.4, 11.1]) cylinder(r = 0.3, h = 1.4, $fn = 12);   // 2,300 V bushings
    }
}
// 3-pole type GA oil circuit breaker: three tanks under a steel frame
module breaker() {
    paint("steel") {
        for (x = [-3, 3], y = [-1.6, 1.6]) translate([x - 0.2, y - 0.2, 0]) cube([0.4, 0.4, 9]);
        translate([-3.2, -1.8, 8.6]) cube([6.4, 3.6, 0.5]);
        translate([2.4, 1.7, 4]) cube([1.2, 0.8, 2.5]);                                     // operating mechanism, on a post
    }
    paint("tank") for (x = [-2, 0, 2]) translate([x, 0, 2]) cylinder(r = 0.85, h = 6.7, $fn = 24);
    paint("white") for (x = [-2, 0, 2], d = [-0.4, 0.4]) translate([x + d, 0, 9.1]) cylinder(r = 0.25, h = 2.2, $fn = 10);
}
// operating board with the control gallery above (board faces +y); stair at the east end
SB_L = 32;
module switchboard() {
    paint("slate") translate([0, 0, 0]) cube([SB_L, 0.4, 7.5]);                              // panels
    paint("steel") {
        translate([0, -0.2, 7.5]) cube([SB_L, 0.6, 3.5]);                                   // frame to the gallery
        for (x = [0 : 2 : SB_L]) translate([x - 0.06, 0.4, 0]) cube([0.12, 0.1, 7.5]);      // panel joints
        translate([0, 0.4, 2.6]) cube([SB_L, 1.6, 0.4]);                                    // bench board
        translate([0, -6, 11]) cube([SB_L, 6.6, 0.5]);                                     // gallery deck
        for (x = [0 : 8 : SB_L]) translate([x == SB_L ? x - 0.4 : x, -6, 0]) cube([0.4, 0.4, 11]);   // gallery posts
        translate([0, 0.2, 14]) cube([SB_L, 0.2, 0.2]);                                    // railing
        for (x = [0 : 4 : SB_L]) translate([x == SB_L ? x - 0.2 : x, 0.2, 11.5]) cube([0.2, 0.2, 2.7]);
    }
    paint("white") for (x = [1 : 2 : SB_L - 1], z = [5.2, 6.4]) translate([x, 0.4, z]) rotate([-90, 0, 0]) cylinder(r = 0.35, h = 0.15, $fn = 14);   // meters
    paint("steel") for (i = [0 : 10]) translate([SB_L - 0.1, -6.1 - i * 1.0, 0]) cube([3.1, 1.1, 11.2 - i * 1.0]);   // stair down from the gallery (east end)
}
// traveling bridge crane spanning the motor-generator room (x), with runway beams (make 2)
CR_SPAN = ML - 2 * WT;
module crane() paint("crane") {
    for (s = [-1, 1]) translate([0, s * 2.5 - 0.4, 0]) cube([CR_SPAN, 0.8, 2.5]);           // two girders
    for (x = [0, CR_SPAN - 1.2]) translate([x, -4, -0.8]) cube([1.2, 8, 3.3]);               // end trucks
    translate([CR_SPAN / 2 - 2.5, -3, 2.5]) cube([5, 6, 2]);                                 // trolley
    translate([CR_SPAN / 2 - 0.1, -0.1, -6]) cube([0.2, 0.2, 8.5]);                          // hook ropes
    translate([CR_SPAN / 2 - 0.6, -0.6, -7]) cube([1.2, 1.2, 1.2]);                          // hook block
}
RW_L = MW - 4;
module runway() paint("crane") {
    translate([0, 0, 0]) cube([1.2, RW_L, 1.2]);
    for (y = [0 : 9 : RW_L - 1]) translate([0, y, -2]) hull() { cube([1.2, 0.8, 2]); translate([0, 0, 1.9]) cube([0.2, 0.8, 0.1]); }   // wall brackets
}
// high-tension bus structure: posts, a girder and three 100 kV buses on insulators
BUS_L = 66;
module busframe() {
    paint("steel") {
        for (x = [0 : 11 : BUS_L]) translate([x - 0.25, -0.25, 0]) cube([0.5, 0.5, 18]);
        translate([0, -1.8, 18]) cube([BUS_L, 3.6, 0.8]);
    }
    paint("white") for (x = [0 : 11 : BUS_L], y = [-1.3, 0, 1.3]) translate([x, y, 18.8]) cylinder(r = 0.3, h = 1.6, $fn = 10);
    paint("copper") for (y = [-1.3, 0, 1.3]) translate([0, y, 20.4]) rotate([0, 90, 0]) cylinder(r = 0.18, h = BUS_L, $fn = 8);
}
// placement in the building (estimate): sets in the front room, gear in the rear room
MG_X = [MX0 + 7.5, MX0 + 19, MX0 + 30.5];
module interior() {
    paint("concrete") {                                                                    // floor finish
        translate([HX0 + WT, HY0 + WT, FLOOR_T - 0.02]) cube([HL - 2 * WT, HW - 2 * WT, 0.08]);
        translate([MX0 + WT, HY0 + HW - WT, FLOOR_T - 0.02]) cube([ML - 2 * WT, MW + WT - WT, 0.08]);
    }
    for (i = [0, 1]) translate([MG_X[i], MY0 + 22, FLOOR_T]) mgset();
    translate([MG_X[2], MY0 + 22, FLOOR_T]) mgfoundation();
    for (i = [0 : 2]) translate([8 + i * 10, 9, FLOOR_T]) transformer();                     // three banks, west end
    for (i = [0 : 5]) translate([44 + i * 6.8, 6, FLOOR_T]) breaker();                       // breakers along the south wall
    translate([8, 19, FLOOR_T]) busframe();
    translate([MX0 + (ML - SB_L) / 2 - 1.5, HW - 4, FLOOR_T]) switchboard();                 // faces the machine room
    for (x = [MX0 + WT, MX0 + ML - WT - 1.2]) translate([x, MY0 + 2, MPL - 6]) runway();
    translate([MX0 + WT, MY0 + 36, MPL - 4.8]) crane();
}
// print layouts (feet, before scaling)
module interior_print(p) {
    if (p == "mgset")       mgset();
    if (p == "transformer") transformer();
    if (p == "breaker")     breaker();
    if (p == "switchboard") switchboard();
    if (p == "crane")       translate([0, 0, 7]) crane();
    if (p == "runway")      translate([0, 0, 1.2]) rotate([0, 180, 0]) translate([-1.2, 0, 0]) runway();   // upside down, brackets up
    if (p == "busframe")    translate([0, 0, 1.8]) rotate([90, 0, 0]) busframe();                       // on its side
}
INTERIOR_PARTS = ["mgset", "transformer", "breaker", "switchboard", "crane", "runway", "busframe"];

// ---- spur and main track (rails only, for the scene) ----
module rails() paint("rail") {
    for (s = [-1, 1]) translate([-80, TRACK_Y + s * 2.35 - 0.1, 0]) cube([240, 0.2, 0.5]);
    // spur off the main line, along the west side of the front block, to the big door
    for (s = [-1, 1]) translate([MX0 - 9 + s * 2.35 - 0.1, MY0 + 5, 0]) cube([0.2, TRACK_Y - MY0 - 5, 0.5]);
}

// ---- assembly, scaling and tiling ----
module part_feet() {
    if (PART == "all")     { walls(); if (ROOF) { roof_ht(); roof_mg(); } details(); poles(); rails(); if (INTERIOR) interior(); }
    if (search([PART], INTERIOR_PARTS)[0] != []) interior_print(PART);
    if (PART == "walls")   walls();
    if (PART == "roof_ht") translate([0, 0, H_RIDGE + 0.1]) mirror([0, 0, 1]) roof_ht();   // upside down
    if (PART == "roof_mg") translate([0, 0, M_RIDGE + 0.1]) mirror([0, 0, 1]) roof_mg();
    if (PART == "details") details_print();
    if (PART == "hframe")  hframe_print();
    if (PART == "pole")    pole_print();
}
module scaled() scale([S, S, S]) part_feet();

// bounding boxes (feet) of each print part, for the tile count
function bbox(p) = p == "walls" ? [[HX0 - 1, HY0 - 1], [HX0 + HL + 1, MY0 + MW + 1]]
                 : p == "roof_ht" ? [[HX0 - OV - 0.5, HY0 - OV - 0.5], [HX0 + HL + OV + 0.5, HY0 + HW + OV + 0.5]]
                 : p == "roof_mg" ? [[MX0 - OV - 0.5, HY0 + HW], [MX0 + ML + OV + 0.5, MY0 + MW + OV + 0.5]]
                 : p == "details" ? [[0, -4], [48, 36]]
                 : p == "hframe" ? [[-46, -10], [1, 10]]
                 : p == "pole" ? [[-39, -6], [1, 6]]
                 : p == "mgset" ? [[-5, 0], [5, 29]]
                 : p == "transformer" ? [[-4.5, -3.5], [4.5, 3.5]]
                 : p == "breaker" ? [[-3.5, -2], [3.5, 3]]
                 : p == "switchboard" ? [[0, -17], [35, 2.1]]
                 : p == "crane" ? [[0, -4], [CR_SPAN, 4]]
                 : p == "runway" ? [[-0.1, 0], [1.3, RW_L]]
                 : p == "busframe" ? [[-0.5, -0.5], [BUS_L + 0.5, 21]]
                 : [[-50, -20], [130, TRACK_Y]];
BB = bbox(PART);
NX = ceil((BB[1][0] - BB[0][0]) * S / BED);
NY = ceil((BB[1][1] - BB[0][1]) * S / BED);
echo(str("HYAK SUBSTATION: PART ", PART, " at 1:", SCALE, " is ", round((BB[1][0] - BB[0][0]) * S), " x ",
         round((BB[1][1] - BB[0][1]) * S), " mm; ", NX, " x ", NY, " tiles of ", BED, " mm"));

if (TILE[0] < 0 || PART == "all") scaled();
else intersection() {
    scaled();
    translate([BB[0][0] * S + TILE[0] * BED, BB[0][1] * S + TILE[1] * BED, -1]) cube([BED, BED, 2000]);
}
