// =====================================================================
//  MILWAUKEE ROAD - IONA, MN DEPOT ("Iona Lake" in the timetables)
//  Rib Side Works.  First shape on the shared builder, nightly buildings 2026-12-24;
//  REDRAWN 2026-12-28 from two photographs sent by Murray County Museums (Nick Demuth, email 28 Dec 2026):
//    "Scene at Union Depot, Iona, Minn." postcard copyrighted 1909 by St. Paul Souvenir Co. (track side, square on)
//    "Elevators & R.R. Yards, Iona, Minn." postcard, postmarked 1917 (depot far left, same shape)
//  PHOTO: two-storey part (agent's rooms upstairs) with a lean bay and shed lid on the track side, one-storey
//         freight wing on the low-x end, both gable roofs with ridges along the track, chimney on the
//         two-storey ridge near the wing, drop siding, track-side freight slider with a row of small lights over it,
//         "IONA LAKE" sign at the wing end, Wells Fargo & Co. Express sign by the office.
//  SIZES: scaled from the 1909 photo using the people on the platform (about 16 px a foot) - ESTIMATE:
//         wing 30 x 18 ft, plate 12 ft; two-storey part 18 x 20 ft, plate 18 ft; ridge about 25 ft.
//  ESTIMATE: depth of both parts, the town side and end openings, the rooms, the colours (photos are black and white).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 1.5;
blocks = [[0, 30, 1, 18, 12, 0.55, 1, 1.5, 0],     // 0 freight wing (photo 1909)
          [30, 18, 0, 20, 18, 0.7, 1, 1.5, 0]];    // 1 two-storey office and agent's rooms (photo 1909)
wins   = [[44.8, 1, 2.8, 6, 3, 1],                    // track side, ground floor (photo)
          [44.6, 1, 2.5, 4.3, 11.5, 1], [40.4, 1, 2.5, 4.3, 11.5, 1], [36.0, 1, 2.5, 4.3, 11.5, 1],   // upstairs (photo)
          [36.0, 0, 2.8, 6, 3, 1], [44.0, 0, 2.8, 6, 3, 1],                                     // town side ESTIMATE
          [36.0, 0, 2.5, 4.3, 11.5, 1], [44.0, 0, 2.5, 4.3, 11.5, 1],                               // town side upstairs ESTIMATE
          [10, 3, 2.8, 6, 3, 1], [6, 3, 2.5, 4.3, 11.5, 1], [14, 3, 2.5, 4.3, 11.5, 1]];          // high-x end ESTIMATE
doors  = [[31.8, 1, 3.2, 7, 0, 1],                    // track side passenger door beside the bay (photo)
          [40.0, 0, 3.2, 7, 0, 1],                    // town side ESTIMATE
          [19.4, 1, 6, 7, 2, 0], [19.4, 0, 6, 7, 2, 0]];   // freight sliders (track side photo, town side ESTIMATE)
bays   = [[36.7, 1, 7, 2.5, 1]];                      // bay with shed lid on the two-storey wall (photo)
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[33.2, 10.0, 28.0]],
      plat  = [-6, 60, 10, 0.6],
      main  = 1, rooms = [[0, 10, 1], [10, 8, 0]]);   // rooms ESTIMATE: office at the wing end (bay), waiting room at the far end
x_floor2(blocks[1], 10.5);
x_lid(blocks, bays);
x_band(blocks, wins, doors, bays, 3.4);
