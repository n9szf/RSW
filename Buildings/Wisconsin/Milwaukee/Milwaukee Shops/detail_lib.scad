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
        turntable(rp, part, era);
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
module turntable(rp, part, era) {
    L = 2*rp - 2;
    if (dshow(part, "concrete")) {
        difference() { translate([0,0,-6]) cylinder(r=rp+2, h=6.6, $fn=96); translate([0,0,-7]) cylinder(r=rp, h=8, $fn=96); }
        translate([0,0,-6]) cylinder(r=rp-0.01, h=0.45, $fn=96);                     // pit floor
        translate([0,0,-5.5]) cylinder(r=5, h=2, $fn=24);                           // centre pier
    }
    if (dshow(part, "track")) {
        difference() { translate([0,0,-5.5]) cylinder(r=rp-2.5, h=0.6, $fn=96); translate([0,0,-6]) cylinder(r=rp-3.1, h=2, $fn=96); }   // circle rail
        for (s = [-1, 1]) translate([-L/2, s*2.35 - 0.15, 0.4]) cube([L, 0.3, 0.5]);
    }
    if (dshow(part, "steel")) {
        for (s = [-1, 1]) translate([0, s*4, 0]) hull() {                           // deck girders, deep at the centre
            translate([-L/2, -0.5, -2.5]) cube([1, 1, 2.9]);
            translate([L/2-1, -0.5, -2.5]) cube([1, 1, 2.9]);
            translate([-3, -0.5, -5]) cube([6, 1, 5.4]);
        }
        translate([-L/2, -6, 0.1]) cube([L, 12, 0.3]);                              // deck
        for (e = [-1, 1]) translate([e*(L/2-1.5), 0, -5.2]) cube([2.5, 10, 1.5], center=true);   // end trucks
        if (era >= 1920) {                                                          // gallows frame (electric table)
            for (s = [-1, 1]) hull() { translate([-1.5, s*7, 0.4]) cube([3, 0.8, 0.8], center=true); translate([0, s*3, 22]) cube([1.6, 0.8, 0.8], center=true); }
            translate([-0.8, -3.5, 21.5]) cube([1.6, 7, 1.2]);
            translate([L/2 - 9, 5.5, 0.4]) cube([7, 5, 8]);                         // operator's cab
            translate([L/2 - 9.5, 5, 8.4]) cube([8, 6, 0.6]);
        }
    }
    if (dshow(part, "glass") && era >= 1920) translate([L/2 - 8.5, 10.6, 4]) cube([6, 0.2, 3]);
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
