// =====================================================================
//  OMAHA UNION STATION (Union Passenger Terminal, 1931) - the Milwaukee Road's Omaha terminal
//  Rib Side Works, ST-22 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE, simple masses;
//  uses the depot builder only for paints and helpers.  Not in the generator.
//
//  KNOWN
//   - Gilbert Stanley Underwood, Art Deco; begun 29 Jul 1929, finished 15 Jan 1931; steel frame clad
//     in beige glazed terra cotta cast to look like ashlar; flat roofs behind parapets (NHL
//     nomination 2021; Wikipedia).  Milwaukee Road trains Omaha - Chicago (Arrow, Midwest Hiawatha;
//     Wikipedia station table; Employes' Magazine May 1913 "running to the Union Depot at Omaha").
//     Passenger service ended 1971; Durham Museum since 1973; NRHP 1971, NHL 2016.
//   - NHL 2021: footprint about 440 x 90 ft on an east-west axis; five-storey central block with the
//     Great Hall, 50 ft high; two-storey wings, four-storey centre of the west pylon; ticket office
//     on the north side projecting 18 ft into the hall with twelve booths; Belgian Black marble
//     wainscot, St. Genevieve Golden Vein faux marble, Caen plaster; harlequin terrazzo floor (brown
//     and tan, black borders); brass and frosted-glass chandeliers about a ton each; six 20 ft and
//     two 10 ft double-sided benches; dining room with a serpentine lunch counter in the east wing;
//     baggage counter in the east hyphen; track level 24 ft high below; 13 tracks, nine platforms
//     at grade; stairs to the platforms (escalators 1939).
//   - Photo (web, today): track side - tall centre block with five tall window bays, stepped lower
//     wings, a long low track-level concourse building with clerestory in front.
//
//  ESTIMATE: every block size and height except those above, window sizes and places, the
//   track-level concourse (480 x 30 ft), colours (terra cotta #D9CBA8, trim #6E6556, dark windows),
//   interior fittings places (benches, ticket office, chandeliers, lunch counter, baggage counter).
//  Axes: x east-west (x = 0 west end), y = 0 north (street side), track side +y (south), z = 0 track
//  level; the street floor and Great Hall floor are at z = 24.  SCALE 29 / 48 / 87.
//  Switches: ROOF (false = look in), INTERIOR (default true).
// =====================================================================
SCALE = 87;   // big building: HO default (29 G / 48 O also work)
include <../../../_common/rsw_depot.scad>
COL_STONE = "#D9CBA8";   // beige glazed terra cotta (NHL)
COL_TRIM  = "#6E6556";
COL_FOUND = "#B9A27E";   // terrazzo, tan
ROOF = true; INTERIOR = true;
SF = 24;                 // street / hall floor above track level (NHL: track level 24 ft)
module shell(x, y, z, l, w, h, t = 1.5)   // hollow block; open top when ROOF = false
    difference() { fbox(x, y, z, l, w, h); fbox(x + t, y + t, z + 0.5, l - 2 * t, w - 2 * t, h - (ROOF ? 1.2 : -1)); }
// --- masses
paint("stone") {
    shell(0, 0, 0, 440, 90, SF);                       // track level storey
    shell(140, 0, SF, 160, 90, 62);                    // central block with the Great Hall (to z 86)
    shell(0, 6, SF, 140, 78, 30);  shell(300, 6, SF, 140, 78, 30);   // two-storey wings
    shell(20, 10, SF, 44, 70, 50);                     // west pylon, four-storey centre
    shell(-20, 96, 0, 480, 30, 18);                    // track-level concourse / platform building (photo) ESTIMATE
}
if (ROOF) paint("roof") { fbox(141, 1, SF + 61, 158, 88, 0.5); fbox(1, 7, SF + 29, 138, 76, 0.5); fbox(301, 7, SF + 29, 138, 76, 0.5);
                          fbox(21, 11, SF + 49, 42, 68, 0.5); fbox(-19, 97, 17, 478, 28, 0.5); fbox(1, 1, SF - 0.6, 438, 88, 0.5); }
// clerestory on the concourse roof
if (ROOF) paint("glass") fbox(0, 106, 18.5, 440, 10, 3);
// --- tall Great Hall windows, five each side; wing windows; parapet trim
paint("glass") for (s = [0, 1], i = [0 : 4]) fbox(158 + i * 28, s ? 89.95 : -0.1, SF + 10, 12, 0.15, 40);
paint("trim") for (s = [0, 1], i = [0 : 5]) fbox(152 + i * 28, s ? 90 : -0.6, SF, 4, 0.6, 62);       // vertical piers
paint("glass") for (s = [0, 1], x = [10 : 14 : 130], k = [0, 1]) for (xx = [x, x + 300]) fbox(xx, s ? 83.95 : 5.9, SF + 6 + k * 13, 6, 0.15, 7);
paint("glass") for (x = [-10 : 16 : 450]) fbox(x, 125.95, 4, 10, 0.15, 9);                        // concourse windows
module ring(x, y, z, l, w, h, t = 2.3) difference() { fbox(x, y, z, l, w, h); fbox(x + t, y + t, z - 1, l - 2 * t, w - 2 * t, h + 2); }
paint("trim") { ring(139, -0.8, SF + 60, 162, 91.6, 2); ring(-0.8, 5.2, SF + 28, 141, 79.6, 2); ring(299, 5.2, SF + 28, 141.6, 79.6, 2); }
// street entrance canopy (north side, "OMAHA UNION STATION")
paint("trim") fbox(190, -12, SF + 14, 60, 12, 1.2);
paint("doors") fbox(200, -0.3, SF, 40, 0.3, 12);
// platforms and stair house to them (ESTIMATE)
paint("platform") for (i = [0 : 3]) fbox(-40, 135 + i * 30, 0, 520, 14, 0.6);
paint("roof") for (i = [0 : 3]) fbox(-20, 136 + i * 30, 13, 480, 12, 0.6);        // umbrella sheds
paint("trim") for (i = [0 : 3], x = [-20 : 30 : 460]) fbox(x, 141.5 + i * 30, 0.6, 0.8, 0.8, 12.4);

// --- interior (ESTIMATE places; NHL finishes)
if (INTERIOR) {
    paint("foundation") fbox(141.5, 1.5, SF + 0.5, 157, 87, 0.12);                  // terrazzo floor
    paint("doors") {
        for (r = [0 : 2], s = [0, 1]) let (x = 160 + s * 62, y = 32 + r * 14) {     // six 20 ft and two 10 ft double-sided benches
            fbox(x, y, SF + 0.6, 20, 3.2, 1.6); fbox(x, y + 1.4, SF + 0.6, 20, 0.4, 3.4); }
        for (s = [0, 1]) let (x = 190 + s * 40) { fbox(x, 74, SF + 0.6, 10, 3.2, 1.6); fbox(x, 75.4, SF + 0.6, 10, 0.4, 3.4); }
        fbox(170, 1.5, SF + 0.5, 100, 18, 9);                                        // ticket office, 18 ft into the hall
        fbox(320, 30, SF + 0.5, 3, 30, 3.6);  fbox(340, 30, SF + 0.5, 3, 30, 3.6);   // serpentine lunch counter (as two runs)
        fbox(120, 30, SF + 0.5, 18, 3, 3.6);                                         // baggage counter, west hyphen side
    }
    paint("sash") for (i = [0 : 11]) fbox(172 + i * 8.2, 19.4, SF + 3.6, 6, 0.2, 4.5);  // twelve booth windows
    paint("trim") fbox(141.6, 1.6, SF + 0.5, 156.8, 0.2, 7);                         // black marble wainscot (north wall)
    paint("trim") fbox(141.6, 88.2, SF + 0.5, 156.8, 0.2, 7);
    paint("sash") for (i = [0 : 2]) translate([ft(185 + i * 35), ft(45), ft(SF + 30)]) cylinder(r = ft(3), h = ft(8), $fn = 16);   // chandeliers
    paint("doors") for (i = [0 : 5]) fbox(20 + i * 70, 40, 0.5, 30, 12, 0.3);        // track level: baggage floor carts
}
