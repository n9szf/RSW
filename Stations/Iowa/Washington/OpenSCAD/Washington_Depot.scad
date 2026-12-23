// =====================================================================
//  MILWAUKEE ROAD - WASHINGTON, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14787 (Iowa Heritage) https://www.iowaheritage.org/items/show/14787.
//  Rev 1 is kept as Notes/Washington_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(86), 0, 0]) mirror([1, 0, 0]) {
half_hip(90, 30, 27, -2, 32, 12.4, 0.5);    // the lower wing
}
depot(blocks = [[44, 42, 0, 28, 15.9, 0.5, 3, 5, 0], [53, 24, 6, 16, 27.5, 1.05, 0, 2, 0], [0, 44, 2, 24, 14.2, 0.5, 5, 0, 0]],
      pavs   = [],
      wins   = [[80, 1, 3, 6.2, 4.2], [52, 1, 3, 6.2, 4.2], [79, 0, 3, 6.2, 4.2], [66, 0, 3, 6.2, 4.2], [53, 0, 3, 6.2, 4.2], [8, 3, 3, 6.2, 4.2], [20, 3, 3, 6.2, 4.2], [71, 1, 3, 3.6, 20.4, 1], [65, 1, 3, 3.6, 20.4, 1], [59, 1, 3, 3.6, 20.4, 1], [71, 0, 3, 3.6, 20.4, 1], [59, 0, 3, 3.6, 20.4, 1], [14, 3, 3, 3.6, 20.4, 1]],
      doors  = [[73, 1, 3.2, 7.8, 0], [57, 1, 3.2, 7.8, 0], [30, 1, 6.2, 8.2, 1, 2], [12, 1, 6.2, 8.2, 2, 2], [30, 0, 6.2, 8.2, 1, 2]],
      bays   = [[65, 1, 11, 3, 0]],
      chims  = [[73, 14, 38]],
      plat   = [-8, 102, 14, 0.4],
      rooms  = [[0, 15, 4], [15, 12, 1], [27, 15, 0]]);
