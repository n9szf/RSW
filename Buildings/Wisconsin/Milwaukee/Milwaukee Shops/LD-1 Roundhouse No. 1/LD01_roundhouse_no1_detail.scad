// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-1 ROUNDHOUSE No. 1 (detailed)
//  Built 1879 (LSRHA drawing "Round House, C.M.&St.P. Ry, Milwaukee, Nov 1879";
//  1975 plant map LD-1 1879). Site (DNR) frame, feet; centre of the turntable at
//  (-693, -197).
//
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Company plan "LD1 - LD35 - LD36" (R.A. De Karske, Flickr): full-circle
//     house, "46 TRACKS", stalls on 7 1/2 deg centres (48 positions, two left
//     open for the lead from the east); stall depth and turntable from its
//     scale (transfer pit 70'-2" x 690'-0" on the same sheet).
//   - Wisconsin DNR site plan c.2000: outer radius about 193 ft; the south
//     stalls stood to the end, inside LD-35.
//   - 1944 Battey & Childs plot plan: near-full circle, turntable fitted.
//   - 1910 Sanborn vol. 7 sheet 733: brick; 22 stalls "being rebuilt".
//   - R.A. Karske colour photos "roundhouse No 1" 1-36 (c.1978-82): Cream City
//     brick outer wall; door wall painted light grey with big wood stall doors;
//     roof rising from the doors to a clerestory monitor; smoke jacks; the north
//     half razed, its stall tracks used in the open behind a low concrete wall;
//     electric turntable with gallows frame and operator's cab.
//   - Exhibit MOE-3 (c.1985): LD-1 "wheel truing and storage".
//  ESTIMATES (E): door wall radius 95 ft, heights (20 ft at the doors, 18 ft
//  outer wall, monitor 26-32 ft), turntable 110 ft, the year the north half
//  went (1960) and which stalls stayed (22-40, the south side), doors open/closed.
//
//  PART: "all" | "cream" | "concrete" | "steel" | "roof" | "glass" | "track"
//        | "stacks" | "cars"
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

RH1 = [-693, -197];  RH1_N = 48;  RH1_A0 = 26.5;  RH1_NB = 46;   // lead opening 11.5-26.5 deg, where the 1944-plan leads enter
RH1_RI = 95;  RH1_RO = 193;  RH1_RP = 55;

module ld01_roundhouse_detail(part="all", era=1947, interior=true) {
    if (era >= 1880 && era <= 1985) {
        stand = era < 1960 ? [[0, RH1_NB-1]] : [[22, 40]];
        rh_detail(RH1[0], RH1[1], RH1_N, RH1_A0, RH1_NB, RH1_RI, RH1_RO, RH1_RP, stand, true, part, interior, "cream", era);
        if (interior) rh_rev10(RH1[0], RH1[1], RH1_N, RH1_A0, RH1_RI, RH1_RO, era < 1960 ? [0 : RH1_NB-1] : [22 : 40], era, part);   // rev 10
        if (interior && dshow(part, "track")) translate([RH1[0], RH1[1], 0]) rotate([0, 0, RH1_A0 + 6*360/RH1_N])
            rotate_extrude(angle=3*360/RH1_N, $fn=24) translate([RH1_RI + 44, 0.52]) square([5, 0.06]);   // drop pit across three stalls (E)
        // engines: steam to 1955, then diesels; after the cutback units also stand on the open tracks
        if (dshow(part, "cars")) translate([RH1[0], RH1[1], 0]) {
            for (i = [3, 9, 16, 26, 31, 37]) if (!interior) rotate([0, 0, RH1_A0 + (i+0.5)*360/RH1_N])
                if (interior || era >= 1960) { if (era < 1955) steam_loco(RH1_RO-8, 0, 90, 180); else diesel(RH1_RI+10, 0, 56); }
            if (era >= 1960 && !interior) for (i = [2, 5, 7, 12, 14, 19]) rotate([0, 0, RH1_A0 + (i+0.5)*360/RH1_N]) diesel(RH1_RI+6, 0, 56);
        }
    }
}

ld01_roundhouse_detail(PART, ERA, INTERIOR);
