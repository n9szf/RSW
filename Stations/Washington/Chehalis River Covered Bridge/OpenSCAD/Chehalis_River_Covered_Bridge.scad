// =====================================================================
//  MILWAUKEE ROAD - CHEHALIS RIVER COVERED BRIDGE FF-682, near HELSING JUNCTION, WASH.
//  Two covered timber Howe through truss spans of 125 ft on a centre pier, with pile
//  trestle approaches, on the McKenna - Helsing Junction line of the Coast Division
//  (Tacoma - Grays Harbor route; line built 1909-1910, junction with the Union Pacific
//  at Helsing Junction, about 12 miles west of Centralia).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, for review.
//
//  KNOWN (published):
//    - MPL MilwRoad 6893 = MRB00162_1, album page "FF-682 - McKenna Line", March 1935,
//      three photos: east end three-quarter, broadside from upstream with the east approach,
//      and the west approach trestle across the flats. Caption: "Bridge FF-682 a covered
//      double 125' howe truss span over the Chehalias River near Helsing Junction".
//      (MPL: no known copyright in the US - kept in Reference/ for reference only.)
//    - Photos show: one continuous covered box over both spans; horizontal lap siding
//      from the bottom chord to the eaves; very low-pitch gable roof with a small eave;
//      a round-topped (arched) portal opening in a boarded end wall; a light-coloured
//      (concrete?) centre pier with a small timber structure on it; a framed/pile trestle
//      at the east end and a long, low pile trestle across the flats at the west end.
//  ESTIMATE (no drawing found yet - TDQ):
//    - 10 panels of 11.4 ft, end posts battered 5.5 ft (inside the cover).
//    - Truss height 28 ft (bottom of bottom chord to top of top chord); truss centres 18 ft.
//    - Cover: siding skirt 2 ft below the bottom chord, eaves 1.5 ft above the top chord,
//      roof rise 3 ft to the ridge (about 1:4), eave overhang 1.5 ft; outside width about
//      21.5 ft; overall height about 34.5 ft (photo proportions: end face about 1.6 : 1,
//      broadside about 7 : 1 over the 250 ft box).
//    - Portal: round-topped opening 14 ft wide, springing 19.5 ft above the bottom chord.
//    - Rail 16 ft above the river bar; 3 ft gap over the centre pier; concrete centre pier
//      7 ft along the track with pointed upstream nose; end piers as pairs of pile bents.
//    - Style cross-check: the Milwaukee's covered Howe truss over the Skykomish at Monroe
//      (Flickr trackwalker 5244740256, 1960s postcard, reference only) has the same box,
//      low gable roof, round-topped portal and dark brown boarding.
//    - Siding read as horizontal lap boards from the 1935 photo (low resolution scan).
//    - Fire-barrel platform on the centre pier (photo shows something there - unclear).
//    - Lap siding reveal 10 in (opened up to 0.5 mm in HO so it prints).
//    - Floor system, ties, guard timbers, approach bents copied from the Dungeness PA-130
//      model (same railroad, same period).
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track (x = 0 at the west end of the west span bottom chord),
//  y across (y < 0 = south / downstream side), z = 0 is the river bar.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  N_WEST / N_EAST = approach trestle spans shown at each end (16 ft each).
//  COVER = true shows the siding, roof and portals; false shows the bare trusses.
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed. All span pieces
//  are for ONE 125 ft span - print every span piece twice (both spans are the same).
//    "wall"        one covered side (eave trim is 3 x 10 strip wood glued on after): lap siding with the Howe truss on its inner face,
//                  siding face down. Print 2 per span. PIECES / PIECE cut it at panel points:
//                  HO 2, O 5, G 10. G also needs HALF = 1 / 2 (lower / upper half).
//    "truss_side"  bare truss side (for an uncovered or cut-away model), as Dungeness.
//    "roof"        one roof half with shingle courses, underside up. Print 2 per span.
//                  PIECES / PIECE as above.
//    "top_lateral" overhead struts and X bracing, flat. PIECES / PIECE as above.
//    "rafter"      one roof rafter frame (rafters, tie, king post), flat. Print NP + 1 = 11 per span.
//    "floor"       floor beams, stringers, ties, printed upside down. PIECES / PIECE.
//    "portal"      end wall with the arched opening (print 2: one each end of the bridge).
//                  G: HALF = 1 / 2 (lower / upper half).
//    "pier"        concrete centre pier with its fire-barrel platform (print 1). G: HALF = 1 / 2.
//    "end_pier"    one end pier pile bent, flat (print 4: two at each end).
//    "bent"        one approach pile bent, flat (print N_WEST + N_EAST).
//    "span"        one 16 ft approach deck span (stringers + ties), upside down.
//    Rails are commercial rail (code 100 HO, 148 O, 250 G).
//  RODS = true prints the iron rods on the truss; false leaves them off (brass wire instead:
//  0.5 mm HO, 0.9 mm O, 1.5 mm G) - only seen through the portals on a covered model.
//  PAINT = "" all, or one of timber, rods, ties, rail, siding, roof, trim, concrete (renders).
// =====================================================================
SCALE      = 87;
PART       = "all";
PIECES     = 1;
PIECE      = 1;
HALF       = 0;
N_WEST     = 5;
N_EAST     = 2;
COVER      = true;
RODS       = true;
PAINT      = "";

COL_TIMB = "#5B4A3A";
COL_RODS = "#2B2A28";
COL_TIES = "#4A3A2C";
COL_RAIL = "#5A4A40";
COL_SIDE = "#5E4C3C";   // dark brown boarding (1935 photo dark grey; Monroe sister bridge postcard 1960s: dark brown)
COL_ROOF = "#4C4640";
COL_TRIM = "#6A5642";
COL_CONC = "#B5B0A4";
PAINTS = [["timber", COL_TIMB], ["rods", COL_RODS], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["siding", COL_SIDE], ["roof", COL_ROOF], ["trim", COL_TRIM], ["concrete", COL_CONC]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- truss (estimates, see header) ----------
L    = 125;
H    = 28;
NP   = 10;
B    = 5.5;
P    = (L - 2 * B) / NP;
function nx(i) = B + i * P;
TC   = 18;
BCH  = 16 * IN;  CHT = 16 * IN;
TCH  = 15 * IN;
zb   = BCH / 2;  zt = H - TCH / 2;
EPW  = 18 * IN;
MBW  = 14 * IN;  MBT = 12 * IN;
CBW  = th(8 * IN, 0.7);  CBT = th(8 * IN, 0.7);
ROD  = th(1.75 * IN, 0.45);
function nrods(i) = (i <= 1 || i >= NP - 1) ? 4 : (i <= 3 || i >= NP - 3) ? 3 : 2;

// ---------- two spans ----------
GAP  = 3;                         // between the spans, over the centre pier
X2   = L + GAP;                   // west end of the east span
LT   = 2 * L + GAP;               // total length of the covered box

// ---------- cover (estimates) ----------
SKIRT  = 2;                       // siding below the bottom of the bottom chord
EAVE_Z = H + 1.5;                 // top of the wall
RISE   = 3;                       // roof rise to the ridge
WALL_T = th(10 * IN, 1.6);        // siding + nailers
Y_TRUSS_OUT = TC / 2 + CHT / 2;   // outer face of the truss
Y_WALL = Y_TRUSS_OUT + WALL_T;    // outer face of the siding
OVH    = 1.5;                     // eave overhang beyond the siding
ROOF_T = th(4 * IN, 1.2);
REVEAL = th(10 * IN, 0.5);        // lap siding course
GROOVE = th(1 * IN, 0.2);
SHING  = th(10 * IN, 0.6);        // shingle course
CL_END = 1.0;                     // cover runs this far past the truss ends
PORT_W = 14;  PORT_SPRING = 19.5; // portal opening

// ---------- floor and track ----------
RAIL_Z = 16;
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.25;
FB_W = 12 * IN;  FB_H = 18 * IN;
STR_W = 2 * 8 * IN;  STR_H = 16 * IN;  STR_Y = GAUGE / 2 + 1 * IN;
FB_Z0 = -3 * IN;
STR_Z0 = FB_Z0 + FB_H;
TIE_Z0 = STR_Z0 + STR_H;
RAIL_LOCAL = TIE_Z0 + TIE_H + RAIL_HT;
TZ = RAIL_Z - RAIL_LOCAL;         // bottom chord above the river bar

// ---------- approach trestle ----------
SPAN = 16;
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
        cube([L, CHT, BCH]);
        translate([B - 0.6, 0, H - TCH]) cube([L - 2 * B + 1.2, CHT, TCH]);
        for (m = [0, 1]) let(x0 = m ? L - 0.9 : 0.9, x1 = m ? L - B : B)
            memx([x0, zb], [x1, zt], EPW, CHT, 0, 0.5);
        for (i = [0 : NP - 1]) let(xa = nx(i), xb = nx(i + 1), left = (i + 0.5) < NP / 2) {
            if (left) memx([xa + 0.5, zb + 0.4], [xb - 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            else      memx([xb - 0.5, zb + 0.4], [xa + 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            if (left) memx([xb - 0.4, zb + 0.4], [xa + 0.4, zt - 0.4], CBW, CBT, 0, 0.3);
            else      memx([xa + 0.4, zb + 0.4], [xb - 0.4, zt - 0.4], CBW, CBT, 0, 0.3);
        }
        for (i = [0 : NP]) {
            translate([nx(i) - 0.9, 0, BCH]) cube([1.8, MBT, 0.5]);
            translate([nx(i) - 0.9, 0, H - TCH - 0.5]) cube([1.8, MBT, 0.5]);
        }
    }
    if (RODS) paint("rods") for (i = [0 : NP]) let(n = nrods(i))
        for (k = [0 : n - 1]) translate([nx(i) + (k - (n - 1) / 2) * 0.45 - ROD / 2, 0, -0.25])
            cube([ROD, ROD, H + 0.5]);
}

// ---------- covered wall: siding panel, outer face at y = 0, inner face at y = WALL_T ----------
// x from xa to xb (local to the span), z from -SKIRT to EAVE_Z (local to the bottom chord)
module siding(xa, xb) paint("siding") difference() {
    translate([xa, 0, -SKIRT]) cube([xb - xa, WALL_T, EAVE_Z + SKIRT]);
    // lap lines: a shallow wedge groove under each course
    for (z = [-SKIRT + REVEAL : REVEAL : EAVE_Z - 0.2])
        translate([xa - 1, -0.01, z]) rotate([0, 90, 0]) linear_extrude(xb - xa + 2)
            polygon([[0, 0], [GROOVE * 3, 0], [0, GROOVE]]);
}
module eave_trim(xa, xb) paint("trim") translate([xa, -th(3 * IN, 0.5), EAVE_Z - th(10 * IN, 0.8)])
    cube([xb - xa, th(3 * IN, 0.5) + 0.01, th(10 * IN, 0.8)]);
module wall_side(xa = -CL_END, xb = L + CL_END, trim = true) {
    siding(xa, xb);
    if (trim) eave_trim(xa, xb);
    translate([0, WALL_T, 0]) truss_side();
}

// ---------- top laterals + roof rafters ----------
TL_Z = H - TCH + 2 * IN;
STRUT = 10 * IN;  LAT = th(6 * IN, 0.8);
RAFT = th(6 * IN, 0.8);
module top_lateral() paint("timber") {
    yi = TC / 2 - CHT / 2;
    for (i = [0 : NP]) translate([nx(i) - STRUT / 2, -yi, TL_Z]) cube([STRUT, 2 * yi, STRUT]);
    for (i = [0 : NP - 1]) for (s = [-1, 1])
        bar([nx(i), s * (yi - 0.3), TL_Z + LAT / 2], [nx(i + 1), -s * (yi - 0.3), TL_Z + LAT / 2], [LAT, LAT, LAT]);
}
// rafter frame at a panel point (carries the roof; under the cover only), in the y-z plane
// as 2D (u = y, v = z), extruded RAFT thick along x
module rafter_2d() {
    yr = Y_WALL - 0.1;  zr = EAVE_Z + RISE - ROOF_T - 0.05;
    for (s = [-1, 1]) hull() { translate([s * yr - RAFT / 2, EAVE_Z - RAFT]) square(RAFT); translate([-RAFT / 2, zr - RAFT]) square(RAFT); }
    translate([-yr, EAVE_Z - RAFT - 0.3]) square([2 * yr, RAFT]);                // tie on the wall plates
    translate([-RAFT / 2, TL_Z + STRUT]) square([RAFT, zr - TL_Z - STRUT]);       // king post to the lateral strut
}
module rafters() paint("timber") for (i = [0 : NP]) translate([nx(i) + RAFT / 2, 0, 0]) rotate([90, 0, -90]) linear_extrude(RAFT) rafter_2d();

// ---------- roof: one half, flat, from ridge (v = 0) to eave (v = slope length), u along the track ----------
RW = Y_WALL + OVH;                                   // half width at the eave
SLOPE = sqrt(RW * RW + RISE * RISE);
ANG = atan2(RISE, RW);
module roof_flat(xa, xb) paint("roof") difference() {
    translate([xa, 0, 0]) cube([xb - xa, SLOPE, ROOF_T]);
    for (v = [SHING : SHING : SLOPE - 0.2]) translate([xa - 1, v, ROOF_T]) rotate([0, 90, 0])
        linear_extrude(xb - xa + 2) polygon([[0, 0], [0, -GROOVE * 3], [GROOVE, 0]]);
}
module roof_in_place(xa, xb) for (s = [-1, 1])
    translate([0, 0, EAVE_Z + RISE]) mirror([0, s < 0 ? 1 : 0, 0]) rotate([-ANG, 0, 0]) translate([0, 0, -ROOF_T]) roof_flat(xa, xb);

// ---------- portal: boarded end wall with round-topped opening, flat (u across, v up) ----------
module portal_outline() polygon([[-Y_WALL, -SKIRT], [Y_WALL, -SKIRT], [Y_WALL, EAVE_Z], [0, EAVE_Z + RISE - ROOF_T], [-Y_WALL, EAVE_Z]]);
module portal_flat() {
    paint("siding") difference() {
        linear_extrude(WALL_T) portal_outline();
        translate([0, 0, -1]) linear_extrude(WALL_T + 2) union() {
            translate([-PORT_W / 2, TIE_Z0]) square([PORT_W, PORT_SPRING - TIE_Z0]);
            translate([0, PORT_SPRING]) circle(d = PORT_W, $fn = 64);
        }
        for (v = [-SKIRT + REVEAL : REVEAL : EAVE_Z + RISE]) translate([-Y_WALL - 1, v, -0.01]) rotate([0, 90, 0])
            linear_extrude(2 * Y_WALL + 2) polygon([[0, 0], [-GROOVE * 3, 0], [0, -GROOVE]]);
    }
    // arch trim board around the opening
    paint("trim") translate([0, 0, WALL_T - 0.01]) linear_extrude(th(2 * IN, 0.5)) difference() {
        union() { translate([-PORT_W / 2 - 0.8, TIE_Z0]) square([PORT_W + 1.6, PORT_SPRING - TIE_Z0]); translate([0, PORT_SPRING]) circle(d = PORT_W + 1.6, $fn = 64); }
        union() { translate([-PORT_W / 2, TIE_Z0 - 1]) square([PORT_W, PORT_SPRING - TIE_Z0 + 1]); translate([0, PORT_SPRING]) circle(d = PORT_W, $fn = 64); }
    }
}
module portal_in_place(xe, d) // xe = outer face, d = +1 faces east, -1 faces west
    translate([xe, 0, 0]) rotate([0, 0, d > 0 ? 90 : -90]) rotate([90, 0, 0]) translate([0, 0, -WALL_T]) portal_flat();

// ---------- floor system (local z = 0 at the bottom of the bottom chord) ----------
module floor_sys(rails = true, inner = false) {
    yo = inner ? TC / 2 - CHT / 2 - 0.02 : TC / 2 + CHT / 2 + (COVER ? 0 : 1.5);
    paint("timber") {
        for (x = concat([1.2], [for (i = [0 : NP]) nx(i)], [L - 1.2])) translate([x - FB_W / 2, -yo, FB_Z0]) cube([FB_W, 2 * yo, FB_H]);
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

// ---------- pile bent (y-z plane), z = 0 at ground ----------
function py(y, z, top) = y == 0 || abs(y) < 3 ? y : sign(y) * (abs(y) + (top - z) * BATTER);
module bent(top, cap = true) {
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
module span_deck(x0, len, rails = true, guards = true) {
    paint("timber") for (s = [-1, 1]) translate([x0, s * STR_Y - STR_W / 2 - 4 * IN, CAP_TOP]) cube([len, STR_W + 8 * IN, STR_H]);
    deck_top(x0, x0 + len, CAP_TOP + STR_H, rails, guards);
}

// ---------- end piers: outer bent (trestle stringers) + inner bent (truss shoe) ----------
PIER_OUT = -1.5;  PIER_IN = 2.0;
SHOE_TOP = TZ;
SHOE_BENT_W = 2 * Y_TRUSS_OUT + 2;      // the shoe bent cap must reach under both trusses
module shoe_bent() { bent(SHOE_TOP - 1.0, false); translate([-CAP_W / 2, -SHOE_BENT_W / 2, SHOE_TOP - 1.0 - CAP_H]) cube([CAP_W, SHOE_BENT_W, CAP_H]); }
module end_pier(xs, d) {   // xs = truss end, d = -1 west, +1 east
    xo = xs - d * PIER_OUT;  xi = xs - d * PIER_IN;
    paint("timber") {
        translate([xo, 0, 0]) bent(CAP_TOP);
        translate([xi, 0, 0]) shoe_bent();
        for (s = [-1, 1]) translate([d > 0 ? xs - 4 : xs, s * TC / 2 - 1, SHOE_TOP - 1.0]) cube([4, 2, 1.0]);
        for (s = [-1, 1]) translate([min(xo, xi) - 0.6, s * 5 - 0.5, SHOE_TOP - 2.2]) cube([abs(xo - xi) + 1.2, 1.0, 1.0]);
    }
}

// ---------- concrete centre pier (estimate), x = 0 at its centre line ----------
PIER_L = 7;  PIER_B = 2 * Y_WALL + 2;  PIER_NOSE = 6;  PIER_BOT = -2;
module centre_pier() {
    paint("concrete") hull() {
        translate([-PIER_L / 2, -PIER_B / 2, PIER_BOT]) cube([PIER_L, PIER_B, SHOE_TOP - PIER_BOT - 0.01]);
        translate([0, PIER_B / 2 + PIER_NOSE, PIER_BOT]) cylinder(d = 0.6, h = SHOE_TOP - 1.5 - PIER_BOT, $fn = 12);   // upstream (north) cutwater
        translate([0, -PIER_B / 2 - 1.5, PIER_BOT]) cylinder(d = 0.6, h = SHOE_TOP - PIER_BOT - 0.01, $fn = 12);
    }
    // timber corbels under the four truss shoes
    paint("timber") for (s = [-1, 1]) translate([-PIER_L / 2 + 0.2, s * TC / 2 - 1, SHOE_TOP - 1.0]) cube([PIER_L - 0.4, 2, 1.0]);
    // fire-barrel platform on the downstream side (estimate)
    paint("timber") {
        translate([-3, -Y_WALL - 4.5, RAIL_Z - 1.4]) cube([6, 4.5, 0.4]);
        for (x = [-2.6, 2.3]) translate([x, -Y_WALL - 4.4, SHOE_TOP - 1]) cube([0.4, 0.4, RAIL_Z - 1.4 - SHOE_TOP + 1]);
        for (x = [-2.6, 2.3]) bar([x + 0.2, -Y_WALL - 4.2, RAIL_Z - 4], [x + 0.2, -Y_WALL - 0.3, RAIL_Z - 1.6], [0.35, 0.35, 0.35]);
    }
    paint("trim") translate([0, -Y_WALL - 2.2, RAIL_Z - 1.0]) cylinder(d = 2.0, h = 3.0, $fn = 24);
}

// ---------- assembled ----------
module span_in_place(x0) translate([x0, 0, TZ]) {
    if (COVER) {
        for (s = [-1, 1]) translate([0, s * Y_WALL, 0]) mirror([0, s < 0 ? 0 : 1, 0]) wall_side();
    } else {
        translate([0, -Y_TRUSS_OUT, 0]) truss_side();
        translate([0, Y_TRUSS_OUT, 0]) mirror([0, 1, 0]) truss_side();
    }
    top_lateral();
    if (COVER) rafters();
    floor_sys(true);
    if (COVER) roof_in_place(-CL_END - OVH, L + CL_END + OVH);
}
module scene() feet() {
    span_in_place(0);
    span_in_place(X2);
    // the cover continues across the pier gap
    if (COVER) translate([0, 0, TZ]) {
        for (s = [-1, 1]) translate([0, s * Y_WALL, 0]) mirror([0, s < 0 ? 0 : 1, 0]) { siding(L + CL_END, X2 - CL_END); eave_trim(L + CL_END, X2 - CL_END); }
        roof_in_place(L + CL_END + OVH - 0.01, X2 - CL_END - OVH + 0.01);
        portal_in_place(-CL_END, -1);
        portal_in_place(LT + CL_END, 1);
    }
    translate([0, 0, TZ]) { deck_top(L - 0.3, X2 + 0.3, TIE_Z0); paint("timber") for (s = [-1, 1]) translate([L - 0.3, s * STR_Y - STR_W / 2, STR_Z0]) cube([GAP + 0.6, STR_W, STR_H]); }
    translate([L + GAP / 2, 0, 0]) centre_pier();
    end_pier(0, -1);
    end_pier(LT, 1);
    // west approach (long, low pile trestle across the flats) and east approach
    for (m = [0, 1]) let(xs = m ? LT + 1.5 : -1.5, d = m ? 1 : -1, n = m ? N_EAST : N_WEST) {
        for (k = [1 : n]) paint("timber") translate([xs + d * k * SPAN, 0, 0]) bent(CAP_TOP);
        span_deck(m ? xs : xs - n * SPAN, n * SPAN);
        span_deck(m ? LT - 0.3 : -1.5, 1.8);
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
ZMID = (EAVE_Z - SKIRT) / 2;
module zhalf() intersection() {
    children();
    translate([-50, -50, HALF == 2 ? ZMID : -50]) cube([L + 100, 100, HALF == 0 ? 200 : HALF == 1 ? ZMID + 50 : 100]);
}
// x along, z -> y, outer face (y = 0) on the bed
module flat_side() multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module print_part() feet() {
    if (PART == "wall")             xcut() translate([0, SKIRT, 0]) flat_side() zhalf() wall_side(trim = false);
    else if (PART == "truss_side")  xcut() flat_side() zhalf() truss_side();
    else if (PART == "roof")        xcut() translate([0, 0, ROOF_T]) mirror([0, 0, 1]) roof_flat(-CL_END - OVH, L + CL_END + OVH);
    else if (PART == "top_lateral") xcut() translate([0, 0, -TL_Z]) top_lateral();
    else if (PART == "floor") xcut() translate([0, 0, TIE_Z0 + TIE_H - FB_Z0]) mirror([0, 0, 1]) translate([0, 0, -FB_Z0]) floor_sys(false, true);
    else if (PART == "rafter") linear_extrude(RAFT) rafter_2d();
    else if (PART == "portal") translate([0, SKIRT, 0]) intersection() {      // G: HALF 1 / 2 = lower / upper
        portal_flat();
        translate([-50, HALF == 2 ? ZMID : -50, -1]) cube([100, HALF == 0 ? 200 : HALF == 1 ? ZMID + 50 : 100, 10]);
    }
    else if (PART == "pier") translate([0, 0, -PIER_BOT]) intersection() {   // G: HALF 1 / 2 = south / north half
        centre_pier();
        translate([-50, HALF == 2 ? 0 : -100, -50]) cube([100, HALF == 0 ? 200 : 100, 100]);
    }
    else if (PART == "end_pier") translate([0, 1, PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) shoe_bent();
    else if (PART == "bent") translate([0, 1, PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) bent(CAP_TOP);
    else if (PART == "span") translate([0, 0, CAP_TOP + STR_H + TIE_H]) mirror([0, 0, 1]) span_deck(0, SPAN, false, false);
}

if (PART == "all") scene(); else print_part();
echo(str("Chehalis River bridge FF-682, 1:", SCALE, ": covered box ", (LT + 2 * CL_END) * K, " mm long, ",
         (2 * RW) * K, " mm wide at the eaves, ", (SKIRT + EAVE_Z + RISE) * K, " mm high; one span ", L * K,
         " mm; rail ", RAIL_Z * K, " mm above the river bar; scene ", (LT + 3 + (N_WEST + N_EAST) * SPAN) * K,
         " mm long; panel ", P, " ft"));
