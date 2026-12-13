// =====================================================================
//  MILWAUKEE ROAD - BELOIT, WIS. PASSENGER DEPOT (rev 2)
//  Rib Side Works, 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Sources (photos only; no plan found - MPL search 12 Dec has only the 1921 ICC photos 7456, 7459):
//    c.1907 coloured postcard, broadside from across the tracks, E. C. Kropp Co. no. 4126 (Tom;
//      reference/Station photos web/Beloit/14) - MAIN SOURCE for shape and proportions;
//    c.1907 postcard "C. M. & St. Paul Ry. Station" (Tom; .../13); c.1910 LoC postcard (.../07);
//    Tom's colour photo with a yellow Milwaukee Road streamliner, 1955 or later (.../12).
//    A B&W platform photo with a clock tower was ruled out by Tom (12 Dec) - not this depot.
//    WHS photos 01-04 are the 1910 FREIGHT depot (WHS HI85338, razed 1977).
//  KNOWN (photos): brick with a light stone water table; red roofs; three parts end to end -
//    LEFT WING and RIGHT WING: one storey, hip roofs, about equal length, deep track-side canopy on
//      posts with heavy knee braces;
//    MAIN: one and a half storeys, steep gable roof along the track springing from the same eave line,
//      two track-facing cross gables with finials and arched gable windows - the left one plain at
//      the left end, the right one over a corbelled brick bay; tall brick chimney right of it;
//      small finial mid-ridge.
//  ESTIMATE: every size, scaled off the broadside postcard with the whole length taken as 176 ft:
//    wings 46 x 26 + 8 ft canopy (plate 11, rise 0.6); main 84 x 32 (plate 12, rise 1.0, ridge 28); cross gables rise 1.75 (peaks 29.5);
//    cross gables 20 wide; all openings; colours by eye. Which end faces north is a guess.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// ---- colours (coloured postcard and 1955 photo, by eye - ESTIMATE) ----
COL_BRICK = "#83472F";   // red-brown brick
COL_ROOF  = "#8E2E26";   // red roof
COL_TRIM  = "#4A3E30";   // dark brown trim, posts, braces
COL_STONE = "#B9A88A";   // light stone water table and bands
COL_SASH  = COL_TRIM;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];

// wings
WL = 46;  WW = 26;  CANO = 8;  WP = 11;  WR = 0.6;  NP = 5;      // NP posts along each wing
// main
MX = WL;  ML = 84;  MY = -2;  MW = 32;  MP = 12;  MR = 1.0;
RX = MX + ML;                                                     // right wing start
// cross gables (track side)
GL = 20;  GR = 1.75;
// x runs right-to-left as seen from the track, so the postcard's LEFT gable is at the x-max end
G1 = MX + ML - GL;                                                // plain gable (postcard left)
G2 = MX + 5;                                                      // gable over the bay (postcard right)
GY0 = 12;  GY1 = MY + MW + 1.5;                                   // 1.5 ft proud of the track wall

depot(blocks = [[MX, ML, MY, MW, MP, MR, 1, 2, 2],                 // 0 main
                [G1, GL, GY0, GY1 - GY0, MP, GR, 2, 2, 2],          // 1 left cross gable
                [G2, GL, GY0, GY1 - GY0, MP, GR, 2, 2, 2],          // 2 right cross gable
                [0,  WL, 0, WW, WP, WR, 5, 0, 2],                   // 3 left wing walls
                [RX, WL, 0, WW, WP, WR, 5, 0, 2]],                  // 4 right wing walls
      pavs   = [[0,  WL, 0, WW + CANO, WP, WR, 0, 2.5, NP, 2],
                [RX, WL, 0, WW + CANO, WP, WR, 0, 2.5, NP, 2]],
      wins   = [// wings, track side and town side
                for (b = [3, 4], x = [8, 18, 30, 40]) [x, 1, 3, 6, 3.5, b],
                for (b = [3, 4], x = [8, 20, 34]) [x, 0, 3, 6, 3.5, b],
                [10, 2, 3, 6, 3.5, 3], [16, 3, 3, 6, 3.5, 4],
                // main, ground floor track side: row of tall windows between the gables
                for (x = [32, 36, 40, 46, 50, 54, 58]) [MX + x, 1, 2.6, 7, 3],
                [G1 + 6, 1, 3, 7, 3, 1], [G1 + 14, 1, 3, 7, 3, 1],
                // main, town side
                for (x = [8, 20, 34, 50, 64, 76]) [MX + x, 0, 3.5, 7, 3],
                // arched gable windows (drawn square)
                [G1 + GL / 2, 1, 2.2, 4, 14, 1], [G2 + GL / 2, 1, 2.2, 4, 15.5, 2]],
      doors  = [[MX + 43, 1, 5, 9, 1], [G2 + 3, 1, 3.5, 8, 0, 2], [MX + 42, 0, 5, 9, 1], [25, 1, 6, 9, 1, 4]],
      bays   = [[G2 + GL / 2, 1, 14, 3, 2]],
      chims  = [[G2 - 3, 18, 33], [MX + 64, 8, 29]],
      plat   = [-10, RX + WL + 20, 14, 0.4]);

// ---- light stone water table and sill band on all brick walls ----
module bands(x0, l, y0, w) paint("stone") {
    fbox(x0 - 0.12, y0 - 0.12, 0.5, l + 0.24, w + 0.24, 1.0);               // water table
    fbox(x0 - 0.08, y0 - 0.08, 3.3, l + 0.16, w + 0.16, 0.3);               // sill band
}
bands(MX, ML, MY, MW); bands(0, WL, 0, WW); bands(RX, WL, 0, WW);
bands(G1, GL, GY0, GY1 - GY0); bands(G2, GL, GY0, GY1 - GY0);

// ---- corbelled brick top on the bay under the right gable ----
paint("brick") for (k = [0 : 2]) fbox(G2 + GL / 2 - 7 + 0.5 - k * 0.3, GY1, MP - 3 + k * 0.6, 13 + k * 0.6, 3 + k * 0.3, 0.6);

// ---- heavy knee braces on the canopy posts (track line), both ways along the track ----
module braces(x0) paint("trim") for (i = [0 : NP - 1], s = [-1, 1]) {
    px = x0 + 0.3 + i * (WL - 1.6) / (NP - 1) + 0.5;
    py = WW + CANO - 1.3 + 0.3;
    if ((i > 0 || s > 0) && (i < NP - 1 || s < 0)) hull() {
        fbox(px - 0.2, py, WP - 4.2, 0.4, 0.4, 0.4);
        fbox(px + s * 3 - 0.2, py, WP - 1.2, 0.4, 0.4, 0.4);
    }
    // brace back to the wall
    hull() { fbox(px - 0.2, py - 0.2, WP - 4.2, 0.4, 0.4, 0.4); fbox(px - 0.2, py - 3, WP - 1.2, 0.4, 0.4, 0.4); }
}
braces(0); braces(RX);

// ---- finials ----
module finial(x, y, z) paint("trim") translate([ft(x), ft(y), ft(z)]) {
    cylinder(r = ft(0.35), h = ft(1.2), $fn = 12);
    translate([0, 0, ft(1.2)]) sphere(r = ft(0.4), $fn = 12);
    translate([0, 0, ft(1.5)]) cylinder(r1 = ft(0.15), r2 = 0, h = ft(1.2), $fn = 8);
}
finial(G1 + GL / 2, GY1, MP + GR * GL / 2);
finial(G2 + GL / 2, GY1, MP + GR * GL / 2);
finial(MX + ML / 2, MY + MW / 2, MP + MR * MW / 2);            // mid ridge
finial(MX, MY + MW / 2, MP + MR * MW / 2);  finial(MX + ML, MY + MW / 2, MP + MR * MW / 2);
