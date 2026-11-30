// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH.  COAL AND ICE SHED (1909-10)
//  NRHP 03000305 (South Cle Elum Yard, 2003), site 2 "Coal and Ice House", contributing, STILL STANDING.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (NRHP text): 18 x 10 ft wood frame shed east of the depot; shiplap siding, cedar shingle roof.
//    The only openings are on the railbed side: a small window on the right, a door just right of
//    centre, and a very large window or second door well off the ground on the left, with metal
//    sheathing round its lower sill. Inside are two rooms that do not connect. Said to have held coal
//    and ice for cabooses, and perhaps kerosene.
//  ESTIMATE: wall and roof height, gable roof form and pitch, opening sizes, colours. Right/left are
//    read as seen from the railbed (north), so "right" is the west end (low x).
//  x along the track (east +x), y = 0 back (south), railbed side +y (north), feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  PART: "all", "body" or "roof" (the roof lifts off and prints alone).
// =====================================================================
SCALE = 29;
PART  = "all";
include <../../../_common/rsw_depot.scad>
FLOOR = 1.0;            // door sill above grade (shed on mudsills)
WAIN  = 0;              // no belt course: the skirt board sits at the sill

L = 18; W = 10;         // NRHP
PLATE = 8.5;            // estimate
RISE  = 0.5;            // 6 in 12, estimate
OV = 1.0; RAKE = 0.6;   // eave and rake overhang, estimate
B = [0, L, 0, W, PLATE, RISE, 5, OV, 0];

// gable roof, ridge along x, sitting on the wall plate; own roof so it can print as a separate part
module gable_roof(x0, l, y0, w, plate, rise, ov, rake, t = 0.35) {
    eave = plate - ov * rise; ridge = plate + rise * w / 2;
    paint("roof") for (s = [0, 1]) hull() {
        fbox(x0 - rake, s ? y0 + w + ov - 0.1 : y0 - ov, eave, l + 2 * rake, 0.1, t);
        fbox(x0 - rake, y0 + w / 2 - 0.05, ridge, l + 2 * rake, 0.1, t); }
    paint("roof") fbox(x0 - rake, y0 + w / 2 - 0.25, ridge + t - 0.05, l + 2 * rake, 0.5, 0.2);   // ridge boards
    paint("trim") for (s = [0, 1]) fbox(x0 - rake, s ? y0 + w + ov - 0.15 : y0 - ov, eave - 0.45, l + 2 * rake, 0.15, 0.5); // fascia
}

// the high loading opening: plank door, frame, and the metal sheathing on the lower sill
module hatch(w, h, sill) translate([-ft(w) / 2, ft(sill), 0]) {
    paint("doors") cube([ft(w), ft(h), ft(0.15)]);
    paint("trim") {
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + 0.35), ft(0.25)]);
        translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
        for (z = [0.25, 0.75]) translate([ft(0.2), ft(h * z), ft(0.15)]) cube([ft(w - 0.4), ft(0.4), ft(0.08)]);   // ledges
    }
    paint("sash") translate([-ft(0.5), -ft(0.7), 0]) cube([ft(w + 1), ft(0.9), ft(0.3)]);                     // metal sill sheathing
}

module body() {
    depot(blocks = [B],
          doors  = [[7, 1, 3, 6.5, 0]],                 // door just right of centre (seen from the railbed)
          wins   = [[2.5, 1, 2, 2, 4.5]]);              // small window at the right (west) end
    gable_ends(0, L, 0, W, PLATE, RISE, 1, 0);
    on_face(B, 13.5, 1) hatch(4, 3.5, 4);              // large opening well off the ground, left (east)
    paint("trim") fbox(9, W - 0.05, 0.5, 0.35, 0.3, PLATE - 0.5);   // board on the line of the inside partition
}

if (PART != "roof") body();
if (PART != "body") gable_roof(0, L, 0, W, PLATE, RISE, OV, RAKE);
