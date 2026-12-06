// Rib Side Works - Superliner splice band (AM-03-01 thread, 1 Dec 2026)
// Glues inside the body across each section joint, so the joint needs no
// pins in a thin wall. It is a U (both sides and the roof) with the upper
// window strip cut away, so it never shows through a window.
// Needs amtrak_common.scad and superliner_shell.scad first.

module superliner_splice(s, len_mm = 0) {
    t = sl_wall(s);
    l = len_mm > 0 ? len_mm : max(ft(2, s), 16);
    rotate([90, 0, 90]) linear_extrude(l) difference() {
        sl_profile(s, ft(SL_UPPER_FLOOR, s) + ft(0.5, s), t + SL_FIT);   // just inside the wall
        sl_profile(s, ft(SL_UPPER_FLOOR, s), t + SL_FIT + t);             // band thickness = wall
        // window strip (plus a 1 in margin) left open
        translate([-sl_W(s), ft(SL_UW_SILL, s) - inch(1, s)])
            square([2 * sl_W(s), ft(SL_UW_HEAD - SL_UW_SILL, s) + inch(2, s)]);
    }
}
