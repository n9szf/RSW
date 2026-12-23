// =====================================================================
//  MILWAUKEE ROAD - MARQUETTE (NORTH MCGREGOR), IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1912 (drawing dated 2 January 1912); the first depot here was built in 1879 (annual report: "Depot, Round House, etc., North McGregor" $11,642.53).
//  Plan: album sheet 77, drawing B-1016, 2 January 1912 (MPL MilwRoad 6249).
//  Source: MPL MilwRoad 6249, album sheet 77, drawing B-1016, 2 January 1912 (company drawing, private reference).
//  Rev 1 is kept as Notes/Marquette_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: lattice sash drawn plain; the kitchen, lunch counter and toilets not drawn; the baggage end is set in the middle of the wider depot, on the plan it lines up nearer the track; colours.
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
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(194.5), 0, 0]) mirror([1, 0, 0]) {
half_hip(-4.5, 80, 86, -1.5, 33, 12.7, 0.515);    // baggage end and pavilion
}
depot(blocks = [[0, 125.5, 0, 30, 15.6, 0.595, 0, 4.5, 0], [149.5, 45, 3, 24, 15.2, 0.515, 5, 0, 0]],
      pavs   = [[125.5, 24, 3, 24, 15.2, 0.515, 5, 0, 2, 2]],
      wins   = [[107, 1, 6.6, 6, 4.6], [94, 1, 6.6, 6, 4.6], [117.95, 1, 4, 4.6, 6], [68, 1, 6.6, 6, 4.6], [15.5, 1, 6.6, 6, 4.6], [7, 1, 6.6, 6, 4.6], [114.5, 0, 3.4, 6, 4.6], [102.5, 0, 3.4, 6, 4.6], [90.5, 0, 3.4, 6, 4.6], [78.5, 0, 3.4, 6, 4.6], [64.5, 0, 3.4, 6, 4.6], [18.5, 0, 3.4, 6, 4.6], [8.5, 0, 3.4, 6, 4.6], [51.5, 0, 2.6, 4, 6.6], [38.5, 0, 2.6, 4, 6.6], [7.5, 2, 6, 6, 4.6], [22.5, 2, 6, 6, 4.6], [4, 3, 3.4, 5, 5.6, 1], [12, 3, 3.4, 5, 5.6, 1], [20, 3, 3.4, 5, 5.6, 1]],
      doors  = [[81, 1, 5.6, 8.6, 1], [58.75, 1, 5.6, 8.6, 1], [24.7, 1, 5.6, 8.6, 1], [182.48, 1, 6, 8.6, 1, 1], [161.79, 1, 6, 8.6, 1, 1], [26.5, 0, 5.6, 8.6, 1]],
      bays   = [[42.5, 1, 21, 3, 0]],
      chims  = [[126.5, 15, 29.3]],
      plat   = [-7.5, 210, 14, 0.4],
      rooms  = [[0, 32.5, 0], [32.5, 21, 1], [53.5, 22.5, 4], [76, 49.5, 6]]);
