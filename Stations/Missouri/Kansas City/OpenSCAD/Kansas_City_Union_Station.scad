// =====================================================================
//  KANSAS CITY UNION STATION (1914) - the Milwaukee Road's Kansas City passenger terminal
//  Rib Side Works, ST-21 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple masses;
//  uses the depot builder only for paints and helpers.  Not in the generator.
//
//  KNOWN
//   - Jarvis Hunt, Beaux-Arts; opened 30-31 Oct 1914 (Wikipedia; Employes' Magazine Jul 1914 pp 7-9
//     "The New Kansas City Terminal": front elevation, a through station - trains "head out", sixteen
//     through tracks and eight sheds, site at Main St near 24th St above flood level; Nov 1914:
//     formally opened Oct 31st; Feb 1915: the Milwaukee's superintendent moved to the 21st and
//     Baltimore Ave freight station, just across the tracks from the new Union Station).
//   - NRHP nomination (Missouri SHPO): head house 510 x 150 ft, 126 ft high above the south plaza;
//     three arches nearly 90 ft high on both long sides; ticket lobby (Grand Hall) 240 x 100 ft,
//     108 ft to the coffered ceiling; three-storey side wings with corner pavilions (offices,
//     baggage, restaurant); rear "T" (waiting room and concourse) 450 ft north over the tracks,
//     8 bays each with a segment-arch clerestory window over a flat-arch window; stairs (escalators
//     1947) from the Midway down to the tracks; no train shed - platform canopies; grey-white
//     Bedford limestone over polished granite; warm rosy-brown marble inside; clock in the arch
//     between lobby and waiting room; ticket counter originally semi-circular.  Wikipedia: Grand Hall
//     ceiling 95 ft, three 3,500 lb chandeliers, 6 ft clock; closed 1983, restored 1997-99.
//
//  ESTIMATE: the rear T width (80 ft) and height, the track level 30 ft below the plaza (drawn as a
//   podium under the head house), pier places, window sizes, six of the sixteen tracks drawn, the
//   platform canopies, colours (limestone #D6D2C4, granite #8E8A84, dark roof), interior places
//   (semi-circular ticket counter, benches in the waiting room, chandeliers, clock).
//  Axes: x east-west, y = 0 south (Pershing Rd plaza side), tracks to the north (+y), running along x
//  under the rear T.  z = 0 track level; plaza / lobby floor at z = 30.  SCALE 87 default.
//  Switches: ROOF (false = look in), INTERIOR (default true).
// =====================================================================
SCALE = 87;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#D6D2C4";   // Bedford limestone, grey-white
COL_FOUND = "#8E8A84";   // granite base
ROOF = true; INTERIOR = true;
PZ = 30;                 // plaza / lobby floor above track level (ESTIMATE)
module shell(x, y, z, l, w, h, t = 2)
    difference() { fbox(x, y, z, l, w, h); fbox(x + t, y + t, z + 0.5, l - 2 * t, w - 2 * t, h - (ROOF ? 1.5 : -1)); }
module ring(x, y, z, l, w, h, t = 3) difference() { fbox(x, y, z, l, w, h); fbox(x + t, y + t, z - 1, l - 2 * t, w - 2 * t, h + 2); }
// --- podium (granite base) and head house
paint("foundation") difference() { fbox(-10, -10, 0, 530, 170, PZ); fbox(0, 0, -1, 510, 150, PZ + 2); }
paint("foundation") ring(0, 0, PZ, 510, 150, 8, 2);
paint("stone") {
    shell(135, 25, PZ, 240, 100, 110);                  // ticket lobby / Grand Hall block (to z 140)
    shell(0, 0, PZ, 135, 150, 46);  shell(375, 0, PZ, 135, 150, 46);   // three-storey side wings
    for (x = [0, 475]) shell(x, -4, PZ, 35, 158, 56);  // corner pavilions
    shell(215, 150, PZ, 80, 450, 58);                   // rear T: waiting room and concourse over the tracks
}
paint("stone") for (y = [170 : 50 : 580]) for (x = [215, 287]) fbox(x, y, 0, 8, 6, PZ);    // piers between tracks
if (ROOF) paint("roof") { fbox(136, 26, PZ + 109, 238, 98, 0.8); fbox(1, 1, PZ + 45, 133, 148, 0.8); fbox(376, 1, PZ + 45, 133, 148, 0.8);
                          fbox(216, 151, PZ + 57, 78, 448, 0.8); for (x = [0, 475]) fbox(x + 1, -3, PZ + 55, 33, 156, 0.8); }
paint("trim") { ring(133, 23, PZ + 104, 244, 104, 6); ring(-1, -1, PZ + 42, 512, 152, 4); ring(213, 148, PZ + 54, 84, 454, 4); }
// --- the three great arches on both long faces of the lobby block (glass)
paint("glass") for (s = [0, 1], i = [0 : 2]) let (x = 160 + i * 70) {
    fbox(x, s ? 124.95 : 24.9, PZ + 12, 50, 0.15, 60);
    translate([ft(x + 25), ft(s ? 125.05 : 24.85), ft(PZ + 72)]) rotate([90, 0, 0]) cylinder(r = ft(25), h = ft(0.15), $fn = 32);
}
paint("trim") for (s = [0, 1], i = [0 : 3]) fbox(150 + i * 70, s ? 125 : 22, PZ, 10, 3, 104);      // piers / columns
// wing windows, three storeys
paint("glass") for (x = [10 : 24 : 120], k = [0 : 2]) for (xx = [x, x + 375]) fbox(xx, -0.1, PZ + 6 + k * 13, 8, 0.15, 8);
// rear T windows: 8 bays each side, segment-arch clerestory over a flat-arch window (NRHP)
paint("glass") for (s = [0, 1], i = [0 : 7]) let (y = 160 + i * 55) {
    fbox(s ? 295.05 : 214.8, y, PZ + 6, 0.15, 36, 18);
    fbox(s ? 295.05 : 214.8, y + 3, PZ + 30, 0.15, 30, 22);
}
// --- tracks are drawn by the renderer; platforms and canopies (6 of 16 tracks) ESTIMATE
paint("platform") for (i = [0 : 2]) fbox(-100, 190 + i * 140, 0, 710, 16, 0.6);
paint("roof") for (i = [0 : 2]) fbox(-80, 191 + i * 140, 13, 670, 14, 0.6);
paint("trim") for (i = [0 : 2], x = [-80 : 30 : 590]) fbox(x, 197.6 + i * 140, 0.6, 0.8, 0.8, 12.4);
paint("doors") for (i = [0 : 2]) fbox(250, 192 + i * 140, 0.6, 10, 12, PZ - 0.6);   // stair towers up into the T

// --- interior (ESTIMATE places)
if (INTERIOR) {
    paint("platform") fbox(137, 27, PZ + 0.5, 236, 96, 0.12);                             // marble floor (grey)
    paint("doors") {
        difference() { translate([ft(255), ft(105), ft(PZ + 0.5)]) cylinder(r = ft(22), h = ft(4), $fn = 48);       // semi-circular ticket counter
                       translate([ft(255), ft(105), ft(PZ)]) cylinder(r = ft(19), h = ft(6), $fn = 48);
                       fbox(225, 105, PZ - 1, 60, 30, 8); }
        for (r = [0 : 13], s = [0, 1]) let (x = 222 + s * 36, y = 170 + r * 30) {           // waiting room benches (rear T)
            fbox(x, y, PZ + 0.6, 30, 3.2, 1.6); fbox(x, y + 1.4, PZ + 0.6, 30, 0.4, 3.4); }
        for (r = [0 : 3]) fbox(150 + r * 55, 40, PZ + 0.6, 30, 3, 1.6);                      // lobby benches
    }
    paint("sash") for (i = [0 : 2]) translate([ft(185 + i * 70), ft(75), ft(PZ + 60)]) cylinder(r = ft(6), h = ft(12), $fn = 16);  // chandeliers
    paint("trim") translate([ft(255), ft(126), ft(PZ + 45)]) rotate([90, 0, 0]) cylinder(r = ft(3), h = ft(2), $fn = 24);           // clock in the arch
    paint("stucco") fbox(217, 151.5, PZ + 0.5, 76, 447, 0.12);                             // waiting room floor
}
