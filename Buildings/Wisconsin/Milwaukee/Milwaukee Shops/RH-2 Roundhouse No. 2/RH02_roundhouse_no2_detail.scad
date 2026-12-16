// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - ROUNDHOUSE No. 2 (detailed)
//  By the 35th St viaduct. Site (DNR) frame, feet; turntable centre (-60, -357).
//
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - 1944 Battey & Childs plot plan: near-full circle open to the ENE, its east
//     side under the "present viaduct above"; outer radius about 175 ft.
//   - 1972 oil recovery wells plan and STS 1992: only the S-SE stalls left,
//     joined to the Diesel House; turntable about 95 ft (STS label).
//   - 1910 Sanborn sheet 733: brick, 30 stalls, about 280 ft across.
//   - R.A. Karske photos "roundhouse No 2" (c.1980): stalls gone, turntable with
//     gallows frame in a weedy pit beside the viaduct; brick stall remnant.
//  ESTIMATES (E): 44 positions (8.2 deg), door wall radius 88 ft, heights,
//  which stalls survived after 1950 (28-38); opening 12-45 deg to match the 1944-plan leads.
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module rh02_roundhouse_detail(part="all", era=1947, interior=true) {
    if (era >= 1880 && era <= 1985) {
        stand = era < 1950 ? [[0, 39]] : [[28, 38]];
        rh_detail(-60, -357, 44, 45, 40, 88, era < 1950 ? 175 : 188, 47.5, stand, false, part, interior, "brick", era, 20);
        if (interior) rh_rev10(-60, -357, 44, 45, 88, era < 1950 ? 175 : 188, era < 1950 ? [0 : 39] : [28 : 38], era, part);   // rev 10
        if (false) translate([-60, -357, 0])
            for (i = (era < 1950 ? [2, 8, 15, 22, 30, 36] : [30, 33, 37])) rotate([0, 0, 45 + (i+0.5)*360/44])
                { if (era < 1955) steam_loco(167, 0, 80, 180); else diesel(98, 0, 56); }
    }
}

rh02_roundhouse_detail(PART, ERA, INTERIOR);
