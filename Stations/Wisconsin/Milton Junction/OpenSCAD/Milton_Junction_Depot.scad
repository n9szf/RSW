// =====================================================================
//  MILTON JUNCTION, WIS. - UNION DEPOT (built 1923)
//  Built for the Chicago & North Western (City of Milton 2013 survey) at its crossing with the
//  Milwaukee Road (Milwaukee - Janesville - Madison line, "Milton Junction" MP 63.7).  Probably
//  used by both roads - TDQ to confirm.  Replaced the Morgan House / Hotel Wall, whose
//  "R.R. Depot" wing stood on the same spot (Sanborn 1917 sheet 2).
//  STILL STANDS, much altered: 231 Front St., Milton (Klig's Union Depot restaurant; stucco over
//  the brick, flat-roofed additions, caboose at the NW end, fire 2012).
//  Rib Side Works, 20 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL - not cut into print sections.
//  Not in the generator (Milton_Junction is in CUSTOM in make_depots.py - do not overwrite).
//
//  NO PLAN FOUND.  Model is 1923 as built: brick, no stucco, no additions, no caboose.
//  KNOWN:
//   - One storey, rectangular, brick walls, jerkinhead (clipped-gable) roof, wide eaves
//     (2013 survey; Street View Aug 2023 shows the clipped end, one chimney).
//   - Long side parallel to the old C&NW (N-S) line on its WEST side; the south end faces the
//     Milwaukee Road (now WSOR) track (Google aerial 2026; site from Sanborn 1917).
//   - Length about 86.5 ft over the eaves on the east side (Google aerial measure).
//  ESTIMATE (everything else): walls 82 x 28 ft, floor 1.5, wall plate 13.5, roof 9 in 12,
//   eaves 2.5 ft, rake 1 ft, clip at about half the roof height; room layout (waiting room at
//   the south end toward the Milwaukee track, office, baggage, freight at the north end);
//   every door and window; no operator's bay (unknown); chimney place; platforms; colours
//   (RSW default brick red, dark gray trim - no colour evidence for 1923).
//  To check: 1930 Sanborn (ProQuest Digital Sanborn or WHS Archives), MRHA "The Milwaukee
//   Road" 2014 No. 4 pp. 8-16, C&NW Historical Society plans, road trip.
//
//  Shared builder ../../../_common/rsw_depot.scad (feet).  Here "the track" (+y) is the
//  C&NW line on the EAST side; y = 0 is the town (Front St.) side, WEST.  x = 0 is the SOUTH
//  end (Milwaukee Road track), x grows to the north.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
COL_FOUND = "#ABA69B";   // concrete

// ---- dimensions (ft) - all ESTIMATE ----
L = 82;  W = 28;                 // walls
PL = 13.5;                       // wall plate
RISE = 0.75;                     // 9 in 12
OV = 2.5;  RAKE = 1.0;           // eaves, rake overhang
CLIP = 0.5;                      // clip starts this fraction of the way up the slope

MAIN = [0, L, 0, W, PL, RISE, 5, OV, 2];     // roof kind 5: drawn below (jerkinhead)

WINS = [
    // waiting room (x 0-28): south end faces the Milwaukee Road track
    [5, 1, 3, 6, 4.3], [21, 1, 3, 6, 4.3], [5, 0, 3, 6, 4.3], [17, 0, 3, 6, 4.3], [23, 0, 3, 6, 4.3],
    [6, 2, 3, 6, 4.3], [22, 2, 3, 6, 4.3],
    // agent's office (x 28-40): paired windows to the C&NW
    [32.2, 1, 2.8, 6, 4.3], [35.8, 1, 2.8, 6, 4.3], [34, 0, 3, 6, 4.3],
    // freight room (x 54-82): high windows
    [60, 1, 3, 3, 7.5], [78, 1, 3, 3, 7.5], [60, 0, 3, 3, 7.5], [78, 0, 3, 3, 7.5], [14, 3, 3, 3, 7.5]
];
DOORS = [
    [12, 1, 3.5, 7.5, 0], [11, 0, 3.5, 7.5, 0], [14, 2, 3.5, 7.5, 0],     // waiting room: C&NW, town, Milwaukee end
    [47, 1, 5.5, 8, 1], [47, 0, 5.5, 8, 1],                               // baggage
    [69, 1, 8, 8, 2], [69, 0, 8, 8, 2]                                    // freight sliders
];
ROOMS = [[0, 28, 0], [28, 12, 1], [40, 14, 2], [54, 28, 3]];
CHIMS = [[28, W / 2, 0]];   // top set below from the ridge

// ---- jerkinhead roof ----
EAVE  = PL - OV * RISE;                 // eave edge height
HS    = W / 2 + OV;                     // horizontal run, eave edge to ridge
RIDGE = EAVE + RISE * HS;
DC    = CLIP * HS;                      // run from the eave edge to the clip line
ZC    = EAVE + RISE * DC;               // clip height
HR    = (RIDGE - ZC) / RISE;            // run of the small hipped end (same pitch)
XE0 = -RAKE;  XE1 = L + RAKE;           // rake lines
T = 0.6;                                // roof thickness

module slab(x, y, z, l, w) fbox(x, y, z, l, w, T);
module jerkin_roof() {
    paint("roof") {
        for (s = [0, 1]) let (ye = s ? W + OV - 0.1 : -OV, yc = s ? W + OV - DC - 0.1 : -OV + DC)
            hull() {                                                   // long slopes (six-sided)
                slab(XE0, ye, EAVE, XE1 - XE0, 0.1);
                slab(XE0, yc, ZC, XE1 - XE0, 0.1);
                slab(XE0 + HR, W / 2 - 0.05, RIDGE, XE1 - XE0 - 2 * HR, 0.1);
            }
        for (e = [0, 1]) let (xe = e ? XE1 - 0.1 : XE0, xr = e ? XE1 - HR - 0.1 : XE0 + HR)
            hull() {                                                   // clipped ends
                slab(xe, -OV + DC, ZC, 0.1, W + 2 * OV - 2 * DC);
                slab(xr, W / 2 - 0.05, RIDGE, 0.1, 0.1);
            }
    }
    paint("trim") {
        for (s = [0, 1]) fbox(XE0, s ? W - 0.3 : -OV, EAVE - 0.6, XE1 - XE0, OV + 0.3, 0.6);   // boxed eaves
        for (e = [0, 1]) fbox(e ? L - 0.2 : XE0, -OV + DC, ZC - 0.5, RAKE + 0.2, W + 2 * OV - 2 * DC, 0.5);   // soffit under each clip
        // rake boards up the gable to the clip
        for (e = [0, 1], s = [0, 1]) let (x = e ? L + RAKE - 0.3 : XE0)
            hull() { fbox(x, s ? W + OV - 0.4 : -OV, EAVE - 0.6, 0.3, 0.4, 0.8);
                     fbox(x, s ? W + OV - DC - 0.4 : -OV + DC, ZC - 0.6, 0.3, 0.4, 0.8); }
    }
    // gable walls from the plate up to the clip (brick)
    dz = ZC - PL;  dy = dz / RISE;
    for (x = [0, L - 0.5]) wall_paint(2)
        translate([ft(x), 0, ft(PL)]) rotate([90, 0, 90]) linear_extrude(ft(0.5))
            polygon([[0, 0], [ft(W), 0], [ft(W - dy), ft(dz)], [ft(dy), ft(dz)]]);
}

// ---- concrete water table round the base ----
module water_table() paint("foundation") difference() {
    fbox(-0.2, -0.2, 0, L + 0.4, W + 0.4, FLOOR + 0.3);
    fbox(0.3, 0.3, -0.1, L - 0.6, W - 0.6, FLOOR + 0.5);
}

// ---- platforms: brick along the C&NW (east) and across the Milwaukee (south) end ----
module platforms() paint("platform") {
    fbox(-16, W, 0, L + 26, 14, 1.0);
    fbox(-16, -8, 0, 16, W + 8, 1.0);
}

depot(blocks = [MAIN], wins = WINS, doors = DOORS, chims = [[CHIMS[0][0], CHIMS[0][1], RIDGE + 3]],
      plat = 0, rooms = ROOMS);
if (DEPOT_ROOF) jerkin_roof();
water_table();
platforms();
