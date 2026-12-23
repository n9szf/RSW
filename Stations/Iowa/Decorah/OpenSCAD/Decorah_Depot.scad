// =====================================================================
//  MILWAUKEE ROAD - DECORAH, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (second lot, five stations).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14942 (Iowa Heritage) https://www.iowaheritage.org/items/show/14942; University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14944 (Iowa Heritage) https://www.iowaheritage.org/items/show/14944; HMdb marker 241100, photographs of the depot as built and today https://www.hmdb.org/m.asp?m=241100.
//  Rev 1 is kept as Notes/Decorah_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours; the flare at the eaves, the shingled band and the brace shapes simplified. Shown as built, without the later baggage building behind. It is painted green and gold today; the default gray is kept because the early colour is not known.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// the upright gable end that rises out of the hipped roof at each end
module gablet(x0, l, yc, hw, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x0, l, yc - hw - 0.8, 2 * hw + 1.6, z - 0.8 * rise, rise, 1, 0.5);
    paint("walls") for (x = [x0 + 2, x0 + l - 2.4]) translate([ft(x), ft(yc), ft(z)]) rotate([90, 0, 90]) linear_extrude(ft(0.4)) polygon([[-ft(hw), -ft(1.5)], [ft(hw), -ft(1.5)], [ft(hw), 0], [0, ft(rise * hw)], [-ft(hw), 0]]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(46), 0, 0]) mirror([1, 0, 0]) {
gablet(1.2, 43.6, 12, 7, 19.6, 0.8);
for (m = [0, 1]) if (DEPOT_ROOF) translate([ft(m * 46), 0, 0]) mirror([m, 0, 0]) {    // the row of small windows and the narrow roof under each gable
    paint("walls") fbox(0.6, 6.6, 15, 4, 10.8, 3); paint("sash") for (y = [7.2, 10.8, 14.4]) fbox(0.5, y, 15.7, 0.2, 2.4, 1.8);
    paint("roof") hull() { fbox(-0.4, 5.6, 18, 5, 12.8, 0.3); fbox(3, 5.6, 19.4, 1.6, 12.8, 0.3); } }
}
depot(blocks = [[0, 46, 0, 24, 15.6, 0.8, 0, 6, 0], [14.4, 11, 13, 11.6, 22.88, 1.7, 0, 1.4, 0]],
      pavs   = [],
      wins   = [[40, 1, 3, 5.6, 3.8], [5, 1, 3, 5.6, 3.8], [39, 0, 3, 5.6, 3.8], [28, 0, 3, 5.6, 3.8], [16, 0, 3, 5.6, 3.8], [6, 0, 3, 5.6, 3.8], [7, 3, 3, 5.6, 3.8], [17, 3, 3, 5.6, 3.8], [12, 2, 3, 5.6, 3.8], [19.9, 1, 7, 2.2, 17.2, 1]],
      doors  = [[31.5, 1, 3.2, 7.6, 0], [10, 1, 3.2, 7.6, 0], [22, 0, 3.2, 7.6, 0]],
      bays   = [[19.9, 1, 12.6, 3, 0]],
      chims  = [[13, 8, 30]],
      plat   = [-10, 66, 14, 0.8],
      rooms  = [[0, 14, 4], [14, 14, 1], [28, 18, 0]]);
