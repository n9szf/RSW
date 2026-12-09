// =====================================================================
//  MILWAUKEE ROAD - ROSALIA, WASH. PINE CREEK CONCRETE ARCH BRIDGES (1914-15)
//  "Rosalia Railroad Bridge", NRHP 82004310 (1982). Bridge EE-90 (A and B).
//  Puget Sound line (Coast extension), Whitman County, 2.5 mi east of Rosalia.
//  Never under wire: Rosalia is in the steam-operated gap between the Rocky Mountain
//  (Avery) and Coast (Othello) electrifications, so there is NO catenary on this model.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review.
//
//  Two reinforced-concrete bridges 334 ft apart on one 3-degree curve, replacing the 1907
//  2,177 ft timber trestle. Designed by the Milwaukee Road engineering department under
//  chief engineer C. F. Loweth; built under J. F. Pinson, asst. engineer B&B, Seattle.
//
//  KNOWN (NRHP nomination text, AREA 1916 Proceedings, Railway Age Gazette Feb 1916):
//    WEST BRIDGE (BRIDGE="west", 502 ft): over Pine Creek, the Spokane & Inland Empire
//      electric line, the county highway (now SR 271) and a farm crossing. NRHP lists:
//      40 ft concrete abutment, 60 ft standard deck plate girder, three arches of
//      68 ft 6 in clear span ("rise of 62 feet"), an unsymmetrical skew arch (west springing
//      14 ft higher than the east), a skew through girder fully encased in concrete, and a
//      combination trestle and U-abutment. AREA gives the arches as 3 x 77 ft 6 in and
//      1 x 68 ft 4 in (pier centres) and the encased girder as 58 ft 6 in.
//    EAST BRIDGE (BRIDGE="east"): one arch over the Northern Pacific (Palouse line),
//      100 ft clear (AREA; NRHP "114 ft"), rise 50 ft, four-span concrete trestle
//      abutment (100 ft) east, two-span (78 ft) west.
//    Arch construction (east arch, west arches "closely match"): two separate ribs joined
//      by six ties; ribs 4 ft wide, 15 ft 3 in centres, 3 ft 6 in deep at the crown and
//      9 ft 8 in near the springing; spandrel walls pierced by 8 ft round-headed arches
//      on columns 1 ft 6 in x 2 ft 8 in; wall unbroken over the crown for almost 30 ft.
//      Structure (not the floor) split lengthwise into two units. Track floor on concrete
//      floor beams and a reinforced slab. Single track, 3-degree curve.
//  PHOTOS: MPL Milwaukee Road collection, "Concrete Arch Bridge over Pine Creek" (EE-90 A and B,
//    June 1915; content.mpl.org MilwRoad 6693, 6867, 6869, 6876, 6884, 6886); Wikimedia Commons;
//    Flickr (C. Hanchey; bill hooper 1998); Google Earth (2025): the highway (SR 271) passes under
//    the west end, Pine Creek under the middle, the line bends south going east.
//  ESTIMATE (flagged, from photos only - TDQ): the arch shape (power curve, ARCH_P) and intrados
//    rise 46 ft for the west arches (taken "rise 62 ft" as springing to deck top), deck
//    top 62 ft (west) and 60 ft (east) above the creek springings, west rib size
//    3 ft 6 in x 3 ft (crown) to 8 ft (springing), 3 spandrel openings each side
//    (2 on the high side of the skew arch), pier 9 ft along the track (77'6" - 68'6"),
//    pier and bent footings and every ground level, the deck width 20 ft, fascia 4 ft,
//    the end spans and bents (twin wide columns under deep beams with round-cornered
//    openings, from the 1915 photos), the lengths of the west bridge's end spans (west:
//    two concrete spans, one being the encased skew girder; east: 60 ft steel deck plate
//    girder, a bent and a short concrete span to the 40 ft abutment), the plate girder
//    section, the colour (weathered grey concrete).
//    Railroad-era deck: a solid concrete parapet with coping (MPL June 1915 photos, no railing);
//    a pipe railing on top of the parapet shows in a March 1998 photo. RAILING=1 adds it.
//
//  Uses ../../../_common/rsw_depot.scad only for paint() / PAINT (RSW convention).
//  Everything below is drawn in feet and scaled once. x runs west to east along the
//  track (chord by chord when CURVE is on), y across (+y north), z up; z = 0 is the
//  springing level at Pine Creek (west bridge) or the NP tracks (east bridge).
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART = "all"   - the bridge in place (BRIDGE = "west", "east" or "both")
//         "span"  - span INDEX (see the echo list), upside down, deck top on the bed
//         "pier"  - support INDEX (pier, bent or abutment), standing on its footing
//         "list"  - echo the parts and their print sizes only
//  TX / TZ: tile numbers (from 0) when a part is larger than BED_X x BED_Z mm; -1 = whole.
//           HO parts fit a 256 mm bed whole; O and G parts are cut into tiles.
// =====================================================================
SCALE = 87;
COL_CONC  = "#ABA698";   // weathered concrete (estimate)
COL_FOOT  = "#9C978A";
COL_STEEL = "#2E2E2E";
COL_TIES  = "#4A3A2C";
include <../../../_common/rsw_depot.scad>
PAINTS = [["concrete", COL_CONC], ["foundation", COL_FOOT], ["steel", COL_STEEL], ["ties", COL_TIES],
          ["railing", "#7C7E7C"], ["ground", "#6E6A4C"]];

PART    = "all";
BRIDGE  = "west";
INDEX   = 0;
CURVE   = 1;      // 1 = 3-degree curve broken at each support, 0 = straight
CURVE_DIR = -1;   // -1 bends south (-y) going east (Google Earth 2025 view), +1 north
GROUND  = 0;      // 1 adds a rough ground strip through the footings (renders)
RAILING = 0;      // 0 = railroad era (curbs only), 1 = trail-era pipe railing
TX = -1; TZ = -1; BED_X = 250; BED_Z = 250;
$fn = 48;

K = 304.8 / SCALE;                  // mm per foot at this scale
function minft(mm) = mm / K;
function th(f, mm) = max(f, minft(mm));

// ---------- cross section (estimates except rib centres) ----------
W      = 20;      // deck out to out
SLAB   = 1.5;     // deck slab
FASCIA = 4;       // fascia beam depth
CORN   = 0.4;     // cornice projection
CURB   = 3.0;     // solid parapet above the deck slab (1915 photos)
CURB_W = 0.9;
RIB_CC = 15.25;   // NRHP

// ---------- the two bridges as element lists, west to east ----------
// ["U", length, base]                       abutment block
// ["P", width, base]                        pier (solid shaft)
// ["B", width, base]                        concrete bent, two columns with arched head
// ["D", length, kind]                       deck span: 0 concrete beams with arched heads,
//                                           1 steel deck plate girder, 2 concrete-encased through girder
// ["A", clear, zL, zR, zc, dcrown, dspring, ribw, nL, nR, col(, shape)]   arch span between pier faces;
//      zL/zR springing levels, zc intrados crown, nL/nR spandrel openings each side, col column width,
//      shape = intrados exponent (default ARCH_P)
WEST = [["U", 21, 36], ["D", 32, 2], ["B", 5, 24], ["D", 34, 2], ["P", 9, 14],
        ["A", 59.33, 14, 0, 46, 3.5, 7, 3.5, 2, 3, 2.0], ["P", 9, 0],
        ["A", 68.5, 0, 0, 46, 3.5, 7, 3.5, 3, 3, 2.0], ["P", 9, 0],
        ["A", 68.5, 0, 0, 46, 3.5, 7, 3.5, 3, 3, 2.0], ["P", 9, 0],
        ["A", 68.5, 0, 0, 46, 3.5, 7, 3.5, 3, 3, 2.0], ["P", 9, 2],
        ["D", 60, 1], ["B", 5, 6], ["D", 25, 0], ["U", 10, 28]];
EAST = [["U", 10, 36], ["D", 30, 0], ["B", 5, 16], ["D", 30, 0], ["P", 7, 0],
        ["A", 100, 0, 0, 50, 3.5, 9.67, 4, 3, 3, 2.67, 3.2], ["P", 7, 0],
        ["D", 20, 0], ["B", 5, 8], ["D", 20, 0], ["B", 5, 14], ["D", 20, 0], ["B", 5, 22],
        ["D", 20, 0], ["U", 9, 36]];
DZ_W = 62; DZ_E = 60;
EMBANK = 334;     // fill between the two bridges

function els(b) = b == "east" ? EAST : WEST;
function dz(b) = b == "east" ? DZ_E : DZ_W;
function cum(L, i) = i <= 0 ? 0 : cum(L, i - 1) + L[i - 1][1];
function total(L) = cum(L, len(L));

// ---------- curve ----------
R = 5729.65 / 3;                                  // 3-degree curve, ft
function cp(s) = CURVE == 1 ? [R * sin(s / R * 180 / PI), CURVE_DIR * R * (1 - cos(s / R * 180 / PI))] : [s, 0];
function head(s0, s1) = let(a = cp(s0), b = cp(s1)) atan2(b[1] - a[1], b[0] - a[0]);

module place(s0, l) { p = cp(s0); translate([p[0], p[1], 0]) rotate(head(s0, s0 + l)) children(); }

// ---------- pieces ----------
module xbox(x0, x1, y0, y1, z0, z1) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);

module deck_top(l, DZ, curbs = true) {
    paint("concrete") {
        xbox(0, l, -W / 2, W / 2, DZ - SLAB, DZ);
        for (s = [-1, 1]) {
            xbox(0, l, s > 0 ? W / 2 - 1.2 : -W / 2, s > 0 ? W / 2 : -W / 2 + 1.2, DZ - FASCIA, DZ);
            xbox(0, l, s > 0 ? W / 2 : -W / 2 - CORN, s > 0 ? W / 2 + CORN : -W / 2, DZ - 0.9, DZ);
            if (curbs) {
                xbox(0, l, s > 0 ? W / 2 - CURB_W : -W / 2, s > 0 ? W / 2 : -W / 2 + CURB_W, DZ, DZ + CURB);
                xbox(0, l, s > 0 ? W / 2 - CURB_W - 0.15 : -W / 2 - 0.15, s > 0 ? W / 2 + 0.15 : -W / 2 + CURB_W + 0.15, DZ + CURB - 0.4, DZ + CURB);
            }
        }
    }
    if (RAILING == 1) railing(l, DZ);
}

module railing(l, DZ) paint("railing") for (s = [-1, 1]) {
    y = s * (W / 2 - 0.45); d = th(0.17, 0.6);
    for (x = [0.5 : 8 : l - 0.4]) translate([x, y, DZ + CURB]) cylinder(d = d, h = 3.5, $fn = 8);
    for (z = [1.7, 3.4]) translate([0, y, DZ + CURB + z]) rotate([0, 90, 0]) cylinder(d = d, h = l, $fn = 8);
}

// arch geometry: parabolic intrados from zL / zR up to the crown zc, depth dcrown..dspring
function a_xc(e) = let(L = e[1], hL = e[4] - e[2], hR = e[4] - e[3]) L * sqrt(hL) / (sqrt(hL) + sqrt(hR));
function a_t(e, x) = let(xc = a_xc(e)) x < xc ? (xc - x) / xc : (x - xc) / (e[1] - xc);
ARCH_P = 2.8;     // intrados shape exponent: 2 = parabola, higher = rounder crown (ESTIMATE, matched to photos)
function a_zi(e, x) = let(xc = a_xc(e), t = a_t(e, x)) e[4] - (x < xc ? e[4] - e[2] : e[4] - e[3]) * pow(t, len(e) > 11 ? e[11] : ARCH_P);
function a_d(e, x) = let(t = a_t(e, x)) e[5] + (e[6] - e[5]) * t * t;
function a_ze(e, x) = a_zi(e, x) + a_d(e, x);
N = 40;
function a_xs(e) = [for (i = [0 : N]) e[1] * i / N];

module rib2d(e) polygon(concat([for (x = a_xs(e)) [x, a_zi(e, x)]],
                               [for (x = reverse(a_xs(e))) [x, a_ze(e, x)]]));
function reverse(v) = [for (i = [len(v) - 1 : -1 : 0]) v[i]];

// openings: list of [x0, x1] measured from the west pier face
function a_open(e) = let(L = e[1], nL = e[8], nR = e[9], c = e[10], p = 8 + c)
    concat([for (k = [0 : nL - 1]) [k * p, k * p + 8]], [for (k = [0 : nR - 1]) [L - k * p - 8, L - k * p]]);
function a_cols(e) = let(L = e[1], nL = e[8], nR = e[9], c = e[10], p = 8 + c)
    concat([for (k = [0 : nL - 2]) k * p + 8 + c / 2], [for (k = [0 : nR - 2]) L - k * p - 8 - c / 2]);

module spandrel2d(e, DZ) {
    top = DZ - SLAB; hs = DZ - FASCIA - 0.5 - 4;       // opening head spring line
    difference() {
        polygon(concat([for (x = a_xs(e)) [x, a_ze(e, x) - 0.5]], [[e[1], top], [0, top]]));
        for (o = a_open(e)) {
            translate([o[0], -10]) square([8, hs + 10]);
            translate([(o[0] + o[1]) / 2, hs]) circle(r = 4, $fn = 32);
        }
    }
}

module arch_span(e, DZ) {
    L = e[1]; rw = e[7]; ww = rw - 0.6;                 // spandrel wall set back 0.3 each face
    paint("concrete") {
        for (s = [-1, 1]) {
            translate([0, s * RIB_CC / 2 + rw / 2, 0]) rotate([90, 0, 0]) linear_extrude(rw) rib2d(e);
            translate([0, s * RIB_CC / 2 + ww / 2, 0]) rotate([90, 0, 0]) linear_extrude(ww) spandrel2d(e, DZ);
        }
        // six ties between the ribs
        for (f = [0.12, 0.27, 0.42, 0.58, 0.73, 0.88]) let(x = L * f)
            xbox(x - 1, x + 1, -RIB_CC / 2, RIB_CC / 2, a_zi(e, x) + a_d(e, x) / 2 - 1, a_zi(e, x) + a_d(e, x) / 2 + 1);
        // floor beams over each spandrel column and over the crown wall
        for (x = concat(a_cols(e), [for (f = [0.42, 0.5, 0.58]) L * f]))
            xbox(x - 0.75, x + 0.75, -RIB_CC / 2, RIB_CC / 2, DZ - SLAB - 2.5, DZ - SLAB);
    }
    deck_top(L, DZ);
}

// concrete deck span between piers: a deep beam under each half of the deck, the opening
// below it with rounded top corners (1915 photos)
module conc_deck(l, DZ, h = 5) {
    top = DZ - SLAB; r = min(4, l / 4);
    paint("concrete") for (s = [-1, 1])
        translate([0, s * (W / 2 - 1.6), 0]) rotate([90, 0, 0]) translate([0, 0, -1.6]) linear_extrude(3.2) difference() {
            translate([0, top - h - r]) square([l, h + r]);
            hull() {
                for (x = [r, l - r]) translate([x, top - h - r]) circle(r = r, $fn = 24);
                translate([0, top - h - r - 20]) square([l, 20]);
            }
        }
    paint("concrete") for (x = [l / 2]) xbox(x - 0.75, x + 0.75, -W / 2 + 3, W / 2 - 3, top - 2.5, top);
    deck_top(l, DZ);
}

module dpg(l, DZ) {                                   // standard deck plate girder, open deck
    D = 6.5; tw = th(0.06, 0.5); tf = th(0.1, 0.5); top = DZ - 0.8;
    paint("steel") for (s = [-1, 1]) translate([0, s * 3.25, 0]) {
        xbox(0, l, -tw / 2, tw / 2, top - D, top);
        for (z = [top - D, top - tf]) xbox(0, l, -0.67, 0.67, z, z + tf);
        for (x = [1 : 5 : l - 0.5]) xbox(x, x + tf, -0.6, 0.6, top - D, top);
        for (x = [0.5, l - 1.5]) xbox(x, x + 1, -0.6, 0.6, top - D, top);   // end stiffeners
    }
    paint("steel") for (x = [4 : 10 : l - 2]) xbox(x, x + tf, -3.25, 3.25, top - 3, top - 2.6);   // cross frames
    paint("ties") for (x = [0.3 : 1.25 : l - 0.6]) xbox(x, x + 0.67, -5, 5, top, top + 0.75);
    paint("ties") for (s = [-1, 1]) xbox(0, l, s * 5 - 0.35, s * 5 + 0.35, top + 0.75, top + 1.25);  // guard timbers
}

// skew through girder encased in concrete (NRHP): looks like the concrete spans but deeper
module encased(l, DZ) conc_deck(l, DZ, 7);

module footing(l, base, wy) paint("foundation") xbox(-1.5, l + 1.5, -wy / 2 - 1.5, wy / 2 + 1.5, base - 2.5, base);

module pier(e, DZ) {
    w = e[1]; base = e[2]; wy = W + 1;
    paint("concrete") {
        xbox(0, w, -wy / 2, wy / 2, base, DZ);
        xbox(-0.3, w + 0.3, -wy / 2 - 0.3, wy / 2 + 0.3, DZ - 0.9, DZ);          // cap band
        xbox(0, w, -wy / 2, -W / 2 + CURB_W, DZ, DZ + CURB + 0.7);                // pier tops stand
        xbox(0, w, W / 2 - CURB_W, wy / 2, DZ, DZ + CURB + 0.7);                  // above the parapet
    }
    footing(w, base, wy);
}

module bent(e, DZ) {
    w = e[1]; base = e[2]; top = DZ - SLAB; gap = W - 10;
    paint("concrete") {
        for (s = [-1, 1]) xbox(0, w, s > 0 ? W / 2 - 5 : -W / 2, s > 0 ? W / 2 : -W / 2 + 5, base, top);
        translate([w, 0, 0]) rotate([90, 0, -90]) linear_extrude(w) difference() {   // arched head
            translate([-RIB_CC / 2, top - 7]) square([RIB_CC, 7]);
            translate([0, top - 7]) scale([gap / 2, 5.5]) circle(r = 1, $fn = 40);
        }
        for (z = [base + 18 : 18 : top - 12]) xbox(0, w, -RIB_CC / 2, RIB_CC / 2, z, z + 2);   // struts
        xbox(0, w, -W / 2, W / 2, DZ - SLAB, DZ);
        xbox(0, w, -W / 2, -W / 2 + CURB_W, DZ, DZ + CURB + 0.7);
        xbox(0, w, W / 2 - CURB_W, W / 2, DZ, DZ + CURB + 0.7);
    }
    for (s = [-1, 1]) translate([0, s * (W / 2 - 2.5), 0]) footing(w, base, 5);
}

module abut(e, DZ) {
    l = e[1]; base = e[2];
    paint("concrete") {
        xbox(0, l, -W / 2, W / 2, base, DZ);
        for (s = [-1, 1]) xbox(0, l, s > 0 ? W / 2 : -W / 2 - CORN, s > 0 ? W / 2 + CORN : -W / 2, DZ - 0.9, DZ);
        for (s = [-1, 1]) xbox(0, l, s > 0 ? W / 2 - CURB_W : -W / 2, s > 0 ? W / 2 : -W / 2 + CURB_W, DZ, DZ + CURB);
    }
    footing(l, base, W);
}

module element(e, DZ) {
    if (e[0] == "A") arch_span(e, DZ);
    else if (e[0] == "P") pier(e, DZ);
    else if (e[0] == "B") bent(e, DZ);
    else if (e[0] == "U") abut(e, DZ);
    else if (e[0] == "D") { if (e[2] == 1) dpg(e[1], DZ); else if (e[2] == 2) encased(e[1], DZ); else conc_deck(e[1], DZ); }
}

module bridge(b, s_off = 0) {
    L = els(b);
    for (i = [0 : len(L) - 1]) place(s_off + cum(L, i), L[i][1]) element(L[i], dz(b));
    if (GROUND == 1) ground(b, s_off);
}

// the 334 ft fill between the bridges (1911), 1.5 : 1 side slopes, for renders
module embankment(s0, s1) paint("ground") for (k = [0 : 9]) let(a = s0 + (s1 - s0) * k / 10, b = a + (s1 - s0) / 10)
    hull() for (q = [a, b]) let(p = cp(q)) translate([p[0], p[1], 0]) rotate(head(q, q + 1))
        translate([-0.5, 0, 0]) rotate([90, 0, 90]) linear_extrude(1)
            polygon([[-12 - 1.5 * 42, 18], [12 + 1.5 * 42, 18], [12, DZ_W - SLAB], [-12, DZ_W - SLAB]]);

// rough ground line through the support bases (for renders); creek and roads not modelled
function gz(e) = e[0] == "A" ? min(e[2], e[3]) : e[2];
module ground(b, s_off) {
    L = els(b); S = [for (i = sups(b)) [s_off + cum(L, i) + L[i][1] / 2, gz(L[i]) - 0.3]];
    G = [[S[0][0] - 60, S[0][1] + 25], each S, [S[len(S) - 1][0] + 60, S[len(S) - 1][1] + 25]];
    paint("ground") for (k = [0 : len(G) - 2]) hull() for (q = [G[k], G[k + 1]]) let(p = cp(q[0]))
        translate([p[0], p[1], q[1] - 3]) rotate(head(q[0], q[0] + 1)) translate([-0.5, -120, 0]) cube([1, 240, 3]);
}

// ---------- print layout ----------
function is_span(e) = e[0] == "A" || e[0] == "D";
function spans(b) = [for (i = [0 : len(els(b)) - 1]) if (is_span(els(b)[i])) i];
function sups(b)  = [for (i = [0 : len(els(b)) - 1]) if (!is_span(els(b)[i])) i];
function zmin(e) = e[0] == "A" ? min(e[2], e[3]) - 1 : e[0] == "D" ? dz(BRIDGE) - (e[2] == 1 ? 7.5 : e[2] == 2 ? 9 : 10) : e[2] - 2.5;
function ztop(e) = dz(BRIDGE) + CURB + (e[0] == "D" ? 0 : 0.7) + (RAILING == 1 ? 3.5 : 0);

module print_part() {
    L = els(BRIDGE);
    ids = PART == "span" ? spans(BRIDGE) : sups(BRIDGE);
    e = L[ids[INDEX]];
    sx = (e[1] + (PART == "span" ? 0 : 3)) * K; sz = (ztop(e) - zmin(e)) * K;
    nx = ceil(sx / BED_X); nz = ceil(sz / BED_Z);
    echo(str("PART ", PART, " ", INDEX, " = element ", ids[INDEX], " ", e[0], ": ", round(sx), " x ",
             round((W + 2) * K), " x ", round(sz), " mm, tiles ", nx, " x ", nz));
    module piece() {
        if (PART == "span") translate([1.5 * K, 0, ztop(e) * K]) mirror([0, 0, 1]) scale(K) element(e, dz(BRIDGE));
        else translate([1.5 * K, 0, -zmin(e) * K]) scale(K) element(e, dz(BRIDGE));
    }
    if (TX < 0) piece();
    else intersection() {
        piece();
        translate([TX * BED_X, -500, TZ * BED_Z]) cube([BED_X, 1000, BED_Z]);
    }
}

module list_parts() {
    for (b = BRIDGE == "both" ? ["west", "east"] : [BRIDGE]) let(L = els(b)) {
        echo(str(b, " bridge: ", total(L), " ft, deck top ", dz(b), " ft"));
        for (i = [0 : len(L) - 1]) let(k = is_span(L[i]) ? search(i, spans(b))[0] : search(i, sups(b))[0])
            echo(str("  ", is_span(L[i]) ? "span " : "pier ", k, ": ", L[i][0], " ", L[i][1], " ft, starts at ", cum(L, i), " ft"));
    }
}

if (PART == "all") {
    list_parts();
    scale(K) {
        if (BRIDGE == "west" || BRIDGE == "both") bridge("west");
        if (BRIDGE == "east") bridge("east");
        if (BRIDGE == "both") translate([0, 0, DZ_W - DZ_E]) bridge("east", total(WEST) + EMBANK);
        if (BRIDGE == "both" && GROUND == 1) embankment(total(WEST), total(WEST) + EMBANK);
    }
} else if (PART == "list") list_parts();
else print_part();
