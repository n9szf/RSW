// =====================================================================
//  MILWAUKEE ROAD - OTTUMWA, IOWA PASSENGER STATION (about 1892, joint with the Wabash), AS DRAWN
//  Rib Side Works, ST-24 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN (company drawings, MPL MilwRoad 8076-8080, B&B Dept, J. T. W. Jennings architect, about 1892,
//  sheets 2992-2995 "Ottumwa Passenger Station, joint use of Wabash RR"; PRIVATE - in copyright,
//  modelling only): station beside the Jefferson Street viaduct, reached by the City Track (the
//  company's other Ottumwa station was off Sherman Street on the main line - Ottumwa Junction).
//   - Floor plan: 96 ft 0 in overall; baggage room 20 ft 0 in, men's waiting room 19 ft 9 in, office
//     with an octagonal track-side bay (telegraph table) and men's / ladies' toilets behind it,
//     general waiting room 40 ft 2 in x 21 ft 6 in inside; basement with furnace and coal bin;
//     two entrance stoops (7 ft 6 in and 12 ft 0 in) on the track side.  A pencil note asks to
//     swap the baggage room and the general waiting room ends - NOT applied (built form unknown).
//   - Elevations: one storey, steep hipped roof with wide eaves on brackets, a square louvred
//     cupola with a tall spire and finial at the centre (about 52 ft to the finial), round-arched
//     window heads and two big arched double doors (baggage, general waiting room).
//  ESTIMATE: width 23 ft (21 ft 6 in inside), plate 12.5 ft above grade, floor 2.5 ft (basement),
//   pitch 0.67, eaves 5 ft, cupola 8 x 6.5 ft, office 14 ft long, every opening place and size
//   (arched heads drawn square), colours (RSW default grays - no photo seen), interior fittings.
//  x = 0 at the baggage end; y = 0 street side, track side +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 2.5;
L = 96; W = 23; PL = 12.5; RISE = 0.67; OV = 5;
BLKS = [[0, L, 0, W, PL, RISE, 0, OV, 0]];
WINS = [[15, 1, 3.5, 6.5, 5], [27, 1, 3.5, 6.5, 5], [64, 1, 3.5, 6.5, 5], [88, 1, 3.5, 6.5, 5],
        [8, 0, 3.5, 6.5, 5], [30, 0, 3.5, 6.5, 5], [62, 0, 3.5, 6.5, 5], [72, 0, 3.5, 6.5, 5], [88, 0, 3.5, 6.5, 5],
        [7, 2, 3.5, 6.5, 5], [16, 2, 3.5, 6.5, 5], [7, 3, 3.5, 7, 5], [16, 3, 3.5, 7, 5]];
DOORS = [[7, 1, 7, 9.5, 1], [35, 1, 4, 8.5, 0], [76, 1, 7, 9.5, 1], [40, 0, 4, 8.5, 0], [80, 0, 4, 8.5, 0]];
BAYS = [[48, 1, 14, 4]];                          // octagonal office bay, drawn three-sided
CHIMS = [[20.5, 18, 23]];
ROOMS = [[0, 20.5, 2], [20.5, 20.5, 0], [41, 14, 1], [55, 41, 0]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-20, 136, 14, 2.4], rooms = ROOMS);

// track-side entrance stoops (plan: 7 ft 6 in and 12 ft 0 in, 2 ft 6 in deep)
paint("foundation") { fbox(31.25, W, 0, 7.5, 2.5, FLOOR); fbox(70, W, 0, 12, 2.5, FLOOR); }
// centre cupola with louvres and a spire (elevations)
ridge = PL + (W / 2) * RISE;
if (DEPOT_ROOF) {
    paint("walls") fbox(44, 8.25, ridge - 1.5, 8, 6.5, 7);
    paint("trim") for (y = [8.1, 14.75]) for (i = [0 : 3]) fbox(44.8 + i * 1.8, y, ridge + 1, 1.2, 0.2, 4);
    paint("roof") translate([ft(48), ft(11.5), ft(ridge + 5.5)]) scale([1, 0.8, 1]) cylinder(r1 = ft(6.2), r2 = 0, h = ft(21), $fn = 4);
    paint("trim") translate([ft(48), ft(11.5), ft(ridge + 26)]) cylinder(r = ft(0.15), h = ft(6), $fn = 8);
}
// interior extras: toilets behind the office (plan), furnace register, ticket window to the men's room
if (DEPOT_INTERIOR) {
    hi = PL - FLOOR - 0.4;
    paint("stucco") { fbox(41.2, 7.5, FLOOR, 13.6, 0.3, hi); fbox(47.8, 0.75, FLOOR, 0.3, 6.8, hi); }
    paint("doors") { fbox(42.5, 1.5, FLOOR, 1.6, 2.2, 1.4); fbox(50, 1.5, FLOOR, 1.6, 2.2, 1.4); }
    paint("trim") { fbox(30, 10, FLOOR - 0.04, 2, 2, 0.05); fbox(74, 10, FLOOR - 0.04, 2, 2, 0.05); }   // registers
}
