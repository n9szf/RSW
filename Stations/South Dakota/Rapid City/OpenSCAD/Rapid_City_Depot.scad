// =====================================================================
//  MILWAUKEE ROAD - RAPID CITY, SD DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 66, drawing B-298, 8 June 1908 (MPL MilwRoad 6238).
//  Source: MPL MilwRoad 6238, album sheet 66, drawing B-298, 8 June 1908 (company drawing, private reference).
//  Rev 1 is kept as Notes/Rapid_City_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: lattice sash drawn plain; carved gable trim left off; the coal room and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
// a small gable in the roof over the track side
module dormer(x, w, y, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x - w / 2 - 0.8, w + 1.6, 12, y - 12 + 0.8, z - 0.8 * rise, rise, 2, 0.4);
    paint("walls") translate([ft(x), ft(y), ft(z)]) rotate([90, 0, 0]) linear_extrude(ft(y - 13)) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, ft(rise * w / 2)]]);
    paint("sash") translate([ft(x - w / 7), ft(y + 0.05), ft(z + 0.12 * rise * w)]) cube([ft(w / 3.5), ft(0.1), ft(rise * w / 5)]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(108.5), 0, 0]) mirror([1, 0, 0]) {
half_hip(-5, 58, 62, -5, 34, 12.6, 0.42);    // baggage end

dormer(74.2, 14, 23, 14.6, 0.9);
}
depot(blocks = [[0, 61.5, 0, 24, 14.95, 0.47, 3, 5, 0], [61.5, 47, 0, 24, 14.7, 0.42, 5, 0, 0], [27.9, 14.6, -4, 5, 12.8, 0, 5, 0, 0]],
      pavs   = [],
      wins   = [[56, 1, 9, 6, 4.4], [16, 1, 6.2, 6, 4.4], [7, 1, 6.2, 6, 4.4], [68.64, 1, 3.4, 3.4, 7, 1], [56, 0, 3.2, 6, 4.4], [48.5, 0, 3.2, 6, 4.4], [20.5, 0, 3.2, 6, 4.4], [13.5, 0, 3.2, 6, 4.4], [6.5, 0, 3.2, 6, 4.4], [38.5, 0, 2.6, 4, 6.2, 2], [32, 0, 2.6, 4, 6.2, 2], [12, 2, 9, 6, 4.4], [12, 3, 9, 2.6, 8, 1]],
      doors  = [[44.95, 1, 3.4, 8, 0], [23.25, 1, 3.4, 8, 0], [95.66, 1, 6.4, 8.4, 1, 1], [75.51, 1, 6.4, 8.4, 1, 1], [95.66, 0, 6.4, 8.4, 1, 1], [75.51, 0, 6.4, 8.4, 1, 1]],
      bays   = [[34.32, 1, 13.4, 3.6, 0]],
      chims  = [[62.9, 12, 26.8]],
      plat   = [-7.5, 124, 14, 0.4],
      rooms  = [[0, 27.6, 0], [27.6, 13.6, 1], [41.2, 20.3, 4]]);
