// =====================================================================
//  MILWAUKEE ROAD - MARION, IOWA DEPOT (1888, era about 1911: division point, before the 1938 office wing)
//  Rib Side Works, ST-11 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Built 1888 by contractor Amos H. Connor of Cedar Rapids for nearly $30,000, at Broad and Meridian
//     (6th Ave and 11th St); red pressed brick, inside finished in pine, oak and hard maple; ground floor
//     ladies' and gentlemen's waiting rooms and the ticket office; upstairs the superintendent's office with
//     a bay window over the tracks and the dispatchers' offices (Cedar Rapids Gazette, Langton; Wikipedia,
//     from HAER IA-28 and the NRHP nominations); baggage / mail room (Wikipedia).
//   - Division point 1887-1918 (marker); 1938 two-storey office extension (marker; HAER photo); last
//     passenger train 30 Apr / 2 May 1971; roof moved 1 Apr 1988 to City Square Park as a pavilion.
//   - Photos: 1911 Kropp postcard 4971 (colour: red brick, dark slate-gray roofs, a steep hip roof on a
//     two-storey centre with a one-storey hipped skirt all round, chimney on the ridge); HAER IA-28-1
//     (1980s, south / track side: upper-floor bay under a cross gable over a deep hipped platform roof on
//     posts).
//
//  ESTIMATE: every size (one-storey block 80 x 34 ft, two-storey centre 40 x 28 ft, plates 12 and 25 ft,
//   pitches), the 10 ft track-side roof on posts (HAER shows it; postcard shows posts at the corners),
//   every opening, room lengths, upstairs plan, colours (brick #8E4A36, trim dark gray, slate roof).
//  Interior: ladies' waiting room (west), ticket office, gentlemen's waiting room, baggage and mail room;
//  stair to the upper floor; upstairs chief clerk, superintendent's office with the bay, dispatchers'
//  office (train sheet tables).  x along the track (x = 0 west), y = 0 street (north) side, track +y (south).
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_ROOF = "#4A4E54";        // slate gray (postcard)
FLOOR = 1.5; PL0 = 12; PL1 = 25; UPF = 12.4;
CX = 12; CL = 40; CY = 3; CW = 28;                     // two-storey centre
BLKS = [[0, 80, 0, 34, PL0, 0.45, 5, 0, 2],           // one-storey block (roof drawn below)
        [CX, CL, CY, CW, PL1, 0.95, 0, 2, 2]];         // two-storey centre, steep hip
WINS = [[5, 1, 3.5, 7, 3.5], [11, 1, 3.5, 7, 3.5], [26, 1, 3.5, 7, 3.5], [44, 1, 3.5, 7, 3.5], [50, 1, 3.5, 7, 3.5], [74, 1, 3.5, 7, 3.5],
        [5, 0, 3.5, 7, 3.5], [16, 0, 3.5, 7, 3.5], [40, 0, 3.5, 7, 3.5], [50, 0, 3.5, 7, 3.5], [72, 0, 3.5, 7, 3.5],
        [10, 2, 3.5, 7, 3.5], [24, 2, 3.5, 7, 3.5], [17, 3, 3.5, 7, 3.5],
        [18, 0, 3, 6, 16, 1], [26, 0, 3, 6, 16, 1], [38, 0, 3, 6, 16, 1], [46, 0, 3, 6, 16, 1],
        [18, 1, 3, 6, 16, 1], [46, 1, 3, 6, 16, 1], [10, 2, 3, 6, 16, 1], [22, 2, 3, 6, 16, 1], [10, 3, 3, 6, 16, 1], [22, 3, 3, 6, 16, 1]];
DOORS = [[17, 1, 4, 8.5, 1], [38, 1, 4, 8.5, 1], [66, 1, 6, 8.5, 1], [28, 0, 4, 8.5, 1], [62, 0, 6, 8.5, 1], [26, 3, 4, 8.5, 0]];
CHIMS = [[32, 17, 42], [70, 17, 22.5]];
ROOMS = [[0, 20, 4], [20, 14, 1], [34, 24, 0], [58, 22, 2]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-20, 120, 16, 0.5], rooms = ROOMS);

// one-storey hipped skirt roof around the centre: town / end eaves 3 ft, track side 10 ft on posts (HAER)
OT = 3; OK = 10; EV = PL0 - 0.5;
if (DEPOT_ROOF) {
    paint("roof") difference() {
        hull() { fbox(-OT, -OT, EV, 80 + 2 * OT, 34 + OT + OK, 0.4);
                 fbox(8, 10, EV + 7.5, 64, 14, 0.4); }
        fbox(CX + 0.3, CY + 0.3, 0, CL - 0.6, CW - 0.6, 60);
    }
    paint("trim") fbox(-OT, -OT, EV - 0.6, 80 + 2 * OT, 34 + OT + OK, 0.6);
}
paint("trim") for (x = [-2 : 12 : 82]) fbox(x, 34 + OK - 1.2, 0.5, 0.8, 0.8, EV - 0.5);     // canopy posts
// upper-floor bay under a cross gable, track side of the superintendent's office (HAER, Gazette)
paint("brick") fbox(27, CY + CW, UPF, 10, 3.5, PL1 - UPF);
paint("glass") for (x = [28, 31.2, 34.4]) fbox(x, CY + CW + 3.5, UPF + 3, 2.6, 0.1, 5.5);
if (DEPOT_ROOF) paint("roof") for (s = [0, 1]) hull() { fbox(s ? 32 : 26, CY + CW - 2, PL1 - 0.3, 6, 7, 0.4); fbox(31.8, CY + CW - 2, PL1 + 5, 0.4, 7, 0.4); }
paint("brick") translate([ft(27), ft(CY + CW + 3.5), ft(PL1)]) rotate([90, 0, 0]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(10), 0], [ft(5), ft(4.6)]]);

// upper floor (only inside the two-storey centre) and its rooms - ESTIMATE
if (DEPOT_INTERIOR) {
    hu = PL1 - UPF - 1.0;
    paint("doors") difference() { fbox(CX + 0.75, CY + 0.75, UPF, CL - 1.5, CW - 1.5, 0.5); fbox(CX + 1, CY + 1, UPF - 1, 4, 12, 3); }
    paint("doors") for (i = [0 : 9]) fbox(CX + 1, CY + 1 + i * 1.2, FLOOR + i * 1.1, 4, 1.2, 0.3);       // stair
    paint("stucco") { fbox(24, CY + 0.75, UPF + 0.5, 0.4, CW - 1.5, hu); fbox(40, CY + 0.75, UPF + 0.5, 0.4, CW - 1.5, hu); }
    paint("doors") {
        fbox(29, CY + CW - 6, UPF + 0.5, 6, 3, 2.6);                                  // superintendent's desk at the bay
        fbox(14, CY + 14, UPF + 0.5, 6, 3, 2.6); fbox(13, CY + 2, UPF + 0.5, 8, 1.5, 6);   // chief clerk, files
        for (y = [8, 16, 24]) fbox(42, CY + y - 3, UPF + 0.5, 8, 3, 2.8);             // dispatchers' train-sheet tables
    }
}
