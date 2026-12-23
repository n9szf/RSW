// =====================================================================
//  MILWAUKEE ROAD - PERRY, IOWA DEPOT (1881, era about 1924 as in the photo)
//  Rib Side Works, ST-19 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Work on the depot began after two miles of track were laid east (28 Jul 1881); done by the end of
//     November 1881; "the largest on the Iowa division" (The Perry News, 12 Oct 2019, web).
//   - Superintendent's office of the middle and western divisions set up at Perry in 1913; "when the new
//     depot is erected at Perry" (Employes' Magazine Jul 1913) - no newer depot found yet (TDQ).
//   - Photo 1924 (RPPC "C.M.St.P. Depot Perry", via The Perry News): two-storey frame, light paint, gable
//     end to the camera with a stick-style truss in the peak, four windows a floor on the end, long
//     building along the track, brick-paved platform.  Water tower east of the depot (removed 1952).
//
//  ESTIMATE: length 96 ft, width 30 ft, plates (22 ft), pitch, eaves, every opening, room order and the
//   upstairs plan, colours (light body from the photo: cream-white #E6E1D2 with dark gray trim - ESTIMATE),
//   chimney places.  Interior: ground floor waiting room (east), ticket office, second waiting room,
//   baggage and express room (west); stair; upstairs offices: superintendent, dispatchers, trainmaster.
//  x along the track (x = 0 west), y = 0 town side, track +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#E6E1D2";
FLOOR = 1.5; PL = 22; UPF = 12;
BLKS = [[0, 96, 0, 30, PL, 0.6, 1, 2.5, 0]];
WINS = concat([for (x = [8 : 10 : 88]) [x, 1, 3, 6.5, 4]], [for (x = [8 : 10 : 88]) [x, 1, 3, 6, 15]],
              [for (x = [8 : 10 : 88]) [x, 0, 3, 6.5, 4]], [for (x = [8 : 10 : 88]) [x, 0, 3, 6, 15]],
              [[5, 2, 3, 6.5, 4], [12, 2, 3, 6.5, 4], [5, 2, 3, 6, 15], [12, 2, 3, 6, 15], [19, 2, 3, 6, 15], [26, 2, 3, 6, 15],
               [12, 3, 3, 6.5, 4], [25, 3, 3, 6.5, 4], [5, 3, 3, 6, 15], [12, 3, 3, 6, 15], [19, 3, 3, 6, 15], [26, 3, 3, 6, 15]]);
DOORS = [[23, 1, 5, 8, 1], [53, 1, 4, 8, 0], [73, 1, 4, 8, 0], [53, 0, 4, 8, 0], [23, 0, 6, 8, 1], [19, 3, 4, 8.5, 0]];
CHIMS = [[40, 15, 34], [66, 15, 34], [84, 15, 34]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-20, 136, 16, 0.4],
      rooms = [[0, 30, 2], [30, 30, 0], [60, 12, 1], [72, 24, 4]]);
// belt between floors, stick-style truss in both gable peaks (photo)
paint("trim") { for (y = [-0.15, 30]) fbox(-0.15, y, UPF - 0.3, 96.3, 0.15, 0.5);
    for (x = [-0.3, 96.05]) { fbox(x, 14.8, PL + 2, 0.25, 0.4, 6.5);
        translate([ft(x), ft(15), ft(PL + 1)]) for (s = [-1, 1]) rotate([s * 31, 0, 0]) translate([0, -ft(0.2), 0]) cube([ft(0.25), ft(0.4), ft(10)]);
        fbox(x, 6, PL + 1, 0.25, 18, 0.35); } }
// upper floor, stair and offices - ESTIMATE
if (DEPOT_INTERIOR) {
    hu = PL - UPF - 1.0;
    paint("doors") difference() { fbox(0.75, 0.75, UPF, 94.5, 28.5, 0.5); fbox(56, 1, UPF - 1, 4, 13, 3); }
    paint("doors") for (i = [0 : 9]) fbox(56, 1 + i * 1.2, FLOOR + i * 1.05, 4, 1.2, 0.3);
    paint("stucco") { for (x = [32, 54, 76]) fbox(x, 0.75, UPF + 0.5, 0.4, 28.5, hu); fbox(0.75, 14, UPF + 0.5, 94.5, 0.4, hu); }
    paint("doors") { fbox(62, 22, UPF + 0.5, 6, 3, 2.6); fbox(80, 22, UPF + 0.5, 6, 3, 2.6);              // superintendent, trainmaster
        for (x = [36, 44]) fbox(x, 20, UPF + 0.5, 6, 3, 2.8); fbox(36, 2, UPF + 0.5, 14, 1.5, 6); }     // dispatchers, files
}
