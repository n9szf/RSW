// =====================================================================
//  MILWAUKEE ROAD - PUYALLUP RIVER BRIDGE FF-276 and trestles FF-276B, TACOMA, WASH.
//  150 ft timber Howe through truss, covered, on framed timber trestle approaches.
//  Chicago, Milwaukee & Puget Sound main line into Tacoma (opened 1909-10), crossing the
//  Puyallup River on the tideflats just upstream of today's East 11th / Eells St area, and
//  the N.P. and O-W.R.&N. tracks on long framed trestles (FF-276B).
//  The truss "fell in river Dec. 18, 1917" in a flood (MPL photos 6882, 6885, taken
//  23 Dec 1917; 6874, 6883 of the trestles, 19 Dec 1917). The crossing is still in use by
//  Tacoma Rail: today a steel through truss and deck girders (Google Earth 2026).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, for review.
//
//  KNOWN (MPL Milwaukee Road Photograph Collection, MRB00158_1-5, public domain in the US):
//    - "FF276 Puyallup River at Tacoma. 150' Thru Truss span fell in River Dec. 18, 1917."
//    - 6885: the wreck lies in the river beside the end of the approach: framed two-tier
//      timber bents (posts, sash, X bracing, cap) and, in the wreck, a long low gable roof:
//      read as a COVERED Howe truss (Milwaukee standard; compare Doty WH-60, Chehalis FF-682).
//    - 6874 (FF276B, looking east): open-deck timber trestle, ties, guard timbers, a long
//      framed trestle beyond; 6883: very long framed trestle over the N.P. & O-W.R.&N. tracks
//      with a short steel Warren through truss over the tracks (not modelled yet).
//  ESTIMATE (no drawing yet - TDQ):
//    - Truss as the Doty model: 10 panels of 15 ft, 26.5 ft deep, centres 18.5 ft, housing
//      22 ft wide, eave 27.5 ft, portal 12 x 21.5 ft clipped corners. No portal slots.
//    - Approaches: framed bents of 5 posts (outer two battered 1:6) on a sill on pile stubs,
//      sash at mid height and X bracing in each tier; 14 ft spans; rail 24 ft above low
//      water (photo proportions). Truss ends on double framed bents (towers).
//    - Colours: photos are sepia; siding weathered oxide red, as Doty.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track (x = 0 at the west end of the truss), y across
//  (y < 0 = south side), z = 0 is low water.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  ERA = "covered" (default, 1909-1917) or "open" (same truss without the housing).
//  N_APPROACH = trestle spans shown at each end (14 ft each).
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "truss_side"  one truss side (print 2), outer face down. PIECES / PIECE cut it at
//                  panel points: HO 3, O 5, G 10. G also needs HALF = 1 / 2 (lower/upper).
//    "top_lateral" overhead struts and X bracing, flat. PIECES / PIECE as above.
//    "floor"       floor beams, stringers, ties, printed upside down. PIECES / PIECE.
//    "wall"        covered: one side wall (print 2), siding face up, nailer ribs under.
//    "end"         covered: one portal end with gable (print 2). G HALF 1 / 2.
//    "roof"        covered: one roof slope, outer face down (print 2 of each piece).
//    "portal"      open era: portal strut with knee braces (print 2).
//    "bent"        one framed approach bent, flat (print 2 x N_APPROACH + 2).
//    "pier"        one wide framed bent under a truss end (print 2).
//    "span"        one 14 ft approach deck span (stringers + ties), upside down.
//    Rails are commercial rail (code 100 HO, 148 O, 250 G).
//  RODS = true prints the iron rods; false leaves them for brass wire.
//  PAINT = "" all, or one of timber, rods, ties, rail, siding, roof (render script).
// =====================================================================
SCALE      = 87;
PART       = "all";
PIECES     = 1;
PIECE      = 1;
HALF       = 0;
END        = 0;
N_APPROACH = 4;
SLOTS      = false;   // Doty portal slots; not seen at Puyallup
ERA        = "covered";
RODS       = true;
PAINT      = "";

COL_TIMB = "#5B4A3A";
COL_RODS = "#2B2A28";
COL_TIES = "#4A3A2C";
COL_RAIL = "#5A4A40";
COL_SIDE = "#6E4A3C";   // estimate: weathered oxide red (B&W photo only)
COL_ROOF = "#4E4C4A";   // roll roofing
PAINTS = [["timber", COL_TIMB], ["rods", COL_RODS], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["siding", COL_SIDE], ["roof", COL_ROOF]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

COVERED = ERA == "covered";
IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- truss (estimates, see header) ----------
L    = 150;               // truss length (MPL 6882 caption)
NP   = 10;
P    = L / NP;            // 15 ft panels
function nx(i) = i * P;
H    = 26.5;              // bottom of bottom chord to top of top chord
TC   = 18.5;              // truss centres
BCH  = 16 * IN;  CHT = 16 * IN;  TCH = 15 * IN;
zb   = BCH / 2;  zt = H - TCH / 2;
EPW  = 16 * IN;
MBW  = 14 * IN;  MBT = 12 * IN;
CBW  = th(8 * IN, 0.7);  CBT = th(8 * IN, 0.7);
ROD  = th(1.75 * IN, 0.45);
function nrods(i) = (i <= 1 || i >= NP - 1) ? 5 : (i <= 2 || i >= NP - 2) ? 4 : (i <= 3 || i >= NP - 3) ? 3 : 2;

// ---------- floor and track ----------
RAIL_Z = 24;
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.25;
FB_W = 12 * IN;  FB_H = 18 * IN;
STR_W = 2 * 8 * IN;  STR_H = 16 * IN;  STR_Y = GAUGE / 2 + 1 * IN;
FB_Z0 = -3 * IN;
STR_Z0 = FB_Z0 + FB_H;
TIE_Z0 = STR_Z0 + STR_H;
RAIL_LOCAL = TIE_Z0 + TIE_H + RAIL_HT;   // rail top above chord bottom
TZ = RAIL_Z - RAIL_LOCAL;

// ---------- housing (covered era) ----------
HW     = 22;                       // outside width (as Doty, estimate)
YO     = HW / 2;                   // wall outer face
Y_TR   = TC / 2 + CHT / 2;         // truss outer face
SKIN   = th(3 * IN, 1.0);          // siding boards
WB     = -1.5;                     // wall bottom (local z), skirt over the floor beam ends
EAVE   = 27.5;                     // wall top (local z)
RISE   = 1.5;                      // roof rise at the ridge
OVS    = 0.75; OVE = 0.75;         // roof overhang, sides / ends
ROOF_T = th(4 * IN, 1.0);
BOARD  = 10 * IN;                  // siding exposure
GRV_D  = minft(0.3);  GRV_W = max(0.75 * IN, minft(0.3));
OPEN_W = 12;  OPEN_H = 21.5;  OPEN_C = 2.75;   // portal opening (above the rail)
function slope_z(y) = EAVE + RISE * (1 - abs(y) / YO);

// ---------- approach trestle ----------
SPAN = 14;
CAP_W = 14 * IN;  CAP_H = 14 * IN;  CAP_L = 14;
PILE_D = th(14 * IN, 1.2);
CAP_TOP = RAIL_Z - RAIL_HT - TIE_H - STR_H;
PILES_Y = [-5.0, -2.5, 0, 2.5, 5.0];
BATTER = 1 / 4;
SWAY_W = th(10 * IN, 0.8);  SWAY_T = th(3 * IN, 0.7);

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }
module mem(a, b, w, t, w0 = 0) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    translate([a[0], w0, a[1]]) rotate([0, -atan2(dz, dx), 0]) translate([0, 0, -w / 2]) cube([len, t, w]);
}
module memx(a, b, w, t, w0 = 0, e = 0.4) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    ux = dx / len; uz = dz / len;
    mem([a[0] - ux * e, a[1] - uz * e], [b[0] + ux * e, b[1] + uz * e], w, t, w0);
}

// ---------- one truss side, outer face at y = 0, members going +y (inward) ----------
module truss_side() {
    paint("timber") {
        cube([L, CHT, BCH]);                                         // bottom chord
        translate([0, 0, H - TCH]) cube([L, CHT, TCH]);             // top chord
        for (x = [0, L - EPW]) translate([x, 0, 0]) cube([EPW, CHT, H]);   // vertical end posts
        for (i = [0 : NP - 1]) let(xa = nx(i), xb = nx(i + 1), left = (i + 0.5) < NP / 2,
                                    a0 = i == 0 ? EPW : 0.5, b0 = i == NP - 1 ? EPW : 0.5) {
            // main brace (Howe: compression, foot toward the nearer support)
            if (left) memx([xa + a0, zb + 0.4], [xb - 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            else      memx([xb - b0, zb + 0.4], [xa + 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            if (left) memx([xb - 0.4, zb + 0.4], [xa + max(a0, 0.4), zt - 0.4], CBW, CBT, 0, 0.3);
            else      memx([xa + 0.4, zb + 0.4], [xb - max(b0, 0.4), zt - 0.4], CBW, CBT, 0, 0.3);
        }
        for (i = [1 : NP - 1]) {                                     // angle blocks
            translate([nx(i) - 0.9, 0, BCH]) cube([1.8, MBT, 0.5]);
            translate([nx(i) - 0.9, 0, H - TCH - 0.5]) cube([1.8, MBT, 0.5]);
        }
    }
    if (RODS) paint("rods") for (i = [0 : NP]) let(n = nrods(i), xc = i == 0 ? EPW + 0.6 + (n - 1) * 0.225 : i == NP ? L - EPW - 0.6 - (n - 1) * 0.225 : nx(i))
        for (k = [0 : n - 1]) translate([xc + (k - (n - 1) / 2) * 0.45 - ROD / 2, 0, -0.25])
            cube([ROD, ROD, H + 0.5]);
}

// ---------- top laterals ----------
STRUT = 10 * IN;  LAT = th(6 * IN, 0.8);
function tl_z() = COVERED ? H : H - TCH + 2 * IN;       // underside of the struts
function tl_y() = COVERED ? YO - SKIN : TC / 2 - CHT / 2;
module top_lateral() paint("timber") {
    yi = tl_y();  z = tl_z();
    for (i = [0 : NP]) translate([min(max(nx(i), EPW / 2), L - EPW / 2) - STRUT / 2 - (i == 0 ? 0 : i == NP ? 0 : 0), -yi, z]) cube([STRUT, 2 * yi, STRUT]);
    for (i = [0 : NP - 1]) for (s = [-1, 1])
        bar([nx(i) + (i == 0 ? EPW : 0), s * (yi - 0.3), z + LAT / 2], [nx(i + 1) - (i == NP - 1 ? EPW : 0), -s * (yi - 0.3), z + LAT / 2], [LAT, LAT, LAT]);
}

// ---------- open-era portal: strut + knee braces just inside each end post ----------
PORT_D = 3.5;
module portal_flat() {       // u across (y), v down from the top chord, thickness 0..t
    yi = TC / 2 - CHT / 2;
    t = 10 * IN;
    translate([-yi, PORT_D, 0]) cube([2 * yi, 12 * IN, t]);
    for (s = [-1, 1]) {
        bar([s * (yi - 0.4), PORT_D + 6, t / 2], [s * (yi - 4), PORT_D + 0.5, t / 2], [0.7, 0.7, t]);
        bar([s * (yi - 0.4), 0.3, t / 2], [s * (yi - 2.5), PORT_D + 0.5, t / 2], [0.6, 0.6, t]);
    }
}
module portal_in_place(m) {
    x = m ? L - EPW - 10 * IN : EPW;
    multmatrix([[0, 0, 1, x], [1, 0, 0, 0], [0, -1, 0, H - TCH], [0, 0, 0, 1]]) paint("timber") portal_flat();
}

// ---------- floor system (local z = 0 at the bottom of the bottom chord) ----------
module floor_sys(rails = true, inner = false) {
    yo = inner ? TC / 2 - CHT / 2 - 0.02 : COVERED ? YO - SKIN : Y_TR + 1.0;
    paint("timber") {
        for (x = concat([EPW + 0.6], [for (i = [1 : NP - 1]) nx(i)], [L - EPW - 0.6]))
            translate([x - FB_W / 2, -yo, FB_Z0]) cube([FB_W, 2 * yo, FB_H]);
        for (s = [-1, 1]) translate([0.3, s * STR_Y - STR_W / 2, STR_Z0]) cube([L - 0.6, STR_W, STR_H]);
    }
    deck_top(0.3, L - 0.3, TIE_Z0, rails, !inner);
}
module deck_top(x0, x1, z0, rails = true, guards = true) {
    paint("ties") for (x = [x0 + TIE_W / 2 : TIE_SP : x1 - TIE_W / 2])
        translate([x - TIE_W / 2, -TIE_L / 2, z0]) cube([TIE_W, TIE_L, TIE_H]);
    if (guards) paint("timber") for (s = [-1, 1]) translate([x0, s * GUARD_Y - GUARD_W / 2, z0 + TIE_H]) cube([x1 - x0, GUARD_W, GUARD_H]);
    if (rails) paint("rail") for (s = [-1, 1]) translate([x0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, z0 + TIE_H])
        cube([x1 - x0, RAIL_HEAD, RAIL_HT]);
}

// ---------- housing ----------
// horizontal siding grooves on a face lying in the plane w = 0 (u along, v up), outward +w
module grooves(u0, u1, v0, v1) for (v = [v0 + BOARD : BOARD : v1 - 0.2])
    translate([u0 - 1, v - GRV_W / 2, -GRV_D]) cube([u1 - u0 + 2, GRV_W, GRV_D + 1]);
// side wall, flat: u = x (0..L), v = local z (WB..EAVE), w = 0 inner face of skin .. SKIN outer
module wall_flat() {
    paint("siding") difference() {
        translate([0, WB, 0]) cube([L, EAVE - WB, SKIN]);
        translate([0, 0, SKIN]) grooves(0, L, WB, EAVE);
    }
    // nailer ribs under the skin, bearing on the truss side: verticals at the panel points
    // and mid-panel, horizontals along the chords
    rib = YO - SKIN - Y_TR;
    paint("timber") translate([0, 0, -rib]) {
        for (x = [for (i = [0 : 2 * NP]) min(max(i * P / 2 - 0.25, 0), L - 0.5)]) translate([x, 0.2, 0]) cube([0.5, H - 0.4, rib + 0.01]);
        for (z = [0.2, H / 2, H - 0.7]) translate([0, z, 0]) cube([L, 0.5, rib + 0.01]);
    }
}
module wall_in_place(s) {     // s = -1 south, +1 north
    // u -> x, v -> z, w -> outward (s * y)
    multmatrix([[1, 0, 0, 0], [0, 0, s, s * (YO - SKIN)], [0, 1, 0, 0], [0, 0, 0, 1]]) wall_flat();
}
// portal end, flat: u = y (-YO..YO), v = local z, w = 0..SKIN (w = SKIN outer face)
module end_outline() polygon([[-YO, WB], [YO, WB], [YO, EAVE], [0, EAVE + RISE], [-YO, EAVE]]);
module opening() let(r = RAIL_LOCAL, w = OPEN_W / 2, c = OPEN_C)
    polygon([[-w, TIE_Z0 - 0.01], [w, TIE_Z0 - 0.01], [w, r + OPEN_H - c], [w - c, r + OPEN_H], [-w + c, r + OPEN_H], [-w, r + OPEN_H - c]]);
module end_flat(e) {
    sl = e == 0 ? 1 : -1;      // slots on +y (north) at the west end, -y at the east end
    paint("siding") difference() {
        linear_extrude(SKIN) end_outline();
        translate([0, 0, -1]) linear_extrude(SKIN + 2) opening();
        if (SLOTS) for (z = [11.5, 13]) translate([sl > 0 ? 7 : -10.5, RAIL_LOCAL + z, -1]) cube([3.5, 5 * IN, SKIN + 2]);
        translate([0, 0, SKIN]) intersection() { grooves(-YO, YO, WB, EAVE + RISE); translate([-YO, WB, -2]) linear_extrude(3) end_outline(); }
    }
    // frame behind: posts beside the opening and a header, bearing on the truss end posts
    paint("timber") translate([0, 0, -0.5]) {
        for (s = [-1, 1]) translate([s * (OPEN_W / 2 + 0.25) - 0.25, TIE_Z0, 0]) cube([0.5, RAIL_LOCAL + OPEN_H - TIE_Z0, 0.51]);
        translate([-OPEN_W / 2 - 0.5, RAIL_LOCAL + OPEN_H, 0]) cube([OPEN_W + 1, 0.6, 0.51]);
    }
}
module end_in_place(e) {      // u -> y, v -> z, w -> outward along x
    if (e == 0) multmatrix([[0, 0, -1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) end_flat(0);
    else        multmatrix([[0, 0, 1, L], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) end_flat(1);
}
// one roof slope, flat: u = x (-SKIN-OVE .. L+SKIN+OVE), v = 0 at the ridge .. slope width
ROOF_LEN = L + 2 * (SKIN + OVE);
ROOF_W   = sqrt(pow(YO + OVS, 2) + pow(RISE * (YO + OVS) / YO, 2));
module roof_flat() paint("roof") {
    cube([ROOF_LEN, ROOF_W, ROOF_T]);
    // fascia along the eave edge
    translate([0, ROOF_W - 0.4, -0.5]) cube([ROOF_LEN, 0.4, 0.51]);
}
module roof_in_place(s) {
    a = atan(RISE / YO);
    translate([-SKIN - OVE, 0, EAVE + RISE + 0.02]) mirror([0, s < 0 ? 1 : 0, 0]) rotate([-a, 0, 0]) roof_flat();
}

// ---------- framed bents (MPL 6885, 6874, 6883) ----------
SILL_Z = 2.0;  SILL_H = 12 * IN;  POST = th(12 * IN, 1.2);  FB_BATTER = 1 / 6;
POSTS_Y = [-4.5, -1.5, 1.5, 4.5];       // at the cap; outer two battered
function fy(y, z, top) = abs(y) < 3 ? y : sign(y) * (abs(y) + (top - z) * FB_BATTER);
module framed_bent(top, cap = true, wide = 0) {
    z0 = SILL_Z + SILL_H;  zc = top - CAP_H;  zm = (z0 + zc) / 2;
    ys = wide ? [for (y = POSTS_Y) y * (1 + wide / 9)] : POSTS_Y;
    yb = fy(ys[len(ys) - 1], z0, zc);
    for (y = ys) hull() {                                       // posts
        translate([-POST / 2, fy(y, z0, zc) - POST / 2, z0]) cube([POST, POST, 0.01]);
        translate([-POST / 2, y - POST / 2, zc - 0.01]) cube([POST, POST, 0.01]);
    }
    translate([-POST / 2 - 0.1, -yb - 1, SILL_Z]) cube([POST + 0.1, 2 * yb + 2, SILL_H]);  // sill (flush with the back face of the posts)
    for (y = ys) translate([0, fy(y, z0, zc), -1]) cylinder(d = POST, h = SILL_Z + 1, $fn = 12);   // pile stubs
    if (cap) translate([POST / 2 - CAP_W, -CAP_L / 2, zc]) cube([CAP_W, CAP_L, CAP_H]);
    ym = fy(ys[len(ys) - 1], zm, zc);
    translate([-POST / 2 - SWAY_T, -ym - 0.6, zm - SWAY_W / 2]) cube([SWAY_T, 2 * ym + 1.2, SWAY_W]);   // sash (bracing face)
    for (l = [[z0 + 0.6, zm - 0.3], [zm + 0.3, zc - 0.6]]) for (s = [-1, 1])
        bar([-POST / 2 - SWAY_T / 2, s * fy(ys[len(ys) - 1], l[0], zc), l[0]], [-POST / 2 - SWAY_T / 2, -s * fy(ys[len(ys) - 1], l[1], zc), l[1]], [SWAY_T, SWAY_W, SWAY_W]);
}
// ---------- pile bent and approach spans (as Dungeness PA-130), used where short ----------
function py(y, z, top) = y == 0 || abs(y) < 3 ? y : sign(y) * (abs(y) + (top - z) * BATTER);
module bent(top, cap = true) {
  if (top > 14) framed_bent(top, cap); else {
    for (y = PILES_Y) hull() {
        translate([0, py(y, -1, top), -1]) cylinder(d = PILE_D, h = 0.01, $fn = 12);
        translate([0, py(y, top - CAP_H, top), top - CAP_H - 0.01]) cylinder(d = PILE_D, h = 0.01, $fn = 12);
    }
    if (cap) translate([-CAP_W / 2, -CAP_L / 2, top - CAP_H]) cube([CAP_W, CAP_L, CAP_H]);
    lv = top > 12 ? [[1.5, (top - CAP_H) / 2], [(top - CAP_H) / 2, top - CAP_H - 0.7]] : [[1.5, top - CAP_H - 0.7]];
    for (l = lv) for (s = [-1, 1])
        bar([-PILE_D / 2 - SWAY_T / 2, s * py(5, l[0], top), l[0]], [-PILE_D / 2 - SWAY_T / 2, -s * py(5, l[1], top), l[1]], [SWAY_T, SWAY_W, SWAY_W]);
    for (l = lv) translate([-PILE_D / 2 - SWAY_T, -py(5, l[0], top) - 0.3, l[0] - SWAY_W / 2]) cube([SWAY_T, 2 * py(5, l[0], top) + 0.6, SWAY_W]);
  }
}
module span_deck(x0, len, rails = true, guards = true) {
    paint("timber") for (s = [-1, 1]) translate([x0, s * STR_Y - STR_W / 2 - 4 * IN, CAP_TOP]) cube([len, STR_W + 8 * IN, STR_H]);
    deck_top(x0, x0 + len, CAP_TOP + STR_H, rails, guards);
}
// end pier: wide pile bent under the truss end (caps reach the walls) + outer trestle bent
PIER_IN = 3.0;  PIER_OUT = -3.0;
module pier_bent() {
    framed_bent(TZ - 1.0, false, 4);
    translate([POST / 2 - CAP_W, -(YO + 0.5), TZ - 1.0 - CAP_H]) cube([CAP_W, 2 * YO + 1, CAP_H]);
}
module pier(m) {
    xs = m ? L : 0;  d = m ? 1 : -1;
    paint("timber") {
        translate([xs - d * PIER_OUT, 0, 0]) bent(CAP_TOP);
        translate([xs - d * PIER_IN, 0, 0]) pier_bent();
        for (s = [-1, 1]) translate([m ? L - 4 : 0, s * TC / 2 - 1, TZ - 1.0]) cube([4, 2, 1.0]);   // corbels
    }
}

// ---------- assembled ----------
module truss_in_place() {
    translate([0, 0, TZ]) {
        translate([0, -Y_TR, 0]) truss_side();
        translate([0, Y_TR, 0]) mirror([0, 1, 0]) truss_side();
        top_lateral();
        floor_sys(true);
        if (COVERED) {
            for (s = [-1, 1]) wall_in_place(s);
            for (e = [0, 1]) end_in_place(e);
            for (s = [-1, 1]) roof_in_place(s);
        } else for (m = [0, 1]) portal_in_place(m);
    }
}
module scene() feet() {
    truss_in_place();
    for (m = [0, 1]) pier(m);
    for (m = [0, 1]) let(xs = m ? L + 2 : -2, d = m ? 1 : -1) {
        for (k = [1 : N_APPROACH]) paint("timber") translate([xs + d * k * SPAN, 0, 0]) bent(CAP_TOP);
        span_deck(m ? xs : xs - N_APPROACH * SPAN, N_APPROACH * SPAN);
        span_deck(m ? L - 0.3 : -2, 2.3);
    }
}

// ---------- print pieces, flat on the bed ----------
function cut_x(k) = k <= 0 ? -50 : k >= PIECES ? 1000 : nx(round(k * NP / PIECES)) + 0.9;
module xcut() {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([cut_x(PIECE - 1), -100, -100]) cube([cut_x(PIECE) - cut_x(PIECE - 1), 200, 200]);
    }
}
// HALF cut on the bed's y axis at h (1 = below, 2 = above)
module ycut(h) {
    if (HALF == 0) children();
    else intersection() { children(); translate([-200, HALF == 1 ? -200 : h, -50]) cube([600, 200 + (HALF == 1 ? h : 0), 100]); }
}
module print_part() feet() {
    if (PART == "truss_side")
        xcut() ycut(H / 2) multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) truss_side();
    else if (PART == "top_lateral") xcut() translate([0, 0, -tl_z()]) top_lateral();
    else if (PART == "portal") portal_flat();
    else if (PART == "floor") xcut() translate([0, 0, TIE_Z0 + TIE_H - FB_Z0])
        mirror([0, 0, 1]) translate([0, 0, -FB_Z0]) floor_sys(false, true);
    else if (PART == "wall") xcut() ycut((WB + EAVE) / 2) translate([0, 0, YO - SKIN - Y_TR]) wall_flat();
    else if (PART == "end") ycut((WB + EAVE) / 2) translate([0, 0, 0.5]) end_flat(END);
    else if (PART == "roof") xcut() translate([0, 0, ROOF_T]) mirror([0, 0, 1]) translate([-SKIN - OVE, 0, 0]) roof_flat();   // outer face down
    else if (PART == "bent")
        translate([0, 1, CAP_TOP > 14 ? POST / 2 : PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) bent(CAP_TOP);
    else if (PART == "pier")
        translate([0, 1, POST / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) pier_bent();
    else if (PART == "span") translate([0, 0, CAP_TOP + STR_H + TIE_H]) mirror([0, 0, 1]) span_deck(0, SPAN, false, false);
}

if (PART == "all") scene(); else print_part();
echo(str("Puyallup River bridge FF-276 (", ERA, "), 1:", SCALE, ": truss ", L * K, " mm long, ", H * K,
         " mm deep; housing ", HW * K, " mm wide, ", (EAVE + RISE - WB) * K, " mm high; rail ",
         RAIL_Z * K, " mm above low water; scene ", (L + 4 + 2 * N_APPROACH * SPAN) * K, " mm long"));
