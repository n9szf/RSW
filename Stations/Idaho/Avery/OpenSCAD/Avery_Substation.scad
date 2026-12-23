// =====================================================================
//  MILWAUKEE ROAD - AVERY, IDAHO SUBSTATION (1915-17, Rocky Mountain electrification, west terminal)
//  Rib Side Works, ST-08 (22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared depot builder.
//
//  KNOWN
//   - Substations Harlowton - Avery listed in the Employes' Magazine Aug 1915 (Avery the west
//     terminal substation); Oct 1915 pp 12-14: brick buildings, a transformer (high tension) room
//     and a motor-generator (low tension) room divided by a brick wall with tin-clad doors; office
//     in a corner of the MG room with a bay; concrete floor with a standard-gauge track, steel car
//     and turntable for moving machines; inside walls and ceilings white over a 5 ft green
//     wainscot, doors, sash, steel and machines black.  Two-unit stations: transformer room
//     30 x 87 ft, MG room 40 x 60 ft (flat roofs).  Avery, East Portal and Drexel have PITCHED roofs
//     for the Bitter Root snow and are somewhat larger (horn gaps indoors).
//   - Current on at Avery in January 1917 (Magazine Feb 1917; "they date everything in Avery
//     from the year the substation was built", Mar 1917).  Two operators' bungalows with a creek
//     between them (Magazine Jul 1919).
//   - Photo 1915 (NARA 298403, public domain, filed as "railroad station"): red-brown brick, two
//     gabled blocks of different height joined by a lower hipped part with a hooded door; tall
//     round-headed windows high in the gables; a big freight door on the track side.
//     Aug 1974 photos (wx4.org): still the tallest building in Avery, behind the depot.
//
//  ESTIMATE: every size (block A 30 x 90 ft ridge across the track, block B 60 x 40 ft ridge along
//   the track, link 20 x 30 ft), heights, pitches, openings (rectangular - the arched heads are
//   not drawn), machine count and sizes, colours (brick #8E4A36, trim dark gray, roof dark).
//  Interior: transformer room (block A) with transformers and horn-gap frames; MG room (block B)
//  with two motor-generator sets, switchboard, floor track and turntable; office in the link.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).  x along the track, y = 0
//  hill side, track side +y.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 0.6;
BLKS = [[0, 30, 0, 90, 30, 0.7, 2, 2, 2],        // A transformer room, gable end to the tracks
        [50, 60, 50, 40, 28, 0.7, 1, 2, 2],      // B motor-generator room, ridge along the track
        [29.5, 21, 60, 30, 16, 0.5, 0, 2, 2]];   // link: office and entrance (hooded door)
WINS = [[10, 1, 4, 10, 12], [20, 1, 4, 10, 12], [15, 1, 5, 6, 30, 0],
        [60, 1, 5, 12, 10, 1], [75, 1, 5, 12, 10, 1], [90, 1, 5, 12, 10, 1], [105, 1, 5, 12, 10, 1],
        [70, 3, 6, 10, 26, 1], [35, 1, 3, 6, 4, 2],
        [15, 0, 4, 10, 12], [20, 2, 4, 10, 12], [45, 2, 4, 10, 12], [70, 2, 4, 10, 12], [70, 0, 5, 10, 10, 1], [95, 0, 5, 10, 10, 1]];
DOORS = [[42, 1, 4, 8, 0, 2], [82, 1, 10, 13, 2, 1], [25, 3, 8, 12, 2, 0]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, rooms = [[0, 30, 6]]);
// door hood over the office door (photo)
if (DEPOT_ROOF) paint("roof") hull() { fbox(39, 90, 9.5, 6, 0.2, 0.3); fbox(39, 93, 8.6, 6, 0.2, 0.3); }

if (DEPOT_INTERIOR) {
    // green wainscot 5 ft (Magazine Oct 1915) - drawn with the trim paint
    paint("trim") {
        fbox(0.8, 0.8, FLOOR, 0.1, 88.4, 5); fbox(29.1, 0.8, FLOOR, 0.1, 88.4, 5);
        fbox(50.8, 50.8, FLOOR, 58.4, 0.1, 5); fbox(50.8, 89.1, FLOOR, 58.4, 0.1, 5);
    }
    // transformer room: three transformers per bank, 2 banks, horn-gap frames high on the wall
    paint("trim") {
        for (y = [8, 22, 36, 52, 66], x = [5]) { fbox(x, y, FLOOR, 7, 7, 10); translate([ft(x + 3.5), ft(y + 3.5), ft(FLOOR + 10)]) cylinder(r = ft(0.6), h = ft(3), $fn = 10); }
        for (y = [10 : 12 : 80]) fbox(22, y, 14, 6, 0.4, 8);
        fbox(1, 2, FLOOR, 28, 1.4, 0.2);
    }
    // motor-generator room: two sets on the floor, switchboard along the hill wall, floor track and turntable
    paint("trim") {
        for (x = [58, 82]) { fbox(x, 60, FLOOR, 18, 8, 2.5);
            translate([ft(x), ft(64), ft(FLOOR + 5.5)]) rotate([0, 90, 0]) { cylinder(r = ft(4), h = ft(5), $fn = 24); translate([0, 0, ft(6)]) cylinder(r = ft(3.4), h = ft(6), $fn = 24); translate([0, 0, ft(13)]) cylinder(r = ft(4), h = ft(5), $fn = 24); } }
        fbox(54, 51.2, FLOOR, 40, 1.5, 8);
        fbox(52, 76, FLOOR, 56, 0.3, 0.1); fbox(52, 80.5, FLOOR, 56, 0.3, 0.1);       // floor track rails
        translate([ft(80), ft(78), ft(FLOOR)]) cylinder(r = ft(5), h = ft(0.15), $fn = 32);   // turntable
        fbox(65, 75.5, FLOOR + 0.3, 8, 5.6, 1.2);                                      // steel car
    }
    paint("doors") { fbox(32, 75, FLOOR, 6, 3, 2.6); fbox(43, 63, FLOOR, 5, 1.5, 6); }   // office desk, cabinet
}
