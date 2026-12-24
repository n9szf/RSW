// =====================================================================
//  CHICAGO UNION STATION (1925) - NORTH END: the Milwaukee Road's ten tracks, train sheds and concourse
//  Rib Side Works, ST-01 (23 Dec 2026).  HAND-BUILT FIRST SHAPE; uses the depot builder only for
//  paints and helpers.  Not in the generator.
//
//  Era: as opened 16 May 1925, before the Daily News Building (1929) went over the north end.
//
//  KNOWN (company first)
//   - Milwaukee Road Magazine Jun 1925 pp 3-6: ten north tracks serve this company's trains; longest
//     platform 1,360 ft; separate baggage platforms with ramps to the basement; concourse building
//     245 x 204'6" x 90'3", terra cotta and ornamental iron inside, light grey.
//   - Railway Age 4 Jul 1925 (Lacher), text and p18 "Typical Cross Section of the Train Shed":
//     passenger platforms 13'9-1/2" wide, 7-3/4" above rail, tracks 23'3" c-c across them;
//     baggage platforms 10'7" wide, 1'8" above rail, no columns, tracks 21'6" c-c across them
//     (text 21'3"); column to track 11'7-1/2"; shed bay 44'9" (drawing; text prints 49'9" - TDQ);
//     shed columns 41'8" c-c along the platform centre lines; column 13'8" to the knee; arch girder
//     17'0" clear above rail; heart-shaped truss making a monitor over each passenger platform, ridge
//     top of truss 28'0" above the platform (dim read as 28, could be 23 - TDQ) plus a 2'0" ridge; smoke slot 3'8" wide over each track; gable skylight over each
//     baggage platform; Federal cement tile roof, curved glass tile on the monitor sides.
//     Passenger platforms ramp up 7.12% to the concourse floor (about 5 ft above rail); baggage
//     platforms ramp down 6.75% to the basement baggage room, ramps 10'5" wide.  North track group
//     holds 141 cars, trains of 7 to 18 cars.  17 ft rail to underside of the street viaducts.
//     Concourse: central span 84 ft, 90 ft to the crown; two side aisles of 68 ft span, 43 ft
//     ceilings; transverse bays 34 ft; open box-truss arches on laced four-angle columns.
//   - Railway Age p8 map: concourse at Adams St; tracks north under Monroe, Madison, Washington to
//     the ladders near Lake St; freight transfer tracks on the river side; space under Canal St
//     used for station purposes.  Architectural Forum Feb 1926 basement plan: four baggage ramps
//     down from the north platforms into the baggage room.
//
//  ESTIMATE: street viaduct places and widths, shed ends, platform lengths other than the longest,
//   west and east walls, concourse walls, windows, doors and roof shapes, basement depth (ramps drawn
//   to 8.5 ft below rail), rail size, colours (stone #D6D2C4, steel dark grey, tile roof grey).
//  Axes: x = north along the tracks, x = 0 at the north wall of the concourse building (Adams St);
//   y = 0 at the west (Canal St) wall, the river side is +y.  z = 0 is top of rail.  SCALE 87 default.
//  Switches: ROOF (false = look in), INTERIOR (default true), SHED_TO (x where the drawing stops, to
//   draw a short piece for printing tests).
// =====================================================================
SCALE = 87;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#D6D2C4";   // Bedford limestone / light grey terra cotta
COL_TRIM  = "#3E4144";   // shed steel, dark grey (ESTIMATE)
COL_ROOF  = "#8C8A84";   // Federal cement tile, grey (ESTIMATE)
COL_PLAT  = "#9A968E";   // concrete platforms
COL_FOUND = "#6E6A64";   // concrete track slab
ROOF = true; INTERIOR = true;
SHED_TO = 1400;          // draw everything up to this x (ft)
$fn = 24;

// ---------- cross-section data (ft) ----------
BAY  = 44.75;            // column to column (Railway Age p18)
HALF = BAY / 2;
TC_P = 11.625;           // column (platform centre) to track centre
Y0   = 25;               // first passenger platform centre from the west wall (ESTIMATE)
NP   = 5;                // passenger platforms (10 tracks)
W_E  = Y0 + (NP - 1) * BAY + 26;   // east (river) wall, about 230 ft
function yc(i) = Y0 + i * BAY;                       // passenger platform / column line
function yb(i) = yc(i) + HALF;                       // baggage platform centre
TRACKS = [for (i = [0 : NP - 1], s = [-1, 1]) yc(i) + s * TC_P];
P_TOP = 7.75 / 12;       // passenger platform above rail
B_TOP = 1 + 8 / 12;      // baggage platform above rail
P_W = 13 + 9.5 / 12;  B_W = 10 + 7 / 12;
COLSP = 41 + 8 / 12;     // column spacing along x
KNEE = P_TOP + 13 + 8 / 12;          // top of column
CROWN_UNDER = 17.8;      // underside of arch girder at mid-span (gives 17 ft at the tracks)
GD = 1.8;                // arch girder depth (ESTIMATE; puts the roof about 19 ft above rail, as p18)
SLAB = 0.6;              // roof slab
MW = 8;                  // half width of the monitor at the roof (scaled from p18)
APEX = P_TOP + 28;       // top of the monitor truss above rail (p18 dim, read as 28'0"; ridge cap 2'0" more)
SLOT = 3 + 8 / 12;       // smoke slot width
CONC_FLOOR = 5;          // concourse floor above rail

// Street viaducts [x0, width] and shed segments between them (ESTIMATE places)
VIAD = [[0, 80], [330, 66], [660, 80], [990, 66]];   // Adams, Monroe, Madison, Washington
SEGS = [[80, 330], [396, 660], [740, 990]];
P_LEN = [1360, 1200, 1050, 900, 760];                 // passenger platforms, west to east (only 1360 known)

// arch girder underside: flat arch between columns, mirrored into the outer half bays
function dd(y) = let (r = y - Y0) r < 0 ? -r : r > (NP - 1) * BAY ? r - (NP - 1) * BAY : r - floor(r / BAY) * BAY;
function z_arch(y) = let (d = min(dd(y), BAY)) KNEE + (CROWN_UNDER - KNEE) * (1 - pow((d - HALF) / HALF, 2));
ZB = z_arch(Y0 + MW) + GD + SLAB;                     // where the monitor meets the roof
function mon_z(u) = ZB + (APEX - ZB) * pow(max(0, 1 - abs(u) / MW), 0.75);   // pointed (heart) monitor outline

// ---------- 2D profiles in the (y, z) plane; ext(x0, l) extrudes them along +x ----------
module ext(x0, l) translate([ft(x0), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(l)) children();
module roof2d() {
    pts = [for (y = [0 : 0.5 : W_E]) [y, z_arch(y) + GD]];
    top = [for (i = [len(pts) - 1 : -1 : 0]) [pts[i][0], pts[i][1] + SLAB]];
    difference() {
        scale(ft(1)) polygon(concat(pts, top));
        for (t = TRACKS) translate([ft(t - SLOT / 2), 0]) square([ft(SLOT), ft(40)]);          // smoke slots
        for (i = [0 : NP - 1]) translate([ft(yc(i) - MW + 0.3), 0]) square([ft(2 * MW - 0.6), ft(40)]);  // monitors
    }
}
module mon2d(t = 0) scale(ft(1)) polygon(concat([[-MW, ZB - SLAB]], [for (u = [-MW : 0.25 : MW]) [u, mon_z(u) - t]], [[MW, ZB - SLAB]]));
module mon_shell2d() difference() { mon2d(); translate([0, -ft(SLAB)]) mon2d(SLAB); }
module band2d() for (s = [-1, 1]) translate([ft(s > 0 ? 3.4 : -7.8), ft(ZB - 0.2)]) square([ft(4.4), ft(30)]);  // glass on the monitor sides
module heart2d() difference() {                          // the heart-shaped truss at each frame
    scale(ft(1)) polygon(concat([[0, KNEE]], [for (u = [MW : -0.25 : -MW]) [u, mon_z(u) - SLAB]]));
    offset(delta = -ft(0.9)) scale(ft(1)) polygon(concat([[0, KNEE]], [for (u = [MW : -0.25 : -MW]) [u, mon_z(u) - SLAB]]));
}
module girder2d(ya, yb) scale(ft(1)) polygon(concat([for (y = [ya : 0.5 : yb]) [y, z_arch(y)]], [for (y = [yb : -0.5 : ya]) [y, z_arch(y) + GD]]));

// ---------- train sheds ----------
module shed_segment(x0, x1) {
    l = min(x1, SHED_TO) - x0;
    if (l > 0) {
        if (ROOF) {
            paint("roof") ext(x0, l) roof2d();
            for (i = [0 : NP - 1]) translate([0, ft(yc(i)), 0]) {
                paint("roof")  ext(x0, l) difference() { mon_shell2d(); band2d(); }
                paint("glass") ext(x0, l) intersection() { mon_shell2d(); band2d(); }
                paint("roof") ext(x0, l) scale(ft(1)) polygon([[-1.6, APEX - 0.6], [1.6, APEX - 0.6], [1.2, APEX + 1.0], [0, APEX + 1.4], [-1.2, APEX + 1.0]]);   // ridge cap (curved slab)
            }
            for (i = [0 : NP - 2]) let (y = yb(i), z = z_arch(y) + GD + SLAB) {   // gable skylights over the baggage platforms
                paint("glass") ext(x0, l) scale(ft(1)) polygon([[y - 3.5, z], [y + 3.5, z], [y, z + 2.5]]);
                paint("roof") fbox(x0, y - 0.3, z + 2.3, l, 0.6, 0.4);
            }
        }
        paint("trim") {
            for (t = TRACKS, s = [-1, 1]) fbox(x0, t + s * (SLOT / 2 + 0.15) - 0.15, 17, l, 0.3, z_arch(t + s * SLOT / 2) + GD - 17);  // smoke-slot girders
            for (x = [x0 : COLSP : x0 + l]) {
                for (i = [0 : NP - 1]) {
                    fbox(x - 0.6, yc(i) - 0.6, P_TOP, 1.2, 1.2, KNEE - P_TOP);            // columns
                    if (ROOF) translate([0, ft(yc(i)), 0]) ext(x - 0.5, 1) heart2d();     // heart trusses
                }
                ext(x - 0.5, 1) girder2d(0, W_E);                                        // flat-arch girders
            }
        }
    }
}
for (s = SEGS) shed_segment(s[0], s[1]);

// ---------- walls, slab, viaducts ----------
paint("stone") for (y = [-3, W_E]) fbox(0, y, -1.6, min(SHED_TO, 1000), 3, z_arch(y < 0 ? 0 : W_E) + GD + SLAB + 1.6);   // Canal St and river walls
paint("foundation") difference() {
    fbox(0, 0, -1.6, min(SHED_TO, 1400), W_E, 1);                                       // concrete track slab
    for (i = [0 : NP - 2]) bag_ramp_cut(yb(i));
}
paint("foundation") for (v = VIAD) if (v[0] < SHED_TO) {
    fbox(v[0], -20, 17, v[1], W_E + 40, 4);                                             // street deck
    fbox(v[0], -20, 21, v[1], 1, 3.5);  fbox(v[0], W_E + 19, 21, v[1], 1, 3.5);          // parapets at the ends
    for (y = [-1.5, W_E + 0.5]) fbox(v[0], y, 21, v[1], 1, 3.5);
    for (i = [0 : NP - 1]) fbox(v[0] + v[1] / 2 - 1.5, yc(i) - 1.5, P_TOP, 3, 3, 17 - P_TOP);   // piers on the platform lines
}

// ---------- platforms and ramps ----------
RAMP_P = (CONC_FLOOR - P_TOP) / 0.0712;   // about 61 ft
module bag_ramp_cut(y) let (L = (B_TOP + 8.5) / 0.0675)            // down to 8.5 ft below rail (ESTIMATE)
    hull() { fbox(-1, y - 5.2, -8.5, 0.1, 10.4, 12); fbox(L, y - 5.2, B_TOP, 0.1, 10.4, 12); }
paint("platform") {
    for (i = [0 : NP - 1]) let (y = yc(i) - P_W / 2, L = min(P_LEN[i], SHED_TO)) {
        hull() { fbox(0, y, -0.6, 0.1, P_W, CONC_FLOOR + 0.6); fbox(RAMP_P, y, -0.6, 0.1, P_W, P_TOP + 0.6); }   // ramp up to the concourse
        fbox(RAMP_P, y, -0.6, L - RAMP_P, P_W, P_TOP + 0.6);
    }
    for (i = [0 : NP - 2]) let (y = yb(i) - B_W / 2, L = min(min(P_LEN[i], P_LEN[i + 1]) - 40, SHED_TO))
        difference() { fbox(0, y, -0.6, L, B_W, B_TOP + 0.6); bag_ramp_cut(yb(i)); }         // ramp down to the baggage room
}
// rails (track centres from p18) and bumping posts
paint("trim") for (t = TRACKS, s = [-1, 1]) fbox(8, t + s * 2.354 - 0.12, -0.6, min(SHED_TO, 1400) - 8, 0.24, 0.6);
paint("doors") for (t = TRACKS) fbox(3, t - 3, -0.6, 5, 6, 4);

// ---------- concourse building (north part of the station, east of Canal St) ----------
CX = -204.5;  CY0 = -7.5;  CY1 = 237.5;  NAVE0 = 73;  NAVE1 = 157;   // nave 84 ft, aisles 68 ft (ESTIMATE layout)
paint("stone") difference() {
    fbox(CX, CY0, -1.6, -CX, CY1 - CY0, CONC_FLOOR + 1.6 + 48);
    fbox(CX + 3, CY0 + 3, CONC_FLOOR, -CX - 6, CY1 - CY0 - 6, 60);
    for (i = [0 : NP - 1]) fbox(-4, yc(i) - P_W / 2, CONC_FLOOR, 5, P_W, 12);           // gates to the platform ramps
    for (i = [0 : NP - 2]) fbox(-4, yb(i) - 5.2, -8.5, 5, 10.4, 13.5);                  // baggage ramps into the basement
    for (y = [CY0 + 20 : 34 : CY1 - 20]) translate([ft(1), ft(y), ft(CONC_FLOOR + 22)]) rotate([0, -90, 0]) {
        translate([0, ft(-10), 0]) cube([ft(18), ft(20), ft(5)]);                       // tall arched windows, north face
        translate([ft(18), 0, 0]) cylinder(r = ft(10), h = ft(5));
    }
}
paint("glass") for (y = [CY0 + 20 : 34 : CY1 - 20]) translate([ft(-1.5), ft(y), ft(CONC_FLOOR + 22)]) rotate([0, -90, 0]) {
    translate([0, ft(-10), 0]) cube([ft(18), ft(20), ft(0.1)]);
    translate([ft(18), 0, 0]) cylinder(r = ft(10), h = ft(0.1));
}
if (ROOF) {
    paint("roof") {
        fbox(CX, CY0, CONC_FLOOR + 48, -CX, NAVE0 - CY0, 1);  fbox(CX, NAVE1, CONC_FLOOR + 48, -CX, CY1 - NAVE1, 1);   // aisle roofs
        difference() {                                                                   // barrel vault over the nave, crown 90 ft above the floor
            translate([ft(CX), ft((NAVE0 + NAVE1) / 2), ft(CONC_FLOOR + 48)]) rotate([0, 90, 0]) cylinder(r = ft(42), h = ft(-CX), $fn = 64);
            translate([ft(CX - 1), ft((NAVE0 + NAVE1) / 2), ft(CONC_FLOOR + 48)]) rotate([0, 90, 0]) cylinder(r = ft(41), h = ft(-CX + 2), $fn = 64);
            fbox(CX - 2, NAVE0 - 2, 0, -CX + 4, NAVE1 - NAVE0 + 4, CONC_FLOOR + 48);
        }
    }
    paint("glass") translate([ft(-0.5), ft((NAVE0 + NAVE1) / 2), ft(CONC_FLOOR + 48)]) rotate([0, 90, 0])     // north lunette
        difference() { cylinder(r = ft(41), h = ft(0.1), $fn = 64); translate([0, -ft(50), -1]) cube([ft(50), ft(100), ft(2)]); }
}
if (INTERIOR) {
    paint("platform") fbox(CX + 3, CY0 + 3, CONC_FLOOR - 0.2, -CX - 6, CY1 - CY0 - 6, 0.2);   // concourse floor
    paint("trim") for (x = [CX + 34 : 34 : -10], y = [NAVE0, NAVE1]) fbox(x - 1, y - 1, CONC_FLOOR, 2, 2, 43);   // laced columns (solid here)
    paint("trim") for (x = [CX + 34 : 34 : -10]) for (y = [NAVE0, NAVE1]) fbox(x - 0.5, y < 100 ? CY0 + 3 : y, CONC_FLOOR + 40, 1, 68, 3);  // aisle arches (flat here)
    paint("doors") for (i = [0 : NP - 1]) fbox(-20, yc(i) - 7, CONC_FLOOR, 1, 14, 4);   // train gates
}
