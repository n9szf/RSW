// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - TRACK library (rev 9)
//  Draws track from centre lines (lists of [x,y] points, feet, one every
//  few feet) as ballast, ties and rails. Curves come from the centre line
//  itself, so they are only as sharp as the data (track_data.scad keeps
//  every curve at 180 ft radius or more, with no kinks at the switches).
//
//  Parts: "ballast" (cinder/stone bed), "ties" (wood), "track" (rails).
//  Sizes (standard gauge, 1940s shop tracks):
//    gauge 4 ft 8 1/2 in, rail head 3 in wide, rail 6 in tall
//    ties 8 ft 6 in x 9 in x 7 in on 2 ft centres
//    ballast 11 ft wide at the top, 15 ft at the toe
//  DETAIL = false draws rails only (fast previews).
// =====================================================================

RAIL_C = (4.708 + 0.25) / 2;     // rail centre from the track centre line
RAIL_W = 0.25;  RAIL_H = 0.5;
TIE_L = 8.5;  TIE_W = 0.75;  TIE_H = 0.58;  TIE_SP = 2.0;
BAL_TOP = 5.5;  BAL_TOE = 7.5;  BAL_H = 0.5;
TIE_Z = BAL_H;  RAIL_Z = BAL_H + TIE_H;

function _sh(part, n) = (part == "all" || part == n);
function _u(v) = v / norm(v);
function _tan(t, i) = _u(t[min(len(t)-1, i+1)] - t[max(0, i-1)]);
function _nrm(t, i) = let(d = _tan(t, i)) [-d[1], d[0]];
// strip between offsets a and b (left positive) along centre line t
function _strip(t, a, b) = concat([for (i = [0:len(t)-1]) t[i] + _nrm(t, i)*a],
                                  [for (i = [len(t)-1:-1:0]) t[i] + _nrm(t, i)*b]);
module strip(t, a, b) polygon(_strip(t, a, b));

// ties: one polygon with a path per tie, every TIE_SP along the line
function _tiepts(t) = [for (i = [0:len(t)-2]) let(seg = norm(t[i+1]-t[i]), n = max(1, round(seg/TIE_SP)))
                         for (k = [0:n-1]) let(f = k/n, c = t[i] + (t[i+1]-t[i])*f, d = _u(t[i+1]-t[i]), m = [-d[1], d[0]])
                           [c - m*TIE_L/2 - d*TIE_W/2, c + m*TIE_L/2 - d*TIE_W/2, c + m*TIE_L/2 + d*TIE_W/2, c - m*TIE_L/2 + d*TIE_W/2]];
module ties2d(t) { q = _tiepts(t); polygon([for (a = q) for (p = a) p], [for (j = [0:len(q)-1]) [4*j, 4*j+1, 4*j+2, 4*j+3]]); }

module track(t, part="all", detail=true) {
    if (len(t) >= 2) {
        if (_sh(part, "track")) for (s = [-1, 1])
            translate([0, 0, detail ? RAIL_Z : 0]) linear_extrude(RAIL_H) strip(t, s*RAIL_C - RAIL_W/2, s*RAIL_C + RAIL_W/2);
        if (detail && _sh(part, "ties")) translate([0, 0, TIE_Z]) linear_extrude(TIE_H) ties2d(t);
    }
}
module track_set(TS, part="all", detail=true) {
    for (t = TS) track(t, part, detail);
    if (detail && _sh(part, "ballast")) {                  // one union so overlapping beds merge
        linear_extrude(BAL_H) union() for (t = TS) if (len(t) >= 2) strip(t, -BAL_TOP, BAL_TOP);
        linear_extrude(BAL_H*0.4) union() for (t = TS) if (len(t) >= 2) strip(t, -BAL_TOE, BAL_TOE);
    }
}
// short straight track between two points (shop stubs), same build-up
module track_straight(p0, p1, part="all", detail=true) {
    n = max(2, ceil(norm(p1-p0)/4) + 1);
    track_set([[for (i = [0:n-1]) p0 + (p1-p0)*i/(n-1)]], part, detail);
}

// ---------- track furniture (rev 9d) ----------
// bumper: steel wheel-stop frame on both rails with a timber headblock, at the end of a stub track.
// heading = direction the track runs toward its end.
module bumper(x, y, ang, part="all") {
    translate([x, y, 0]) rotate([0, 0, ang]) {
        if (_sh(part, "steel")) for (s = [-1, 1]) translate([0, s*RAIL_C, RAIL_Z]) {
            hull() { translate([-9, -0.2, 0]) cube([0.4, 0.4, 0.4]); translate([-0.6, -0.2, 0]) cube([0.6, 0.4, 3.2]); }   // diagonal strut on the rail
            translate([-0.6, -0.2, 0]) cube([0.6, 0.4, 3.2]);                                                       // upright
        }
        if (_sh(part, "ties")) translate([-0.8, -5, RAIL_Z + 2.2]) cube([1.2, 10, 1.1]);                            // timber headblock
        if (_sh(part, "ballast")) translate([-3, -6, 0]) cube([8, 12, BAL_H]);                                     // ballast run-out beyond the end
    }
}
// switch stand: low harp-style stand with a target, beside the points
module switch_stand(x, y, ang, part="all") {
    translate([x, y, 0]) rotate([0, 0, ang]) {
        if (_sh(part, "ties")) translate([-1.5, -1.5, BAL_H]) cube([3, 3, 0.5]);                                  // headblock ties
        if (_sh(part, "steel")) {
            translate([-0.4, -0.4, BAL_H + 0.5]) cube([0.8, 0.8, 1.2]);                                            // stand body
            translate([-0.08, -0.08, BAL_H + 1.7]) cube([0.16, 0.16, 2.2]);                                        // spindle
            translate([0, 0, BAL_H + 3.6]) rotate([0, 90, 0]) cylinder(d=1.4, h=0.08, center=true, $fn=16);        // target
            translate([-0.7, -0.05, BAL_H + 1.0]) cube([1.4, 0.1, 0.12]);                                           // throw lever
        }
    }
}
module track_furniture(F, year, part="all") {
    for (f = F) if (year >= f[0] && year <= f[1]) {
        if (f[2] == "bumper") bumper(f[3], f[4], f[5], part);
        else switch_stand(f[3], f[4], f[5], part);
    }
}
