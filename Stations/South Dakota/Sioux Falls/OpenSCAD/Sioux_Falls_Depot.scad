// =====================================================================
//  MILWAUKEE ROAD - SIOUX FALLS, S.D. PASSENGER DEPOT (1894, AS BUILT)
//  Rib Side Works, ST-07 (Tuesday big-station build, 15 Dec 2026).  HAND-BUILT FIRST SHAPE on the
//  shared builder - not cut into print sections, not in the generator (make_depots.py CUSTOM).
//
//  KNOWN
//   - 1894, Sioux Falls (Sioux) quartzite, 1 1/2 storeys with a basement, 501 N. Phillips Ave at
//     5th St; steep truncated roof with a wide overhang (NRHP Old Courthouse and Warehouse
//     Historic District nomination, 1981, site 16).
//   - Footprint (Sanborn-Perris, Sioux Falls, Aug 1896, sheet 3, scaled at 50 ft to the inch):
//     main stone block about 56 x 32 ft; at the 5th St end a wing toward Phillips Ave and the
//     tracks in two steps (about 14.5 ft wide x 47 ft deep, then 13 ft wide x 57 ft deep);
//     the roof overhang (frame, drawn yellow) about 5.5-6 ft all round.  "1 1/2" and "1 1/2 & B".
//   - Rebuilt Oct 1945 - Apr 1946 (Milwaukee Magazine Jan and Jun 1946; 1946 annual report):
//     flat roof, north addition - that later form is NOT this file (TDQ).
//
//   - PHOTOS (Tom 15 Dec 2026: book scans pg 19 "circa 1900" track side, pg 38 postcard
//     "Milwaukee Depot Sioux Falls S.Dak." with a streetcar): full hip roof with a bell-cast kick to
//     a short ridge and a centre chimney (NOT a flat deck), wide eaves, one gabled dormer with a
//     round-headed two-light window and two eyebrow dormers on each long side, and the roof carried
//     on past the north end as a platform canopy on posts with knee braces.  Opened 4 Mar 1895
//     (Evening Argus-Leader, Sioux Falls, 2 Mar 1895); the old depot burned on 4 July 1894.
//
//  ESTIMATE (no plan found yet): wall height (plate 15 ft), roof pitch 0.75 / ft with a
//   bell-cast kick (photo proportions), dormer places and sizes, canopy length 16 ft,
//   the half storey in the roof (not drawn), floor 3 ft above grade (basement),
//   every window and door place and size, chimneys, platform, colours (quartzite pink-red
//   #A8746A from the stone itself; trim default dark gray; dark shingle roof), and the whole
//   interior: general waiting room at the 5th St end running into the wing, women's waiting
//   room in the wing's outer end, agent / ticket office with the track-side bay, baggage and
//   express room at the north end.
//
//  Builder: ../../../_common/rsw_depot.scad (x along the track, y = 0 town / west side, track
//  side +y toward Phillips Ave, feet).  x = 0 is the 5th St (south) end.
//  SCALE 29 G, 48 O, 87 HO.  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#A8746A";   // Sioux quartzite, pink-red (ESTIMATE shade)
COL_ROOF  = "#4E4A46";   // ESTIMATE
FLOOR = 3;               // basement under the main block ("1 1/2 & B"), ESTIMATE height
PL = 15; RISE = 0.75; OV = 6;

// [x0, len, y0, wid, plate, rise, roof, overhang, siding]  roof 5 = drawn below (truncated hips), siding 3 = stone
BLKS = [[0, 56, 0, 32, PL, RISE, 5, OV, 3],          // main block (Sanborn 1896)
        [13, 14.5, 0, 47, PL, RISE, 5, OV, 3],       // wing, inner step
        [0, 13, 0, 57, PL, RISE, 5, OV, 3]];         // wing, outer step at the 5th St corner
// windows [x, side, w, h, sill, blk]  side 0 town, 1 track, 2 x-min end (5th St), 3 x-max end
WINS = [[6, 0, 3.5, 7, 5.5], [20, 0, 3.5, 7, 5.5], [33, 0, 3.5, 7, 5.5], [41, 0, 3.5, 7, 5.5],
        [8, 2, 3.5, 7, 5.5, 2], [20, 2, 3.5, 7, 5.5, 2], [44, 2, 3.5, 7, 5.5, 2], [52, 2, 3.5, 7, 5.5, 2],
        [10, 3, 3.5, 7, 5.5], [22, 3, 3.5, 7, 5.5],
        [32, 1, 3.5, 7, 5.5], [45, 1, 3.5, 7, 5.5],
        [9.5, 1, 3.5, 7, 5.5, 2], [20.25, 1, 3.5, 7, 5.5, 1],
        [40, 3, 3.5, 7, 5.5, 1], [52, 3, 3.5, 7, 5.5, 2]];
// doors [x, side, w, h, type, blk]  type 0 passenger, 1 double / baggage
DOORS = [[27, 0, 5, 9, 1],                 // town-side entrance to the general waiting room
         [3.5, 1, 4, 8, 0, 2],             // women's waiting room door at the Phillips Ave end
         [30.5, 1, 5, 9, 1],               // track-side waiting room door
         [50, 1, 7, 8, 1],                 // baggage and express, track side
         [50, 0, 6, 8, 1],                 // baggage, wagon side
         [16, 3, 4, 8, 0]];                // north end door
BAYS  = [[38.5, 1, 10, 3]];                // operator's bay, track side of the agent's office
CHIMS = [[22, 16, 34.5], [6.5, 44, 26], [44, 16, 34.5]];   // ESTIMATE
ROOMS = [[0, 32, 0], [32, 11, 1], [43, 13, 2]];   // waiting (runs into the wing), agent, baggage - ESTIMATE

depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS,
      plat = [27.5, 100, 26, 0.4], rooms = ROOMS);

// ---- full hip roofs with a bell-cast kick (photos pg 19 / pg 38, 15 Dec 2026; was a flat-deck guess)
// local hip: the builder's hip takes its rise from the y width, which made the deep narrow wing spike;
// here the run is half the narrower side, so the wing ridges sit below the main ridge (as in the photos).
module hip_bc(x0, l, y0, w, plate, rise, ov) {
    eave = plate - ov * rise;  run = (min(l, w) + 2 * ov) / 2;  base = eave + ov * rise * 0.45;
    paint("roof") {
        hull() { fbox(x0 - ov, y0 - ov, base, l + 2 * ov, w + 2 * ov, 0.6);
                 if (l >= w) fbox(x0 + w / 2, y0 + w / 2 - 0.05, base + rise * 1.25 * (run - ov * 0.4), max(l - w, 0.1), 0.1, 0.6);
                 else fbox(x0 + l / 2 - 0.05, y0 + l / 2, base + rise * 1.25 * (run - ov * 0.4), 0.1, max(w - l, 0.1), 0.6); }
        hull() { fbox(x0 - ov, y0 - ov, eave, l + 2 * ov, w + 2 * ov, 0.4);
                 fbox(x0 - ov * 0.4, y0 - ov * 0.4, eave + ov * rise * 0.6, l + ov * 0.8, w + ov * 0.8, 0.4); }
    }
    paint("trim") fbox(x0 - ov, y0 - ov, eave - 0.6, l + 2 * ov, w + 2 * ov, 0.6);
}
if (DEPOT_ROOF) for (b = BLKS) hip_bc(b[0], b[1], b[2], b[3], b[4], b[5], b[7]);

// ---- dormers (photos): gabled dormer with a round-headed window + 2 eyebrows per long side. Places ESTIMATE.
// gabled dormer: front face at yf, facing s (+1 track, -1 town), centre x
module gable_dormer(x, yf, s) {
    w = 7; d = 8; z0 = 16; h = 7; r = 4.5;
    y0 = s > 0 ? yf - d : yf;
    paint("stone") fbox(x - w / 2, y0, z0, w, d, h);
    paint("stone") translate([ft(x - w / 2), ft(y0), ft(z0 + h)]) rotate([90, 0, 90]) mirror([1, 0, 0]) translate([-ft(d), 0, 0])
        linear_extrude(ft(w)) polygon([[0, 0], [ft(d), 0], [s > 0 ? ft(d) : 0, ft(r)]]);
    paint("roof") for (m = [0, 1]) hull() {           // two roof slopes over the dormer
        fbox(m ? x + w / 2 : x - w / 2 - 0.6, y0 - (s > 0 ? 0 : 0.6), z0 + h - 0.2, 0.6, d + 0.6, 0.4);
        fbox(x - 0.2, y0 - (s > 0 ? 0 : 0.6), z0 + h + r, 0.4, d + 0.6, 0.4);
    }
    paint("glass") translate([ft(x), ft(s > 0 ? yf : yf - 0.1), ft(z0 + 1.5)]) {   // two lights, round head
        for (dx = [-1.05, 1.05]) translate([ft(dx - 0.9), 0, 0]) cube([ft(1.8), ft(0.15), ft(3.5)]);
        translate([0, 0, ft(3.5)]) rotate([-90, 0, 0]) cylinder(r = ft(1.95), h = ft(0.15), $fn = 24);
    }
}
module eyebrow(x, yf, s) {
    paint("roof") intersection() {
        translate([ft(x), ft(s > 0 ? yf - 8 : yf), ft(17.8)]) rotate([-90, 0, 0]) scale([1, 0.5, 1]) cylinder(r = ft(3.5), h = ft(8), $fn = 32);
        fbox(x - 4, yf - 9, 17.8, 8, 18, 4);
    }
    paint("glass") translate([ft(x), ft(s > 0 ? yf : yf - 0.1), ft(18)]) rotate([-90, 0, 0]) scale([1, 0.32, 1]) cylinder(r = ft(2.2), h = ft(0.12), $fn = 24);
}
if (DEPOT_ROOF) {
    gable_dormer(40, 31.2, 1);  eyebrow(31, 31.5, 1);  eyebrow(50, 31.5, 1);     // track side, beyond the wing
    gable_dormer(26, 0.8, -1);  eyebrow(9, 0.5, -1);   eyebrow(44, 0.5, -1);     // town side
    // north-end platform canopy: roof carried on 16 ft past the end (photo pg 19), posts with knee braces
    paint("roof") hull() { fbox(56, -OV, 9.5, 16, 32 + 2 * OV, 0.4); fbox(56, 6, 12.5, 12, 20, 0.4); }
    paint("trim") fbox(56, -OV, 8.9, 16, 32 + 2 * OV, 0.6);
    paint("trim") for (y = [1, 31]) { fbox(69.5, y - 0.3, 0.5, 0.6, 0.6, 8.4);
        translate([ft(69.8), ft(y), ft(6.5)]) rotate([0, -45, 0]) translate([-ft(0.2), -ft(0.2), 0]) cube([ft(0.4), ft(0.4), ft(3.2)]);
        translate([ft(69.8), ft(y), ft(6.5)]) rotate([0, 45, 0]) translate([-ft(0.2), -ft(0.2), 0]) cube([ft(0.4), ft(0.4), ft(3.2)]); }
}

// ---- wing interior (ESTIMATE): women's waiting room in the outer end, benches, stair to the half storey
if (DEPOT_INTERIOR) {
    paint("stucco") {
        fbox(0.75, 32, FLOOR, 4.5, 0.4, PL - FLOOR - 0.4);            // women's room front, doorway 3.5 ft
        fbox(8.75, 32, FLOOR, 4.25, 0.4, PL - FLOOR - 0.4);
        fbox(5.25, 32, FLOOR + 7.5, 3.5, 0.4, PL - FLOOR - 7.9);
    }
    bench(1.5, 54.5, 10, 1);                                           // women's room benches
    bench(1.5, 33.5, 3, 0);
    bench(14, 45.5, 13, 1);                                            // general waiting room, wing part
    bench(14, 33, 13, 0);
    paint("doors") for (i = [0 : 7]) fbox(44.5, 1.2 + i * 1.1, FLOOR + i * 1.25, 3.5, 1.1, 0.25);   // stair to the half storey
    paint("trim") fbox(4, 49, FLOOR, 2, 2, 3.2);                       // women's room stove
}
