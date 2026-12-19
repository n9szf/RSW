// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) - BOSCOBEL, WIS. DEPOT, 1944 VERSION
//  Prairie du Chien line (Milwaukee - Madison - Prairie du Chien). Grant County.
//  Stands: 800 Wisconsin Ave, Boscobel - Boscobel Heritage Depot Museum.
//  Rib Side Works, 10 Dec 2026, rev 1 (hand-built - do not regenerate).
//
//  ERA (Tom 28 Nov 2026): 1944 version = the brick depot of about 1870 (first station of
//   1857 burned 1870) with the 1944 flat-roof addition on its EAST end, as in the 1973 and
//   1976 colour photos (before the 1992 re-veneer of the north wall).
//  SOURCES (no album sheet and no MPL plan exists - checked 10 Dec 2026):
//   - Nick Jenkins colour photos 1973 and 1976 (FB Wisconsin Railroad Depots) - track side,
//     west (freight) end, pump house, colours. RSW/reference/Station photos web/Boscobel.
//   - ICC valuation photo #161, 1919, Wisconsin sec. 11 (MPL MilwRoad 7467, public domain):
//     east end and track side before 1944; deep braced overhang along the track side.
//   - Postcard "Depot, Boscobel Wis." about 1910 (Grant County Historical Society, MPL GCHS 128):
//     east gable end square on - used to size the width, wall height and roof pitch.
//   - WHS property record 29830: Italianate, brick veneer on timber frame, about 1870;
//     1944 addition to the east; round window in the west gable; north side eaves boxed.
//  EVERYTHING IS ESTIMATE (sized off photos, no plan): 80 x 28 ft overall, old part 53 ft long,
//   wall 15 ft to the plate, roof about 0.46 rise per ft (ridge about 21.4 ft), track-side
//   overhang 5.5 ft, addition parapet 14.5 ft, canopy 8 ft deep at 11.5 ft. Opening places on
//   the track side measured off the 1973 photo with a perspective fit (+/- 1.5 ft).
//   Town side and the addition's east end are not seen in any photo - best guess.
//  x along the track from the WEST (freight) end, so seen from the track the freight end is on
//   the right as in the 1973 photo; y = 0 town (south) side, +y track (north) side; feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  -D SHOW_PUMP=false leaves off the pump house.
// =====================================================================
SCALE = 29;
// Extra colours set before the include so the builder's PAINTS position can see them
COL_TAR   = "#3A3937";   // tar and gravel deck (addition, canopy)
COL_SIGN  = "#F1F0EA";   // white BOSCOBEL board
COL_LETTR = "#1C1C1C";   // black letters
COL_CREAM = "#CFC6A6";   // cream brick pump house
include <../../../_common/rsw_depot.scad>

// Colours from the 1973/1976 colour photos. Plain "#hex" lines so make_glb.py can read them.
COL_BRICK = "#94503B";   // red-brown brick
COL_TRIM  = "#C9CCB6";   // cream / light gray-green trim, fascia, canopy
COL_SASH  = "#C9CCB6";   // sash the same
COL_ROOF  = "#8E3B34";   // red oxide roofing on the gable roof
COL_DOOR  = "#454C45";   // dark gray-green doors
COL_FOUND = "#A8A398";   // concrete base
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_PLAT  = "#77746F";   // asphalt platform
COL_BODY  = "#BDBDB6";   // builder colours repeated so make_glb.py finds them in this file
COL_STUC  = "#D8CDB2";
COL_STONE = "#9A8F7E";
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["tar", COL_TAR], ["sign", COL_SIGN], ["letters", COL_LETTR],
          ["cream", COL_CREAM]];
FLOOR = 1.0;
SHOW_PUMP = true;

W  = 28;                      // depth, both parts (ESTIMATE)
LO = 53;                      // old part (about 1870), x 0..53
LA = 27;                      // 1944 addition, x 53..80
L  = LO + LA;
PLATE = 15;  RISE = 0.46;     // old part
RIDGE = PLATE + RISE * W / 2; // about 21.4 ft
OV_TRK = 5.5;  OV_TOWN = 2.5;  OV_END = 2.5;
PAR = 14.5;  DECK = 13.2;     // addition parapet top and roof deck

OLD = [0, LO, 0, W, PLATE, RISE, 5, 0, 2];
ADD = [LO, LA, 0, W, DECK, 0, 5, 0, 2];
BLOCKS = [OLD, ADD];

// ---- openings ----------------------------------------------------------------
// arched (Italianate) opening: semicircular head, brick arch ring, sash/door inside
module arch_open(w, h, sill, kind = 0) {     // kind 0 window, 1 door, 2 freight door
    r = w / 2;  hs = h - r;                   // straight height below the springing
    translate([0, ft(sill), 0]) {
        paint(kind == 0 ? "glass" : "doors") translate([0, 0, 0]) linear_extrude(ft(0.1)) union() {
            translate([-ft(r), 0]) square([ft(w), ft(hs)]); translate([0, ft(hs)]) circle(r = ft(r), $fn = 32); }
        paint("brick") translate([0, ft(hs), 0]) linear_extrude(ft(0.25)) difference() {   // arch ring
            circle(r = ft(r + 0.45), $fn = 32); circle(r = ft(r), $fn = 32); translate([-ft(r + 1), -ft(r + 1)]) square([ft(2 * r + 2), ft(r + 1)]); }
        paint("sash") linear_extrude(ft(0.22)) difference() {                              // frame
            union() { translate([-ft(r + 0.2), -ft(0.2)]) square([ft(w + 0.4), ft(hs + 0.2)]); translate([0, ft(hs)]) circle(r = ft(r + 0.2), $fn = 32); }
            union() { translate([-ft(r), 0]) square([ft(w), ft(hs)]); translate([0, ft(hs)]) circle(r = ft(r), $fn = 32); } }
        if (kind == 0) paint("sash") { translate([-ft(0.08), 0, 0]) cube([ft(0.16), ft(h), ft(0.2)]); translate([-ft(r), ft(hs / 2), 0]) cube([ft(w), ft(0.16), ft(0.2)]); }
        if (kind == 0) paint("trim") translate([-ft(r + 0.35), -ft(0.35), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.35)]);   // sill
    }
}
module round_win(d, zc) translate([0, ft(zc), 0]) {
    paint("glass") cylinder(r = ft(d / 2), h = ft(0.1), $fn = 40);
    paint("sash") difference() { cylinder(r = ft(d / 2 + 0.3), h = ft(0.25), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(d / 2), h = ft(1), $fn = 40); }
    paint("sash") for (a = [0, 90]) rotate([0, 0, a]) translate([-ft(d / 2), -ft(0.07), 0]) cube([ft(d), ft(0.14), ft(0.2)]);
}

// rectangular windows [x, side, w, h, sill, blk]  side 0 town, 1 track, 2 west end, 3 east end
WINS = [
  // addition, track side (1973 photo): two large 12-light windows either side of the door
  [74.6, 1, 3.6, 6.4, 3.0, 1], [63.3, 1, 3.6, 6.4, 3.0, 1], [55.6, 1, 2.0, 6.4, 3.0, 1],
  // old part under the canopy (1973: plain heads - arches bricked in or hidden by the canopy)
  [50.0, 1, 2.0, 6.4, 3.0, 0], [43.2, 1, 2.0, 6.4, 3.0, 0], [40.0, 1, 2.0, 6.4, 3.0, 0],
  [36.9, 1, 1.6, 6.4, 3.0, 0], [35.2, 1, 1.6, 6.4, 3.0, 0], [33.4, 1, 1.6, 6.4, 3.0, 0],   // ganged three (bay office)
  // freight room, small high windows
  [19.4, 1, 2.0, 2.2, 8.0, 0], [11.1, 1, 2.0, 2.2, 8.0, 0], [3.2, 1, 2.0, 2.2, 8.0, 0],
  // town side - ESTIMATE (not seen)
  [75, 0, 3.6, 6.4, 3.0, 1], [62, 0, 3.6, 6.4, 3.0, 1],
  [19.4, 0, 2.0, 2.2, 8.0, 0], [3.2, 0, 2.0, 2.2, 8.0, 0],
  // addition east end - ESTIMATE
  [9, 3, 3.6, 6.4, 3.0, 1], [19, 3, 3.6, 6.4, 3.0, 1]];
// rectangular doors [x, side, w, h, type, blk]
DOORS = [[69.1, 1, 3.2, 7.2, 0, 1], [46.5, 1, 3.0, 7.2, 0, 0], [31.1, 1, 3.0, 7.2, 0, 0],
         [68.5, 0, 3.2, 7.2, 0, 1]];                                  // town-side door ESTIMATE
// arched openings on the old part [x, side, w, h, sill, kind]
ARCHES = [[25.0, 1, 4.6, 9.6, FLOOR, 2], [6.9, 1, 4.0, 9.0, FLOOR, 2],   // track side freight doors (1973)
          [46, 0, 3.0, 7.0, 3.0, 0], [38, 0, 3.0, 7.0, 3.0, 0], [30, 0, 3.0, 7.0, 3.0, 0],   // town side ESTIMATE
          [25, 0, 4.6, 9.6, FLOOR, 2], [9, 0, 4.6, 9.6, FLOOR, 2]];

// ---- old part: gable roof with deep braced overhang on the track side ----------
function zr(y) = RIDGE - RISE * abs(y - W / 2);          // roof underside height at y
module old_roof() {
    xa = -OV_END;  xb = LO;                                // east end runs into the addition
    t = 0.55;
    paint("roof") for (s = [[-OV_TOWN, W / 2], [W / 2, W + OV_TRK]]) hull() {
        fbox(xa, s[0], zr(s[0]), xb - xa, 0.1, t); fbox(xa, s[1] - 0.1, zr(s[1]), xb - xa, 0.1, t); }
    paint("roof") fbox(xa, W / 2 - 0.35, RIDGE + 0.2, xb - xa, 0.7, 0.35);              // ridge cap
    paint("trim") {
        fbox(xa, -OV_TOWN, zr(-OV_TOWN) - 0.7, xb - xa, 0.3, 0.8);                        // town fascia
        fbox(xa, W + OV_TRK - 0.3, zr(W + OV_TRK) - 0.7, xb - xa, 0.3, 0.8);               // track fascia
        hull() { fbox(xa, W, PLATE - 0.4, xb - xa, 0.1, 0.25);                              // boxed soffit, track side (WHS)
                 fbox(xa, W + OV_TRK - 0.3, zr(W + OV_TRK) - 0.7, xb - xa, 0.1, 0.25); }
        for (s = [-1, 1]) hull() {                                                        // west rake boards
            fbox(xa, W / 2 - 0.1, RIDGE - 0.2, 0.3, 0.2, 0.6);
            fbox(xa, s < 0 ? -OV_TOWN : W + OV_TRK - 0.2, zr(s < 0 ? -OV_TOWN : W + OV_TRK) - 0.7, 0.3, 0.2, 0.6); }
    }
    // track side: knee braces under the deep overhang (1919 photo, about every 4 ft)
    paint("trim") for (x = [2 : 4 : LO - 1]) translate([ft(x), ft(W), 0]) {
        translate([-ft(0.15), 0, ft(PLATE - 3.2)]) cube([ft(0.3), ft(0.3), ft(3)]);       // wall post
        hull() { translate([-ft(0.12), 0, ft(PLATE - 3.0)]) cube([ft(0.24), ft(0.3), ft(0.3)]);
                 translate([-ft(0.12), ft(OV_TRK - 0.6), ft(zr(W + OV_TRK - 0.4) - 0.9)]) cube([ft(0.24), ft(0.3), ft(0.3)]); }
    }
    // town side: open eaves with small brackets (WHS)
    paint("trim") for (x = [2 : 4 : LO - 1]) translate([ft(x), ft(0), ft(PLATE - 1.4)]) rotate([0, 0, 180]) bracket(OV_TOWN * 0.8, 1.2);
    gable_ends(0, 0.5, 0, W, PLATE, RISE, 1, 2);           // west gable (east gable meets the addition)
    gable_ends(LO - 0.5, 0.5, 0, W, PLATE, RISE, 1, 2);    // east gable shows above the parapet (1973)
    // west gable: round window (WHS, 1973), loading door to the dock, small hood (1973 photo)
    on_face(OLD, W / 2, 2) round_win(3.6, PLATE + 2.2);
    on_face(OLD, 9, 2) translate([0, ft(2.6), 0]) door(6, 8, 2);   // sill at dock height
    paint("trim") fbox(-2.2, 5.5, FLOOR + 8.6, 2.2, 7, 0.35);
}
// ---- 1944 addition: flat roof behind a brick parapet, long flat canopy -------
module addition() {
    paint("tar") fbox(LO, 0.5, DECK + 0.03, LA - 0.5, W - 1, 0.3);
    paint("brick") difference() { fbox(LO, 0, DECK, LA, W, PAR - DECK); fbox(LO, 0.6, DECK - 0.1, LA - 0.6, W - 1.2, 3); }
    paint("foundation") difference() { fbox(LO - 0.05, -0.1, PAR, LA + 0.15, W + 0.2, 0.3); fbox(LO, 0.6, PAR - 1, LA - 0.6, W - 1.2, 3); }  // coping
}
CX0 = 25;  CD = 8;  CZ = 11.5;            // canopy from x = 25 to the east end
module canopy() {
    paint("tar") fbox(CX0, W, CZ, L - CX0 + 0.5, CD, 0.25);
    paint("trim") { fbox(CX0, W, CZ - 0.6, L - CX0 + 0.5, CD, 0.6);                 // soffit and fascia
                    fbox(CX0, W + CD - 0.2, CZ - 1.0, L - CX0 + 0.5, 0.25, 1.25); }
    paint("trim") for (x = [CX0 + 1 : 8 : L]) hull() {                               // hanger rods to the wall
        fbox(x, W + CD - 0.6, CZ, 0.12, 0.12, 0.1); fbox(x, W, CZ + 2.6, 0.12, 0.12, 0.1); }
}
module name_board() {                                       // white BOSCOBEL board on the canopy fascia
    translate([ft(72), ft(W + CD + 0.05), ft(CZ + 0.3)]) {
        paint("sign") translate([-ft(5.5), 0, 0]) cube([ft(11), ft(0.15), ft(1.5)]);
        paint("letters") translate([0, ft(0.15), ft(0.75)]) rotate([90, 0, 180]) linear_extrude(ft(0.06))
            text("BOSCOBEL", size = ft(0.95), halign = "center", valign = "center", font = "Liberation Sans:style=Bold", spacing = 1.25);
    }
}
module dock() paint("foundation") fbox(-8, 4, 0, 8, 12, 3.6);   // concrete truck dock at the west door (1973)
module platform() paint("platform") fbox(-8, W, 0, L + 14, 11, 0.35);

// ---- cream-brick pump / tool house across the track (1973) ------------------
module pump_house() translate([ft(-14), ft(W + 25), 0]) {
    s = 10;  pw = 9;
    paint("cream") fbox(0, 0, 0, s, s, pw);
    paint("foundation") fbox(-0.1, -0.1, 0, s + 0.2, s + 0.2, 0.5);
    paint("doors") translate([ft(s / 2), -0.01, 0]) rotate([90, 0, 0]) translate([-ft(1.5), 0, 0]) cube([ft(3), ft(7), ft(0.12)]);   // door ESTIMATE (track side)
    paint("glass") translate([-0.01, ft(s / 2), 0]) rotate([90, 0, -90]) translate([-ft(1.3), ft(3), 0]) cube([ft(2.6), ft(3.5), ft(0.1)]);
    paint("roof") hull() { fbox(-1.2, -1.2, pw, s + 2.4, s + 2.4, 0.3); fbox(s / 2 - 1.5, s / 2 - 1.5, pw + 0.8 * (s / 2 + 1.2) - 1.2, 3, 3, 0.2); }
    paint("trim") fbox(s / 2 - 1.3, s / 2 - 1.3, pw + 4.5, 2.6, 2.6, 1.8);          // louvred cupola
    paint("roof") hull() { fbox(s / 2 - 1.8, s / 2 - 1.8, pw + 6.3, 3.6, 3.6, 0.2); translate([ft(s / 2), ft(s / 2), ft(pw + 7.5)]) cube(ft(0.1), center = true); }
}

// ---- the depot -----------------------------------------------------------------
depot(blocks = BLOCKS, wins = WINS, doors = DOORS,
      chims = [[43, W / 2, RIDGE + 2.5], [64, 5, PAR + 2.5]]);
for (a = ARCHES) on_face(OLD, a[0], a[1]) arch_open(a[2], a[3], a[4], a[5]);
paint("trim") for (b = BLOCKS) fbox(b[0] - 0.1, b[2] - 0.1, 0.5, b[1] + 0.2, b[3] + 0.2, 0.35);   // water table
old_roof();
addition();
canopy();
name_board();
dock();
platform();
if (SHOW_PUMP) pump_house();
