// =====================================================================
//  MILWAUKEE ROAD - GOLF, IL DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: unknown (undated drawing by Frost & Granger).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the steep roof turns flatter near the eaves on the drawing, drawn here as one slope; arched braces and carved trim left off; the bay is a sharp V on the drawing; the lettering GOLF left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a roof that is hipped at its outer end and runs square into the taller roof at the other
module half_hip(xo, xe, xr, y0, w, eave, rise) if (DEPOT_ROOF) { s = xe > xo ? 1 : -1;
    paint("roof") hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); a = xo + s * w / 2; fbox(min(a, xr), y0 + w / 2 - 0.05, eave + rise * w / 2, abs(xr - a), 0.1, 0.6); }
    paint("trim") fbox(min(xo, xe), y0, eave - 0.6, abs(xe - xo), w, 0.6); }
half_hip(55.4 + 32.5, 55.4, 55.4, -2.4, 26, 10, 0.62);    // porch at the waiting-room end
half_hip(-17.6, 15.3, 15.3, -2.4, 26, 10, 0.62);    // baggage room and the porch beyond it, under one roof
// the little gable over the door that carries the name
if (DEPOT_ROOF) { paint("roof") roof_solid(28.4, 14, 12, 14.3, 10.9, 0.77, 2, 0.4);
    paint("walls") translate([ft(28.4), ft(26), ft(10.9)]) rotate([90, 0, 0]) linear_extrude(ft(13)) polygon([[ft(0.4), 0], [ft(13.6), 0], [ft(7), ft(5.1)]]); }
depot(blocks = [[15.3, 40.1, 0, 21.2, 14.71, 0.9, 1, 4.9, 0], [-0, 15.3, 0.85, 19.5, 11.8, 0.6, 5, 0, 0]],
      pavs   = [[55.4, 29.5, 1.6, 18, 10.4, 0.6, 5, 0, 3, 2], [-14.5, 14.5, 1.6, 18, 10.4, 0.6, 5, 0, 2, 2]],
      wins   = [[48.9, 1, 3.5, 5.3, 3.9], [30, 1, 3.5, 5.3, 3.9], [49.4, 0, 3, 5.3, 3.9], [39.8, 0, 3, 5.3, 3.9], [30.2, 0, 3, 5.3, 3.9], [21.1, 0, 3, 5.3, 3.9], [3.9, 3, 2.8, 5, 4], [17.3, 3, 2.8, 5, 4], [7.4, 0, 3.4, 5.3, 3.9, 1], [9.75, 2, 3, 5, 4, 1]],
      doors  = [[39.4, 1, 5.4, 7, 1], [8, 1, 5.4, 7, 1, 1], [10.6, 3, 5.4, 7, 1]],
      bays   = [[20.4, 1, 8.5, 2.6]],
      chims  = [[16.8, 10.6, 26.5]],
      plat   = [-20.6, 112, 12, 0.6],
      rooms  = [[0, 9.6, 1], [9.6, 30.5, 0]]);
