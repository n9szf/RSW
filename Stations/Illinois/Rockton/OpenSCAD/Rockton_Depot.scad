// =====================================================================
//  MILWAUKEE ROAD - ROCKTON, IL DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1901 (drawing A-1165, September 1901).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the ridge cresting, the band of upright boards and the seats on the porch left off; the back of the tower inside the building simplified; end walls of the freight room.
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
half_hip(-3.6, 52, 58, -3.6, 31.2, 12.5, 0.49);    // freight room and open porch under one roof
// the eight-sided office tower on the corner
module tower(cx = 84.9, cy = 20.3, a = 7.15) { R = a / cos(22.5);
    module oct(k, z, h) translate([ft(cx), ft(cy), ft(z)]) rotate([0, 0, 22.5]) cylinder(r = ft(k / cos(22.5)), h = ft(h), $fn = 8);
    module face(q) translate([ft(cx + (a + 0.03) * cos(q)), ft(cy + (a + 0.03) * sin(q)), 0]) rotate([90, 0, q + 90]) children();
    paint("walls") difference() { oct(a, 0.5, 16.8); oct(a - 0.7, FLOOR, DEPOT_ROOF ? 15.4 : 17);
        translate([ft(cx - 8 - 3.1 - 4), ft(cy - 10), ft(FLOOR)]) cube([ft(8 + 3.1 + 3.9), ft(13), ft(9)]);
        for (q = [-45, 0, 45, 90, 135]) face(q) translate([-ft(1.5), ft(4.3), -ft(1.2)]) cube([ft(3), ft(6.5), ft(1.3)]); }
    for (q = [-45, 0, 45, 90, 135]) face(q) window(3, 6.5, 4.3);
    paint("trim") for (z = [0.5, 3.6, 11.6, 16.4]) difference() { oct(a + 0.15, z, 0.35); oct(a - 0.3, z - 0.1, 0.6); }
    paint("doors") oct(a - 0.75, FLOOR - 0.05, 0.05);
    paint("foundation") oct(a, 0, 0.5);
    if (DEPOT_ROOF) { paint("roof") translate([ft(cx), ft(cy), 0]) rotate([0, 0, 22.5]) rotate_extrude($fn = 8) polygon([for (p = [[0, 17.2], [11.3, 17.2], [11.3, 17.6], [8.2, 19.4], [5.6, 23], [2.6, 29], [0.9, 32.6], [0, 32.6]]) [ft(p[0]), ft(p[1])]]);
        paint("trim") translate([ft(cx), ft(cy), ft(33.4)]) sphere(r = ft(0.7), $fn = 16); } }
tower();
depot(blocks = [[52, 36, 0, 24, 14.8, 0.634, 3, 3.6, 0], [0, 28, 0, 24, 12.4, 0.49, 5, 0, 0]],
      pavs   = [[28, 24, 0, 24, 12.4, 0.49, 5, 0, 2, 2]],
      wins   = [[68.6, 1, 2.8, 6.5, 4.3], [60.3, 1, 2.8, 6.5, 4.3], [82, 0, 2.8, 6.5, 4.3], [68.2, 0, 2.8, 6.5, 4.3], [59.9, 0, 2.8, 6.5, 4.3], [7, 3, 2.8, 6.5, 4.3], [7, 2, 2.8, 6.5, 4.3], [17, 2, 2.8, 6.5, 4.3], [14, 2, 8, 1.8, 8, 1]],
      doors  = [[64.5, 1, 3.2, 7.5, 0], [64, 0, 3.2, 7.5, 0], [14, 1, 6, 7.9, 1, 1], [14, 0, 6, 7.9, 1, 1]],
      bays   = [],
      chims  = [[75.4, 12, 29.5]],
      plat   = [-8, 104, 14, 0.4],
      rooms  = [[0, 23.6, 0], [23.6, 12.4, 1]]);
