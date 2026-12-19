// =====================================================================
//  MILWAUKEE ROAD - EASTON, WASH. LINE-SIDE TELEPHONE SHACK
//  Coast Division, milepost 2097.2, about 11.6 miles west of South Cle Elum.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL. One file for HO, O and G.
//
//  KNOWN (milwelectric.org / Cascade Rail Foundation reports, Oct 2008 and May 2009;
//         photos in RSW/reference/Stations/Easton Telephone Shack)
//   - Small one-room wood shack, gable roof with the ridge along the LONG side, roll roofing,
//     narrow eaves with a plain fascia, lap (clapboard) siding with corner boards.
//   - Hinged door in one long side, wide flat trim boards each side of it; a plank deck
//     ("front porch") along that side; the shack sits on railroad crossties.
//   - A 4-light (2 x 2) sash in each gable end, set off-centre away from the door side
//     (front end: 2009 photos; rear end: 2008 moving photo, then boarded up).
//   - EASTON name board (white, black block letters) across the front gable, copied in 2009
//     from the original Easton station sign.
//   - Colour: grey, matched in 2009 to original paint found under the trim.
//   - Saved by Dave Sprau, stored near Selleck, given to the Cascade Rail Foundation, moved
//     6-7 Oct 2008 to the old main line (now the Palouse to Cascades / John Wayne trail) at the
//     west end of South Cle Elum yard; restored by Roger Sackett, finished April 2009.
//  ESTIMATE (no drawing found; MPL has no line-side telephone shack plan, Dec 2026)
//   - ALL sizes are scaled from the 2009 photos using ~5 in siding courses:
//     body 6'-0" x 8'-0", walls 7'-6" from sill to eave, roof 5/12, eave 4 in, rake 3 in,
//     door 2'-4" x 6'-6" and its place, window 1'-10" x 2'-4", sign 5'-11" x 1'-3",
//     porch 2'-6" deep, three crossties, the exact grey.
//   - The rear long wall is shown blank (no photo of it).
//
//  x along the long side (x = 0 = front/sign end), y = 0 door side (porch side), feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_door", "wall_back", "end_front", "end_rear", "roof" (2 halves), "base",
//    "porch", "door", "sashes" (2), "sign", "kit" (every part on one plate).
//  PAINT: "" = all colours; a paint name = only that paint (used by the Blender script).
// =====================================================================
SCALE = 87;
PART  = "all";
PAINT = "";
LETTERS = 1;        // 1 = raised letters on the sign; 0 = plain board for a decal

COLS = [["walls", "#8D969C"], ["trim", "#7C858B"], ["roof", "#55585A"], ["sign", "#EFEEE8"],
        ["letters", "#1A1A1A"], ["glass", "#BFD6E0"], ["sash", "#7C858B"], ["doors", "#858E94"],
        ["iron", "#2B2B2B"], ["deck", "#868C90"], ["ties", "#4A3A2C"], ["floor", "#6E6A62"]];
function col(n) = [for (c = COLS) if (c[0] == n) c[1]][0];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "") color(col(n), n == "glass" ? GLASS_ALPHA : 1) children(); else if (PAINT == n) children(); }
module FT() scale(304.8 / SCALE) children();
function ft(v) = v * 304.8 / SCALE;

// ---- sizes, feet -------------------------------------------------------------------------
L = 8;  W = 6;  T = 4/12;            // body length, width, wall core thickness
ZB = 0.58;                           // wall bottom = top of the crossties
H  = 7.5;  PH = ZB + H;              // wall height, top of plate
R  = 5/12;  A = atan(R);             // roof pitch
OV = 0.33;  RK = 0.25;  RT = 0.3;    // eave overhang, rake overhang, roof thickness (with roll roofing)
FL = 0.75;                           // floor / porch deck top
E  = 5/12;  LAP = 0.06;              // siding exposure, siding butt thickness
CB = 0.33;  CBT = 0.07;              // corner board width, thickness
DW = 2.33; DH = 6.5; DX = 5.0;       // door width, height, centre x (door side)
WW = 1.83; WH = 2.33; WS = 4.22 - ZB; // window width, height, sill (above wall bottom)
WOFF = 0.45;                         // window centre off the gable centre, away from the door side
SW = 5.92; SH = 1.25; SZ = 6.85;     // sign width, height, bottom (z)
PD = 2.5;  PX0 = 0; PX1 = L + 0.5;   // porch depth, x extent
TIES = [0.6, L / 2, L - 0.6];  TW = 0.75;  TH = ZB;  TY0 = -PD;  TY1 = W + 0.25;
CAS = 0.3;  CAST = 0.06;             // casing (trim) width and thickness beyond the siding

// ---- wall panel: local x along the wall, y up, z outward; z = 0 inner face ---------------
// rise > 0 makes a gable end (apex at x = len/2). holes: [x0, y0, w, h, kind] kind 0 door 1 window
// ext: corner-board extension beyond each end [left, right]; cbo: corner boards only, past the edge
// (gable ends: covers the long walls' siding and corner boards so the corner closes)
module outline2d(len, h, rise) polygon(rise > 0 ? [[0, 0], [len, 0], [len, h], [len / 2, h + rise], [0, h]]
                                              : [[0, 0], [len, 0], [len, h], [0, h]]);
module panel(len, h, rise = 0, holes = [], ext = [0, 0], cbo = 0) {
    difference() {
        union() {
            paint("walls") {
                linear_extrude(T) outline2d(len, h, rise);
                // lap siding: wedge courses on the outer face, clipped to the outline
                intersection() {
                    translate([0, 0, T]) linear_extrude(LAP + 0.01) outline2d(len, h, rise);
                    translate([0, 0, T]) rotate([90, 0, 90]) linear_extrude(len) siding_yz(h + rise);
                }
            }
            paint("trim") {     // corner boards
                translate([-ext[0] - cbo, 0, T]) cube([CB + ext[0] + cbo, h, LAP + CBT]);
                translate([len - CB, 0, T]) cube([CB + ext[1] + cbo, h, LAP + CBT]);
                if (ext[0] > 0) translate([-ext[0], 0, 0]) cube([ext[0] + 0.02, h, T + 0.02]);
                if (ext[1] > 0) translate([len - 0.02, 0, 0]) cube([ext[1] + 0.02, h, T + 0.02]);
            }
            for (o = holes) paint("trim") translate([o[0] - CAS, o[1] - (o[4] == 1 ? CAS : 0), T])
                difference() {
                    cube([o[2] + 2 * CAS, o[3] + CAS + (o[4] == 1 ? CAS : 0), LAP + CAST]);
                    translate([CAS, o[4] == 1 ? CAS : -0.01, -1]) cube([o[2], o[3], 3]);
                }
        }
        for (o = holes) translate([o[0], o[1], -1]) cube([o[2], o[3], 3]);
    }
}
// siding courses drawn in the (y, z) plane of the panel: u = y up, v = z out
module siding_yz(h) let(n = ceil(h / E))
    polygon(concat([[0, 0]], [for (i = [0 : n - 1]) each [[i * E, LAP], [(i + 1) * E - 0.001, 0.01]]],
                   [[n * E, 0]]));

// ---- window sash (in the opening, set back), glass for the assembled model ----------------
module sash(glass = true) {
    f = 0.17; m = 0.08; d = 0.12;
    paint("sash") difference() {
        cube([WW, WH, d]);
        for (i = [0, 1], j = [0, 1])
            translate([f + i * ((WW - 2 * f - m) / 2 + m), f + j * ((WH - 2 * f - m) / 2 + m), -1])
                cube([(WW - 2 * f - m) / 2, (WH - 2 * f - m) / 2, 3]);
    }
    if (glass) paint("glass") translate([0.05, 0.05, 0.04]) cube([WW - 0.1, WH - 0.1, 0.02]);
}
// ---- door: plain boarded slab with horizontal joints and a knob --------------------------
module door_slab() {
    d = 0.15;
    paint("doors") difference() {
        cube([DW - 0.04, DH - 0.03, d]);
        for (y = [E : E : DH - 0.2]) translate([-1, y, d - 0.02]) cube([DW + 2, 0.03, 1]);
    }
    paint("iron") translate([DW - 0.35, 3.0, d]) cylinder(d = 0.18, h = 0.15, $fn = 12);
}
// ---- name board ---------------------------------------------------------------------------
module sign() {
    paint("sign") difference() {
        cube([SW, SH, 0.15]);
        translate([0.05, 0.05, 0.13]) cube([SW - 0.1, SH - 0.1, 1]);   // shallow raised border
    }
    if (LETTERS) paint("letters") translate([SW / 2, SH / 2, 0.12])
        linear_extrude(0.06) text("EASTON", size = 0.72, font = "Liberation Sans:style=Bold",
                                  halign = "center", valign = "center", spacing = 1.08);
}
// ---- roof half in the (y, z) plane: u = y, v = z (door-side half) -------------------------
RTV = RT / cos(A);
module roof2d() polygon([[-OV, PH - R * OV], [W / 2, PH + R * W / 2], [W / 2, PH + R * W / 2 + RTV],
                         [-OV, PH - R * OV + RTV]]);
module roof_half() paint("roof") translate([-RK, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2 * RK) roof2d();

// ---- parts in place -----------------------------------------------------------------------
DOORH  = [DX - DW / 2, FL - ZB, DW, DH, 0];
WIN_F  = [W / 2 - WW / 2 - WOFF, WS, WW, WH, 1];   // front gable: local x 0 = back side
// rear gable: local x 0 = door side
WIN_R2 = [W / 2 - WW / 2 + WOFF, WS, WW, WH, 1];
module wall_door() panel(L - 2 * T, H, 0, [[DOORH[0] - T, DOORH[1], DW, DH, 0]], [T, T]);
module wall_back() panel(L - 2 * T, H, 0, [], [T, T]);
module end_front() panel(W, H, R * W / 2, [WIN_F], cbo = LAP + CBT);
module end_rear()  panel(W, H, R * W / 2, [WIN_R2], cbo = LAP + CBT);

module base() {
    for (x = TIES) paint("ties") translate([x - TW / 2, TY0, 0]) cube([TW, TY1 - TY0, TH]);
    paint("floor") translate([T, T, ZB]) cube([L - 2 * T, W - 2 * T, FL - ZB]);
}
module porch() paint("deck") {
    n = floor((PX1 - PX0) / 0.5);
    for (i = [0 : n - 1]) translate([PX0 + i * (PX1 - PX0) / n + 0.02, -PD, ZB])
        cube([(PX1 - PX0) / n - 0.04, PD - 0.02, FL - ZB]);
}
module assembled() {
    base();
    porch();
    translate([T, T, ZB]) rotate([90, 0, 0]) wall_door();
    translate([L - T, W - T, ZB]) rotate([90, 0, 180]) wall_back();
    translate([T, W, ZB]) rotate([90, 0, -90]) end_front();
    translate([L - T, 0, ZB]) rotate([90, 0, 90]) end_rear();
    // door and sashes set back in their openings
    translate([DX - DW / 2 + 0.02, 0.15, FL]) rotate([90, 0, 0]) door_slab();
    translate([0.12, W - (W / 2 - WW / 2 - WOFF), ZB + WS]) rotate([90, 0, -90]) sash();
    translate([L - 0.12, W / 2 - WW / 2 + WOFF, ZB + WS]) rotate([90, 0, 90]) sash();
    // sign on the front gable, over the siding
    translate([-(LAP + 0.02), W / 2 + SW / 2, SZ]) rotate([90, 0, -90]) sign();
    roof_half();
    translate([0, W, 0]) mirror([0, 1, 0]) roof_half();
}

// ---- kit: every part laid flat, outer face up ---------------------------------------------
// roof half flat on the bed: x = length, y = slope run, z = thickness
module roof_flat_xy() paint("roof") linear_extrude(RT) {
    run = (W / 2 + OV) / cos(A);
    polygon([[0, 0], [L + 2 * RK, 0], [L + 2 * RK, run + RT * tan(A)], [0, run + RT * tan(A)]]);
}
module kitpart(p) {
    if (p == "wall_door") wall_door();
    if (p == "wall_back") wall_back();
    if (p == "end_front") end_front();
    if (p == "end_rear")  end_rear();
    if (p == "roof") for (i = [0, 1]) translate([0, i * (W / 2 + OV + 0.8), 0]) roof_flat_xy();
    if (p == "base") base();
    if (p == "porch") translate([0, PD, -ZB]) porch();
    if (p == "door") door_slab();
    if (p == "sashes") for (i = [0, 1]) translate([i * (WW + 0.5), 0, 0]) sash(false);
    if (p == "sign") sign();
}
KIT = [["wall_door", [0.5, 0]], ["wall_back", [0.5, 8.6]], ["end_front", [9, 0]], ["end_rear", [9, 10.5]],
       ["roof", [16, 0]], ["base", [0.5, 19.5]], ["porch", [9.5, 20]], ["door", [16, 8.5]],
       ["sashes", [16, 16]], ["sign", [16, 19.5]]];
module kit() FT() for (k = KIT) translate([k[1][0], k[1][1], 0]) kitpart(k[0]);

if (PART == "all") FT() assembled();
else if (PART == "kit") kit();
else FT() kitpart(PART);
echo(str("Easton telephone shack at 1:", SCALE, ": body ", round(ft(L) * 10) / 10, " x ", round(ft(W) * 10) / 10,
         " mm, ridge ", round(ft(PH + R * W / 2 + RTV) * 10) / 10, " mm above grade"));
