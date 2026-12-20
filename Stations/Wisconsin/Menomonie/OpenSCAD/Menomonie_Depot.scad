// =====================================================================
//  MILWAUKEE ROAD - MENOMONIE, WIS. PASSENGER STATION (1926)
//  Rib Side Works.  Rev 3, 20 Dec 2026 (rev 2 same day: brick, colours; rev 1, 10 Dec: frame, gray).
//  HAND-BUILT FIRST SHAPE MODEL - not cut into print sections.  Not in the generator
//  (do not let make_depots.py overwrite it).
//  STANDS: 824 Hudson Rd SW (Hwy 29), Menomonie, on its 1926 site (WHS AHI HI45141,
//   surveyed 1991 and 2017; checked 26 Nov 2026).
//  SOURCES: Album Sheet No. 117, drawing B-3201, Engineering Dept., Chicago (built 1926)
//   (in copyright, private - Research Library / RSW / Stations / Standard depots / Album of
//   Depot Plans 1919).  Photos: WHS AHI HI45141, 1991 survey prints 258988-258990 and 2017
//   photos 991425-991426 (copies in RSW / reference / Station photos web / Menomonie).
//  KNOWN (sheet): 66 x 24 ft, hip roof, track-side bay under a cross gable; general waiting
//   room 16 x 23, ticket office 13 x 23, freight room 23 x 34, high-platform room at the end
//   with a big double door.
//  KNOWN (WHS record and photos): brick veneer walls on a concrete foundation, wood trim; the
//   bay's gable is CLIPPED (jerkinhead); concrete band at the window sills; asphalt shingles.
//   Rev 2 changes: walls brick (were lap siding), jerkinhead over the bay, photo colours.
//   Rev 3 changes: bay moved to x 19 - 28.8 and opened into the ticket office; rooms from the plan
//   (waiting room 0 - 16.8, ticket office - 30.3, freight room - 53.6, high platform to 66).
//  ESTIMATE: eave 11.3 and ridge 19.4 ft above grade (scaled from the sheet), roof about
//   6.7 in 12, bay depth and gable pitch, partition positions (scaled), furniture and door
//   positions in the partitions (builder best guess; the plan's doors are near the track side), size of the clipped part, window sizes, floor 1.5 ft,
//   base and sill-band heights.  Colours read from the 2017 photos (dark red-brown brick,
//   cream trim and sash, dark gray roof); the 1926 trim colour is not known.  1991 photos show
//   the MENOMONIE board on the wall under the eave - the model has no name board yet.
//   The modern ramp (east side) is left off.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 1.8;
L = 66;

// colours from the 2017 WHS photos (ESTIMATE for 1926)
// (OpenSCAD keeps the last value of a re-set variable, so these replace the builder defaults in PAINTS)
COL_BRICK = "#6E3A2C";   // dark red-brown brick
COL_TRIM  = "#D8CDA6";   // cream fascia, frieze and door frames
COL_SASH  = "#D8CDA6";   // cream window frames
COL_ROOF  = "#4A4C50";   // dark gray asphalt shingles
COL_FOUND = "#B4B0A6";   // concrete base and sill band

// bay block: roof kind 5 - its clipped gable is drawn below (bay_roof)
// Bay (rev 3): x 19 - 28.8, 2.6 ft out from the wall, measured from the floor plan and elevation (rev 1-2
// had it at 14.5 - 27.5, over the waiting-room door).  The block starts at y 22.5 so its inside joins the
// ticket office through the track wall.  Wall height 13.4 = underside of the bay roof at the bay sides.
BLKS  = [[0, 66, 0, 24, 12.7, 0.56, 0, 2.5, 2], [19, 9.8, 22.5, 3.9, 13.4, 0.75, 5, 2.85, 2]];
// rooms from the floor plan (partitions scaled at 16.8, 30.3, 53.6 ft): general waiting room, ticket office,
// freight room, high platform (open room at the end with the big double door - drawn empty)
ROOMS = [[0, 16.8, 0], [16.8, 13.5, 1], [30.3, 23.3, 3], [53.6, 12.4, 6]];
PAVS  = [];
WINS  = [[5.4, 1, 3.0, 5.5, 3.8], [22.0, 1, 2.6, 5.5, 3.8, 1], [25.7, 1, 2.6, 5.5, 3.8, 1], [36.9, 1, 5.0, 1.5, 8.0], [58.6, 1, 5.0, 1.5, 8.0], [59.1, 0, 5.0, 1.5, 8.0], [37.8, 0, 5.0, 1.5, 8.0], [23.9, 0, 2.8, 5.5, 3.8], [12.0, 0, 2.8, 5.5, 3.8], [4.6, 0, 2.8, 5.5, 3.8], [7, 2, 2.8, 5.5, 3.8], [17, 2, 2.8, 5.5, 3.8]];
DOORS = [[13.8, 1, 3.0, 7.0, 0], [47.3, 1, 5.5, 7.5, 1], [14, 3, 5.0, 8.0, 1]];
BAYS  = [];
CHIMS = [[17, 12, 22.5]];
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

// ---- clipped (jerkinhead) gable over the track-side bay (photos 991426, 258990) ----
// The gable roof is wider than the bay (sheet: 15.5 ft at the main eave line over a 9.8 ft bay); its eaves
// run at the main eave height.  The ridge runs along y into the main hip roof; the top of the gable end is
// hipped back.  BAY_XC, BAY_HW, CLIP are ESTIMATES scaled from the sheet / read from the photos.
BAY_XC = 23.9;   // centre of the bay roof along x
BAY_HW = 7.75;   // half width of the bay roof at the eave line
CLIP = 2.0;      // how far the clip drops below the ridge
module bay_roof(B, ys = 15.8, t = 0.6) {
    x0 = B[0]; l = B[1]; yw = B[2] + B[3]; plate = B[4]; rise = B[5];
    xc = BAY_XC; xa = xc - BAY_HW; xb = xc + BAY_HW;
    eave = 12.7 - 2.5 * 0.56;                       // the main roof's eave line (11.3)
    ridge = eave + rise * BAY_HW;
    yf = yw + 1;                                    // 1 ft over the gable wall
    zc = ridge - CLIP; hc = CLIP / rise;            // clip line height and half width
    d = CLIP;                                       // 45-degree hip back to the ridge end
    paint("roof") {
        for (s = [0, 1]) hull() {                   // the two gable slopes
            fbox(s ? xb - 0.1 : xa, ys, eave, 0.1, yf - ys, t);
            fbox(xc - 0.05, ys, ridge, 0.1, yf - d - ys, t);
            fbox(s ? xc + hc - 0.1 : xc - hc, yf - 0.1, zc, 0.1, 0.1, t);
        }
        hull() {                                    // the clipped (hipped) top of the gable
            fbox(xc - 0.05, yf - d - 0.1, ridge, 0.1, 0.1, t);
            fbox(xc - hc, yf - 0.1, zc, 2 * hc, 0.1, t);
        }
    }
    paint("trim") for (s = [0, 1])                  // cream fascia along the two eaves
        fbox(s ? xb - 0.3 : xa, 24, eave - 0.6, 0.3, yf - 24, 0.6);
    paint("brick")                                  // gable-end wall from the bay wall top up to the clip
        translate([0, ft(yw), 0]) rotate([90, 0, 0]) linear_extrude(ft(0.5))
            polygon([[ft(x0), ft(plate)], [ft(x0 + l), ft(plate)], [ft(xc + hc * 0.95), ft(zc)], [ft(xc - hc * 0.95), ft(zc)]]);
}

// ---- concrete base and sill band (photos) - rings round the brick, not slabs ----
module band(B, z, h, out = 0.12) difference() {
    fbox(B[0] - out, B[2] - out, z, B[1] + 2 * out, B[3] + 2 * out, h);
    fbox(B[0] + 0.3, B[2] + 0.3, z - 0.1, B[1] - 0.6, B[3] - 0.6, h + 0.2);
}

translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 80, 12, 0.5], rooms = ROOMS);
    if (DEPOT_ROOF) bay_roof(BLKS[1]);
    paint("foundation") difference() {              // base and sill bands round the outside only
        for (B = BLKS) { band(B, 0.5, 1.0); band(B, 3.45, 0.35, 0.18); }
        for (o = DOORS) if (o[1] == 1) fbox(o[0] - o[2] / 2 - 0.35, 22, 3, o[2] + 0.7, 6, 10);   // sill band stops at doors
                        else if (o[1] == 3) fbox(L - 2, o[0] - o[2] / 2 - 0.35, 3, 4, o[2] + 0.7, 10);
        let (K = BLKS[1]) {                         // nothing inside the bay or the office
            fbox(K[0] + 0.3, 22, 0, K[1] - 0.6, 4.1, 10);
            fbox(K[0] - 1, 22, 0, K[1] + 2, 1.3, 10);
        }
    }
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
