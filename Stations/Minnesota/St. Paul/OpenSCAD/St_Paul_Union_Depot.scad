// =====================================================================
//  ST. PAUL UNION DEPOT, MINNESOTA (1917-1926, Charles S. Frost) - as the Milwaukee Road used it, era 1926-1940s
//  Rib Side Works, ST-09 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE, simplified, on the
//  shared builder's paints - not cut into print sections, not in the generator.
//
//  KNOWN (web and government sources; no company document found yet)
//   - Owned by the St. Paul Union Depot Co. (incorporated 1879 by the railroads; nine tenants incl. the
//     Chicago, Milwaukee & St. Paul).  First depot 1881, burned 1884 and 3 Oct 1913.  New depot by Charles
//     Frost: head house 1917-20 (ticket lobby opened 1 Mar 1920), concourse and waiting room 1920-26
//     (south end of the waiting room Jan 1926).  Closed 30 Apr / 1 May 1971; renovated 2012 (MNopedia;
//     Wikipedia; NRHP 74001040 and the 2013 nomination for concourse, waiting room and train deck).
//   - Head house: five-storey neo-classical, double-height Doric portico between two wings, limestone on
//     north, east and west, brick on the south; Main Hall with Tennessee pink marble, nine skylights,
//     ticket booth on the south wall, restaurant.  Concourse: two-storey steel wing over Kellogg Blvd on
//     exposed steel columns, red brick with terra cotta, Guastavino vaults, sawtooth monitors.  Waiting
//     Room: one storey, steel frame, red brick, SEVEN bays, barrel-vaulted plaster ceiling with three
//     laylights under raised monitors, yellow Kittanning brick walls, pink terrazzo floor; it spanned 17
//     tracks.  Train deck: reinforced concrete on 30 in columns 12-15 ft tall at 21 ft centres; 20
//     passenger + 4 freight tracks; platforms about 19 ft 6 in wide with riveted steel BUTTERFLY canopies;
//     seven stair towers from the waiting room and two from the concourse on the east side (NRHP 2013).
//   - Photos: 1920s linen postcard of the head house; 2015 waiting room (Wikimedia Commons).
//
//  ESTIMATE (no plan found): EVERY size - head house 300 x 100 ft, 56 ft to the cornice, portico of 10
//   columns; concourse 80 x 130 ft, 32 ft; waiting room 70 x 420 ft, walls 26 ft, vault to 44 ft; deck
//   24 ft below the waiting-room floor; 9 platforms on 46 ft centres, 600 ft long; which tracks the
//   Milwaukee used (not known - TDQ); colours (limestone #CFC2A0, red brick, yellow brick inside).
//  Interior: Main Hall (ticket booth, restaurant counter, benches), concourse benches, waiting room with
//   rows of benches, gates and stair towers down to the platforms.  Office floors of the wings not drawn.
//  x = east-west along the tracks, y = 0 at the Fourth Street front, +y south toward the tracks and the river.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = roofs off to look in), PLATFORMS.
// =====================================================================
SCALE = 87;                 // HO first: the whole complex is about 800 x 650 ft (G would be 8 m long)
include <../../../_common/rsw_depot.scad>
COL_STONE = "#CFC2A0";      // Indiana-type limestone (postcard)
COL_STUC  = "#D6C48A";      // yellow Kittanning brick and plaster inside
COL_PLAT  = "#9E9A92";
PLATFORMS = true;
DECK = -24;                 // track deck level below the waiting-room floor (ESTIMATE)

// ---------------- head house
HW = 300; HD = 100; HH = 56;
module head_house() {
    difference() {
        paint("stone") fbox(0, 0, 0, HW, HD, HH);
        if (DEPOT_INTERIOR) { fbox(92, 8, 1, 116, 84, HH - 6 + (DEPOT_ROOF ? 0 : 8));   // Main Hall
                              fbox(4, 4, 1, 84, 92, 13); fbox(212, 4, 1, 84, 92, 13); }    // wing ground floors
        fbox(90, -1, 0, 120, 9, 44);                                                      // portico recess
        for (x = [100 : 12 : 200]) fbox(x - 2.5, 7.9, 10, 5, 1.2, 26);                   // tall windows behind the columns
        for (x = [12 : 14 : 80], z = [6, 20, 34]) { fbox(x, -0.5, z, 5, 1.2, 8); fbox(HW - x - 5, -0.5, z, 5, 1.2, 8); }
        if (DEPOT_INTERIOR) fbox(140, HD - 8, 1, 20, 10, 18);                           // door to the concourse
    }
    paint("glass") { for (x = [100 : 12 : 200]) fbox(x - 2.5, 8.6, 10, 5, 0.1, 26);
                     for (x = [12 : 14 : 80], z = [6, 20, 34]) { fbox(x, 0.1, z, 5, 0.1, 8); fbox(HW - x - 5, 0.1, z, 5, 0.1, 8); } }
    paint("stone") { for (x = [96 : 12 : 204]) translate([ft(x), ft(1.5), 0]) cylinder(r = ft(2.6), h = ft(42), $fn = 20);
                     fbox(88, -1, 42, 124, 10, 4); fbox(-1, -1, HH - 4, HW + 2, HD + 2, 4); }       // entablature, cornice
    if (DEPOT_ROOF) { paint("stone") fbox(88, 0, HH, 124, 60, 10);                                // raised attic over the hall
                      paint("roof") fbox(0.5, 0.5, HH, HW - 1, HD - 1, 0.6);
                      paint("glass") for (i = [0 : 2], j = [0 : 2]) fbox(104 + i * 34, 20 + j * 24, HH + 10, 24, 14, 0.3); }   // nine skylights
    paint("foundation") fbox(-20, -40, -0.6, HW + 40, 40, 0.6);                                   // forecourt
    if (DEPOT_INTERIOR) {
        paint("stone") fbox(92, 8, 0.6, 116, 84, 0.4);                                           // pink marble floor (stone paint)
        paint("doors") { fbox(110, HD - 18, 1, 80, 4, 8);                                         // ticket booth on the south wall
                         fbox(135, 40, 1, 30, 14, 3.5);                                           // restaurant counter, centre
                         for (x = [100, 180]) for (y = [20, 60]) bench_at(x, y, 20); }
    }
}
module bench_at(x, y, l) { fbox(x, y, 1, l, 1.6, 1.4); fbox(x, y + 1.4, 1, l, 0.3, 3); }

// ---------------- concourse over Kellogg Boulevard
CX = 110; CW = 80; CY = HD; CL = 130; CH = 32;
module concourse() {
    difference() {
        paint("brick") fbox(CX, CY, 0, CW, CL, CH);
        if (DEPOT_INTERIOR) fbox(CX + 1.5, CY - 1, 1, CW - 3, CL + 2, CH - 3 + (DEPOT_ROOF ? 0 : 4));
        for (y = [CY + 10 : 16 : CY + CL - 10], s = [0, 1]) fbox(s ? CX + CW - 1 : CX - 0.5, y, 8, 1.6, 8, 16);
    }
    paint("glass") for (y = [CY + 10 : 16 : CY + CL - 10], s = [0, 1]) fbox(s ? CX + CW - 0.6 : CX - 0.2, y, 8, 0.1, 8, 16);
    paint("trim") for (x = [CX + 6, CX + CW - 6], y = [CY + 10 : 30 : CY + CL]) fbox(x - 1, y - 1, DECK, 2, 2, -DECK);   // steel columns
    if (DEPOT_ROOF) { paint("roof") fbox(CX, CY, CH, CW, CL, 0.6);
                      paint("glass") for (k = [0 : 3]) hull() { fbox(CX + 10, CY + 18 + k * 28, CH, CW - 20, 0.3, 0.3); fbox(CX + 10, CY + 18 + k * 28, CH + 5, CW - 20, 0.3, 0.3); } }
    if (DEPOT_INTERIOR) { paint("stucco") fbox(CX + 1.5, CY, 0.6, CW - 3, CL, 0.4);
                          paint("doors") for (y = [CY + 20 : 22 : CY + CL - 15]) { bench_at(CX + 8, y, 22); bench_at(CX + CW - 30, y, 22); } }
}

// ---------------- waiting room over the tracks: seven bays, barrel vault, three monitors
WX = 115; WW = 70; WY = CY + CL; WL = 420; WH = 26;
module waiting_room() {
    difference() {
        paint("brick") fbox(WX, WY, 0, WW, WL, WH);
        if (DEPOT_INTERIOR) fbox(WX + 1.5, WY - 1, 1, WW - 3, WL - 0.5, WH + 1);
        for (y = [WY + 8 : 15 : WY + WL - 8], s = [0, 1]) fbox(s ? WX + WW - 2 : WX - 0.5, y, 10, 2.6, 7, 12);   // arched windows (drawn square)
        for (k = [0 : 6]) fbox(WX + WW - 2, WY + 30 + k * 60, 1, 3, 8, 10);                                     // gates to the stair towers
    }
    paint("glass") for (y = [WY + 8 : 15 : WY + WL - 8], s = [0, 1]) fbox(s ? WX + WW - 0.6 : WX - 0.2, y, 10, 0.1, 7, 12);
    paint("trim") for (x = [WX + 3 : 21 : WX + WW], y = [WY : 21 : WY + WL]) translate([ft(x), ft(y), ft(DECK)]) cylinder(r = ft(1.5), h = ft(-DECK), $fn = 12);
    paint("foundation") fbox(WX, WY, -2.5, WW, WL, 2.5);                                    // floor slab
    if (DEPOT_ROOF) {
        paint("roof") translate([ft(WX + WW / 2), ft(WY), ft(WH)]) rotate([-90, 0, 0]) difference() {
            scale([1, 0.5, 1]) cylinder(r = ft(WW / 2 + 1), h = ft(WL), $fn = 48);
            translate([0, ft(1), -1]) scale([1, 0.5, 1]) cylinder(r = ft(WW / 2 - 0.5), h = ft(WL) + 2, $fn = 48);
            translate([-ft(WW), 0, -1]) cube([ft(2 * WW), ft(WW), ft(WL) + 2]); }
        paint("glass") for (k = [1, 3, 5]) fbox(WX + 18, WY + k * 60 + 10, WH + 17, WW - 36, 40, 2);        // three monitors
    }
    if (DEPOT_INTERIOR) {
        paint("stone") fbox(WX + 1.5, WY, 0, WW - 3, WL, 0.6);                                 // pink terrazzo
        paint("doors") for (y = [WY + 15 : 12 : WY + WL - 15]) { bench_at(WX + 10, y, 18); bench_at(WX + WW - 28, y, 18); }
        paint("trim") for (k = [0 : 6]) fbox(WX + WW / 2 - 2, WY + 30 + k * 60, 0.6, 4, 4, 9);   // gate boards / clocks
    }
    paint("brick") for (k = [0 : 6]) fbox(WX + WW, WY + 26 + k * 60, DECK, 14, 16, WH - DECK);  // stair towers (removed 1978)
}

// ---------------- train deck, tracks, platforms with butterfly canopies
PY0 = WY + 14; PN = 9; PP = 46; PX0 = -200; PL = 600;
module deck() {
    paint("foundation") fbox(PX0 - 50, PY0 - 30, DECK - 1, PL + 100, PN * PP + 30, 1);
    paint("trim") for (i = [0 : PN - 1], s = [-1, 1], r = [-2.35, 2.35])               // rails, one track each side of a platform
        fbox(PX0 - 50, PY0 + i * PP + s * 16.5 + r - 0.12, DECK, PL + 100, 0.25, 0.6);
    for (i = [0 : PN - 1]) {
        y = PY0 + i * PP;
        paint("platform") fbox(PX0, y - 9.75, DECK, PL, 19.5, 1);
        paint("trim") for (x = [PX0 + 10 : 40 : PX0 + PL - 5]) if (x < WX - 10 || x > WX + WW + 20) fbox(x - 0.5, y - 0.5, DECK + 1, 1, 1, 13);
        paint("roof") for (s = [-1, 1]) hull() {                                     // butterfly: slopes down to the middle
            fbox(PX0, y + s * 0.5 - (s > 0 ? 0 : 0.3), DECK + 13.5, PL, 0.3, 0.3);
            fbox(PX0, y + s * 10.5 - (s > 0 ? 0.3 : 0), DECK + 15.5, PL, 0.3, 0.3); }
    }
}

paint("foundation") difference() { fbox(-60, -120, DECK, HW + 120, HD + 120, -DECK - 0.7); fbox(CX - 10, HD - 1, DECK - 1, CW + 20, 3, -DECK + 1); }   // the bluff under Fourth St (ESTIMATE)
head_house();
concourse();
waiting_room();
if (PLATFORMS) deck();
