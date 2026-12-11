// =====================================================================
//  MILWAUKEE ROAD - GENESEE (GENESEE DEPOT), WIS. PASSENGER DEPOT (1897)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from one photo - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE: NO PLAN FOUND (not in the 1919 album index; MPL
//   not yet searched beyond the album). Shape from the 1973 colour photo (Galman
//   Freelancer Img, FB Wisconsin Railroad Depots, 28 Oct 2026 post) and WHS property
//   record 7378.
//  KNOWN: WHS 7378: Genesee Passenger Depot, S42 W31238 State Highway 83,
//   built 1897, Italianate, drop siding, brackets under the eaves, removal authorized
//   7/1957 but not demolished (listed as Genesee Depot Cafe). 1973 photo: small frame
//   depot on light rail, gable roof on big curved knee braces, a bay on the track side,
//   tall windows, cream brick chimney; white siding with red-brown trim, corner boards,
//   braces and roof.
//  ESTIMATE: EVERYTHING is scaled from one 1973 photo taking a window as 3 ft wide: 18 x
//   40 ft (LENGTH a guess - the side is seen at a steep angle), eave 12 and ridge 19 ft,
//   2.5 ft eaves, bay 8 x 2.5 ft, all openings, the town side and far end; colours taken
//   from the 1973 photo (white body, red-brown trim and roof) - may not be the 1897
//   scheme; floor 1.5 ft.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the photographed (chimney) end; the model is mirrored so that end is
//  on the left when seen from the track.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#E6E3DA";  // 1973 photo: white siding
COL_TRIM = "#7A3B2A";  // red-brown trim, corner boards, braces
COL_ROOF = "#7A3B2A";  // red-brown roof
COL_SASH = "#7A3B2A";
FLOOR = 1.5;
WAIN  = 2.0;
L = 40;

BLKS  = [[0, 40, 0, 18, 13.53, 0.61, 1, 2.5, 0]];
PAVS  = [];
WINS  = [[8, 1, 2.8, 6.5, 3.5], [31, 1, 2.8, 6.5, 3.5], [10, 0, 2.8, 6.5, 3.5], [26, 0, 2.8, 6.5, 3.5], [9, 2, 3.0, 6.5, 3.5]];
DOORS = [[15, 1, 3.0, 7.5, 0], [9, 3, 5.0, 7.5, 2]];
BAYS  = [[23, 1, 8, 2.5]];
CHIMS = [[7, 9, 21.5]];
POSTS = [];   // [x, y, height] free-standing posts under roofs
ROOFS = [];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 52, 10, 0.4]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
    
}
