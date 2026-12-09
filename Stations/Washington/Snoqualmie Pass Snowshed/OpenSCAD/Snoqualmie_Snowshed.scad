// =====================================================================
//  MILWAUKEE ROAD - SNOQUALMIE PASS (LAKE KEECHELUS) TIMBER SNOWSHED, ONE MODULE
//  Coast Division (electrified 1919-1972 between Othello and Tacoma), west shore of
//  Lake Keechelus, about 2 miles east of the Snoqualmie Tunnel east portal at Hyak, Wash.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN:
//    - two timber sheds stood on the lake shore below avalanche chutes, 478 ft and
//      1,501 ft long (Cascade Rail Foundation, "Palouse to Cascades Trail virtual tour",
//      1979 photo caption). The Olympian Hiawatha ran through them (1961 Ainsworth photo,
//      Pacific Northwest Railroad Archive). Removed after the 1980 abandonment.
//    - the 1979/1980 photos (The Weed Route, Flickr, Aug 1980 speeder trip) show an
//      all-timber shed: close-spaced square posts both sides on sills, a plank wall behind
//      the uphill posts with diagonal braces, open downhill side with a guard timber about
//      3 ft up, raking struts outside the downhill posts, a plank roof on cross beams that
//      falls toward the lake and carries the slide over the track. Single track, on a curve,
//      the trolley wire runs through; wood catenary poles stand on the lake side outside.
//  ESTIMATE (no drawing yet - TDQ): every dimension. Bents at 5 ft centres, posts and caps
//    12 x 12, sills 12 x 12 on concrete, 18 ft between post centres (17 ft clear), downhill
//    cap top 20 ft above top of tie, roof falling 2.4 in per ft (0.2) toward the lake,
//    roof beams 12 x 14 at every bent, 4 in roof plank, 3 in plank backing on the uphill
//    wall, 6 x 8 diagonal braces, 8 x 12 guard timber and girt, 10 x 10 raking struts at
//    every second bent, 8 x 8 knee braces, contact wire 19 ft above the rail.
//    Colour: weathered, creosote-dark timber (photos), gray concrete.
//  The real sheds curved with the track; this module is straight. Ten HO modules make
//  400 ft; 12 make the short (478 ft) shed nearly to scale.
//
//  Uses the shared builder ../../../_common/rsw_depot.scad for ft() and paint().
//  x along the track, y = 0 track centre, uphill (hill) side is -y, lake side +y.
//  z = 0 is the top of the ties.   SCALE: 29 = G, 48 = O, 87 = HO.
//  PART = "all" (module in place) or a print piece:
//    "uphill"   - uphill (hill) wall: footing, sill, posts, cap, plank backing, diagonals.
//                 Prints lying on the plank back.
//    "downhill" - lake-side wall: piers, sill, posts, cap, guard timber and girt.
//                 Prints lying on its outer face.
//    "roof"     - cross beams and plank roof, printed upside down (plank side down).
//    "braces"   - raking struts and knee braces, laid flat in rows (cut apart, glue on).
//  BAYS = bents in a module (default: HO 8 = 40 ft, O 6 = 30 ft, G 4 = 20 ft, all fit a
//  256 mm bed). Modules butt end to end; bents sit half a bay in from each end.
//  TRACK = true adds display track (ballast, ties, rails) and HILL = true the slide slope
//  behind the uphill wall, for renders only.
// =====================================================================
SCALE = 87;
COL_TIMBER = "#4B3A2C";   // weathered creosote timber (estimate, photos 1980)
COL_PLANK  = "#6B5A48";   // roof plank, weathered lighter (estimate)
COL_CONC   = "#A8A398";
COL_IRON   = "#2B2B2B";
include <../../../_common/rsw_depot.scad>
PART  = "all";
BAYS  = SCALE >= 80 ? 8 : SCALE >= 40 ? 6 : 4;
TRACK = true;
HILL  = true;
WIRE  = true;

PAINTS = [["timber", COL_TIMBER], ["roof", COL_PLANK], ["foundation", COL_CONC], ["iron", COL_IRON],
          ["ballast", "#8A8478"], ["ties", "#3E3328"], ["rail", "#5A4A3E"], ["hill", "#6E6A5E"]];

IN = 1 / 12;
function minft(mm) = mm * SCALE / 304.8;     // smallest printable size, mm -> ft
function th(real_ft, mm) = max(real_ft, minft(mm));

// ---------- dimensions (feet) - all ESTIMATES, see header ----------
BENT   = 5;                 // bent spacing
L      = BAYS * BENT;       // module length
YD     = 9;                 // lake-side post centre (+y)
YU     = 9;                 // hill-side post centre (-y)
P      = 1;                 // post 12 x 12
SILL   = 1;                 // sill 12 x 12, top at z = 1 + SILL
FOOT   = 1;                 // concrete under the sills
CAP    = 1;                 // cap 12 x 12
ZCAP_D = 20;                // top of lake-side cap
SLOPE  = 0.2;               // roof fall per ft toward the lake
ZCAP_U = ZCAP_D + (YD + YU) * SLOPE;   // top of hill-side cap (23.6)
BEAM_W = 1;                 // roof cross beam 12 wide
BEAM_D = 14 * IN;           //   x 14 deep
PLANK  = th(4 * IN, 1.0);   // roof plank
EAVE   = 2;                 // roof past the lake-side post centre
BACK   = 2;                 // roof past the hill-side post centre (lies on the fill)
BACKING= th(3 * IN, 0.9);   // plank wall behind the hill-side posts
DIAG   = th(6 * IN, 0.8);   // diagonal brace, in the wall plane
GUARD  = [8 * IN, 12 * IN]; // guard timber / girt (thick, high)
STRUT  = th(10 * IN, 1.2);  // raking strut
KNEE   = th(8 * IN, 1.0);   // knee brace
WIREZ  = 19;                // contact wire above top of tie
ANG    = atan(SLOPE);

function bx(i) = (i + 0.5) * BENT;          // bent centres
function zroof(y) = ZCAP_D + (YD - y) * SLOPE;   // underside of the roof beams

module bar(p0, p1, w, d) {   // timber of section w (x) by d between two points in a y-z plane, at x = p0.x
    hull() { translate([ft(p0[0] - w / 2), ft(p0[1]) - ft(d) / 2, ft(p0[2]) - ft(d) / 2]) cube([ft(w), ft(d), ft(d)]);
             translate([ft(p0[0] - w / 2), ft(p1[1]) - ft(d) / 2, ft(p1[2]) - ft(d) / 2]) cube([ft(w), ft(d), ft(d)]); }
}

// ---------------- hill-side (uphill) wall ----------------
module uphill() {
    y0 = -YU - P / 2;
    paint("foundation") fbox(0, y0 - BACKING - 0.5, 0, L, P + BACKING + 1, FOOT);
    paint("timber") {
        fbox(0, y0, FOOT, L, P, SILL);                                   // sill
        for (i = [0:BAYS - 1]) fbox(bx(i) - P / 2, y0, FOOT + SILL, P, P, ZCAP_U - CAP - FOOT - SILL);   // posts
        fbox(0, y0, ZCAP_U - CAP, L, P, CAP);                            // cap
        // plank backing on the hill face, with board joints
        difference() {
            fbox(0, y0 - BACKING, FOOT, L, BACKING, ZCAP_U - FOOT);
            for (z = [FOOT + 1 : 1 : ZCAP_U - 0.5]) fbox(-1, y0 - BACKING - 0.1, z, L + 2, th(0.6 * IN, 0.25) + 0.1, th(0.6 * IN, 0.25));
        }
        // one diagonal per bay, against the backing between the posts
        zb = FOOT + SILL; zt = ZCAP_U - CAP;
        for (i = [0:BAYS - 1]) {
            xa = i * BENT; xb = (i + 1) * BENT;
            x0 = i < 1 ? max(xa, 0) : bx(i - 1) + P / 2;
            intersection() {
                fbox(i * BENT, y0, zb, BENT, DIAG, zt - zb);
                hull() {
                    translate([ft(xa), ft(y0), ft(i % 2 == 0 ? zb : zt - DIAG * 1.4)]) cube([ft(DIAG * 1.4), ft(DIAG), ft(DIAG * 1.4)]);
                    translate([ft(xb - DIAG * 1.4), ft(y0), ft(i % 2 == 0 ? zt - DIAG * 1.4 : zb)]) cube([ft(DIAG * 1.4), ft(DIAG), ft(DIAG * 1.4)]);
                }
            }
        }
    }
}

// ---------------- lake-side (downhill) wall ----------------
module downhill() {
    y0 = YD - P / 2;
    paint("foundation") for (i = [0:BAYS - 1]) fbox(bx(i) - 1, y0 - 0.5, 0, 2, P + 1, FOOT);
    paint("timber") {
        fbox(0, y0, FOOT, L, P, SILL);
        for (i = [0:BAYS - 1]) fbox(bx(i) - P / 2, y0, FOOT + SILL, P, P, ZCAP_D - CAP - FOOT - SILL);
        fbox(0, y0, ZCAP_D - CAP, L, P, CAP);
        fbox(0, y0 - GUARD[0], 3, L, GUARD[0], GUARD[1]);                 // guard timber, inside
        fbox(0, y0 - GUARD[0], 11, L, GUARD[0], GUARD[1]);                // girt, inside
    }
}

// ---------------- roof, built flat: x along the track, -y up the slope ----------------
RUN = (YD + EAVE + YU + BACK) / cos(ANG);
module roof_flat() {
    paint("timber") for (i = [0:BAYS - 1]) translate([ft(bx(i) - BEAM_W / 2), -ft(RUN), 0]) cube([ft(BEAM_W), ft(RUN), ft(BEAM_D)]);
    paint("roof") difference() {
        translate([0, -ft(RUN), ft(BEAM_D)]) cube([ft(L), ft(RUN), ft(PLANK)]);
        for (y = [1 : 1 : RUN - 0.5])        // plank joints on the underside, along the track
            translate([-1, -ft(y) - ft(th(0.5 * IN, 0.25)) / 2, ft(BEAM_D) - 0.01]) cube([ft(L) + 2, ft(th(0.5 * IN, 0.25)), ft(th(0.5 * IN, 0.25)) + 0.01]);
    }
}
module roof_in_place() {
    translate([0, ft(YD + EAVE), ft(zroof(YD + EAVE))]) rotate([-ANG, 0, 0]) roof_flat();
}

// ---------------- raking struts (lake side) and knee braces ----------------
SP = [YD + 6, 0];  SQ = [YD + P / 2 + STRUT / 2, 13];          // strut foot and head (y, z)
KD = [[YD - P / 2 - KNEE / 2, ZCAP_D - CAP - 4], [YD - 4, zroof(YD - 4) - KNEE / 2]];
KU = [[-YU + P / 2 + KNEE / 2, ZCAP_U - CAP - 4], [-YU + 4, zroof(-YU + 4) - KNEE / 2]];
module braces_in_place() {
    paint("timber") for (i = [0:BAYS - 1]) {
        if (i % 2 == 0) bar([bx(i), SP[0], SP[1] + STRUT / 2], [bx(i), SQ[0], SQ[1]], STRUT, STRUT);
        bar([bx(i), KD[0][0], KD[0][1]], [0, KD[1][0], KD[1][1]], KNEE, KNEE);
        bar([bx(i), KU[0][0], KU[0][1]], [0, KU[1][0], KU[1][1]], KNEE, KNEE);
    }
    paint("foundation") for (i = [0:BAYS - 1]) if (i % 2 == 0) fbox(bx(i) - 1, SP[0] - 1, 0, 2, 2, 0.5);
}
// flat copies for printing: each brace lying in the x-y plane
module braces_flat() {
    n_s = ceil(BAYS / 2);
    ls = norm([SQ[0] - SP[0], SQ[1] - SP[1]]);
    lk = norm(KD[1] - KD[0]);
    paint("timber") {
        for (i = [0:n_s - 1]) translate([0, ft(i * (STRUT + 1)), 0]) cube([ft(ls), ft(STRUT), ft(STRUT)]);
        for (i = [0:2 * BAYS - 1]) translate([ft(ls + 2), ft(i * (KNEE + 0.8)), 0]) cube([ft(lk), ft(KNEE), ft(KNEE)]);
    }
}

// ---------------- display only: catenary, track, hill ----------------
module wire() paint("iron") {
    d = th(0.5 * IN, 0.6);
    translate([0, -ft(d) / 2, ft(WIREZ)]) cube([ft(L), ft(d), ft(d)]);                     // contact wire
    for (i = [0:BAYS - 1]) if (i % 2 == 1)
        translate([ft(bx(i)) - ft(d) / 2, -ft(d) / 2, ft(WIREZ)]) cube([ft(d), ft(d), ft(zroof(0) - WIREZ)]);  // hangers
}
module track() {
    paint("ballast") hull() { fbox(0, -6.5, -1.6, L, 13, 0.1); fbox(0, -5, -0.6, L, 10, 0.1); }
    paint("ties") for (x = [0.5 : 1.75 : L - 0.4]) fbox(x, -4.25, -0.6, 0.6, 8.5, 0.6);
    paint("rail") for (s = [-1, 1]) fbox(0, s * 2.35 - 0.12, 0, L, 0.24, 0.6);
}
module hill() paint("hill") {
    yb = -YU - P / 2 - BACKING;
    hull() {
        fbox(0, yb - 0.01, -1.6, L, 0.01, ZCAP_U + 1.6 + 0.5);
        fbox(0, yb - 30, -1.6, L, 0.01, ZCAP_U + 1.6 + 0.5 + 30 * SLOPE * 1.5);
        fbox(0, yb - 30, -1.6, L, 30, 0.01);
    }
}

// ---------------- parts ----------------
if (PART == "all") {
    uphill(); downhill(); roof_in_place(); braces_in_place();
    if (WIRE) wire();
    if (TRACK) track();
    if (HILL) hill();
}
else if (PART == "uphill")   translate([0, 0, ft(YU + P / 2 + BACKING + 0.5)]) rotate([90, 0, 0]) translate([0, 0, 0]) uphill();
else if (PART == "downhill") translate([0, 0, ft(YD + P / 2 + 0.5)]) rotate([-90, 0, 0]) downhill();
else if (PART == "roof")     translate([0, 0, ft(BEAM_D + PLANK)]) rotate([180, 0, 0]) roof_flat();
else if (PART == "braces")   braces_flat();
