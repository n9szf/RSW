// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - DETAIL library
//  Used by the detailed building projects (one folder per building next to
//  buildings/). It adds what the site library leaves out:
//    - brick pilasters between windows, arched (segmental) brick heads,
//      stone sills, a concrete water table and a corbelled cornice
//    - steel sash muntins in every window
//    - corrugated ribs and mullions on steel-sided buildings
//    - flat roof trusses under the roof deck (interior)
//    - roundhouse with door wall, stall doors, monitor roof, smoke jacks,
//      engine pits, and a turntable with pit, deck girders, gallows and cab
//    - a hip-roofed brick tower (riveting / boiler erecting tower)
//  Units feet, site (DNR) frame. Parts as in shops_lib.scad, plus "cream"
//  for Cream City brick (the loco-side shops and roundhouse 1, from the
//  R.A. Karske colour photos: buff brick weathered grey-brown).
//  Window spacing must match shops_lib.scad: poly walls start 6 ft in,
//  rect walls 8 ft in, windows 6 ft wide on 16 ft centres.
// =====================================================================

function dshow(part, n) = (part == "all" || part == n);
function sarea(p) = 0.5 * sum_([for (i=[0:len(p)-1]) p[i][0]*p[(i+1)%len(p)][1] - p[(i+1)%len(p)][0]*p[i][1]]);
function sum_(v, i=0) = i >= len(v) ? 0 : v[i] + sum_(v, i+1);

// ---------- one wall side: window dressing along local +x, outward = out (+1 = local +y) ----------
module dress_side(L, H, n, s0, mat, part, out) {
    ww = 6; z0 = H*0.18; wh = H*0.55; sp = 16;
    yo = out > 0 ? 0.5 : -0.5;                    // outer face of the shops_lib window slab
    if (mat == "steel") {
        if (dshow(part, "steel")) {
            for (x = [1 : 2.67 : L-1]) translate([x, out > 0 ? 0 : -0.25, 0]) cube([0.9, 0.25, H]);
            for (x = [4 : 8 : L-4]) translate([x-0.15, yo + (out > 0 ? 0 : -0.3), H*0.3]) cube([0.3, 0.3, H*0.5]);
            translate([0, yo + (out > 0 ? 0 : -0.3), H*0.55]) cube([L, 0.3, 0.3]);
        }
    } else if (n > 0) {
        for (j = [0 : n-1]) {
            xc = s0 + j*sp + sp/2;                // window centre
            if (dshow(part, mat)) {
                translate([xc - sp/2 - 1, out > 0 ? 0 : -0.8, 0]) cube([2, 0.8, H]);              // pilaster
                translate([xc, 0, z0 + wh]) rotate([out > 0 ? -90 : 90, 0, 0])                     // segmental arch head
                    intersection() { scale([1, 0.45, 1]) cylinder(r=ww/2 + 0.9, h=0.6, $fn=20);
                                     translate([-5, 0, -0.1]) cube([10, 5, 1]); }
            }
            if (dshow(part, "concrete")) translate([xc - ww/2 - 0.4, out > 0 ? 0 : -0.7, z0 - 0.5]) cube([ww + 0.8, 0.7, 0.5]);   // sill
            if (dshow(part, "steel")) translate([0, yo + (out > 0 ? 0 : -0.15), 0]) {                 // muntins
                for (k = [1:2]) translate([xc - ww/2 + k*ww/3 - 0.1, 0, z0]) cube([0.2, 0.15, wh]);
                for (k = [1:3]) translate([xc - ww/2, 0, z0 + k*wh/4 - 0.1]) cube([ww, 0.15, 0.2]);
            }
        }
        if (dshow(part, mat)) translate([s0 + n*sp - 1, out > 0 ? 0 : -0.8, 0]) cube([2, 0.8, H]);       // last pilaster
    }
}

// ---------- polygon building dressing (matches shops_lib poly_windows) ----------
module dress_poly(pts, H, mat, part="all", interior=false) {
    N = len(pts); ccw = sarea(pts) > 0; out = ccw ? -1 : 1;
    for (i = [0:N-1]) {
        a = pts[i]; b = pts[(i+1)%N]; L = norm(b-a);
        if (L > 22) translate([a[0], a[1], 0]) rotate([0,0,atan2(b[1]-a[1], b[0]-a[0])])
            dress_side(L, H, floor((L-12)/16), 6, mat, part, out);
    }
    if (mat != "steel") {
        if (dshow(part, "concrete")) difference() {                       // water table
            linear_extrude(3) offset(delta=0.6) polygon(pts);
            translate([0,0,-1]) linear_extrude(5) polygon(pts);
        }
        if (dshow(part, mat)) difference() {                              // corbelled cornice
            translate([0,0,H-1.6]) linear_extrude(1.6) offset(delta=0.9) polygon(pts);
            translate([0,0,H-3]) linear_extrude(5) polygon(pts);
        }
    }
}
// shops_lib windows: centre at s0 + j*16 + 8 (s0 = 6 poly walls, 8 rect walls).

// ---------- rectangle building dressing (matches shops_lib windows(), start 8 ft) ----------
module dress_rect(x, y, L, W, H, mat, part="all", nowin=[]) {
    function has(s) = len([for (q = nowin) if (q == s) 1]) > 0;
    nx = floor((L-16)/16); ny = floor((W-16)/16);
    translate([x, y, 0]) {
        if (!has("S")) translate([0, -W/2, 0]) dress_side(L, H, nx, 8, mat, part, -1);
        if (!has("N")) translate([0,  W/2, 0]) dress_side(L, H, nx, 8, mat, part,  1);
        if (!has("W")) translate([0, -W/2, 0]) rotate([0,0,90]) dress_side(W, H, ny, 8, mat, part,  1);
        if (!has("E")) translate([L, -W/2, 0]) rotate([0,0,90]) dress_side(W, H, ny, 8, mat, part, -1);
        if (mat != "steel") {
            if (dshow(part, "concrete")) difference() { translate([-0.6, -W/2-0.6, 0]) cube([L+1.2, W+1.2, 3]); translate([0, -W/2, -1]) cube([L, W, 5]); }
            if (dshow(part, mat)) difference() { translate([-0.9, -W/2-0.9, H-1.6]) cube([L+1.8, W+1.8, 1.6]); translate([0, -W/2, H-3]) cube([L, W, 5]); }
        }
    }
}

// ---------- flat roof trusses across the short axis, clipped to the plan ----------
module poly_trusses(pts, H, sp=20, part="all", interior=false) {
    if (interior && dshow(part, "steel")) {
        xs=[for (q=pts) q[0]]; ys=[for (q=pts) q[1]];
        x0=min(xs); x1=max(xs); y0=min(ys); y1=max(ys);
        alongx = (x1-x0) >= (y1-y0);
        intersection() {
            translate([0,0,H-7]) linear_extrude(7) offset(delta=-1.6) polygon(pts);
            union() {
                if (alongx) for (x = [x0+sp : sp : x1-sp/2]) translate([x, 0, 0]) truss_y(y0, y1, H);
                else for (y = [y0+sp : sp : y1-sp/2]) translate([0, y, 0]) rotate([0,0,-90]) truss_y(-x1, -x0, H);
            }
        }
    }
}
module truss_y(y0, y1, H, d=5, p=10) {     // parallel chord Pratt truss in the x = 0 plane
    for (z = [H-d-0.5, H-1]) translate([-0.35, y0, z]) cube([0.7, y1-y0, 0.7]);
    for (y = [y0 : p : y1]) {
        translate([-0.25, y, H-d-0.5]) cube([0.5, 0.5, d]);
        if (y + p <= y1) hull() { translate([0, y, H-1]) cube(0.4, center=true); translate([0, y+p, H-d]) cube(0.4, center=true); }
    }
}

// ---------- hip-roofed brick tower ----------
module hip_tower(x, y, L, W, H, mat, part="all", floors=4) {
    translate([x, y, 0]) {
        if (dshow(part, mat)) difference() {
            translate([0, -W/2, 0]) cube([L, W, H]);
            for (f = [0:floors-1]) {
                z = 3 + f*H/floors;
                for (i = [1 : 2 : L/6 - 1]) for (s = [-1, 1]) translate([i*6 - 1.5, s*W/2 - 1, z]) cube([3, 2, H/floors*0.55]);
                for (j = [1 : 2 : W/6 - 1]) for (e = [0, L]) translate([e - 1, -W/2 + j*6 - 1.5, z]) cube([2, 3, H/floors*0.55]);
            }
            translate([L/2 - 6, -W/2 - 1, -0.1]) cube([12, 3, 16]);     // door
        }
        if (dshow(part, "glass")) for (f = [0:floors-1]) {
            z = 3 + f*H/floors;
            for (i = [1 : 2 : L/6 - 1]) for (s = [-1, 1]) translate([i*6 - 1.5, s*(W/2 - 0.6) - 0.2, z]) cube([3, 0.4, H/floors*0.55]);
            for (j = [1 : 2 : W/6 - 1]) for (e = [0.6, L-0.6]) translate([e - 0.2, -W/2 + j*6 - 1.5, z]) cube([0.4, 3, H/floors*0.55]);
        }
        if (dshow(part, "roof")) translate([L/2, 0, H]) hull() {
            translate([0, 0, 0.5]) cube([L+2, W+2, 1], center=true);
            translate([0, 0, min(L, W)*0.3]) cube([max(1, L-W+0.1), 0.2, 0.2], center=true);
        }
        if (dshow(part, "concrete")) difference() { translate([-0.6, -W/2-0.6, 0]) cube([L+1.2, W+1.2, 3]); translate([0, -W/2, -1]) cube([L, W, 5]); }
    }
}

// ---------- roundhouse (detailed) ----------
// n stall positions per circle, a0 = angle of the first stall's side wall, nb stalls built.
// stand = [[i0, i1], ...] stall numbers (0-based) still standing; built stalls not in stand
// are drawn razed (slab, rails, pits, low wall) when razed = true.
// ri door wall radius, ro outer wall radius, rp turntable pit radius.
function rh_up(i, stand) = len([for (s = stand) if (i >= s[0] && i <= s[1]) 1]) > 0;
module rh_detail(cx, cy, n, a0, nb, ri, ro, rp, stand, razed, part, interior, mat="cream", era=1947, ht=20) {
    step = 360/n; ho = ht - 2; m0 = ri + 28; m1 = ri + 48;
    translate([cx, cy, 0]) {
        for (i = [0:nb-1]) rotate([0, 0, a0 + i*step]) {
            up = rh_up(i, stand);
            if (up) rh_stall(ri, ro, step, ht, ho, m0, m1, part, interior, mat, i);
            else if (razed) rh_razed(ri, ro, step, part);
            if (up || razed) rh_floor(ri, ro, step, part, interior || !up, rp);
        }
        // end walls of each standing run
        if (dshow(part, mat)) for (s = stand) for (e = [s[0], s[1]+1])
            rotate([0, 0, a0 + e*step]) translate([ri, -1, 0]) cube([ro-ri, 2, ho]);
        turntable(rp, part, era, step, a0);
    }
}
module arc_ring(r0, r1, ang, z0, z1, fn=6) rotate_extrude(angle=ang, $fn=max(3, round(fn*360/ang))) translate([r0, z0]) square([r1-r0, z1-z0]);
module rh_stall(ri, ro, step, ht, ho, m0, m1, part, interior, mat, i) {
    c = step/2;
    // outer wall: brick, two windows a stall
    if (dshow(part, mat)) difference() {
        arc_ring(ro-2, ro, step, 0, ho);
        for (k = [-1, 1]) rotate([0, 0, c + k*step/4.5]) translate([ro-3, -2.5, 4]) cube([4, 5, 9]);
    }
    if (dshow(part, "glass")) for (k = [-1, 1]) rotate([0, 0, c + k*step/4.5]) translate([ro-1.2, -2.5, 4]) cube([0.4, 5, 9]);
    if (dshow(part, "steel")) for (k = [-1, 1]) rotate([0, 0, c + k*step/4.5]) {
        translate([ro+0.05, -2.5, 8.4]) cube([0.2, 5, 0.2]);
        translate([ro+0.05, -0.1, 4]) cube([0.2, 0.2, 9]);
    }
    // door wall: painted (light), one 13 x 17 ft opening, pier between stalls
    if (dshow(part, "concrete")) difference() {
        arc_ring(ri, ri+1.5, step, 0, ht);
        rotate([0, 0, c]) translate([ri-1, -6.5, -0.1]) cube([4, 13, 17]);
    }
    // stall doors: two wood leaves; every third stall left open
    if (dshow(part, "steel")) rotate([0, 0, c]) {
        if (i % 3 != 0) for (s = [-1, 1]) translate([ri+0.4, s > 0 ? 0.05 : -6.45, 0]) cube([0.5, 6.4, 17]);
        else for (s = [-1, 1]) translate([ri+0.4, s*6.5, 0]) rotate([0, 0, s*-80]) translate([-0.25, s > 0 ? -6.4 : 0, 0]) cube([0.5, 6.4, 17]);
        translate([ri-0.3, -7.5, 17]) cube([0.6, 15, 1.2]);                       // lintel
    }
    if (dshow(part, "glass") && i % 3 != 0) rotate([0, 0, c]) for (s = [-1, 1]) translate([ri+0.3, s > 0 ? 1 : -5.5, 11]) cube([0.2, 4.5, 4]);
    // roof: up from the door wall to the monitor, monitor, down to the outer wall
    if (dshow(part, "roof")) rotate_extrude(angle=step, $fn=max(3, round(4*360/step))) {
        polygon([[ri-2.5, ht-0.5], [m0+0.5, ht+5], [m0+0.5, ht+6], [ri-2.5, ht+0.5]]);            // inner slope
        polygon([[m1-0.5, ht+5], [ro+1.5, ho-0.5], [ro+1.5, ho+0.5], [m1-0.5, ht+6]]);            // outer slope
        polygon([[m0-0.5, ht+11], [m1+0.5, ht+11], [m1+0.5, ht+12], [m0-0.5, ht+12]]);            // monitor cap
        for (r = [m0, m1-0.5]) polygon([[r, ht+5], [r+0.5, ht+5], [r+0.5, ht+6.5], [r, ht+6.5]]);  // monitor sills
    }
    if (dshow(part, "glass")) for (r = [m0+0.3, m1-0.7]) arc_ring(r, r+0.4, step, ht+6.5, ht+10.5, 3);
    if (dshow(part, "steel")) for (r = [m0+0.1, m1-0.3]) for (k = [1:3]) rotate([0, 0, k*step/4]) translate([r-0.1, -0.1, ht+6.5]) cube([0.6, 0.2, 4]);
    // smoke jack over the engine stack (engines head in)
    if (dshow(part, "stacks")) rotate([0, 0, c]) translate([ro-16, 0, 0]) {
        zr = ht + 6 + (ro-16-m1) * ((ho+0.5)-(ht+6)) / (ro+1.5-m1);
        translate([0, 0, zr - 1]) { cylinder(d=3, h=12, $fn=12); translate([0,0,12]) cylinder(d1=5, d2=2, h=2, $fn=12); }
        translate([-4, -3, zr - 0.5]) cube([8, 6, 2]);                              // hood over the stack
    }
    if (interior && dshow(part, "steel")) for (r = [m0, m1]) rotate([0, 0, 0]) translate([r, 0, 0]) cylinder(d=1.1, h=ht+5, $fn=8);
}
module rh_razed(ri, ro, step, part) {
    if (dshow(part, "concrete")) arc_ring(ro-1.5, ro, step, 0, 4, 3);              // low wall where the outer wall stood
}
module rh_floor(ri, ro, step, part, pits, rp=50) {
    c = step/2;
    if (dshow(part, "concrete")) arc_ring(ri, ro-0.5, step, 0, 0.4, 3);
    if (dshow(part, "track")) rotate([0, 0, c]) {
        for (s = [-1, 1]) translate([rp+0.3, s*2.35 - 0.15, 0.4]) cube([ro-rp-2, 0.3, 0.5]);
        if (pits) translate([ri+8, -2, 0.42]) cube([70, 4, 0.05]);                  // engine pit (dark)
    }
}
// rev 10 (15 Dec 2026): turntable rebuilt (best guess, 1940s Milwaukee Road practice):
//   concrete pit wall with a coping and a pocket at every stall track, circle rail on the pit
//   floor, steel deck girders under a WOODEN deck (part "wood"), an operator's cab on the side
//   of the table with a GREEN roof (part "green"), and a power arch over the centre carrying the
//   collector up to the trolley wire (electric tables, 1920 on).  1970 on: rain water in the pit
//   (Lenz photos 6-7, part "water").  step / a0 = stall spacing and first stall angle for the pockets.
module turntable(rp, part, era, step=0, a0=0) {
    L = 2*rp - 2;
    if (dshow(part, "concrete")) {
        difference() {
            translate([0,0,-6]) cylinder(r=rp+2, h=6.6, $fn=96);
            translate([0,0,-7]) cylinder(r=rp, h=8, $fn=96);
            if (step > 0) for (a = [a0 + step/2 : step : a0 + 360 - 0.01])          // pockets under the rail ends
                rotate([0, 0, a]) translate([rp - 1.6, -2.5, -2.2]) cube([2.4, 5, 3]);
        }
        difference() { translate([0,0,0.1]) cylinder(r=rp+2.6, h=0.5, $fn=96); translate([0,0,-1]) cylinder(r=rp-0.3, h=3, $fn=96); }   // coping
        translate([0,0,-6]) cylinder(r=rp-0.01, h=0.45, $fn=96);                     // pit floor
        translate([0,0,-5.5]) cylinder(r=5, h=2, $fn=24);                           // centre pier
    }
    if (dshow(part, "water") && era >= 1970) translate([0,0,-4.6]) cylinder(r=rp-0.05, h=0.3, $fn=96);
    if (dshow(part, "track")) {
        difference() { translate([0,0,-5.5]) cylinder(r=rp-2.5, h=0.6, $fn=96); translate([0,0,-6]) cylinder(r=rp-3.1, h=2, $fn=96); }   // circle rail
        for (s = [-1, 1]) translate([-L/2, s*2.35 - 0.15, 0.4]) cube([L, 0.3, 0.5]);
    }
    if (dshow(part, "steel")) {
        for (s = [-1, 1]) translate([0, s*4, 0]) hull() {                           // deck girders, deep at the centre
            translate([-L/2, -0.5, -2.5]) cube([1, 1, 2.6]);
            translate([L/2-1, -0.5, -2.5]) cube([1, 1, 2.6]);
            translate([-3, -0.5, -5]) cube([6, 1, 5.1]);
        }
        for (e = [-1, 1]) translate([e*(L/2-1.5), 0, -5.2]) cube([2.5, 10, 1.5], center=true);   // end trucks
        for (s = [-1, 1]) for (x = [-L/2 + 2 : 10 : L/2 - 2]) translate([x - 0.1, s*6.3 - 0.1, 0.4]) cube([0.2, 0.2, 3.4]);   // hand rail posts
        for (s = [-1, 1]) translate([-L/2 + 2, s*6.3 - 0.1, 3.6]) cube([L - 4, 0.2, 0.2]);                                  // hand rails
        if (era >= 1920) {                                                          // power arch over the centre
            for (s = [-1, 1]) translate([-0.6, s*6.6 - 0.6, 0.4]) cube([1.2, 1.2, 15]);
            translate([0, 0, 15.4]) rotate([90, 0, 90]) difference() {
                cylinder(r=7.2, h=1.2, center=true, $fn=24);
                cylinder(r=6.0, h=2, center=true, $fn=24);
                translate([-8, -8, -2]) cube([16, 8, 4]);
            }
            translate([-0.2, -0.2, 22.6]) cube([0.4, 0.4, 4]);                      // collector mast
            translate([-1.5, -0.3, 26.4]) cube([3, 0.6, 0.3]);                      // collector shoe
            translate([L/2 - 10, 6.5, 0.4]) cube([7, 0.3, 0.3]);                    // cab brackets
        }
    }
    if (dshow(part, "wood")) {                                                      // wooden deck: planks over the girders
        translate([-L/2, -6.5, 0.1]) cube([L, 13, 0.3]);
        for (x = [-L/2 + 1 : 2 : L/2 - 1]) translate([x - 0.4, -6.6, 0.38]) cube([0.8, 13.2, 0.06]);
    }
    if (era >= 1920) {                                                              // operator's cab on the side of the table
        if (dshow(part, "steel")) difference() {
            translate([L/2 - 10, 6.6, 0.4]) cube([7, 5, 7.6]);
            translate([L/2 - 9.6, 7.0, 1.2]) cube([6.2, 4.2, 7]);
            translate([L/2 - 8.5, 11, 4]) cube([4, 1, 2.6]);                        // window opening, outer side
            translate([L/2 - 10.5, 8, 0.8]) cube([1, 2.4, 6.4]);                    // door, end
        }
        if (dshow(part, "green")) translate([L/2 - 6.5, 9.1, 8]) rotate([90, 0, 90]) linear_extrude(8.6, center=true)
            polygon([[-3.4, 0], [3.4, 0], [0, 1.8], ]);                             // green gable roof
        if (dshow(part, "glass")) translate([L/2 - 8.5, 11.4, 4]) cube([4, 0.2, 2.6]);
    }
}

// ---------- continuous steel-sash window bands (1950s buildings) ----------
module band_windows(pts, bands, part="all") {
    N = len(pts);
    for (i = [0:N-1]) {
        a = pts[i]; b = pts[(i+1)%N]; L = norm(b-a);
        if (L > 20) translate([a[0], a[1], 0]) rotate([0,0,atan2(b[1]-a[1], b[0]-a[0])]) for (bd = bands) {
            if (dshow(part, "glass")) translate([4, -0.8, bd[0]]) cube([L-8, 1.6, bd[1]-bd[0]]);
            if (dshow(part, "steel")) {
                for (x = [4 : 5 : L-4]) translate([x-0.15, -0.95, bd[0]]) cube([0.3, 1.9, bd[1]-bd[0]]);
                translate([4, -0.95, (bd[0]+bd[1])/2-0.1]) cube([L-8, 1.9, 0.2]);
            }
            if (dshow(part, "concrete")) translate([3, -1.2, bd[0]-0.6]) cube([L-6, 2.4, 0.6]);
        }
    }
}

// ---------- pitched roofs on a plan polygon ----------
// dir "x": ridges run along x, n ridges side by side across y; dir "y": ridges along y.
// The gable-end walls are filled in the wall material.
module ridge_prisms(x0, x1, y0, y1, n, dir, pitch, z) {
    if (dir == "x") { s = (y1-y0)/n;
        for (i = [0:n-1]) translate([x0-5, y0 + i*s, z]) rotate([90,0,90]) linear_extrude(x1-x0+10) polygon([[0,0],[s,0],[s/2,s*pitch/2]]); }
    else { s = (x1-x0)/n;
        for (i = [0:n-1]) translate([x0 + i*s, y1+5, z]) rotate([90,0,0]) linear_extrude(y1-y0+10) polygon([[0,0],[s,0],[s/2,s*pitch/2]]); }
}
module poly_roof(pts, H, n, dir, mat, part="all", pitch=0.45, cut=[]) {
    xs=[for (q=pts) q[0]]; ys=[for (q=pts) q[1]];
    x0=min(xs); x1=max(xs); y0=min(ys); y1=max(ys);
    if (dshow(part, "roof")) cut_ring(cut, H+200) intersection() {
        translate([0,0,H]) linear_extrude(400) offset(delta=1.2) polygon(pts);
        difference() { ridge_prisms(x0, x1, y0, y1, n, dir, pitch, H); ridge_prisms(x0, x1, y0, y1, n, dir, pitch, H-0.8); }
    }
    if (dshow(part, mat)) cut_ring(cut, H+200) intersection() {
        difference() { linear_extrude(H+400) polygon(pts); translate([0,0,-1]) linear_extrude(H+402) offset(delta=-1.5) polygon(pts); }
        ridge_prisms(x0, x1, y0, y1, n, dir, pitch, H-0.8);
    }
}

// =====================================================================
// ---------- shop props (rev 10, 15 Dec 2026) - best guess, low polygon ----------
// Generic contents for the detailed interiors. All in feet, placed at
// (x, y) on the floor (z = 0.5 = top of the shop floor), turned by a (deg).
// Parts: machines, shafting, benches, racks, lamps = "steel"; locomotives
// = "loco" (engine black); diesels and cars = "cars"; forge hearths = "brick"; floor rails = "track".
// Line shafting is for the belt era (before about 1930-50); after that the
// machines have their own motors (pass belt_z = 0).
// =====================================================================
FL = 0.5;      // top of the shop floor
module _at(x, y, a) translate([x, y, FL]) rotate([0, 0, a]) children();

// lathe: bed, headstock with cone pulley, tailstock, carriage; belt up to a shaft at belt_z
module lathe(x, y, L=14, a=0, part="all", belt_z=0) _at(x, y, a) if (dshow(part, "steel")) {
    for (e = [0.5, L-1.5]) translate([e, -1.2, 0]) cube([1, 2.4, 2.6]);            // legs
    translate([0, -1.1, 2.6]) cube([L, 2.2, 0.8]);                                 // bed
    translate([0, -1.4, 3.4]) cube([2.6, 2.8, 2.2]);                               // headstock
    translate([1.3, 0, 5.6]) rotate([0, 90, 0]) cylinder(d1=2.2, d2=1.2, h=2, center=true, $fn=10);   // cone pulley
    translate([L-2, -1, 3.4]) cube([1.6, 2, 1.8]);                                 // tailstock
    translate([L*0.45, -1.6, 3.4]) cube([1.4, 3.2, 1]);                            // carriage
    if (belt_z > 6) for (s = [-0.5, 0.5]) translate([1.3 + s*0.3, s*0.5, 5.6]) cube([0.15, 0.05, belt_z - 5.6 - FL]);
}
// planer: long bed, moving table, two housings and a cross rail
module planer(x, y, L=18, a=0, part="all", belt_z=0) _at(x, y, a) if (dshow(part, "steel")) {
    translate([0, -2.5, 0]) cube([L, 5, 2.4]);
    translate([L*0.15, -2.2, 2.4]) cube([L*0.6, 4.4, 0.8]);
    for (s = [-1, 1]) translate([L*0.5, s*3.2 - 0.6, 0]) cube([1.6, 1.2, 8.5]);
    translate([L*0.5, -3.8, 6.2]) cube([1.6, 7.6, 1.2]);
    if (belt_z > 8) translate([L*0.5 + 0.7, 3.6, 8.5]) cube([0.15, 0.1, belt_z - 8.5 - FL]);
}
// upright drill press
module drill_press(x, y, a=0, part="all", belt_z=0) _at(x, y, a) if (dshow(part, "steel")) {
    translate([-1.5, -1.5, 0]) cube([3, 3, 0.6]);
    cylinder(d=0.9, h=9, $fn=8);
    translate([-0.6, -0.8, 6.5]) cube([2.6, 1.6, 1.6]);                            // head
    translate([1.4, 0, 3]) cylinder(d=1.8, h=0.4, $fn=10);                         // table
    if (belt_z > 9) translate([0, 0.5, 8]) cube([0.15, 0.1, belt_z - 8 - FL]);
}
// driving wheel lathe: two big face plates on a heavy bed
module wheel_lathe(x, y, a=0, part="all", belt_z=0) _at(x, y, a) if (dshow(part, "steel")) {
    translate([-9, -3, 0]) cube([18, 6, 2.5]);
    for (s = [-1, 1]) {
        translate([s*6.5 - 1.5, -3, 0]) cube([3, 6, 9]);
        translate([s*4.6, 0, 5.5]) rotate([0, 90, 0]) cylinder(d=8, h=0.8, center=true, $fn=20);
    }
    if (belt_z > 9) translate([0, 2.8, 9]) cube([0.2, 0.1, belt_z - 9 - FL]);
}
module machine_tool(kind, x, y, a=0, part="all", belt_z=0) {
    if (kind == "lathe") lathe(x, y, 14, a, part, belt_z);
    else if (kind == "big_lathe") lathe(x, y, 24, a, part, belt_z);
    else if (kind == "planer") planer(x, y, 18, a, part, belt_z);
    else if (kind == "drill") drill_press(x, y, a, part, belt_z);
    else if (kind == "wheel_lathe") wheel_lathe(x, y, a, part, belt_z);
}
// line shafting along x at height z, hung from the roof trusses, pulleys every 12 ft
module line_shaft(x0, x1, y, z, part="all", hang_to=0) if (dshow(part, "steel")) {
    translate([x0, y, z]) rotate([0, 90, 0]) cylinder(d=0.3, h=x1-x0, $fn=6);
    for (x = [x0 + 4 : 12 : x1]) {
        translate([x, y, z]) rotate([0, 90, 0]) cylinder(d=2, h=0.5, center=true, $fn=12);
        if (hang_to > z) translate([x + 6 - 0.15, y - 0.15, z]) cube([0.3, 0.3, hang_to - z]);   // hanger
    }
}
// blacksmith forge: brick hearth, iron hood, stack through the roof to stack_h
module forge(x, y, a=0, part="all", stack_h=30) _at(x, y, a) {
    if (dshow(part, "brick")) translate([-2.5, -2, 0]) cube([5, 4, 2.6]);
    if (dshow(part, "steel")) {
        hull() { translate([-2.3, -1.8, 6]) cube([4.6, 3.6, 0.2]); translate([-0.7, -0.7, 9]) cube([1.4, 1.4, 0.2]); }
        translate([0, 0, 9]) cylinder(d=1.4, h=stack_h - 9 - FL, $fn=8);
        translate([3.4, 0, 0]) { cylinder(d=1.2, h=2, $fn=8); translate([-1.2, -0.5, 2]) cube([2.4, 1, 0.8]); }   // anvil on its block
    }
}
module barrel_group(x, y, n=4, part="all") if (dshow(part, "steel"))
    for (i = [0:n-1]) translate([x + (i%3)*2.3, y + floor(i/3)*2.3, FL]) cylinder(d=2, h=2.9, $fn=10);
// row of wheel sets standing on two floor rails
module wheel_set_row(x, y, n=6, a=0, part="all", sp=3.5, d=3.0) _at(x, y, a) {
    if (dshow(part, "track")) for (s = [-1, 1]) translate([-1, s*2.35 - 0.15, 0]) cube([n*sp + 2, 0.3, 0.35]);
    if (dshow(part, "steel")) for (i = [0:n-1]) translate([i*sp + sp/2, 0, d/2 + 0.35]) rotate([90, 0, 0]) {
        for (s = [-1, 1]) translate([0, 0, s*2.4]) cylinder(d=d, h=0.4, center=true, $fn=14);
        cylinder(d=0.5, h=6.8, center=true, $fn=6);
    }
}
// steam locomotive stripped for repair: boiler and cab on cribbing, drivers and rods on the floor
module loco_on_blocks(x, y, len=80, a=0, part="all") _at(x, y, a) {
    bl = len*0.62;
    if (dshow(part, "loco")) {                                                                   // rev 10: own part, engine black
        translate([0, 0, 9.5]) rotate([0, 90, 0]) cylinder(d=7.2, h=bl, $fn=16);              // boiler
        translate([bl - 1, 0, 9.5]) rotate([0, 90, 0]) cylinder(d=8, h=1.5, $fn=16);         // throat
        translate([bl, -5, 5.5]) cube([len*0.12, 10, 10]);                                    // cab
        translate([1, -4.5, 4.4]) cube([bl, 9, 1.2]);                                         // frame, lifted
        translate([len*0.06, 0, 13]) cylinder(d=2.2, h=2.5, $fn=10);                          // stack
        translate([len*0.30, 0, 13]) cylinder(d=3, h=1.8, $fn=10);                            // dome
        translate([-0.5, 0, 9.5]) rotate([0, 90, 0]) cylinder(d=6.6, h=0.6, $fn=16);          // smokebox door
        // drivers out, standing beside the pit, and the rods laid on the floor
        for (i = [0:3]) translate([len*0.18 + i*7.5, 9, 3.1]) rotate([90, 0, 0]) {
            for (s = [-1, 1]) translate([0, 0, s*2.5]) cylinder(d=6.2, h=0.5, center=true, $fn=18);
            cylinder(d=0.8, h=5.6, center=true, $fn=6);
        }
        for (k = [0:1]) translate([len*0.18, -8 - k*1.2, 0]) cube([22.5, 0.6, 0.6]);          // main and side rods
    }
    if (dshow(part, "steel")) for (e = [len*0.1, bl*0.75]) for (s = [-1, 1])
        translate([e - 1.5, s*3.6 - 1.2, 0]) cube([3, 2.4, 3.9]);                                // timber cribbing blocks
}
// passenger car body on horses, its trucks rolled out at the ends
module car_on_horses(x, y, len=80, a=0, part="all") _at(x, y, a) {
    if (dshow(part, "cars")) {
        translate([0, -5, 5.5]) cube([len, 10, 9.5]);
        translate([2, -4.5, 15]) cube([len-4, 9, 1.5]);
        for (t = [-12, len + 2]) translate([t, -4, 0.5]) cube([10, 8, 3.5]);                  // trucks
    }
    if (dshow(part, "steel")) for (t = [10, len/2, len-10]) translate([t - 1, -6, 0]) cube([2, 12, 5.5]);   // horses
}
module workbench(x, y, L=12, a=0, part="all") _at(x, y, a) if (dshow(part, "steel")) {
    translate([0, -1.25, 3]) cube([L, 2.5, 0.25]);
    for (e = [0.3, L-0.6]) for (s = [-1, 1]) translate([e, s*0.9 - 0.15, 0]) cube([0.3, 0.3, 3]);
    translate([1, -1.6, 3.25]) cube([0.8, 0.6, 0.7]);                                          // vise
}
module parts_rack(x, y, L=10, a=0, part="all", h=8) _at(x, y, a) if (dshow(part, "steel")) {
    for (e = [0, L-0.3]) for (s = [-1, 1]) translate([e, s*1.3 - 0.15, 0]) cube([0.3, 0.3, h]);
    for (z = [1 : 2.3 : h]) translate([0, -1.45, z]) cube([L, 2.9, 0.2]);
}
module hanging_lamp(x, y, z_ceil, drop=10, part="all") if (dshow(part, "steel")) {
    translate([x, y, z_ceil - drop]) { cylinder(d1=2.2, d2=0.4, h=1.0, $fn=10); cylinder(d=0.08, h=drop, $fn=4); }
}
// arched opening: width w, straight jamb to hs, semicircular head; wall plane x, thickness along y
module arch_cut(w, hs, t=6) {
    translate([-w/2, -t/2, -1]) cube([w, t, hs + 1]);
    translate([0, t/2, hs]) rotate([90, 0, 0]) cylinder(r=w/2, h=t, $fn=20);
}

module rh_rev10(cx, cy, n, a0, ri, ro, stalls, era, part) {
    step = 360/n;
    translate([cx, cy, 0]) for (i = stalls) rotate([0, 0, a0 + (i + 0.5)*step]) {
        if (era < 1955) { if (dshow(part, "loco") && i % 2 == 0) steam_loco(ro - 8, 0, 86, 180); }   // steam: part "loco" (black)
        else if (dshow(part, "cars") && i % 3 == 0) diesel(ri + 8, 0, 56);
        if (dshow(part, "steel")) {
            translate([ro - 7, 6.5, 0.5]) cube([2.5, 9, 3]);                                         // wall bench
            translate([ri + 16, 6.8, 0.5]) cube([3, 2, 2]);                                          // tool box
            if (i % 2 == 1) translate([ri + 26, -8.2, 0.5]) cube([3, 3, 2.5]);                        // sand box
            if (i % 5 == 0) translate([ri + 40, 7.2, 0.5]) { cube([3, 1.6, 1]); translate([3, 0.8, 0.6]) rotate([90, 0, 0]) cylinder(d=1.2, h=0.3, center=true, $fn=8); }   // wheelbarrow
        }
    }
}
