// =====================================================================
//  MILWAUKEE ROAD - DONNAN, IA DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (standing by June 1920).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size and all the rooms worked out or guessed from one photograph; the back of the house, the wood porch at the end and the separate freight house beside it are not known or not drawn; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the long roof over the wing and the low roof on the other side: single slopes, high against the house
module slope(xh, xl, y0, w, zh, zl) {                                   // from the house wall (xh) down to the outer wall (xl)
    s = xl > xh ? 1 : -1;  k = (zh - zl) / abs(xl - xh);
    if (DEPOT_ROOF) paint("roof") translate([0, ft(y0 + w + 1), 0]) rotate([90, 0, 0]) linear_extrude(ft(w + 2))
        polygon([for (p = [[xh, zh], [xl + s * 1.2, zl - 1.2 * k], [xl + s * 1.2, zl - 1.2 * k + 0.6], [xh, zh + 0.6]]) [ft(p[0]), ft(p[1])]]);
    if (DEPOT_ROOF) paint("walls") for (y = [y0 + 0.5, y0 + w]) translate([0, ft(y), 0]) rotate([90, 0, 0]) linear_extrude(ft(0.5))
        polygon([for (p = [[xh, zl], [xl, zl], [xh, zh]]) [ft(p[0]), ft(p[1])]]);
}
slope(20, 0, 4, 17, 18, 11.4);
slope(38, 46, 6, 22, 14.5, 11.4);
if (DEPOT_ROOF) paint("chimney") fbox(8.6, 12, 12, 2.6, 2.6, 9);         // the big chimney on the wing
depot(blocks = [[20, 18, 0, 28, 20, 0.8, 2, 1.2, 0], [0, 20, 4, 17, 11.4, 0, 5, 0, 0], [38, 8, 6, 22, 11.5, 0, 5, 0, 0]],
      pavs   = [],
      wins   = [[25.5, 1, 2.6, 5.4, 3.9], [32.5, 1, 2.6, 5.4, 3.9], [25.5, 1, 2.6, 4.8, 13], [32.5, 1, 2.6, 4.8, 13], [5, 1, 2.6, 5.4, 3.9, 1], [43.9, 1, 2.2, 5.2, 3.9, 2], [29, 0, 2.6, 5.4, 3.9], [29, 0, 2.6, 4.8, 13], [4, 0, 2.6, 5.2, 3.9, 1]],
      doors  = [[13, 1, 3, 7.4, 0, 1], [40.5, 1, 2.8, 7.4, 0, 2], [12, 0, 3, 7.4, 0, 1]],
      bays   = [],
      chims  = [[29, 8, 34.7]],
      plat   = [-4, 54, 10, 0.5],
      rooms  = [[0, 18, 0]]);
