// =====================================================================
//  MILWAUKEE ROAD - CORLISS (STURTEVANT), WIS. JUNCTION DEPOT (1901)
//  At the crossing of the Chicago - Milwaukee main line and the Racine - Kittredge line.
//  STILL STANDS: moved 2009 (station index said 2010 - corrected) to Caledonia; see its handoff.
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - replaces
//  the 24 Nov generator model.  Not cut into print sections.  Milton-style hand-built: the
//  generator must skip it (Corliss is in CUSTOM in make_depots.py).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 39, drawing A-725, "68 x 68 passenger
//   depot as built at Corliss", Bridge and Building Dept., Chicago, May 16 1901,
//   J. U. Nettenstrom architect, C. F. Loweth engineer.
//  KNOWN (from the sheet): an L in the angle between the two tracks, 68 ft along each track.
//   West leg along the north-south track: general waiting room 27 x 27, smoking room 15 x 19,
//   open pavilion 24 x 20 at the north end.  South leg along the east-west track: the waiting
//   room, an open pavilion 24 x 20, baggage room 15 x 19 at the east end.  Octagonal office
//   15 x 15 at the outside corner of the waiting room with the operator's table facing both
//   tracks, under a tall octagonal turret with a flared spire roof and a finial.  Hip roofs
//   with cresting and scroll ends, deep eaves; lap siding over a vertical-board wainscot,
//   ornamental carved panels in the turret frieze; one chimney.
//  ESTIMATE (scaled from the side elevation, about +/- 1 ft): eave 13 ft, main ridge 22.4 ft,
//   turret walls to 19 ft and spire tip 37 ft above grade; turret 15 ft across; roof slope
//   about 6.6 in 12, 3 ft eaves; pavilion posts; every window and door position except those
//   on the drawn (south) side; ridge cresting left off; floor 1.5 ft.
//  COLOURS (20 Dec 2026, Tom: use the restored scheme): from daylight photos of the depot as
//   restored by the Caledonia Historical Society at Linwood Park (web photos 20 and 24 in
//   reference/Station photos web/Corliss), who set out to return it to its original colours:
//   golden-yellow body and wainscot, dark brown casings, corner boards and water table,
//   white sash, gray shingles, brown scroll ornaments on a yellow turret frieze.
//   ESTIMATE that this matches 1901; the c.1900-1915 WHS photos (black and white) are not yet
//   checked.  Pre-move photos (Amtrak era) show faded tan / white - not used.
//  Shared builder ../../../_common/rsw_depot.scad, used here in PLAN coordinates (not the
//  usual one-track layout): x east along the east-west track (track at y < 0), y north along
//  the north-south track (track at x < 0); the office corner is at the origin.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// restored colours (see header) - these override the builder defaults
COL_BODY = "#D09A44";   // golden yellow siding
COL_TRIM = "#4E3830";   // dark brown casings, corner boards, water table
COL_SASH = "#ECE8DC";   // white sash
COL_ROOF = "#5C5E60";   // gray shingles
COL_DOOR = "#4E3830";
FLOOR = 1.5;
WAIN  = 2.2;
RISE = 0.55;  OV = 3.0;  EAVE = 13.0;  PL = EAVE + OV * RISE;

WAIT = [0, 28, 0, 28, PL, RISE, 0, OV, 0];     // general waiting room (office in its SW corner)
SMOK = [0, 20, 28, 16, PL, RISE, 0, OV, 0];    // smoking room, north of the waiting room
BAGG = [52, 16, 0, 20, PL, RISE, 0, OV, 0];    // baggage room, east end
BLKS = [WAIT, SMOK, BAGG];
PAVS = [[0, 20, 44, 24, PL, RISE, 0, OV, 2, 2],     // north pavilion
        [28, 24, 0, 20, PL, RISE, 0, OV, 2, 2]];    // east pavilion

WINS = [  // [x, side(0 south,1 north,2 west,3 east), w, h, sill, block]
    // south side of the waiting room (drawn): windows and the door to the platform
    [14.0, 0, 3.0, 6.0, 4.0], [19.5, 0, 3.0, 6.0, 4.0], [26.0, 0, 3.0, 6.0, 4.0],
    // west side of the waiting room and smoking room, along the other track
    [14.5, 2, 3.0, 6.0, 4.0], [21.5, 2, 3.0, 6.0, 4.0], [33, 2, 3.0, 6.0, 4.0, 1], [39, 2, 3.0, 6.0, 4.0, 1],
    // inner (east / north) walls facing the pavilions and the yard - ESTIMATE
    [8, 1, 3.0, 6.0, 4.0, 1], [14, 1, 3.0, 6.0, 4.0, 1], [14, 3, 3.0, 6.0, 4.0], [22, 1, 3.0, 6.0, 4.0],
    // baggage room
    [60, 1, 3.0, 4.0, 6.0, 2], [10, 3, 3.0, 4.0, 6.0, 2]
];
DOORS = [
    [22.8, 0, 3.0, 7.5, 0],          // waiting room to the south platform (drawn)
    [6, 2, 3.0, 7.5, 0, 1],          // smoking room to the west platform - ESTIMATE
    [8, 1, 3.5, 7.5, 0, 1],          // smoking room to the north pavilion - ESTIMATE
    [10, 3, 3.5, 7.5, 0],            // waiting room to the east pavilion - ESTIMATE
    [60.5, 0, 4.5, 8.0, 1, 2],       // baggage room, south (drawn: double door with transom)
    [10, 2, 4.5, 8.0, 1, 2]          // baggage room to the east pavilion - ESTIMATE
];
CHIMS = [[16, 20, 25.5]];

// octagonal office and turret at the outside corner (centre 3.5 ft in from both walls)
TX = 3.5;  TY = 3.5;  TR = 7.5 / cos(22.5);          // 15 ft across the flats
module turret() {
    translate([ft(TX), ft(TY), 0]) rotate([0, 0, 22.5]) {
        paint("foundation") cylinder(r = ft(TR), h = ft(1.0), $fn = 8);
        paint("walls") cylinder(r = ft(TR - 0.1), h = ft(18.0), $fn = 8);
        paint("trim") {
            translate([0, 0, ft(FLOOR + WAIN - 0.2)]) cylinder(r = ft(TR + 0.05), h = ft(0.35), $fn = 8);   // belt
            translate([0, 0, ft(14.8)]) cylinder(r = ft(TR + 0.1), h = ft(0.25), $fn = 8);               // belt under the frieze
            translate([0, 0, ft(18.0)]) cylinder(r = ft(TR + 1.6), h = ft(0.5), $fn = 8);                // eave
        }
        paint("roof") {
            translate([0, 0, ft(18.5)]) cylinder(r1 = ft(TR + 1.6), r2 = ft(TR * 0.55), h = ft(2.5), $fn = 8);   // flared skirt
            translate([0, 0, ft(21.0)]) cylinder(r1 = ft(TR * 0.55), r2 = ft(0.3), h = ft(15.0), $fn = 8);      // spire
        }
        paint("trim") translate([0, 0, ft(35.8)]) { cylinder(r = ft(0.15), h = ft(1.8), $fn = 8); translate([0, 0, ft(0.9)]) sphere(ft(0.45), $fn = 12); }
    }
    // frieze: body colour with a brown scroll-and-swag ornament on each outer face (simplified)
    translate([ft(TX), ft(TY), 0]) rotate([0, 0, 22.5]) paint("walls") translate([0, 0, ft(15.05)]) cylinder(r = ft(TR + 0.1), h = ft(2.95), $fn = 8);
    for (k = [0 : 4]) let (n = 135 + 45 * k)
        translate([ft(TX + (7.5 + 0.12) * cos(n)), ft(TY + (7.5 + 0.12) * sin(n)), ft(16.2)]) rotate([0, 0, n + 90]) rotate([90, 0, 0]) paint("trim") {
            for (sx = [-1, 1]) translate([ft(sx * 1.9), 0, 0]) cylinder(r = ft(0.45), h = ft(0.15), $fn = 16);   // scrolls
            translate([0, ft(-0.3), 0]) difference() {                                                            // swag
                scale([1, 0.45, 1]) cylinder(r = ft(1.9), h = ft(0.15), $fn = 32);
                translate([0, ft(0.25), -1]) scale([1, 0.45, 1]) cylinder(r = ft(1.75), h = ft(0.15) + 2, $fn = 32);
                translate([-ft(3), 0, -1]) cube([ft(6), ft(2), ft(0.15) + 2]);
            }
            translate([-ft(1.9), ft(0.35), 0]) cube([ft(3.8), ft(0.22), ft(0.15)]);                                // ribbon bar
        }
    // windows on the five faces outside the L (NW round to SE), operator's bay
    for (k = [0 : 4]) let (n = 135 + 45 * k)
        translate([ft(TX + 7.52 * cos(n)), ft(TY + 7.52 * sin(n)), 0]) rotate([0, 0, n + 90]) rotate([90, 0, 0]) window(3.0, 6.0, 4.0);
}
// the waiting room's outside-corner eave (and belt) poked through the turret's front face
// (20 Dec fix): cut the depot away in the corner quadrant the turret fills.
difference() {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, chims = CHIMS);
    fbox(-12, -12, 1.0, 12.4, 12.4, 18.0);
}
turret();
// platforms along both tracks
paint("platform") { fbox(-14, -14, 0, 86, 12, 0.5); fbox(-14, -2, 0, 12, 72, 0.5); }
