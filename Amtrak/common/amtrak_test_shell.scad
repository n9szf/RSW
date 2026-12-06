// RSW Amtrak - test shell for the shared library (AM-00, 1 Dec 2026)
// A plain 85 ft 4 in single-level body (Amfleet/Viewliner size) with
// fluted sides, cut into P1S sections. Not a car - it proves the library
// works in G, O and HO before the car threads start.
// openscad -D 'SCALE="O"' -D SECTION=0 -o test.stl amtrak_test_shell.scad

include <amtrak_common.scad>

SCALE   = "HO";      // "G", "O", "HO"
SECTION = -1;        // -1 = whole body (preview), 0.. = one print section
PHASE   = "VII";
FLUTES  = true;

L = ft(85 + 4/12, SCALE);
W = ft(10.5, SCALE);
H = ft(12 + 8/12, SCALE) - ft(4, SCALE);   // body only, above the trucks (ESTIMATE)
WALL = max(inch(2, SCALE), 1.6);

// window piers every 7 ft from 6 ft in (ESTIMATE) - joints land on these
PIERS = [for (x = [6 : 7 : 80]) ft(x, SCALE)];
J = section_plan(L, PIERS);

module body() {
    difference() {
        translate([0, -W/2, 0]) cube([L, W, H]);
        translate([WALL, -W/2 + WALL, WALL]) cube([L - 2*WALL, W - 2*WALL, H]);
        for (j = J) joint_pin_holes(j, [-W/2 + WALL/2, W/2 - WALL/2], [H*0.3, H*0.7], SCALE);
    }
    for (side = [-1, 1])
        translate([0, side * W/2, H*0.15]) mirror([0, side < 0 ? 1 : 0, 0])
            fluted_panel(L, H*0.3, SCALE, FLUTES);
}

amtrak_print_report("test shell 85 ft 4 in", L, W, H, SCALE, joints = J);
echo(str("joints at mm: ", J));

if (SECTION < 0) { body(); phase_band(L, H*0.5, H*0.75, PHASE, y = W/2 + 0.3); }
else keep_section(SECTION, J, L) body();
