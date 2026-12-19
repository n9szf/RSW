// =====================================================================
//  MILWAUKEE ROAD - SPOKANE, WASH. EAST FREIGHT HOUSE AND OFFICE BUILDING (1913-14)
//  C.M.& P.S. Ry. (Chicago, Milwaukee & Puget Sound), Engineering Dept., J.H. Prior,
//  drawings D2599-D2617, March 1913 (MPL Milwaukee Road Drawing Collection, item 7718).
//  On Front Ave. (later Trent Ave., now Spokane Falls Blvd.) from Bernard St. east to
//  Center St., just east of Union Station. Torn down early 1973 for Expo '74; the site is
//  under the First Interstate Center for the Arts / Convention Center (Google Earth 2023).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL.
//
//  KNOWN (from the 1913 drawings; reference only, they are In Copyright)
//   - Office building: two storeys, face brick, stone / cement-block sills, belt and coping,
//     raised corner pavilions with banded brick parapets and segmental-arch caps, six-bay
//     centre with brick pilasters, "CHICAGO, MILWAUKEE & ST. PAUL RY." in bronze letters on a
//     terra cotta panel (front, and the same on the north side). Ground floor = freight room,
//     main hall and stairs; on the track (north) side a trucking passage runs UNDER the second
//     floor, which stands on a steel girder and steel columns (North Elevation D2613).
//     Front bay rhythm about 15 ft 4 in (piers 1'10", windows 8'8"); 90'6" over the six bays.
//   - East freight house: 208'-7 7/8" from the office east line to Center St., 46'-4" deep,
//     one storey, brick, flat roof behind a parapet 17'-9" above the floor on Front Ave.
//     Front Ave. bays: 25'-3" then 26 ft (two door openings each) then 13 ft (one opening),
//     each opening 8'-6" wide with a door and a transom sash ("alternate sash hinged").
//     Track side: steel columns with cross-horizontal folding doors. Bays 27-30 (east end) were
//     fitted as a temporary passenger station and baggage room. Center St. end: door and three
//     round-arched windows (D2605), confirmed by the 1929 Libby photo (EWHS, Spokesman-Review).
//   - 1929 photo: dark red-brown brick, a flat steel canopy along Front Ave. over most of the
//     freight house, awnings on the transom sash, chimney at the east end.
//  ESTIMATE (scaled or guessed; check against the drawings)
//   - Office length 136 ft (scaled from the General Layout), pavilions 20 ft each, centre bays
//     16 ft; storey heights 13.5 / 14 ft, parapet 33.5 ft, pavilion top 35.5, arch top 38 ft
//     above the sidewalk (scaled from D2612 / D2614); trucking passage 11.3 ft clear deep.
//   - All window and door sizes on the office except the front bay widths; second-floor
//     window count on the ends (4 each side), passage back-wall door places.
//   - Freight house floor 1 ft above Front Ave. on both sides (the real track side was a
//     loading level with a basement below); rear wall height 17.5 ft; canopy depth 10 ft.
//   - Colours: brick and stone from the 1929 b/w photo; sash and door colours unknown.
//
//  x along the track, x = 0 WEST end of the office (Bernard St.), x increases EAST.
//  y = 0 Front Ave. face (south, town side), y = 46.3 track side (north).  z = 0 sidewalk.  Feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat, face up:
//    office: "office_front", "office_north", "office_west", "office_east", "passage_wall",
//            "office_floor2", "office_roof", "columns"
//    freight house: "fh_front", "fh_rear", "fh_east", "fh_roof", "canopy"
//    both: "chimneys", "floor"
//    interior: "office_ground_int", "office_upper_int", "fh_int" (floor plates with partitions,
//            posts, stairs, counters, vault, desks, scale offices, elevator; print these INSTEAD of "floor")
//  INTERIOR: 1 = draw the interior in "all" (default), 0 = shell only.
//  CUT: 0 = complete; 1 = roofs off (see the second floor and the freight house);
//       2 = everything cut off at 12.4 ft (see the office ground floor). For views and renders.
//  INTERIOR (9 Dec 2026). From First Floor Plan D2610 and East Freight House plan D2605: office ground
//   floor = main hall (wood floor) with the stair at the west end, clerks' coat closet, public space
//   with the cashier's cage, freight clerks' room (wood floor) with one row of 10 x 10 in. chamfered
//   posts at 15'-4" centres 9.5 ft in front of the passage wall, vault at the east end against the
//   passage wall. Freight house: cement floor, one row of steel columns on the centre line at the bay
//   lines, two scale offices (6'6" x 8'6") with platform scales (6'11" x 9'), elevator 7'0" x 8'2",
//   temporary baggage room (from half of bay 26) and temporary passenger station (bays 28-30) with a
//   vestibule at the Center St. door and a stair well. ESTIMATE: the whole second-floor layout (plan
//   D2611 not online: drawn as a corridor with offices front and back at each bay), desk and bench
//   places, partition heights, freight on the floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
PAINT   = "";
INTERIOR = 1;
CUT     = 0;       // "" draws everything; a paint name draws only that paint (Blender export)

COL_BRICK  = "#7B4332";   // dark red-brown face brick (1929 photo, ESTIMATE of hue)
COL_TRIM   = "#BDB5A3";   // stone / cement-block sills, belt, coping
COL_SASH   = "#3F3B33";
COL_GLASS  = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_DOOR   = "#5B4A39";
COL_FOUND  = "#A8A398";
COL_ROOF   = "#3B3936";
COL_IRON   = "#33312F";
COL_SIGN   = "#C9B48A";   // terra cotta panel
COL_LETTER = "#5A4424";   // bronze letters
COL_PLAT   = "#8E8A84";
COL_FLOOR  = "#8A6A48";   // wood floors
COL_PLAST  = "#D9D2C0";   // plaster partitions
COL_FURN   = "#5A3E2A";   // desks, counters, benches, crates
PAINTS = [["brick", COL_BRICK], ["trim", COL_TRIM], ["sash", COL_SASH], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["roof", COL_ROOF], ["iron", COL_IRON],
          ["sign", COL_SIGN], ["letters", COL_LETTER], ["chimney", COL_BRICK], ["platform", COL_PLAT],
          ["floor", COL_FLOOR], ["plaster", COL_PLAST], ["furniture", COL_FURN]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }
function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();
module box(x, y, z, l, w, h) translate([x, y, z]) cube([l, w, h]);    // in feet, inside FT()

// ---- main sizes -----------------------------------------------------------------------------
T    = 1.0;          // brick wall thickness
D    = 46.3;         // depth, Front Ave. face to track face
LO   = 136;          // office length (ESTIMATE, scaled)
LF   = 208.7;        // freight house length (drawing: 208'-7 7/8")
X1   = LO + LF;      // Center St. end
FL   = 1.0;          // floor above the sidewalk
GZ   = 12.5;         // underside of the girder / second floor over the trucking passage
RF   = 28;           // office roof line (cornice)
PAR  = 33.5;         // office parapet top
PAV  = 35.5;         // pavilion parapet top
ARC  = 38;           // top of the pavilion arch caps
PVW  = 20;           // pavilion width
BAY  = (LO - 2 * PVW) / 6;
PY   = 34;           // trucking-passage back wall, y 34..35
FH   = 18.75;        // freight house front parapet top
FHR  = 17.5;         // freight house rear wall top (ESTIMATE)
FRF  = 16.5;         // freight house roof slab top
COLS = [23, 50.5, 80, 108];                        // passage columns (North Elevation)
FBAYS = [25.2, 26, 26, 26, 26, 26, 13, 13, 13, 14.7];
function fsum(v, n) = n <= 0 ? 0 : v[n - 1] + fsum(v, n - 1);
FB0  = [for (i = [0 : len(FBAYS)]) fsum(FBAYS, i)];  // bay lines from the office east face
CAN  = [1, 164, 10];                                // canopy: u0, length, depth (bays 23 - half of 30)

// ---- wall panel helpers. A panel is drawn flat: u along the wall, v up, w = 0 inner face,
//      w = T outer face; relief stands out past w = T. Placed in the building by side_*(). ----
module side_s(x0) multmatrix([[1, 0, 0, x0], [0, 0, -1, T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();     // Front Ave.
module side_n(x1, yin) multmatrix([[-1, 0, 0, x1], [0, 0, 1, yin], [0, 1, 0, 0], [0, 0, 0, 1]]) children();  // track
module side_e(xin, y0) multmatrix([[0, 0, 1, xin], [1, 0, 0, y0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module side_w(xin, y1) multmatrix([[0, 0, -1, xin], [-1, 0, 0, y1], [0, 1, 0, 0], [0, 0, 0, 1]]) children();

module relief(u, v, l, h, d = 0.3) translate([u, v, T - 0.01]) cube([l, h, d + 0.01]);
module hole(u, v, w, h, arch = 0) {           // u = centre
    translate([u - w / 2, v, -1]) cube([w, h, T + 3]);
    if (arch) translate([u, v + h, -1]) cylinder(r = w / 2, h = T + 3, $fn = 32);
}
// glazed sash in an opening: frame, glass, muntins (cols x rows), stone sill, optional lintel
module sash(u, v, w, h, cols = 2, rows = 2, arch = 0, sill = true, lintel = 0) {
    paint("glass") translate([u - w / 2, v, 0.35]) cube([w, h, 0.1]);
    if (arch) paint("glass") translate([u, v + h, 0.35]) intersection() {
        cylinder(r = w / 2, h = 0.1, $fn = 32); translate([-w, 0, 0]) cube([2 * w, w, 1]); }
    paint("sash") {
        difference() { translate([u - w / 2, v, 0.3]) cube([w, h, 0.35]);
                       translate([u - w / 2 + 0.3, v + 0.3, 0]) cube([w - 0.6, h - 0.6, 1]); }
        for (i = [1 : cols - 1]) translate([u - w / 2 + i * w / cols - 0.1, v, 0.3]) cube([0.2, h, 0.3]);
        for (j = [1 : rows - 1]) translate([u - w / 2, v + j * h / rows - 0.12, 0.3]) cube([w, 0.24, 0.32]);
    }
    if (sill) paint("trim") translate([u - w / 2 - 0.4, v - 0.35, 0]) cube([w + 0.8, 0.35, T + 0.3]);
    if (lintel) paint("trim") translate([u - w / 2 - 0.5, v + h, T - 0.01]) cube([w + 1, lintel, 0.2]);
    if (arch) paint("trim") translate([u, v + h, T - 0.01]) difference() {
        cylinder(r = w / 2 + 0.6, h = 0.2, $fn = 40); translate([0, 0, -1]) cylinder(r = w / 2, h = 2, $fn = 40);
        translate([-w, -w, -1]) cube([2 * w, w, 3]); }
}
// door leaf filling an opening: vertical boards (freight) or panels (office)
module leaf(u, v, w, h, boards = true) paint("doors") difference() {
    translate([u - w / 2, v, 0.15]) cube([w, h, 0.45]);
    if (boards) for (k = [0.5 : 0.5 : w - 0.2]) translate([u - w / 2 + k - 0.03, v + 0.2, 0.5]) cube([0.06, h - 0.4, 1]);
    else for (i = [0, 1], j = [0, 1]) translate([u - w / 2 + 0.4 + i * (w - 0.6) / 2, v + 0.5 + j * (h - 0.8) / 2, 0.5])
        cube([(w - 0.6) / 2 - 0.25, (h - 0.8) / 2 - 0.4, 1]);
}

// ---- office: the upper storey and parapet, shared by the Front Ave. and north faces ---------
ARCR = (6 * 6 + 2.5 * 2.5) / (2 * 2.5);      // arch cap radius: chord 12 ft, rise 2.5 ft
module office_outline(v0) {
    translate([0, v0]) square([LO, PAR - v0]);
    for (c = [PVW / 2, LO - PVW / 2]) {
        translate([c - PVW / 2, v0]) square([PVW, PAV - v0]);
        translate([c, ARC - ARCR]) intersection() { circle(r = ARCR, $fn = 96); translate([-6, ARCR - 2.6]) square([12, 3]); }
    }
    for (k = [1 : 5]) translate([PVW + k * BAY - 0.9, PAR - 0.1]) square([1.8, 0.9]);   // raised blocks over piers
}
module office_upper_detail(north) {
    // pavilions stand 0.4 proud; pilasters between the centre bays
    paint("brick") {
        for (c = [PVW / 2, LO - PVW / 2]) relief(c - PVW / 2, north ? GZ : 0, PVW, PAV - (north ? GZ : 0), 0.4);
        for (k = [1 : 5]) relief(PVW + k * BAY - 1.25, north ? GZ + 1.5 : 1.5, 2.5, RF - 0.5 - (north ? GZ + 1.5 : 1.5), 0.3);
    }
    // banding on the pavilion parapets
    paint("trim") for (c = [PVW / 2, LO - PVW / 2], z = [29.6, 31.2, 32.8]) for (s = [-1, 1])
        translate([c + s * 6.5 - 1.5 + s * 0.5, z, T + 0.39]) cube([4, 0.25, 0.12]);
    paint("trim") {
        relief(-0.3, 13.8, LO + 0.6, 0.6, 0.55);                                  // belt course
        relief(PVW, RF - 0.4, LO - 2 * PVW, 0.7, 0.5);                            // cornice line
        relief(-0.3, RF - 0.2, PVW + 0.3, 0.5, 0.55); relief(LO - PVW, RF - 0.2, PVW + 0.3, 0.5, 0.55);
        translate([PVW, PAR - 0.3, -0.1]) cube([LO - 2 * PVW, 0.4, T + 0.5]);     // coping
        for (k = [1 : 5]) translate([PVW + k * BAY - 1.1, PAR + 0.5, -0.1]) cube([2.2, 0.35, T + 0.5]);
        for (c = [PVW / 2, LO - PVW / 2]) {
            translate([c - PVW / 2 - 0.2, PAV - 0.3, -0.1]) cube([PVW / 2 - 5.6, 0.4, T + 0.7]);
            translate([c + 5.8, PAV - 0.3, -0.1]) cube([PVW / 2 - 5.6, 0.4, T + 0.7]);
            translate([c, ARC - ARCR, -0.1]) linear_extrude(T + 0.7) intersection() {
                difference() { circle(r = ARCR + 0.1, $fn = 96); circle(r = ARCR - 0.35, $fn = 96); }
                translate([-6.2, ARCR - 2.8]) square([12.4, 3.2]); }
        }
    }
    // terra cotta name panel with bronze letters
    paint("sign") relief(38, 29.2, 60, 3.3, 0.12);
    paint("letters") translate([68, 30.85, T + 0.1]) linear_extrude(0.14)
        text("CHICAGO, MILWAUKEE & ST. PAUL RY.", size = 1.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    // second-floor windows: paired in each centre bay and in the pavilions
    for (k = [0 : 5]) for (s = [-1, 1]) sash(PVW + (k + 0.5) * BAY + s * 2.55, 17, 4.3, 7, 2, 2);
    for (c = [PVW / 2, LO - PVW / 2]) for (s = [-1, 1]) sash(c + s * 2.4, 17, 3.6, 7, 2, 2);
}
module office_upper_holes() {
    for (k = [0 : 5]) for (s = [-1, 1]) hole(PVW + (k + 0.5) * BAY + s * 2.55, 17, 4.3, 7);
    for (c = [PVW / 2, LO - PVW / 2]) for (s = [-1, 1]) hole(c + s * 2.4, 17, 3.6, 7);
}

// office Front Ave. wall (u = x)
module office_front() {
    difference() {
        paint("brick") linear_extrude(T) office_outline(0);
        office_upper_holes();
        for (k = [0 : 5]) hole(PVW + (k + 0.5) * BAY, 3.5, 9, 9.5);              // big ground-floor windows
        hole(PVW / 2, FL, 4, 10.7);                                               // entrance
        for (s = [-1, 1]) hole(LO - PVW / 2 + s * 2.4, 4, 3.6, 8.5);
    }
    office_upper_detail(false);
    for (k = [0 : 5]) sash(PVW + (k + 0.5) * BAY, 3.5, 9, 9.5, 2, 3, lintel = 0.5);
    for (s = [-1, 1]) sash(LO - PVW / 2 + s * 2.4, 4, 3.6, 8.5, 2, 2);
    leaf(PVW / 2, FL, 4, 8.8, false);
    paint("glass") translate([PVW / 2 - 2, FL + 9.1, 0.35]) cube([4, 1.6, 0.1]);
    paint("sash") translate([PVW / 2 - 2, FL + 8.8, 0.3]) cube([4, 0.3, 0.35]);
    paint("trim") {                                                               // stone door surround
        for (s = [-1, 1]) relief(PVW / 2 + s * 3.1 - 0.6, FL, 1.2, 11.4, 0.7);
        relief(PVW / 2 - 4.4, FL + 11.4, 8.8, 1.3, 0.85);
        relief(PVW, 3.15, LO - 2 * PVW, 0.35, 0.45);                              // continuous sill band
    }
    paint("foundation") relief(-0.3, 0, LO + 0.6, 1.5, 0.5);                      // water table / base
    paint("iron") for (k = [0 : 5]) relief(PVW + (k + 0.5) * BAY - 0.7, 0.4, 1.4, 0.6, 0.52);   // basement vents
}
// office north wall: upper storey only, standing on the passage girder (u runs east -> west)
module office_north() {
    difference() { paint("brick") linear_extrude(T) office_outline(GZ); office_upper_holes(); }
    office_upper_detail(true);
    paint("iron") relief(-0.2, GZ, LO + 0.4, 1.6, 0.5);                           // steel girder face
}
// office ends (u = y from the inner face of the front wall): 4 windows upstairs; west end
// open to the trucking passage at the ground, east end has a folding door into the freight house
EL = D - 2 * T;                                                                   // 44.3
module office_end(west) {
    difference() {
        paint("brick") linear_extrude(T) union() {
            square([EL, PAR]);
            translate([EL, 0]) square([T, GZ]);                                   // corner column
            square([PVW / 4, PAV]); translate([EL - PVW / 4, 0]) square([PVW / 4, PAV]);
        }
        for (u = [7, 17, 27, 37]) hole(u, 17, 3.6, 7);
        translate([PY + T - T, -1, -1]) cube([EL - PY, GZ + 1, T + 3]);           // passage opening
        if (west) for (u = [8, 20]) hole(u, 4, 3.6, 8.5);
    }
    for (u = [7, 17, 27, 37]) sash(u, 17, 3.6, 7, 2, 2);
    if (west) for (u = [8, 20]) sash(u, 4, 3.6, 8.5, 2, 2);
    if (!west) leaf((PY + EL) / 2, FL - 1, EL - PY, GZ - 0.5);                    // folding doors to the freight house
    paint("trim") { relief(-0.2, 13.8, EL + T + 0.2, 0.6, 0.55); relief(0, RF - 0.2, EL, 0.5, 0.4);
                    translate([0, PAR - 0.3, -0.1]) cube([EL, 0.4, T + 0.5]); }
    paint("foundation") relief(0, 0, PY, 1.5, 0.5);
}
// trucking-passage back wall (faces north; u runs east -> west like office_north)
PWL = LO - 2 * T;
PDOORS = [24, 52, 80, 108];                                                       // ESTIMATE
module passage_wall() {
    difference() { paint("brick") cube([PWL, GZ, T]); for (u = PDOORS) hole(u, FL - 1, 8, 10); }
    for (u = PDOORS) leaf(u, FL - 1, 8, 10);
    paint("iron") for (u = PDOORS) relief(u - 4.3, 10, 8.6, 0.5, 0.15);
}
module office_floor2() paint("brick") difference() {            // ceiling slab over the passage
    box(0, 0, 0, PWL, D - PY - 2 * T, 1);
}
module office_roof() paint("roof") box(0, 0, 0, LO - 2 * T, D - 2 * T, 0.8);
module column() paint("iron") { box(-0.5, -0.5, 0, 1, 1, GZ); box(-0.8, -0.8, 0, 1.6, 1.6, 0.4); box(-0.7, -0.7, GZ - 0.4, 1.4, 1.4, 0.4); }

// ---- freight house -------------------------------------------------------------------------
function fdoors(i) = let (c = (FB0[i] + FB0[i + 1]) / 2) FBAYS[i] >= 20 ? [c - 6.25, c + 6.25] : [c];
FOPEN = [for (i = [0 : len(FBAYS) - 1]) each fdoors(i)];
NSTN = 2;                                                    // east bays with a brick panel (passenger station)
FWIN = [for (i = [len(FBAYS) - NSTN : len(FBAYS) - 1]) each fdoors(i)];
FDOOR = [for (i = [0 : len(FBAYS) - NSTN - 1]) each fdoors(i)];
module fh_front() {
    difference() {
        paint("brick") cube([LF, FH, T]);
        for (u = FDOOR) hole(u, FL, 8.5, 12.5);
        for (u = FWIN) hole(u, 7, 8.5, 6.5);
    }
    for (u = FDOOR) { leaf(u, FL, 8.5, 8.6); sash(u, FL + 8.9, 8.5, 3.6, 4, 1, sill = false);
                      paint("sash") translate([u - 4.25, FL + 8.6, 0.3]) cube([8.5, 0.3, 0.4]); }
    for (u = FWIN) sash(u, 7, 8.5, 6.5, 4, 2);
    paint("iron") for (u = FOPEN) relief(u - 4.6, 13.5, 9.2, 0.5, 0.12);         // steel lintels
    paint("brick") for (i = [1 : len(FBAYS) - 1]) relief(FB0[i] - 1, 1.5, 2, 15.3, 0.3);   // pilasters
    paint("brick") relief(LF - 1.5, 1.5, 1.5, 15.3, 0.3);
    paint("brick") relief(0, 16.6, LF, 0.6, 0.35);                                // corbel band
    paint("trim") translate([0, FH - 0.3, -0.1]) cube([LF, 0.3, T + 0.5]);         // coping
    paint("foundation") relief(0, 0, LF, 1.0, 0.3);
}
// track side: steel columns every 13 ft with folding doors, brick spandrel above (u east -> west)
FRB = LF / 16;
module fh_rear() {
    difference() {
        paint("brick") cube([LF, FHR, T]);
        for (i = [NSTN : 15]) translate([i * FRB + 0.6, FL - 1, -1]) cube([FRB - 1.2, 11.5 - FL + 1, T + 3]);
        for (i = [0 : NSTN - 1]) hole((i + 0.5) * FRB, 5, 5, 6);
    }
    for (i = [NSTN : 15]) leaf((i + 0.5) * FRB, FL - 1, FRB - 1.2, 11.5 - FL + 1);
    for (i = [0 : NSTN - 1]) sash((i + 0.5) * FRB, 5, 5, 6, 2, 2);
    paint("iron") { relief(0, 11.5, LF, 0.9, 0.2); for (i = [NSTN : 16]) relief(i * FRB - 0.6, 0, 1.2, 11.5, 0.25); }
    paint("trim") translate([0, FHR - 0.3, -0.1]) cube([LF, 0.3, T + 0.4]);
}
// Center St. end: door at the Front Ave. corner and three round-arched windows (u = y)
module fh_east() {
    difference() {
        paint("brick") cube([EL, FH, T]);
        hole(5.5, FL, 3.6, 9.5);
        for (u = [17, 27, 37]) hole(u, 4.5, 4.5, 7.5, arch = 1);
    }
    leaf(5.5, FL, 3.6, 7.6, false);
    sash(5.5, FL + 7.9, 3.6, 1.6, 2, 1, sill = false);
    for (u = [17, 27, 37]) { sash(u, 4.5, 4.5, 7.5, 3, 2, arch = 1);
        paint("iron") for (k = [-1.5 : 0.75 : 1.5]) translate([u + k - 0.06, 4.5, T - 0.05]) cube([0.12, 9.2 - abs(k) * 0.3, 0.18]); }
    paint("trim") translate([-T, FH - 0.3, -0.1]) cube([EL + 2 * T, 0.3, T + 0.5]);
    paint("brick") relief(-T, 16.6, EL + 2 * T, 0.6, 0.35);
    paint("foundation") relief(-T, 0, EL + 2 * T, 1.0, 0.3);
}
module fh_roof() paint("roof") box(0, 0, 0, LF - T, D - 2 * T, 0.8);
module canopy() {                                            // flat steel canopy, laid upside down
    paint("iron") { box(0, 0, 0, CAN[1], CAN[2], 0.35); box(0, CAN[2] - 0.15, 0, CAN[1], 0.15, 1.0); }
    paint("iron") for (x = [0.5 : 13 : CAN[1]]) box(x, 0, 0.35, 0.3, CAN[2], 0.4);
}


// ---- interior --------------------------------------------------------------------------------
PH = GZ;                                           // ground-floor partition top (ceiling)
module pwall(x0, y0, x1, y1, z0 = FL, z1 = PH, t = 0.4) paint("plaster")
    hull() { translate([x0 - t / 2, y0 - t / 2, z0]) cube([t, t, z1 - z0]); translate([x1 - t / 2, y1 - t / 2, z0]) cube([t, t, z1 - z0]); }
module desk(x, y, z = FL, r = 0) paint("furniture") translate([x, y, z]) rotate(r) {
    box(-2.5, -1.25, 2.3, 5, 2.5, 0.2); for (s = [-1, 1]) box(s > 0 ? 1.2 : -2.4, -1.15, 0, 1.2, 2.3, 2.3);
    box(-0.7, 1.6, 0, 1.4, 1.3, 1.5); }                                         // chair block
module crate(x, y, l, w, h) paint("furniture") box(x, y, FL, l, w, h);
module office_ground_int() {
    paint("floor") box(T, T, 0, LO - 2 * T, PY - T, FL);
    pwall(15.6, T, 15.6, 9); pwall(15.6, 13, 15.6, 24.6);                        // main hall east wall, door
    pwall(T, 24.6, 9, 24.6); pwall(12.5, 24.6, 26.7, 24.6);                     // hall / coat closet line
    pwall(5, 30, 14, 30); pwall(14, 30, 14, PY);                                // coat closet
    paint("furniture") for (i = [0 : 15]) box(1.2, 9.5 + i * 0.78, FL, 4.4, 0.78, (i + 1) * (GZ + 2 - FL) / 16);  // stair up north
    paint("furniture") { box(26.5, T, FL, 0.6, 19, 3.6); box(15.6, 19.4, FL, 11.5, 0.6, 3.6); }   // counters
    paint("iron") { box(26.7, T, FL + 3.6, 0.1, 19, 3.8); box(15.6, 19.6, FL + 3.6, 11.5, 0.1, 3.8); } // cashier's grille
    paint("plaster") for (k = [0 : 6]) box(PVW + k * BAY - 0.42, 24.1, FL, 0.84, 0.84, PH - FL);   // 10 x 10 posts
    paint("brick") difference() { box(LO - T - 17, PY - 11, FL, 16, 11, 8.5); box(LO - T - 16, PY - 10, FL - 0.1, 14, 9, 8.2); }  // vault
    paint("doors") box(LO - T - 10.5, PY - 11.15, FL, 3, 0.3, 6.8);
    for (x = [32 : 9 : 104], y = [8, 15.5]) desk(x, y);
    for (x = [3, 10]) desk(x + 2, 4);
}
module office_upper_int() {
    z0 = GZ + 2;  z1 = RF - 1;
    paint("floor") box(T, T, GZ + 1, LO - 2 * T, D - 2 * T, 1);
    for (y = [20, 26]) for (k = [0 : 5]) let (a = PVW + k * BAY, c = a + BAY / 2) {  // corridor walls, a door per office
        pwall(a, y, c - 1.6, y, z0, z1); pwall(c + 1.6, y, a + BAY, y, z0, z1); }
    for (k = [0 : 6]) { pwall(PVW + k * BAY, T, PVW + k * BAY, 20, z0, z1); pwall(PVW + k * BAY, 26, PVW + k * BAY, D - T, z0, z1); }
    paint("iron") difference() { box(T + 0.5, 9, z0, 5.2, 13, 3.2); box(T + 0.6, 9.1, z0 - 0.1, 5.0, 12.8, 3.4); }  // stair rail
    for (k = [0 : 5]) let (c = PVW + (k + 0.5) * BAY) { desk(c, 10, z0); desk(c - 3.5, 36, z0, 180); desk(c + 3.5, 36, z0, 180); }
    desk(10, 36, z0, 180);
}
SO = [[21, 15], [68, 15]];                         // scale offices: x from the office east face, y
module fh_int() {
    xs = LO;
    paint("foundation") box(xs, T, 0, LF - T, D - 2 * T, FL);
    paint("iron") for (i = [1 : len(FBAYS) - 1]) box(xs + FB0[i] - 0.4, 22.75, FL, 0.8, 0.8, FRF - 0.8 - FL);
    for (o = SO) {
        paint("furniture") difference() { box(xs + o[0], o[1], FL, 6.5, 8.5, 8); box(xs + o[0] + 0.3, o[1] + 0.3, FL, 5.9, 7.9, 9); }
        paint("glass") box(xs + o[0] + 6.45, o[1] + 1.5, FL + 3.5, 0.1, 5.5, 3);
        paint("iron") box(xs + o[0] + 7.2, o[1] - 0.2, FL, 6.9, 9, 0.15);              // platform scale
        paint("iron") box(xs + o[0] + 6.5, o[1] + 0.5, FL, 0.7, 2, 5);                 // beam box
    }
    paint("iron") difference() { box(xs + 55, 26.3, FL, 7, 8.2, 10); box(xs + 55.2, 26.5, FL - 0.1, 6.6, 7.8, 9.7); box(xs + 55.5, 26, FL, 6, 1, 8); } // elevator
    xb = xs + FB0[5] + 13;  xp = xs + FB0[7];
    pwall(xb, T, xb, 18, FL, FRF - 0.8); pwall(xb, 28, xb, D - T, FL, FRF - 0.8);   // baggage room wall, double door
    pwall(xp, T, xp, 8, FL, FRF - 0.8); pwall(xp, 12, xp, D - T, FL, FRF - 0.8);   // passenger station wall
    pwall(X1 - T - 14.5, T, X1 - T - 14.5, 9, FL, 10); pwall(X1 - T - 14.5, 9, X1 - T - 9, 9, FL, 10);  // vestibule
    paint("iron") difference() { box(X1 - T - 10, 30, FL, 8, 13, 3.5); box(X1 - T - 9.8, 30.2, FL - 0.1, 7.6, 12.6, 4); }  // stair well rail
    paint("furniture") for (x = [xp + 4 : 7 : X1 - T - 17], y = [16, 24]) box(x, y, FL, 5, 1.6, 1.6);   // benches
    paint("furniture") box(xp + 2, 36, FL, 10, 2.5, 3.6);                              // ticket counter
    paint("furniture") for (x = [xb + 3 : 6 : xp - 4]) box(x, 34, FL, 4, 3, 2.5);     // baggage
    // freight on the floor (ESTIMATE): crates and barrels in the 26-ft bays
    for (c = [[10, 5, 6, 4, 4], [40, 6, 4, 4, 3], [90, 8, 8, 5, 3.5], [100, 32, 5, 5, 6], [125, 6, 6, 4, 2.5], [138, 30, 6, 6, 4]])
        crate(xs + c[0], c[1], c[2], c[3], c[4]);
    paint("furniture") for (b = [[30, 34], [32.2, 34], [31.1, 36.1], [116, 12], [118.2, 12]]) translate([xs + b[0], b[1], FL]) cylinder(r = 1, h = 3, $fn = 12);
}
// ---- chimneys and floor --------------------------------------------------------------------
CHIM = [[LO - 5, 24, RF - 1, 37, 2.2, 3.2], [X1 - 4, 7, FRF - 1, 22, 2.2, 2.2]];   // x, y, z0, top, w, d
module chimney(c) paint("chimney") { box(c[0] - c[4] / 2, c[1] - c[5] / 2, c[2], c[4], c[5], c[3] - c[2]);
    paint("trim") box(c[0] - c[4] / 2 - 0.25, c[1] - c[5] / 2 - 0.25, c[3] - 0.4, c[4] + 0.5, c[5] + 0.5, 0.4); }
module floor_slab() paint("foundation") { box(T, T, 0, LO - 2 * T, PY - T, FL); box(LO, T, 0, LF - T, D - 2 * T, FL); }

// ---- assembled -----------------------------------------------------------------------------
module shell(roofs = true, upper = true) {
    side_s(0) office_front();
    side_n(LO, D - T) office_north();
    side_w(T, T + EL) office_end(true);
    side_e(LO - T, T) office_end(false);
    side_n(LO - T, PY) passage_wall();
    translate([T, PY + T, GZ]) office_floor2();
    if (roofs) translate([T, T, RF - 1]) office_roof();
    for (x = COLS) translate([x, D - 0.5, 0]) column();
    side_s(LO) fh_front();
    side_n(X1, D - T) fh_rear();
    side_e(X1 - T, T) fh_east();
    if (roofs) translate([LO, T, FRF - 0.8]) fh_roof();
    translate([LO + CAN[0], 0, 10.2]) mirror([0, 1, 0]) canopy();
    paint("iron") for (x = [CAN[0] + 0.5 : 13 : CAN[1]]) hull() {                 // tie rods
        translate([LO + x, -CAN[2] + 0.5, 10.8]) sphere(0.12, $fn = 6); translate([LO + x, -0.1, 15]) sphere(0.12, $fn = 6); }
    if (roofs) for (c = CHIM) chimney(c);
    if (INTERIOR) { office_ground_int(); if (upper) office_upper_int(); fh_int(); } else floor_slab();
    paint("trim") box(PVW / 2 - 3.5, -1.2, 0, 7, 1.2, FL);                         // entrance step
}
module assembled() FT() {
    if (CUT == 2) intersection() { shell(false, false); box(-50, -50, -1, X1 + 100, D + 100, 12.4); }
    else shell(CUT == 0);
}

// ---- kit: parts laid flat, cut to the print bed --------------------------------------------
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
module kit() {
    if (PART == "office_front")  tiles(LO + 1, ARC + 0.5) translate([ft(0.5), 0, 0]) FT() office_front();
    if (PART == "office_north")  tiles(LO + 1, ARC + 0.5 - GZ) translate([ft(0.5), -ft(GZ), 0]) FT() office_north();
    if (PART == "office_west")   tiles(EL + 1.5, PAV + 0.5) translate([ft(0.3), 0, 0]) FT() office_end(true);
    if (PART == "office_east")   tiles(EL + 1.5, PAV + 0.5) translate([ft(0.3), 0, 0]) FT() office_end(false);
    if (PART == "passage_wall")  tiles(PWL, GZ) FT() passage_wall();
    if (PART == "office_floor2") tiles(PWL, D - PY - 2 * T) FT() office_floor2();
    if (PART == "office_roof")   tiles(LO - 2 * T, D - 2 * T) FT() office_roof();
    if (PART == "columns") FT() for (i = [0 : len(COLS) - 1]) translate([0.5, i * 3, 0.8]) rotate([0, 90, 0]) column();
    if (PART == "fh_front")      tiles(LF, FH + 0.2) FT() fh_front();
    if (PART == "fh_rear")       tiles(LF, FHR + 0.2) FT() fh_rear();
    if (PART == "fh_east")       tiles(EL + 2 * T, FH + 0.2) translate([ft(T), 0, 0]) FT() fh_east();
    if (PART == "fh_roof")       tiles(LF - T, D - 2 * T) FT() fh_roof();
    if (PART == "canopy")        tiles(CAN[1], CAN[2]) FT() canopy();
    if (PART == "chimneys") FT() for (i = [0, 1]) let (c = CHIM[i])
        translate([i * 5 - c[0] + c[4] / 2, -c[1] + c[5] / 2, -c[2]]) chimney(c);
    if (PART == "office_ground_int") tiles(LO - 2 * T, PY - T) translate([-ft(T), -ft(T), 0]) FT() office_ground_int();
    if (PART == "office_upper_int")  tiles(LO - 2 * T, D - 2 * T) translate([-ft(T), -ft(T), -ft(GZ + 1)]) FT() office_upper_int();
    if (PART == "fh_int")            tiles(LF - T, D - 2 * T) translate([-ft(LO), -ft(T), 0]) FT() fh_int();
    if (PART == "floor") {
        if (SECTION >= 0) tiles(LO + LF, D) FT() floor_slab();
    }
}

if (PART == "all") assembled(); else kit();
echo(str("Spokane freight house and office at 1:", SCALE, ": ", round(ft(X1)), " x ", round(ft(D)), " mm, office parapet ",
         round(ft(PAR)), " mm, arch caps ", round(ft(ARC)), " mm high"));
