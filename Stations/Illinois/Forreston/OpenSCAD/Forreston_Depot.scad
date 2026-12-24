// =====================================================================
//  MILWAUKEE ROAD - FORRESTON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Forreston 1946 and 1961; also a 1976 colour photo
//  The photographs show: small hip-roofed frame depot, central chimney, gray-green, standing by the Illinois Central overpass.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 32 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 32, 0, 20, 12.5, 0.5, 0, 3, 0]];
wins   = [[27, 1, 2.8, 5.9, 3.9, 0], [4, 1, 2.8, 5.9, 3.9, 0], [8.35, 3, 2.6, 6, 3.9, 0], [11.65, 3, 2.6, 6, 3.9, 0], [8, 0, 2.8, 5.9, 3.9, 0], [24, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[21, 1, 3.2, 7, 0, 0], [10, 2, 5.4, 7, 1, 0]];
bays   = [[13, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[16, 10.8, 20.5]],
      plat  = [-8, 48, 12, 0.6],
      main  = 0, rooms = [[0, 7.67, 6], [7.67, 10.67, 1], [18.33, 13.67, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
