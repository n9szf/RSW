// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. SUBSTATION OPERATOR'S BUNGALOW (1919)
//  Three were built by the Milwaukee Road for the Substation No. 24 operators, one per
//  eight-hour trick (NRHP 03000305, site IDs 5, 6, 7). All three still stand west of the
//  substation, in a row facing the railbed. One kit stands for all three, modelled as built.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  KNOWN (NRHP 2003, the same text for all three houses):
//    1 1/2 storey Craftsman bungalow, side gabled, rectangular plan, raised basement.
//    Rectangular porch projection LEFT OF CENTRE on the front (railbed-facing) facade;
//      #3 keeps the original open front porch; #1 and #2 were enclosed (1940s on #2).
//    Shed roof over the back (street-facing) steps; #2 keeps the open back porch.
//    Projecting eaves with exposed rafters and knee brackets, scalloped vergeboards.
//    One original brick single-stack corbelled chimney (the kitchen chimney).
//    3-over-1 double-hung windows with plain trim. Shiplap siding that flares out at the skirt.
//    Cellar doors on the WEST side. Front door: #3 original Craftsman door, nine lights over
//      three panels (#1 and #2 have a large five-panel door). Original colour RED; gray by the
//      1940s (Gladys Para, 1942-46). Not modelled: the later front chimney on #1 and the garages.
//  MEASURED (8 Dec 2026, Google Street View of the street side of No. 1, 805 N Milwaukie Ave,
//    scaled from its back door, and Google satellite; the three houses are 805, 807, 809):
//    street wall about 31-33 ft long; first floor about 3 ft above grade; eave soffit about
//    8 ft above the floor (window heads tucked under it); roof about 12/12; chimney on the
//    ridge west of centre; no dormer on the street slope; two windows east of the back porch,
//    each with a basement light under it; back porch about 8 ft wide, west of centre, with its
//    floor near grade and a shed roof dropping from the main eave.
//  ESTIMATE: depth 24 ft (no clear gable-end view), the whole railbed side (hidden by trees from
//    the trail), porch 12 x 8 ft, window places on the ends, colours of trim and roof.
//    Still worth checking: a railbed-side photo, the 1921 station map / 1925 Sanborn - TDQ.
//
//  INTERIOR (added 16 Dec 2026, nightly buildings interior backfill): INTERIOR = true hollows the walls
//    (window and door openings cut), lays a wood floor on the first floor and draws plaster partitions
//    and furniture: living room (front, east of the front door), front bedroom (east end), kitchen with
//    range under the kitchen chimney and the back door (back, west), bathroom and back bedroom, stair to
//    the half storey. ALL ESTIMATE - no plan or interior photo found (NRHP gives no rooms).
//    DEPOT_ROOF = false leaves the main roof and gable ends off to look in. INTERIOR = false = solid walls.
//  Built with the shared builder ../../../_common/rsw_depot.scad (paint, fbox, on_face, window).
//  x along the street, x = 0 EAST end (+x runs west); y = 0 back (street, north) side; front
//  (railbed, south) side +y. With z up this is a right-handed frame, so a viewer facing the
//  front sees the west end (+x) on the left, as the NRHP describes it. Feet.   SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
INTERIOR = true;         // rooms and furniture (Tom 13 Dec 2026: every building gets an interior)

// colours (estimates; the NRHP says the original colour was red)
COL_BODY  = "#8C3A2B";   // red shiplap
COL_TRIM  = "#E4DCC8";   // cream trim, rafter tails, brackets, vergeboards
COL_ROOF  = "#5E463A";   // brown shingles
COL_SASH  = "#E4DCC8";
COL_DOOR  = "#5A3A22";   // varnished fir door

L = 32; W = 24;          // body, ft
FLOOR = 3;               // raised basement: first floor 3 ft above grade (Street View)
BASE  = 2.4;             // top of the concrete basement wall
PLATE = 11.5;            // wall top, 8.5 ft above the floor; the half storey is all in the roof (Street View)
RISE  = 1.0;             // 12 in 12 roof (snow country)
OVE = 2; OVR = 2;        // eave and rake overhang
T = 0.5;                 // roof thickness
RIDGE = PLATE + RISE * W / 2;
B = [0, L, 0, W];        // block for on_face()

PX = 20; PW = 12; PD = 8;          // front porch: centre x (left of centre seen from the railbed), width, depth
PPLATE = 10.5; PRISE = 0.75;       // porch plate and roof pitch
BX = 23; BW = 8; BD = 6;           // back porch: centre x (west of centre, Street View), width, depth
CX = 23.5;                         // chimney on the ridge, west of centre (Street View)

// ---- pieces ----------------------------------------------------------------
// gable roof slab. along_x: ridge along x over [x0, x0+l], slopes to y0 and y0+w.
module gable_roof(x0, l, y0, w, plate, rise, ove, ovr, along_x = true, yback = 0) {
    ridge = plate + rise * w / 2;
    eave = plate - rise * ove;
    if (along_x) for (s = [0, 1]) hull() {
        fbox(x0 - ovr, s ? y0 + w + ove - 0.1 : y0 - ove, eave, l + 2 * ovr, 0.1, T);
        fbox(x0 - ovr, y0 + w / 2 - 0.05, ridge, l + 2 * ovr, 0.1, T);
    }
    else for (s = [0, 1]) hull() {     // ridge along y: slopes to x0 and x0+w, from y0 out to y0+l+ovr
        fbox(s ? x0 + w + ove - 0.1 : x0 - ove, y0 - yback, eave, 0.1, l + yback + ovr, T);
        fbox(x0 + w / 2 - 0.05, y0 - yback, ridge, 0.1, l + yback + ovr, T);
    }
}
// gable triangle, drawn in the (u, z) plane: u from 0 to w, base at plate
module gable_tri(w, rise) polygon([[0, 0], [ft(w), 0], [ft(w / 2), ft(rise * w / 2)]]);

// scalloped vergeboard along both rakes of a gable, in the (u, z) plane, u = 0 .. w
module verge_2d(w, rise, ov) {
    d = 1.2;  r = 0.35;  step = 1.1;     // board covers the roof edge and hangs below it
    for (s = [0, 1]) {
        a = s ? [w + ov, -rise * ov] : [-ov, -rise * ov];   // eave end, relative to the plate
        b = [w / 2, rise * w / 2];                          // ridge
        len = norm(b - a);
        n = floor(len / step);
        difference() {
            polygon([for (p = [a, b, b - [0, d], a - [0, d]]) [ft(p[0]), ft(p[1])]]);
            for (i = [1 : n - 1]) let (c = a + (b - a) * (i / n) - [0, d])
                translate([ft(c[0]), ft(c[1])]) circle(ft(r), $fn = 20);
        }
    }
}
// knee bracket under a rake, in the (out, z) plane: arm out to `reach`, brace down `drop`
module knee_2d(reach, drop) polygon([[0, 0], [0, ft(0.35)], [ft(reach), ft(0.35)], [ft(reach), ft(0.05)],
                                     [ft(0.35), ft(-drop)], [0, ft(-drop)]]);

// 3-over-1 double-hung: the builder window plus two muntins in the upper sash
module win31(w, h, sill) {
    window(w, h, sill);
    paint("sash") for (k = [1, 2]) translate([-ft(w) / 2 + k * ft(w) / 3 - ft(0.06), ft(sill + h / 2), 0])
        cube([ft(0.12), ft(h / 2), ft(0.18)]);
}
// Craftsman door, nine lights over three panels (bungalow #3), plain casing, no transom
module cdoor(w = 3, h = 7) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") {
        cube([ft(w), ft(h), ft(0.15)]);
        for (k = [0 : 2]) translate([ft(0.3 + k * (w - 0.6) / 3 + 0.08), ft(0.4), ft(0.15)])
            cube([ft((w - 0.6) / 3 - 0.16), ft(h * 0.45 - 0.5), ft(0.05)]);           // three raised panels
    }
    paint("glass") translate([ft(0.35), ft(h * 0.5), 0]) cube([ft(w - 0.7), ft(h * 0.45), ft(0.18)]);
    paint("doors") for (k = [1, 2]) {                                                    // 3 x 3 lights
        translate([ft(0.35 + k * (w - 0.7) / 3 - 0.05), ft(h * 0.5), 0]) cube([ft(0.1), ft(h * 0.45), ft(0.22)]);
        translate([ft(0.35), ft(h * 0.5 + k * h * 0.15 - 0.05), 0]) cube([ft(w - 0.7), ft(0.1), ft(0.22)]);
    }
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.25)]);
        translate([-ft(0.5), ft(h), 0]) cube([ft(w + 1), ft(0.45), ft(0.3)]);
    }
}

// ---- body --------------------------------------------------------------------
paint("foundation") fbox(0, 0, 0, L, W, BASE);                                   // raised basement
WT = 0.6;                // wall thickness when INTERIOR
module cutout(x, side, w, h, sill) on_face(B, x, side) translate([-ft(w) / 2, ft(sill), -ft(WT + 0.5)]) cube([ft(w), ft(h), ft(WT + 0.6)]);
paint("walls") {
    difference() {
        fbox(0, 0, BASE, L, W, PLATE - BASE);
        if (INTERIOR) {
            fbox(WT, WT, FLOOR, L - 2 * WT, W - 2 * WT, PLATE);
            for (o = [[PX - 3.8, 1], [8, 1], [4, 1], [6, 0], [13.5, 0], [6, 2], [12, 2], [18, 2], [6, 3], [20, 3]])
                cutout(o[0], o[1], 2.6, 4.4, FLOOR + 2.4);
            cutout(PX + 2, 1, 3, 7, FLOOR);  cutout(BX, 0, 2.8, 7, FLOOR);
        }
    }
    hull() { fbox(-0.25, -0.25, BASE, L + 0.5, W + 0.5, 0.05); fbox(0, 0, BASE + 1.1, L, W, 0.05); }   // flared skirt
    if (DEPOT_ROOF) for (x = [-0.25, L - 0.25]) translate([ft(x), 0, ft(PLATE)]) rotate([90, 0, 90])        // gable ends
        linear_extrude(ft(0.5)) gable_tri(W, RISE);
}
if (INTERIOR) {                                                      // ---- first-floor rooms, ESTIMATE ----
    hi = PLATE - FLOOR - (DEPOT_ROOF ? 0.4 : -0.2);
    paint("doors") fbox(WT, WT, FLOOR - 0.05, L - 2 * WT, W - 2 * WT, 0.05);           // wood floor
    paint("stucco") {
        fbox(WT, 12 - 0.2, FLOOR, 4, 0.4, hi); fbox(7.5, 12 - 0.2, FLOOR, 7.5, 0.4, hi);           // hall wall, east half
        fbox(18, 12 - 0.2, FLOOR, 3, 0.4, hi); fbox(24.5, 12 - 0.2, FLOOR, L - WT - 24.5, 0.4, hi);   // kitchen / living wall
        fbox(12 - 0.2, WT, FLOOR, 0.4, 2.5, hi); fbox(12 - 0.2, 6, FLOOR, 0.4, 6, hi);              // back bedroom / bath
        fbox(18 - 0.2, WT, FLOOR, 0.4, 2.5, hi); fbox(18 - 0.2, 6, FLOOR, 0.4, 6, hi);              // bath / kitchen
        fbox(12 - 0.2, 12, FLOOR, 0.4, 4, hi); fbox(12 - 0.2, 19.5, FLOOR, 0.4, W - WT - 19.5, hi); // front bedroom / living
    }
    paint("trim")  { fbox(CX - 1.5, 7.5, FLOOR, 3, 2.2, 2.6); fbox(CX - 0.25, 9.2, FLOOR + 2.6, 0.5, 0.5, PLATE - FLOOR - 3.2); }   // kitchen range
    paint("doors") { fbox(26, 3.5, FLOOR, 3.5, 3, 2.5); fbox(25.5, 3.5, FLOOR, 1.2, 1.2, 1.5); fbox(29.8, 3.5, FLOOR, 1.2, 1.2, 1.5);
                     fbox(L - WT - 2, 7, FLOOR, 1.8, 4.5, 6); }                                                       // kitchen table, chairs, cupboard
    paint("glass") { fbox(12.4, WT + 0.2, FLOOR, 5.2, 2.5, 1.8); fbox(16, 8, FLOOR + 2.4, 1.5, 1.5, 0.5); }          // bath tub, basin
    paint("doors") { fbox(WT + 0.2, 2, FLOOR, 6.5, 4.5, 2); fbox(8, WT + 0.1, FLOOR, 3.2, 1.8, 3.2);
                     fbox(WT + 0.2, 17, FLOOR, 6.5, 4.5, 2); fbox(7.5, W - WT - 1.9, FLOOR, 3.2, 1.8, 3.2); }         // beds, dressers
    paint("trim")  { fbox(26, 14, FLOOR, 2, 2, 3.2); fbox(26.7, 14.7, FLOOR + 3.2, 0.6, 0.6, PLATE - FLOOR - 3.8); }  // heating stove
    paint("doors") { fbox(13, W - WT - 3, FLOOR, 7, 2.4, 2.6); fbox(19, 15, FLOOR, 3, 3, 2.5); fbox(29, 18, FLOOR, 2, 2, 3);
                     for (i = [0 : 7]) fbox(15 + i * 0.85, 12.2, FLOOR, 0.85, 3, 0.95 + i * 0.95); }                  // settee, table, rocker, stair
}
paint("trim") for (x = [-0.15, L - 0.25], y = [-0.15, W - 0.25]) fbox(x, y, BASE + 0.6, 0.4, 0.4, PLATE - BASE - 0.6);   // corner boards
if (DEPOT_ROOF) paint("roof") gable_roof(0, L, 0, W, PLATE, RISE, OVE, OVR);

// exposed rafter tails under both eaves, every 2 ft
paint("trim") for (x = [0.5 : 2 : L], s = [0, 1]) hull() {
    fbox(x - 0.08, s ? W - 0.1 : 0, PLATE - 0.45, 0.17, 0.1, 0.45);
    fbox(x - 0.08, s ? W + OVE - 0.15 : -OVE + 0.05, PLATE - RISE * OVE - 0.45, 0.17, 0.1, 0.45);
}
// scalloped vergeboards and knee brackets on both gables
paint("trim") for (e = [0, 1]) {
    xv = e ? L + OVR - 0.15 : -OVR;
    translate([ft(xv), 0, ft(PLATE + T - 0.05)]) rotate([90, 0, 90]) linear_extrude(ft(0.15)) verge_2d(W, RISE, OVE);
    for (y = [3, W / 2, W - 3]) let (zt = PLATE + RISE * min(y, W - y) - 0.45)
        translate([e ? ft(L) : 0, ft(y + 0.15), ft(zt)]) rotate([90, 0, e ? 0 : 180]) translate([0, 0, e ? 0 : -ft(0.3)])
            linear_extrude(ft(0.3)) knee_2d(OVR - 0.2, 2.2);
}
// kitchen chimney: single stack, corbelled cap, on the ridge
paint("chimney") { fbox(CX - 0.9, W / 2 - 0.9, 4, 1.8, 1.8, RIDGE - 1); fbox(CX - 1.15, W / 2 - 1.15, RIDGE + 1.4, 2.3, 2.3, 0.35);
                   fbox(CX - 1.05, W / 2 - 1.05, RIDGE + 1.75, 2.1, 2.1, 0.25); }

// ---- openings (side 0 back/street, 1 front/railbed, 2 east end (x = 0), 3 west end) ----
// first floor 3-over-1 sash: 2.6 x 4.4 ft, sill 2.4 ft above the floor, heads under the eave (Street View)
for (o = [[PX - 3.8, 1], [8, 1], [4, 1],                   // front: under the porch, living room pair (estimate)
          [6, 0], [13.5, 0],                                // back: two east of the back porch (Street View)
          [6, 2], [12, 2], [18, 2], [6, 3], [20, 3]])       // ends: east (2), west (3) either side of the cellar doors
    on_face(B, o[0], o[1]) win31(2.6, 4.4, FLOOR + 2.4);
for (e = [2, 3], y = [9.5, 14.5]) on_face(B, y, e) win31(2.5, 3.5, PLATE + 2.5);   // half storey, in the gables
for (o = [[6, 0], [13.5, 0], [6, 1], [29, 1], [20, 2]]) on_face(B, o[0], o[1]) window(2.5, 1.2, 0.8);   // basement lights
on_face(B, PX + 2, 1) cdoor(3, 7);                           // front door, inside the porch
on_face(B, BX, 0) cdoor(2.8, 7);                             // back door (screen door not shown)

// cellar bulkhead doors, west side
paint("foundation") hull() { fbox(L, 12, 0, 0.1, 5, BASE + 0.3); fbox(L + 4.4, 12, 0, 0.1, 5, 0.6); }
paint("doors") hull() { fbox(L + 0.1, 12.2, BASE + 0.3, 0.1, 4.6, 0.1); fbox(L + 4.5, 12.2, 0.6, 0.1, 4.6, 0.1); }

// ---- front porch (open, as #3 keeps it) --------------------------------------
px0 = PX - PW / 2;
paint("foundation") for (x = [px0 + 0.2, px0 + PW - 1.4]) fbox(x, W + PD - 1.4, 0, 1.2, 1.2, FLOOR - 0.4);
paint("platform") {
    fbox(px0, W, FLOOR - 0.4, PW, PD, 0.4);                                     // deck
    for (i = [0 : 2]) fbox(PX - 2.5, W + PD + i * 1, 0, 5, 1, FLOOR - 0.4 - i * 0.85);  // three steps
}
paint("trim") {
    for (x = [px0 + 0.2, px0 + PW - 1.2]) fbox(x, W + PD - 1.2, FLOOR, 1, 1, PPLATE - FLOOR);   // posts
    for (x = [px0 + 0.3, px0 + PW - 1.1]) fbox(x, W, FLOOR, 0.8, 0.5, PPLATE - FLOOR);          // half posts at the wall
    fbox(px0, W, PPLATE - 1, 0.8, PD, 1); fbox(px0 + PW - 0.8, W, PPLATE - 1, 0.8, PD, 1);       // side beams
    fbox(px0, W + PD - 1, PPLATE - 1, PW, 1, 1);                                               // front beam
    // railing, 2.5 ft: sides, and the front either side of the steps
    for (r = [[px0 + 0.3, W, 0.3, PD - 1], [px0 + PW - 0.6, W, 0.3, PD - 1],
              [px0 + 1.2, W + PD - 0.9, PX - 2.5 - px0 - 1.2, 0.3], [PX + 2.5, W + PD - 0.9, px0 + PW - 1.2 - PX - 2.5, 0.3]]) {
        fbox(r[0], r[1], FLOOR + 2.3, r[2], r[3], 0.25);
        fbox(r[0], r[1], FLOOR + 0.3, r[2], r[3], 0.2);
    }
}
paint("walls") for (x = [px0 + 0.3, px0 + PW - 0.6]) fbox(x, W + 0.5, FLOOR + 0.5, 0.3, PD - 1.7, 1.8);     // shiplap railing infill, sides
paint("roof") gable_roof(px0, PD, W, PW, PPLATE, PRISE, 1.2, 1.2, false, 3);
paint("walls") translate([ft(px0), ft(W + PD - 0.4), ft(PPLATE)]) rotate([90, 0, 0]) mirror([0, 0, 1])
    linear_extrude(ft(0.4)) gable_tri(PW, PRISE);                                 // porch pediment
paint("trim") translate([ft(px0), ft(W + PD + 1.2 - 0.15), ft(PPLATE + T - 0.05)]) rotate([90, 0, 0]) mirror([0, 0, 1])
    linear_extrude(ft(0.15)) verge_2d(PW, PRISE, 1.2);

// ---- back porch: open (as No. 2 keeps it), floor near grade, steps up inside to the kitchen door,
//      shed roof dropping from the main eave to about 7.4 ft (Street View of No. 1) ----------------
bx0 = BX - BW / 2;  BPF = 0.7;  BPE = 7.4;
paint("platform") {
    fbox(bx0, -BD, 0, BW, BD, BPF);                                               // porch floor
    for (i = [0 : 2]) fbox(BX - 1.75, -1 - i, BPF, 3.5, 1, (FLOOR - BPF) * (3 - i) / 3);   // steps up to the door
}
paint("trim") {
    for (x = [bx0 + 0.2, bx0 + BW - 1]) fbox(x, -BD + 0.2, BPF, 0.8, 0.8, BPE - 0.6 - BPF);
    fbox(bx0, -BD + 0.1, BPE - 0.6, BW, 0.8, 0.6);                               // beam
    for (x = [bx0 + 0.3, bx0 + BW - 0.6]) fbox(x, -BD + 1, BPF + 2.3, 0.3, BD - 2, 0.25);   // side rails
}
paint("roof") hull() { fbox(bx0 - 0.8, -0.1, PLATE - 0.45, BW + 1.6, 0.1, 0.35); fbox(bx0 - 0.8, -BD - 1, BPE - 0.6 - 0.5, BW + 1.6, 0.1, 0.35); }
