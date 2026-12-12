// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - shared building library
//  Included by every building file in this folder and by the master
//  ../milwaukee_shops.scad. Nothing here draws on its own.
//
//  Units: feet. Frame: DNR site plan (x = 0 at the west face of the
//  35th St viaduct, +x east; +y north).
//  Every module takes part = which export part to draw:
//    "all", "brick", "steel", "concrete", "roof", "glass", "track",
//    "stacks", "cars", "ground", "water", "viaduct"
//  Interior pieces: floors = "concrete", columns/cranes/machines = "steel",
//  rolling stock = "cars", floor rails and pits = "track".
//  Interior sizes are ESTIMATES (column spacing, crane heights, machine
//  layout) from the Milwaukee Road Magazine Jul-Aug 1963 photos and the
//  1910 Sanborn construction notes unless a building file says otherwise.
// =====================================================================

function show(part, name) = (part == "all" || part == name);
WALL = 1.5;          // wall thickness (ft)

// ---------------- roofs ----------------
module gable(L, W, pitch=0.25) {        // ridge along X, centred on y=0
    rotate([90,0,90]) linear_extrude(L) polygon([[-W/2,0],[W/2,0],[0,W*pitch]]);
}
module roof_shape(L, W, kind) {
    if (kind == "gable") gable(L, W);
    else if (kind == "monitor") {
        rh = W*0.16; mw = W*0.32; mh = min(14, W*0.12);
        rotate([90,0,90]) linear_extrude(L)
            polygon([[-W/2,0],[W/2,0],[mw/2,rh],[mw/2,rh+mh],[-mw/2,rh+mh],[-mw/2,rh]]);
    } else if (kind == "bays") {        // building 1: 15 cross gables
        n = 15; s = W/n;
        for (i=[0:n-1]) translate([0, -W/2 + (i+0.5)*s, 0]) gable(L, s, 0.30);
    } else translate([0,-W/2,0]) cube([L, W, 2]);
}
module monitor_glass(L, W, kind) {
    if (kind == "monitor") {
        rh = W*0.16; mw = W*0.32; mh = min(14, W*0.12);
        for (s=[-1,1]) translate([0, s*(mw/2+0.3)-0.3, rh+mh*0.15]) cube([L, 0.6, mh*0.7]);
    }
}
// windows: brick/concrete = tall narrow windows; steel = glazed bands
module windows(L, W, H, mat, nowin=[]) {
    if (mat == "brick" || mat == "concrete") {
        sp = 16; ww = 6; wh = H*0.55; z0 = H*0.18;
        nx = floor((L-16)/sp); ny = floor((W-16)/sp);
        for (s=[-1,1]) if (len([for (q=nowin) if (q == (s<0 ? "S" : "N")) 1]) == 0) for (i=[0:nx-1])
            translate([8 + i*sp + (sp-ww)/2, s*(W/2+0.2)-0.2, z0]) cube([ww, 0.4, wh]);
        if (ny > 0) for (s=[0,1]) if (len([for (q=nowin) if (q == (s==0 ? "W" : "E")) 1]) == 0) for (j=[0:ny-1])
            translate([s*(L+0.2)-0.2, -W/2 + 8 + j*sp + (sp-ww)/2, z0]) cube([0.4, ww, wh]);
    } else {
        for (s=[-1,1]) translate([4, s*(W/2+0.2)-0.2, H*0.3]) cube([L-8, 0.4, H*0.5]);
        for (s=[0,1]) translate([s*(L+0.2)-0.2, -W/2+4, H*0.3]) cube([0.4, W-8, H*0.5]);
    }
}

// ---------------- rectangular building ----------------
// x = west end, y = centre line, L along X (E-W), W along Y (N-S).
// doors: [[side "N"|"S"|"E"|"W", offset from the W or S end, width, height], ...]
module rect_building(x, y, L, W, H, roof, mat, part="all", interior=false, doors=[], nowin=[]) {
    translate([x, y, 0]) {
        if (show(part, mat)) difference() {
            translate([0,-W/2,0]) cube([L, W, H]);
            if (interior) translate([WALL, -W/2+WALL, 0.5]) cube([L-2*WALL, W-2*WALL, H+1]);
            for (d = doors) door_cut(L, W, d);
        }
        if (show(part, "roof")) translate([0,0,H]) roof_shape(L, W, roof);
        if (show(part, "glass")) difference() {
            union() { windows(L, W, H, mat, nowin); translate([0,0,H]) monitor_glass(L, W, roof); }
            for (d = doors) door_cut(L, W, d);
        }
        if (!interior && show(part, "glass")) for (d = doors) door_panel(L, W, d);   // closed doors
        if (show(part, "steel")) for (d = doors) door_frame(L, W, d);
        if (interior && show(part, "concrete")) translate([WALL, -W/2+WALL, 0]) cube([L-2*WALL, W-2*WALL, 0.5]);
    }
}
module door_panel(L, W, d) {      // dark recessed door leaf, 2.5 ft in
    s = d[0]; o = d[1]; w = d[2]; h = d[3];
    if (s == "N") translate([o, W/2-2.5, 0]) cube([w, 0.4, h]);
    if (s == "S") translate([o, -W/2+2.1, 0]) cube([w, 0.4, h]);
    if (s == "W") translate([2.1, -W/2+o, 0]) cube([0.4, w, h]);
    if (s == "E") translate([L-2.5, -W/2+o, 0]) cube([0.4, w, h]);
}
module door_frame(L, W, d) {      // steel lintel over each door (1963 photo)
    s = d[0]; o = d[1]; w = d[2]; h = d[3];
    if (s == "N") translate([o-1, W/2-0.2, h]) cube([w+2, 0.8, 1.5]);
    if (s == "S") translate([o-1, -W/2-0.6, h]) cube([w+2, 0.8, 1.5]);
    if (s == "W") translate([-0.6, -W/2+o-1, h]) cube([0.8, w+2, 1.5]);
    if (s == "E") translate([L-0.2, -W/2+o-1, h]) cube([0.8, w+2, 1.5]);
}
module door_cut(L, W, d) {
    s = d[0]; o = d[1]; w = d[2]; h = d[3];
    if (s == "N") translate([o, W/2-3, -1]) cube([w, 6, h+1]);
    if (s == "S") translate([o, -W/2-3, -1]) cube([w, 6, h+1]);
    if (s == "W") translate([-3, -W/2+o, -1]) cube([6, w, h+1]);
    if (s == "E") translate([L-3, -W/2+o, -1]) cube([6, w, h+1]);
}

// ---------------- polygon building (DNR outlines) ----------------
// cut = [cx, cy, r] removes a circle (roundhouse ring) or [] for none.
module poly_building(pts, H, roof, mat, part="all", interior=false, cut=[]) {
    xs=[for (q=pts) q[0]]; ys=[for (q=pts) q[1]];
    x0=min(xs); x1=max(xs); y0=min(ys); y1=max(ys);
    if (show(part, mat)) cut_ring(cut, H+30) difference() {
        linear_extrude(H) polygon(pts);
        if (interior) translate([0,0,0.5]) linear_extrude(H+1) offset(delta=-WALL) polygon(pts);
    }
    if (show(part, "roof") && roof != "none") cut_ring(cut, H+40) union() {
        translate([0,0,H]) linear_extrude(2) offset(delta=1) polygon(pts);
        if (roof == "monitor") intersection() {
            translate([0,0,H]) linear_extrude(14) offset(delta=-6) polygon(pts);
            monitor_strip(x0, x1, y0, y1, H, 0.32, 14);
        }
    }
    if (show(part, "glass")) cut_ring(cut, H+40) union() {
        poly_windows(pts, H);
        if (roof == "monitor") intersection() {
            translate([0,0,H+3]) linear_extrude(9) offset(delta=-5.5) polygon(pts);
            difference() { monitor_strip(x0, x1, y0, y1, H+3, 0.32+0.004, 9); monitor_strip(x0, x1, y0, y1, H+2, 0.32-0.004, 11); }
        }
    }
    if (interior && show(part, "concrete")) cut_ring(cut, 5) linear_extrude(0.5) offset(delta=-WALL) polygon(pts);
}
module monitor_strip(x0, x1, y0, y1, z, f, h) {
    if (x1-x0 >= y1-y0) translate([x0, (y0+y1)/2 - (y1-y0)*f/2, z]) cube([x1-x0, (y1-y0)*f, h]);
    else translate([(x0+x1)/2 - (x1-x0)*f/2, y0, z]) cube([(x1-x0)*f, y1-y0, h]);
}
module cut_ring(cut, h) {
    if (len(cut) == 3) difference() { children(); translate([cut[0], cut[1], -1]) cylinder(r=cut[2], h=h+2, $fn=96); }
    else children();
}
module poly_windows(pts, H) {            // tall narrow windows along every wall
    N = len(pts); sp = 16; ww = 6;
    for (i=[0:N-1]) {
        a = pts[i]; b = pts[(i+1)%N]; L = norm(b-a);
        if (L > 22) translate([a[0], a[1], 0]) rotate([0,0,atan2(b[1]-a[1], b[0]-a[0])])
            for (j=[0:floor((L-12)/sp)-1]) translate([6 + j*sp + (sp-ww)/2, -0.5, H*0.18]) cube([ww, 1.0, H*0.55]);
    }
}

// ---------------- roundhouse ----------------
module stall(ri, d, step) {
    polygon([[ri,0],[ri+d,0],[(ri+d)*cos(step),(ri+d)*sin(step)],[ri*cos(step),ri*sin(step)]]);
}
// n stalls per full circle; built stalls run from a0 for nb stalls.
module roundhouse(cx, cy, n, a0, nb, ri, d, h, tt, part="all", interior=false) {
    step = 360 / n;
    translate([cx, cy, 0]) {
        if (show(part, "brick")) {
            if (!interior) for (i=[0:nb-1]) rotate([0,0,a0 + i*step]) linear_extrude(h) stall(ri, d, step);
            else {
                // outer wall, inner (door) wall with one door per stall, end walls, pier between doors
                rotate([0,0,a0]) rotate_extrude(angle=nb*step, $fn=8*nb)
                    translate([ri+d-WALL, 0]) square([WALL, h]);
                for (i=[0:nb-1]) rotate([0,0,a0 + i*step]) difference() {
                    rotate_extrude(angle=step, $fn=8) translate([ri, 0]) square([WALL, h]);
                    rotate([0,0,step/2]) translate([ri-2, -6.5, -1]) cube([WALL+4, 13, 17]);   // 13 x 16 ft stall door
                }
                for (e=[0, nb]) rotate([0,0,a0 + e*step]) translate([ri, -WALL/2, 0]) cube([d, WALL, h]);
            }
        }
        if (show(part, "roof"))     // low roof, high at the outer wall
            for (i=[0:nb-1]) rotate([0,0,a0 + i*step]) translate([0,0,h])
                rotate_extrude(angle=step, $fn=8) polygon([[ri-2,0],[ri+d+2,0],[ri+d+2,6],[ri-2,1]]);
        if (show(part, "stacks"))   // smoke jack over each stall (1879 drawing)
            for (i=[0:nb-1]) rotate([0,0,a0 + (i+0.5)*step]) translate([ri+d*0.35, 0, h])
                { cylinder(d=3, h=12, $fn=12); translate([0,0,1.5]) cube([8, 6, 3], center=true); }
        if (show(part, "glass"))    // upper panels of the stall doors, outer wall windows
            for (i=[0:nb-1]) rotate([0,0,a0 + (i+0.5)*step]) {
                translate([ri-0.3, -4, h*0.45]) cube([0.6, 8, h*0.35]);
                translate([ri+d-0.3, -3, h*0.3]) cube([0.6, 6, h*0.45]);
            }
        if (show(part, "track")) {
            difference() { cylinder(d=tt+6, h=1.2); translate([0,0,-1]) cylinder(d=tt, h=4); }
            translate([-tt/2, -6, 0]) cube([tt, 12, 2.5]);
            for (i=[0:nb-1]) rotate([0,0,a0 + (i+0.5)*step])
                translate([tt/2, -2.4, 0]) cube([ri+d-tt/2-2, 4.8, 0.7]);
            if (interior) for (i=[0:nb-1]) rotate([0,0,a0 + (i+0.5)*step])   // engine pit, 4 x 70 ft (DNR pits)
                translate([ri+12, -2, 0.55]) cube([70, 4, 0.1]);
        }
        if (interior && show(part, "concrete")) rotate([0,0,a0])
            rotate_extrude(angle=nb*step, $fn=8*nb) translate([ri, 0]) square([d, 0.5]);
        if (interior && show(part, "steel"))   // timber/steel posts mid-stall
            for (i=[0:nb]) rotate([0,0,a0 + i*step]) translate([ri+d*0.5, 0, 0]) cylinder(d=1.2, h=h, $fn=8);
    }
}

// ---------------- interior kit ----------------
// grid of columns: lines along X at the given y list, every sp ft from x0 to x1
module column_rows(x0, x1, ys, sp, h, d=1.4) {
    for (y=ys) for (x=[x0 : sp : x1]) translate([x-d/2, y-d/2, 0]) cube([d, d, h]);
}
// overhead travelling crane bay along X: runway girders at y0 and y0+span, bridges at xs
module crane_bay(x0, x1, y0, span, rail_h, xs=[]) {
    for (yy=[y0, y0+span]) translate([x0, yy-1, rail_h-3]) cube([x1-x0, 2, 3]);
    for (bx=xs) translate([bx, y0-1, rail_h]) {
        cube([8, span+2, 4]);                                   // bridge girders
        translate([2, span/2-4, -3]) cube([4, 8, 3]);           // trolley
        translate([3.5, span/2-0.5, -14]) cube([1, 1, 11]);     // hook cable
    }
}
module floor_track(p0, p1) {          // 4 ft 8.5 in gauge rails on the floor
    a = atan2(p1[1]-p0[1], p1[0]-p0[0]); L = norm(p1-p0);
    translate([p0[0], p0[1], 0.5]) rotate([0,0,a]) for (s=[-1,1]) translate([0, s*2.35-0.15, 0]) cube([L, 0.3, 0.4]);
}
module pit(x, y, L, w=4, a=0) {       // dark slab marks a pit in the floor
    translate([x, y, 0.55]) rotate([0,0,a]) translate([0,-w/2,0]) cube([L, w, 0.1]);
}
// simple rolling stock blocks (along +X from x,y, centre line y)
module boxcar(x, y, len=40, a=0, lifted=false) {
    translate([x, y, 0]) rotate([0,0,a]) {
        z = lifted ? 6 : 4;
        translate([0, -5, z]) cube([len, 10, 11]);
        translate([len/2-2, -5.2, z+1]) cube([4, 10.4, 9]);           // door
        if (!lifted) for (t=[5, len-5]) translate([t-4, -4, 1.0]) cube([8, 8, 3]);   // trucks
        else for (t=[5, len-5]) translate([t-1.5, -6, 0.5]) cube([3, 12, z-0.5]);   // metal horses
    }
}
module coach(x, y, len=80, a=0) {
    translate([x, y, 0]) rotate([0,0,a]) {
        translate([0, -5, 4.5]) cube([len, 10, 9.5]);
        translate([2, -4.5, 14]) cube([len-4, 9, 1.5]);
        for (t=[8, len-8]) translate([t-5, -4, 1.0]) cube([10, 8, 3.5]);
    }
}
module diesel(x, y, len=50, a=0) {
    translate([x, y, 0]) rotate([0,0,a]) {
        translate([0, -5, 4.5]) cube([len, 10, 10.5]);
        for (t=[9, len-9]) translate([t-6, -4.5, 1.0]) cube([12, 9, 3.5]);
    }
}
module wheelset(x, y, a=0) {          // 33 in wheels on an axle
    translate([x, y, 1.4]) rotate([0,0,a]) rotate([90,0,0]) {
        for (s=[-1,1]) translate([0,0,s*2.4]) cylinder(d=2.75, h=0.4, center=true, $fn=24);
        cylinder(d=0.55, h=6.8, center=true, $fn=12);
    }
}
module machine(x, y, l, w, h, a=0) { translate([x, y, 0.5]) rotate([0,0,a]) translate([-l/2,-w/2,0]) cube([l, w, h]); }
module steam_loco(x, y, len=100, a=0) {   // 4-8-4 class block: boiler, cab, tender
    translate([x, y, 0]) rotate([0,0,a]) {
        translate([0, 0, 9.5]) rotate([0,90,0]) cylinder(d=7.5, h=len*0.55, $fn=24);
        translate([len*0.55, -5, 4.5]) cube([len*0.1, 10, 11]);
        translate([len*0.66, -5, 4.0]) cube([len*0.34, 10, 10]);
        translate([2, -4.5, 1.0]) cube([len*0.6, 9, 4]);
        translate([len*0.08, 0, 13]) cylinder(d=2.5, h=3, $fn=12);
    }
}
