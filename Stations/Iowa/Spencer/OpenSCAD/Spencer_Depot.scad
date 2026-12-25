// =====================================================================
//  MILWAUKEE ROAD - SPENCER, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12887 (Iowa Heritage) https://www.iowaheritage.org/items/show/12887.
//  Rev 1 is kept as Notes/Spencer_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") half_hip_roof(xo, xe, xr, y0, w, eave, rise);
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(116), 0, 0]) mirror([1, 0, 0]) {
half_hip(120.6, 40.32, 34.72, -4.6, 33.2, 12.2, 0.45);    // the lower roof
}
depot(blocks = [[60, 56, 0, 24, 14.78, 0.56, 3, 4.6, 0], [0, 60, 0, 24, 14.27, 0.45, 5, 0, 0]],
      pavs   = [],
      wins   = [[109.64, 1, 3, 6.4, 4.2], [66.36, 1, 3, 6.4, 4.2], [105.82, 0, 3, 6.4, 4.2], [90.55, 0, 3, 6.4, 4.2], [72.73, 0, 3, 6.4, 4.2], [6.72, 3, 3, 6.4, 4.2], [17.28, 3, 3, 6.4, 4.2], [12, 2, 4.6, 2.2, 8.2, 1]],
      doors  = [[98.18, 1, 3.2, 7.7, 0], [39, 1, 6, 8.2, 1, 1], [39, 0, 6, 8.2, 1, 1], [13.2, 1, 6, 8.2, 2, 1]],
      bays   = [[82.91, 1, 11, 3.2, 0]],
      chims  = [[90.55, 12, 28.5], [58, 12, 26.67]],
      plat   = [-8, 132, 14, 0.4],
      rooms  = [[0, 15.27, 4], [15.28, 15.27, 1], [30.55, 25.45, 0]]);
