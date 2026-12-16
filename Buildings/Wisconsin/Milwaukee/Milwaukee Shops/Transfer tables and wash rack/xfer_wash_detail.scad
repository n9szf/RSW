// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - TRANSFER TABLES and WASH RACK (detailed)
//  Site (DNR) frame, feet.
//
//  TRANSFER TABLES - electric tables running in open pits:
//   - Car department pit between the passenger car repair shop (CD-70) and the paint and
//     sandblast shop (CD-76): 638 x 85 ft, 1913 on (1944 plot plan "present transfer pit").
//   - Locomotive pit between LD-35 and LD-36: 563 x 58 ft; the company plan "LD1 - LD35 -
//     LD36" gives the pit as 70'-2" x 690'-0" overall.
//   - Karske photos "transfer table" 1-8 (c.1980): deep concrete pit with several rails on
//     the floor, a plate-girder table with the shop track across it, an operator's cab on the
//     table, and a power pole riding a trolley wire along the pit.
//  WASH RACK - diesel washer beside the power house (Karske photos "wash rack" 1-4, 1970s):
//     tall corrugated screen wall along one track, spray pipes over the track on a steel
//     frame, concrete apron. Placed on the N-S track at x -98, north-east of the power house, 1950 on (rev 9f).
//  rev 10 (15 Dec 2026): wash rack screens on both sides (corrugated sheet east, planks west),
//  an oil-house platform off the north end and a stone shed off the south end (both E).
//  ESTIMATES (E): pit depth 5 ft, number of pit rails, girder depth, cab size, table parking
//  places; the wash rack's place (x -98, y -640..-760), length 120 ft, screen height 16 ft.
//  PART: all | concrete | steel | track | glass | roof | wood
// =====================================================================
include <../track_lib.scad>

PART = "all"; ERA = 1947;

// [name, cx, cy, length along the run (x), pit width (y), first year, last year, table parked at x offset]
XFER = [["car", -1619, -1150, 638, 85, 1913, 1985, 60],
        ["loco", -710, -520, 563, 58, 1880, 1985, -120]];
PIT_D = 5;

function _s(part, n) = (part == "all" || part == n);

module xfer_pit(t, part) {
    L = t[3]; W = t[4];
    translate([t[1], t[2], 0]) {
        if (_s(part, "concrete")) {
            difference() {                                   // pit walls with a coping
                translate([-L/2 - 2, -W/2 - 2, -PIT_D]) cube([L + 4, W + 4, PIT_D + 0.6]);
                translate([-L/2, -W/2, -PIT_D - 1]) cube([L, W, PIT_D + 3]);
            }
            translate([-L/2, -W/2, -PIT_D]) cube([L, W, 0.5]);                     // pit floor
        }
        if (_s(part, "track")) for (k = [0 : 3]) {                                 // table runs on four rails
            y = -W/2 + 6 + k*(W - 12)/3;
            for (s = [-1, 1]) translate([-L/2, y + s*RAIL_C - RAIL_W/2, -PIT_D + 0.5]) cube([L, RAIL_W, RAIL_H]);
        }
        if (_s(part, "steel")) for (x = [-L/2 : 40 : L/2])                          // trolley-wire posts on the south side
            translate([x, -W/2 - 4, 0]) { cylinder(d=0.8, h=20, $fn=8); translate([0, 0, 19]) rotate([90, 0, 0]) cylinder(d=0.4, h=5, $fn=6); }
        if (_s(part, "steel")) translate([-L/2, -W/2 - 0.1, 19]) cube([L, 0.2, 0.2]);   // trolley wire
    }
}
module xfer_table(t, part) {
    W = t[4]; TW = 16;
    translate([t[1] + t[7], t[2], 0]) {
        if (_s(part, "steel")) {
            for (s = [-1, 1]) hull() {                                              // plate girders, deep at mid-span
                translate([s*(TW/2 - 1) - 0.4, -W/2 + 1, -1.5]) cube([0.8, 0.8, 1.7]);
                translate([s*(TW/2 - 1) - 0.4, W/2 - 1.8, -1.5]) cube([0.8, 0.8, 1.7]);
                translate([s*(TW/2 - 1) - 0.4, -2, -PIT_D + 1.5]) cube([0.8, 4, PIT_D - 1.3]);
            }
            translate([-TW/2, -W/2 + 1, 0]) cube([TW, W - 2, 0.3]);                // deck plate
            for (k = [0 : 3]) translate([-TW/2 + 1, -W/2 + 6 + k*(W - 12)/3 - 1.5, -PIT_D + 0.9]) cube([TW - 2, 3, 2]);   // trucks over the pit rails
            translate([TW/2 - 1, W/2 - 12, 0.3]) {                                  // operator's cab
                difference() { cube([7, 9, 9]); translate([0.5, 0.5, 4]) cube([6, 8, 3.5]); translate([-1, 1.5, 4]) cube([9, 6, 3.5]); }
                translate([-0.5, -0.5, 9]) cube([8, 10, 0.6]);
            }
            translate([TW/2 + 2, W/2 - 8, 9]) { cylinder(d=0.5, h=10.5, $fn=6); }  // trolley pole
        }
        if (_s(part, "glass")) translate([TW/2 - 0.6, W/2 - 11.6, 4.3]) cube([7.3, 8.2, 3]);
        if (_s(part, "track")) for (s = [-1, 1]) translate([s*RAIL_C - RAIL_W/2, -W/2 + 1, 0.3]) cube([RAIL_W, W - 2, RAIL_H]);   // shop track across the table
    }
}
module transfer_tables_detail(part="all", era=1947) {
    for (t = XFER) if (era >= t[5] && era <= t[6]) { xfer_pit(t, part); xfer_table(t, part); }
}
// pit holes for the site ground
module transfer_pit_holes(era=1947) {
    for (t = XFER) if (era >= t[5] && era <= t[6]) translate([t[1] - t[3]/2 - 2, t[2] - t[4]/2 - 2, -PIT_D - 1]) cube([t[3] + 4, t[4] + 4, PIT_D + 2]);
}

// ---------- wash rack (1950 on) ----------
WASH = [-98, -640, -760];      // track x, from y, to y   (E) - rev 9f: moved off the power-house coal track
                                //   to the next track east, screen on the open east side
module wash_rack_detail(part="all", era=1947) {
    if (era >= 1950) {
        x = WASH[0]; y0 = WASH[2]; L = WASH[1] - WASH[2];
        translate([x, y0, 0]) {
            if (_s(part, "concrete")) difference() {                                // apron with a centre drain
                translate([-6.5, -10, 0]) cube([20, L + 20, 0.5]);
                translate([-1, -10, 0.2]) cube([2, L + 20, 1]);
            }
            if (_s(part, "steel")) {
                for (y = [0 : 10 : L]) translate([9.6, y - 0.4, 0]) cube([0.8, 0.8, 17]);            // screen posts
                difference() { translate([10.4, 0, 1]) cube([0.3, L, 15.5]);                        // corrugated screen
                               for (y = [1 : 2.67 : L - 1]) translate([10.65, y, 1.5]) cube([0.2, 1.2, 14.5]); }
                for (y = [5 : 20 : L - 5]) translate([0, y, 0]) {                                    // spray frames over the track
                    translate([-6.8, -0.3, 0]) cube([0.6, 0.6, 17]);
                    translate([-6.8, -0.3, 16.4]) cube([17.2, 0.6, 0.6]);
                    for (h = [3, 8, 13]) {
                        translate([-6.2, -0.15, h]) cube([1.2, 0.3, 0.3]);                          // spray headers, both sides
                        translate([8.4, -0.15, h]) cube([1.2, 0.3, 0.3]);
                    }
                }
                translate([-0.2, 0, 16.2]) cube([0.4, L, 0.4]);                                     // overhead spray pipe
                for (y = [0 : 10 : L]) translate([-8.7, y - 0.3, 0]) cube([0.6, 0.6, 15]);           // plank screen posts (west)
            }
            // rev 10: west screen of horizontal planks (the power-house coal track is 16 ft west)
            if (_s(part, "wood")) for (z = [1 : 1.2 : 14]) translate([-8.1, 0, z]) cube([0.25, L, 1.0]);
            // rev 10: oil-house platform off the north end, east side (E): concrete deck at car-floor
            // height with steps, oil drums, a fill pipe stand and a small corrugated oil house
            translate([12, L + 6, 0]) {
                if (_s(part, "concrete")) { cube([14, 34, 3.6]); for (k = [0:2]) translate([-1 - k, 2, 0]) cube([1, 4, 3.6 - k*1.2]); }
                if (_s(part, "steel")) {
                    for (i = [0:5]) translate([2 + (i % 3)*2.3, 20 + floor(i/3)*2.3, 3.6]) cylinder(d=2, h=2.9, $fn=10);
                    translate([1, 4, 3.6]) cube([0.4, 0.4, 12]); translate([-8, 4, 15.2]) cube([9.4, 0.4, 0.4]);   // fill pipe over the track
                    translate([3, 26, 3.6]) cube([9, 7, 8]);                                                      // oil house
                }
                if (_s(part, "roof")) translate([2.5, 25.5, 11.6]) cube([10, 8, 0.5]);
            }
            // rev 10: stone shed off the south end, east side (E): rubble stone walls, gable roof
            translate([13, -32, 0]) {
                if (_s(part, "concrete")) difference() { cube([18, 14, 11]); translate([1.5, 1.5, 0.5]) cube([15, 11, 12]); translate([7, -1, 0]) cube([4, 3, 7.5]); }
                if (_s(part, "concrete")) translate([0, 0, 11]) rotate([90, 0, 90]) linear_extrude(1.5) polygon([[0, 0], [14, 0], [7, 4.5]]);
                if (_s(part, "concrete")) translate([16.5, 0, 11]) rotate([90, 0, 90]) linear_extrude(1.5) polygon([[0, 0], [14, 0], [7, 4.5]]);
                if (_s(part, "roof")) translate([-1, 0, 0]) rotate([90, 0, 90]) linear_extrude(20) difference() {
                    polygon([[-1, 10.7], [15, 10.7], [7, 15.8]]); translate([0, -0.7]) polygon([[-1, 10.7], [15, 10.7], [7, 15.8]]); }
                if (_s(part, "glass")) translate([18.1, 5, 4]) cube([0.2, 4, 3]);
            }
        }
    }
}

transfer_tables_detail(PART, ERA); wash_rack_detail(PART, ERA);
