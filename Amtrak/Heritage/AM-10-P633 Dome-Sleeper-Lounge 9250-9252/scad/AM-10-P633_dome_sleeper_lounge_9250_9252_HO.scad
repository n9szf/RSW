// RSW stand-alone kit, HO scale - made by make_amtrak_kit.py from AM-10-P633_dome_sleeper_lounge_9250_9252.scad
// Edit the design file, not this one.
// =====================================================================
// RSW  AM-10-P633  Amtrak Dome-Sleeper-Lounge 9250-9252   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Heritage\AM-10-P633 Dome-Sleeper-Lounge 9250-9252\scad
//
// Prototype: Amtrak heritage dome-sleeper-lounge 9250-9252, former BNG 375-378.
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Sources: Amtrak CMO-117 p.633 (full-size diagram), openings and dome measured from the scan (automatic).
// Dome cross-section and the generic heritage body are ESTIMATE.
// =====================================================================

// car size and domes: set before the shell is included (OpenSCAD reads top-level values in order)
CAR_DOMES = [
    [19.9, 45.73, 16.54,   // x0 set by hand: the scan merged the dome with the streamlined end
     [[22.88, 1.04, 13.79, 15.56], [25.27, 2.26, 13.72, 15.01], [25.27, 2.26, 15.38, 15.93], [28.39, 2.39, 13.66, 14.95], [28.39, 2.39, 15.38, 15.93], [31.51, 2.39, 13.66, 14.95], [31.51, 2.39, 15.38, 15.87], [34.63, 2.26, 13.72, 14.95], [34.63, 2.26, 15.31, 15.93], [37.87, 2.51, 15.38, 15.87], [37.9, 2.57, 13.72, 14.95], [41.11, 2.39, 13.72, 14.89], [41.11, 2.39, 15.19, 15.93], [43.71, 1.22, 13.72, 15.68]]]];   // [x0, x1, top, panes[x, w, z0, z1]] ft
CAR_L_BODY = 83.26;   // CMO-117 p.633, measured on the drawing
CAR_TRUCK_CTR = 59.94;
// ---- begin ../../../common/amtrak_common.scad ----
// =====================================================================
// Rib Side Works - Amtrak shared library  (AM-00, 1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\amtrak_common.scad
//
// Shared code for every Amtrak car kit (AM-01 .. AM-10).
// Kits must stay stand-alone single files: at release, paste this file's
// text into the kit (as scad_common.py does for the MILW fleet) instead
// of using include<>. While designing, include<> is fine.
//
// Decisions (Tom, 1 Dec 2026):
//   - Amtrak cars live in their own folder: export\Passenger cars\Amtrak
//   - Default paint: Phase VII
//   - Printer: Bambu P1S (256 x 256 x 256 mm). Every scale is cut into
//     sections that fit the bed (section_plan): an 85 ft car is about
//     G 4-5 pieces, O 3 pieces, HO 2 pieces. Joints snap to window piers.
//
// Anything marked ESTIMATE is a best guess until a drawing or photo says
// otherwise.
// =====================================================================

// ---------- scale ----------------------------------------------------
// SCALE is set by the kit: "G" (1:29), "O" (1:48), "HO" (1:87)
function scale_ratio(s) = s == "G" ? 29 : s == "O" ? 48 : 87;
function ft(x, s)   = x * 304.8 / scale_ratio(s);   // prototype feet -> mm
function inch(x, s) = x * 25.4  / scale_ratio(s);   // prototype inches -> mm

// ---------- printer bed (Bambu P1S) ----------------------------------
BED_X = 256; BED_Y = 256; BED_Z = 256;
BED_MARGIN = 10;                       // keep clear of the bed edge
function bed_usable() = BED_X - 2 * BED_MARGIN;          // 236 mm
// a long thin part laid corner to corner
function fits_diagonal(len, w) = (len + w) / sqrt(2) <= bed_usable();

// number of sections a body of length L (mm) needs on the P1S
function sections_needed(L) = ceil(L / bed_usable());

// Split points: start from an even split, then move each joint to the
// nearest window pier (pier list in mm from the A end) so the cut never
// goes through a window. piers = [] keeps the even split.
function _nearest(x, list) =
    len(list) == 0 ? x :
    let(d = [for (p = list) abs(p - x)], m = min(d))
    [for (i = [0:len(list)-1]) if (d[i] == m) list[i]][0];
function section_joints(L, n, piers = []) =
    [for (i = [1:n-1]) _nearest(L * i / n, piers)];
function _longest(L, j) = max([for (i = [0:len(j)]) (i == len(j) ? L : j[i]) - (i == 0 ? 0 : j[i-1])]);
// Joints for the P1S: fewest sections whose pieces all fit the bed after
// snapping to piers. Use this one in kits.
function section_plan(L, piers = [], n = 0) =
    let(nn = n == 0 ? sections_needed(L) : n,
        j = section_joints(L, nn, piers))
    (_longest(L, j) <= bed_usable() || nn > 12) ? j : section_plan(L, piers, nn + 1);

// Keep only section i (0 based) of a body that runs along X from 0 to L.
// joints = section_joints(...). Body must be centred on Y = 0, Z >= 0.
module keep_section(i, joints, L, big = 2000) {
    x0 = i == 0 ? -big : joints[i-1];
    x1 = i == len(joints) ? L + big : joints[i];
    intersection() {
        children();
        translate([x0, -big/2, -big/2]) cube([x1 - x0, big, big]);
    }
}

// Alignment pin holes on a joint face (cut them from both sections; print
// two pins from PIN_D filament or 1.75 mm brass rod in HO).
// y_list / z_list: where on the joint face the pins go.
PIN_D_BY_SCALE = [["G", 3.0], ["O", 2.0], ["HO", 1.8]];
function pin_d(s) = [for (p = PIN_D_BY_SCALE) if (p[0] == s) p[1]][0];
module joint_pin_holes(x, y_list, z_list, s, depth = 8) {
    for (y = y_list, z = z_list)
        translate([x, y, z]) rotate([0, 90, 0])
            cylinder(d = pin_d(s) + 0.2, h = 2 * depth, center = true, $fn = 24);
}

// ---------- fluted stainless side ------------------------------------
// Budd-style fluting (Amfleet, Viewliner, Heritage cars). Horizon cars are
// aluminium with flat sides: use FLUTES = false.
// ESTIMATE: flute pitch 2 in, depth 0.25 in, flat width 1 in.
FLUTE_PITCH_IN = 2.0;
FLUTE_DEPTH_IN = 0.25;
FLUTE_FLAT_IN  = 1.0;
MIN_FEATURE_MM = 0.25;   // smallest raised detail a 0.4 mm nozzle shows
// Flutes are skipped in a scale where they would be too fine to print.
function flutes_printable(s) = inch(FLUTE_DEPTH_IN, s) >= MIN_FEATURE_MM * 0.6;

// A panel of horizontal flutes, length L (mm, along X), height H (mm, Z).
// Raised ribs stand out by the flute depth on the +Y face.
module fluted_panel(L, H, s, flutes = true) {
    p = inch(FLUTE_PITCH_IN, s);
    d = max(inch(FLUTE_DEPTH_IN, s), MIN_FEATURE_MM);
    w = inch(FLUTE_FLAT_IN, s);
    if (flutes && flutes_printable(s)) {
        n = floor(H / p);
        for (k = [0 : n - 1])
            translate([0, 0, k * p + (p - w) / 2]) cube([L, d, w]);
    }
}

// ---------- coupler pad (Kadee) --------------------------------------
// Box pad under the end sill with a screw hole. ESTIMATE sizes per scale:
//   G  : Kadee #1 G-scale (pad 16 x 12, M2.5 screw)
//   O  : Kadee #740/#805 (pad 10 x 8, 2-56 screw)
//   HO : Kadee #5 / #148 box (pad 7 x 6, 2-56 screw)
KADEE = [["G", [16, 12, 4.0, 2.2]], ["O", [10, 8, 3.0, 1.8]], ["HO", [7, 6, 2.0, 1.8]]];
function kadee(s) = [for (k = KADEE) if (k[0] == s) k[1]][0];
module coupler_pad(s) {
    k = kadee(s);
    difference() {
        translate([-k[0]/2, -k[1]/2, -k[2]]) cube([k[0], k[1], k[2]]);
        cylinder(d = k[3], h = 3 * k[2], center = true, $fn = 20);
    }
}

// ---------- paint phases ---------------------------------------------
// Colours are for OpenSCAD preview and the Blender material step
// (same table in amtrak_phases.json). Hex values are ESTIMATES until
// matched to photos.
// [name, body, band_top, band_mid, band_bottom, note]
PHASES = [
  ["RAINBOW", "#B0B4B8", "#B0B4B8", "#B0B4B8", "#B0B4B8", "predecessor paint - set per car (MILW orange/maroon, UP yellow/grey)"],
  ["I",   "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "1972: red/blue window band, inverted-arrow logo"],
  ["II",  "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "1975: wide red over wide blue, no arrow"],
  ["III", "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "about 1979: three equal red/white/blue stripes"],
  ["IIIB","#B0B4B8", "#A6192E", "#FFFFFF", "#1F3D7A", "2013 on: Viewliner II variant of Phase III"],
  ["IV",  "#B0B4B8", "#A6192E", "#1F3D7A", "#A6192E", "1993: thick deep blue with two thin red stripes"],
  ["VI",  "#B0B4B8", "#A6192E", "#1F3D7A", "#A6192E", "2002 on (IVb): Phase IV stripes, new logo"],
  ["VII", "#B0B4B8", "#14213D", "#FFFFFF", "#C8102E", "2022 on: midnight blue and red separated by white arcs; door accent colour by class"],
  ["MIDWEST", "#E6E8EA", "#C8102E", "#C8102E", "#C8102E", "Amtrak Midwest Venture: white body, red lower stripe, midnight blue end blocks with dot fade (blocks not modelled)"]
];
// Phase VII door accent colours by class (ESTIMATE hex)
CLASS_ACCENT = [["COACH", "#2E9E4F"], ["BUSINESS", "#6CB4E4"], ["FIRST", "#C8102E"]];

function phase_row(name) = [for (p = PHASES) if (p[0] == name) p][0];
function phase_body(name) = phase_row(name)[1];
function phase_bands(name) = [phase_row(name)[2], phase_row(name)[3], phase_row(name)[4]];
function class_accent(c) = [for (a = CLASS_ACCENT) if (a[0] == c) a[1]][0];

// Paints a window band in preview: three stripes of equal height between
// z0 and z1 on the +Y face. (For printing, colour comes from the AMS or
// paint; this is a preview / Blender guide only.)
module phase_band(L, z0, z1, phase, y = 0, t = 0.05) {
    b = phase_bands(phase);
    h = (z1 - z0) / 3;
    for (k = [0:2])
        color(b[2 - k]) translate([0, y, z0 + k * h]) cube([L, t, h]);
}

// ---------- print report ---------------------------------------------
module amtrak_print_report(name, L_mm, W_mm, H_mm, s, diag_ok = true, joints = undef) {
    n = joints == undef ? sections_needed(L_mm) : len(joints) + 1;
    echo(str("RSW Amtrak | ", name, " | ", s, " 1:", scale_ratio(s),
             " | body ", round(L_mm), " x ", round(W_mm), " x ", round(H_mm), " mm",
             " | P1S sections: ", n,
             (s == "HO" && diag_ok && fits_diagonal(L_mm, W_mm)) ? " (or 1 piece diagonal)" : "",
             H_mm > BED_Z ? " | WARNING: taller than the bed" : ""));
}

// ---- Diaphragm and faceplate: Amtrak D-00-2031 Rev I (Spec 332 Rev 4) ----
// Common to Amfleet, Viewliner I/II, Horizon, Superliner. Read from the drawing 12/01/26 (TDQ-AM-32).
// Faceplate 45.00 w x 89.62 h; opening 38.63 x 75.63 (6.25 top border, 7.75 below opening).
// Bottom of opening = top of walkplate. Walkplate 34.25 wide. Faceplate 10.00 +/-.25 out from the
// inner mounting plate uncoupled, 8.19 coupled. Inner mounting plate 51.88 wide, bolts 8 x 8.00 = 64.00.
// TS 1139 6.7: foot plate 53 +/-0.5 in ATOR (single level); faceplate ~2 in beyond coupler pulling face.
// Thickness of faceplate/covering not dimensioned: ESTIMATE.
DIA_FP_W = 45.00;  DIA_FP_H = 89.62;
DIA_OPEN_W = 38.63; DIA_OPEN_H = 75.63; DIA_OPEN_BOT = 7.75;
DIA_WALK_W = 34.25; DIA_WALK_SL = 53.0;          // single-level foot plate, in ATOR
DIA_WALK_BL = 104.5;   // bi-level: end door on the upper floor, PRIIA 305-001 1.4.3.1 (new car; ESTIMATE for Superliner I/II)
function dia_walk_z(bilevel = false) = bilevel ? DIA_WALK_BL : DIA_WALK_SL;
DIA_OUT_UNCPL = 10.00; DIA_OUT_CPL = 8.19;
DIA_MTG_W = 51.88;
DIA_FP_T = 1.0;    // ESTIMATE
DIA_WALL = 2.0;    // ESTIMATE, bellows wall for printing
// Local frame: x out from the end sheet (x=0), y across the car (centred), z above top of rail.
module amtrak_diaphragm(s, walk_z = DIA_WALK_SL, coupled = false, walkplate = true) {
    out = coupled ? DIA_OUT_CPL : DIA_OUT_UNCPL;
    z0 = walk_z - DIA_OPEN_BOT;                 // bottom of faceplate
    // faceplate frame
    translate([inch(out - DIA_FP_T, s), -inch(DIA_FP_W / 2, s), inch(z0, s)])
        difference() {
            cube([inch(DIA_FP_T, s), inch(DIA_FP_W, s), inch(DIA_FP_H, s)]);
            translate([-1, inch((DIA_FP_W - DIA_OPEN_W) / 2, s), inch(DIA_OPEN_BOT, s)])
                cube([inch(DIA_FP_T, s) + 2, inch(DIA_OPEN_W, s), inch(DIA_OPEN_H, s)]);
        }
    // flexible covering (plain hollow box; real part is a black neoprene bellows)
    translate([0, -inch(DIA_FP_W / 2, s), inch(z0, s)])
        difference() {
            cube([inch(out - DIA_FP_T, s), inch(DIA_FP_W, s), inch(DIA_FP_H, s)]);
            translate([-1, inch(DIA_WALL, s), inch(DIA_WALL, s)])
                cube([inch(out, s) + 2, inch(DIA_FP_W - 2 * DIA_WALL, s), inch(DIA_FP_H - 2 * DIA_WALL, s)]);
        }
    // walkplate, top at walk_z
    if (walkplate)
        translate([0, -inch(DIA_WALK_W / 2, s), inch(walk_z - 0.5, s)])
            cube([inch(out, s), inch(DIA_WALK_W, s), inch(0.5, s)]);
}

// ---- end ../../../common/amtrak_common.scad ----
SG_FAM = "heritage";
// ---- begin ../../../common/single_level_shell.scad ----
// =====================================================================
// Rib Side Works - Amtrak single-level shared body  (5 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\single_level_shell.scad
// Used by the Amfleet (AM-01/02), Horizon (AM-06), Viewliner (AM-07/08)
// and Heritage (AM-10) kits. Needs amtrak_common.scad first.
//
// Coordinates as the Superliner shell: X from the A end, Y across,
// Z up from top of rail.  Set SG_FAM before using: "amfleet", "horizon",
// "viewliner" or "heritage".
//
// KNOWN: 85 ft 0 in nominal car, 59 ft 6 in truck centres, outline per
//   Amtrak D 05-1355 Rev E (in hand); floor 51 in above rail for Amfleet,
//   Viewliner, Horizon (FRA ADA platform guidance); coupler 34.5 in ATOR
//   (TS 1139). Amfleet 10 ft 6 in wide, 12 ft 8 in high; Viewliner 14 ft
//   high (Station Program and Planning Guide).
// ESTIMATE: body length over end sills, cross-section curves, side sill
//   height, window heights. Each value is marked.
// =====================================================================

SG_L_BODY  = is_undef(CAR_L_BODY) ? 83 + 6/12 : CAR_L_BODY;    // ESTIMATE body over end sills (85 ft 4 in over couplers)
SG_TRUCK_CTR = is_undef(CAR_TRUCK_CTR) ? 59 + 6/12 : CAR_TRUCK_CTR;    // KNOWN for Amfleet, Horizon, Viewliner; heritage cars set CAR_TRUCK_CTR
SG_FLOOR   = 51/12;          // KNOWN floor 51 in above rail (FRA)
SG_CLEAR_MARGIN_IN = 0.5;
// ---- begin amtrak_clearance_single_level.scad ----
// =====================================================================
// Rib Side Works - Amtrak single-level clearance outline (1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\amtrak_clearance_single_level.scad
//
// SOURCE (full-size, Amtrak): Drawing D 05-1355 Rev E "Clearance Diagram",
// sheet 1 "Static Outline", revised 03/15/06 (Amtrak FOIA, 2025 Single
// Level Fleet Replacement RFP, Exhibit E-9). Copy in RSW\reference\Amtrak.
//
// Notes on the drawing: the static outline is the maximum static size of
// a vehicle; it applies to a vehicle up to 85 ft 0 in long with truck
// centres of 59 ft 6 in, on tangent and superelevated track. Sheet 2 is
// the dynamic outline, sheet 3 the lower-corner detail.
//
// Use: every single-level Amtrak car (Amfleet, Viewliner, Horizon,
// Venture, Heritage in Amtrak service) must fit inside this outline.
// Not for Superliners (bi-level outline, PRIIA 305-801).
// =====================================================================

// Corner points, one side: [half-width from track centre, height above
// top of rail], both in inches, read from the hexagon callouts on
// sheet 1, from the roof down.
SL_CLEARANCE_IN = [
    [30, 176],      // 2'-6"  x 14'-8"   roof flat
    [48, 164],      // 4'-0"  x 13'-8"
    [63, 150],      // 5'-3"  x 12'-6"   full width 10'-6"
    [63, 52],       // 5'-3"  x 4'-4"
    [60, 52],       // 5'-0"  x 4'-4"
    [60, 24],       // 5'-0"  x 2'-0"
    [58, 18],       // 4'-10" x 1'-6"
    [58, 13],       // 4'-10" x 1'-1"
    [52, 13],       // 4'-4"  x 1'-1"
    [52, 12],       // 4'-4"  x 1'-0"
    [50, 10],       // 4'-2"  x 10"
    [50, 6],        // 4'-2"  x 6"
    [43, 6],        // 3'-7"  x 6"
    [43, 4],        // 3'-7"  x 4"
    [30, 4],        // 2'-6"  x 4"
    [30, 2.75]      // 2'-6"  x 2.75"    lowest point between the rails
];

// Full closed outline (both sides), inches.
function sl_clearance_poly_in() =
    concat([for (p = SL_CLEARANCE_IN) [p[0], p[1]]],
           [for (i = [len(SL_CLEARANCE_IN) - 1 : -1 : 0])
               [-SL_CLEARANCE_IN[i][0], SL_CLEARANCE_IN[i][1]]]);

// 2D outline in model mm for a scale (needs inch() from amtrak_common.scad).
module amtrak_clearance_2d(s) {
    polygon([for (p = sl_clearance_poly_in()) [inch(p[0], s), inch(p[1], s)]]);
}

// Preview aid: a thin red outline frame at x (mm along the car), so a car
// body can be checked by eye. Not printed.
module amtrak_clearance_frame(s, x = 0, t = 0.6) {
    color("red", 0.6) translate([x, 0, 0]) rotate([90, 0, 90])
        linear_extrude(t) difference() {
            offset(delta = 0.6) amtrak_clearance_2d(s);
            amtrak_clearance_2d(s);
        }
}

// ---- end amtrak_clearance_single_level.scad ----

// Half cross-sections, [half-width, height] in feet, from the side sill up
// to the roof centre. ESTIMATE shapes, fitted inside D 05-1355.
SG_PROFILES = [
  ["amfleet",   [[4.70, 3.30], [5.10, 3.80], [5.25, 5.00], [5.25, 7.80], [5.05, 9.60],
                 [4.55, 10.90], [3.70, 11.90], [2.40, 12.45], [0, 12.67]]],      // tube, 12 ft 8 in
  ["horizon",   [[5.00, 3.30], [5.25, 3.70], [5.25, 10.40], [4.85, 11.40],
                 [3.90, 12.15], [2.40, 12.65], [0, 12.85]]],                     // Comet-type, ESTIMATE 12 ft 10 in
  ["viewliner", [[5.00, 3.30], [5.25, 3.70], [5.25, 11.60], [4.95, 12.50],
                 [4.20, 13.30], [3.00, 13.85], [0, 14.00]]],                     // 14 ft 0 in
  ["heritage",  [[4.95, 3.30], [5.04, 3.75], [5.04, 11.25], [4.70, 12.10],
                 [3.70, 13.00], [2.10, 13.42], [0, 13.54]]],                      // MILW 1947 coach: 10 ft 1 in wide, 13 ft 6.5 in (CMO-117 p.277); roof curve ESTIMATE
  ["hilevel",   [[4.95, 3.30], [5.00, 4.00], [5.00, 13.80], [4.60, 14.80], [3.40, 15.35], [0, 15.55]]],   // Santa Fe Hi-Level / CNW bi-level, about 15 ft 6 in (CMO-117); shape ESTIMATE, taller than the single-level clearance
  ["venture",   [[4.80, 3.30], [5.25, 4.30], [5.25, 10.90], [5.05, 12.30],
                 [4.40, 13.25], [3.00, 13.85], [0, 14.00]]]                     // Siemens Venture: 10 ft 6 in wide, 14 ft 0 in high (spec); shape ESTIMATE from end photo of 4015
];
function sg_half(f) = [for (p = SG_PROFILES) if (p[0] == f) p[1]][0];
function sg_H(f) = sg_half(f)[len(sg_half(f)) - 1][1];
function sg_Wmax(f) = 2 * max([for (p = sg_half(f)) p[0]]);
SG_SILL = 3.30;              // ESTIMATE bottom of the side sheets

function sg_L(s) = ft(SG_L_BODY, s);
function sg_W(s, f) = ft(sg_Wmax(f), s);
function sg_wall(s) = s == "G" ? 2.4 : s == "O" ? 2.0 : 1.4;

// Cross-section (Y,Z) solid from z0 up, smoothed, kept inside D 05-1355.
module sg_profile(s, f, z0, inset = 0) {
    h = sg_half(f);
    pts = concat([[0, ft(SG_SILL, s) - 50]], [for (p = h) [ft(p[0], s), ft(p[1], s)]]);
    full = concat(pts, [for (i = [len(pts) - 1 : -1 : 0]) [-pts[i][0], pts[i][1]]]);
    offset(delta = -inset) intersection() {
        offset(r = ft(0.6, s)) offset(delta = -ft(0.6, s)) polygon(full);
        translate([-ft(8, s), z0]) square([ft(16, s), ft(20, s)]);
        if (f == "hilevel") translate([-ft(8, s), -ft(8, s)]) square([ft(16, s), ft(40, s)]);
        else offset(delta = -inch(SG_CLEAR_MARGIN_IN, s)) amtrak_clearance_2d(s);
    }
}

// Window opening through one side. x centre (ft), w width (ft).
module sg_window_cut(s, side, x, w, sill, head, r_in = 4) {
    r = min(inch(r_in, s), ft(w, s) / 2 - 0.01, ft(head - sill, s) / 2 - 0.01);
    xw = ft(w, s); z0 = ft(sill, s); z1 = ft(head, s);
    translate([ft(x, s), side * sg_W(s, SG_FAM) / 2, 0]) rotate([90, 0, 0])
        linear_extrude(6 * sg_wall(s) + 4, center = true)
            hull() for (dx = [-xw/2 + r, xw/2 - r], z = [z0 + r, z1 - r]) translate([dx, z]) circle(r = r, $fn = 20);
}

// Recessed panel: [x_ft, w_ft, z0_ft, z1_ft, side(+1/-1/0), type]
// type 0 plain (door, baggage door), 1 louvre grille, 2 side door with a window.
module sg_panel_cut(s, p) {
    for (side = p[4] == 0 ? [-1, 1] : [p[4]]) {
        x = ft(p[0], s); w = ft(p[1], s); z0 = ft(p[2], s); z1 = ft(p[3], s);
        rec = sg_wall(s) * 0.5; y = side * sg_W(s, SG_FAM) / 2;
        translate([x - w/2, side > 0 ? y - rec : y - 1 - ft(0.3, s), z0]) cube([w, rec + 1 + ft(0.3, s), z1 - z0]);
        if (p[5] == 1 && s != "HO")
            for (z = [z0 + inch(2.5, s) : inch(2.5, s) : z1 - inch(1.25, s)])
                translate([x - w/2 + inch(2, s), side > 0 ? y - rec * 1.6 : y - 1 - ft(0.3, s), z - inch(0.5, s)])
                    cube([w - inch(4, s), rec * 0.6 + 1 + ft(0.3, s), inch(1, s)]);
        if (p[5] == 2)
            sg_window_cut(s, side, p[0], min(p[1] * 0.5, 1.4), p[2] + (p[3] - p[2]) * 0.45, p[3] - 0.6, 3);
    }
}

// ---- domes (heritage dome cars) ----  CAR_DOMES = [[x0_ft, x1_ft, top_ft, [[x_ft, w_ft, z0_ft, z1_ft], ...panes]], ...]
// Dome cross-section ESTIMATE (Budd / Pullman short dome, about 9 ft wide at the base), scaled to the measured top.
SG_DOME_HALF = [[4.60, 12.30], [4.45, 13.60], [3.70, 14.90], [2.30, 15.40], [0, 15.55]];
SG_DOME_RAMP = 3.0;   // ft, sloped dome ends
module sg_dome_xs(s, top, inset = 0) {
    k = (top - 12.3) / (15.55 - 12.3);
    h = [for (p = SG_DOME_HALF) [ft(p[0], s), ft(12.3 + (p[1] - 12.3) * k, s)]];
    full = concat([[0, ft(11.5, s)]], h, [for (i = [len(h) - 1 : -1 : 0]) [-h[i][0], h[i][1]]]);
    offset(delta = -inset) offset(r = ft(0.4, s)) offset(delta = -ft(0.4, s)) polygon(concat([[ft(4.6, s), ft(11.5, s)]], h, [for (i = [len(h) - 1 : -1 : 0]) [-h[i][0], h[i][1]]], [[-ft(4.6, s), ft(11.5, s)]]));
}
module sg_dome(s, d, inset = 0) {
    x0 = ft(d[0], s); x1 = ft(d[1], s); r = ft(SG_DOME_RAMP, s); e = 0.01;
    hull() {
        for (x = [x0 + inset, x1 - inset - e]) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(e) offset(delta = -inset) intersection() {
            sg_dome_xs(s, d[2]); translate([-ft(8, s), 0]) square([ft(16, s), ft(12.8, s)]); }
        for (x = [x0 + r, x1 - r - e]) translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(e) sg_dome_xs(s, d[2], inset);
    }
}
SG_DOMES = is_undef(CAR_DOMES) ? [] : CAR_DOMES;

// The body: WINDOWS = [[x_ft, w_ft, side, sill_ft, head_ft, corner_r_in (optional)], ...]; PANELS as above.
module sg_body(s, WINDOWS, PANELS = []) {
    L = sg_L(s); t = sg_wall(s); f = SG_FAM;
    difference() {
        union() {
            rotate([90, 0, 90]) linear_extrude(L) sg_profile(s, f, ft(SG_SILL, s));
            for (d = SG_DOMES) sg_dome(s, d);
        }
        translate([t, 0, 0]) rotate([90, 0, 90]) linear_extrude(L - 2 * t) sg_profile(s, f, ft(SG_SILL, s) - 1, t);
        for (d = SG_DOMES) {
            sg_dome(s, d, t);
            for (p = d[3]) translate([ft(p[0] - p[1]/2, s), -ft(6, s), ft(p[2], s)]) cube([ft(p[1], s), ft(12, s), ft(p[3] - p[2], s)]);
        }
        for (w = WINDOWS) for (sd = w[2] == 0 ? [-1, 1] : [w[2]]) sg_window_cut(s, sd, w[0], w[1], w[3], w[4], len(w) > 5 ? w[5] : 4);
        for (p = PANELS) sg_panel_cut(s, p);
        // end doors / diaphragm openings (D-00-2031: 38.63 x 75.63 in, bottom at the floor)
        for (x = [-1, L - t - 1]) translate([x, -inch(38.63, s)/2, ft(SG_FLOOR, s)]) cube([t + 2, inch(38.63, s), inch(75.63, s)]);
    }
}

// Floor: a plate at floor level that fits inside the body, with bolster
// bosses and Kadee pads. Prints separately.
SG_FIT = 0.3;
function sg_floor_z0(s) = ft(SG_FLOOR, s) - max(inch(3, s), 1.6);
module sg_floor(s) {
    L = sg_L(s); t = sg_wall(s); th = max(inch(3, s), 1.6); z0 = sg_floor_z0(s);
    tc = (L - ft(SG_TRUCK_CTR, s)) / 2;
    intersection() {
        translate([-1, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2) sg_profile(s, SG_FAM, -ft(5, s), t + SG_FIT);
        difference() {
            union() {
                translate([t + SG_FIT, -ft(6, s), z0]) cube([L - 2 * (t + SG_FIT), ft(12, s), th]);
                for (x = [tc, L - tc]) translate([x, 0, z0 - th]) cylinder(d = ft(1.6, s), h = th, $fn = 32);
            }
            for (x = [tc, L - tc]) translate([x, 0, z0 - 2 * th]) cylinder(d = s == "HO" ? 1.8 : 2.6, h = 4 * th, $fn = 20);
        }
    }
    for (x = [t + SG_FIT + kadee(s)[0]/2 + 1, L - t - SG_FIT - kadee(s)[0]/2 - 1]) translate([x, 0, z0]) coupler_pad(s);
}

module sg_truck_ghost(s) {
    L = sg_L(s); tc = (L - ft(SG_TRUCK_CTR, s)) / 2;
    for (x = [tc, L - tc]) color("#333") translate([x - ft(4.5, s), -ft(4.2, s), 0]) cube([ft(9, s), ft(8.4, s), ft(3.2, s)]);
}

// Section piers clear of every opening (openings = [[x_ft, w_ft], ...]).
function sg_piers(s, openings) =
    [for (xf = [3 : 0.5 : SG_L_BODY - 3])
        if (len([for (o = openings) if (abs(xf - o[0]) < o[1]/2 + 0.25) 1]) == 0) ft(xf, s)];

// Splice band: U inside the body across a joint, with the window strip open.
module sg_splice(s, sill, head, len_mm = 0) {
    t = sg_wall(s); l = len_mm > 0 ? len_mm : max(ft(2, s), 16);
    rotate([90, 0, 90]) linear_extrude(l) difference() {
        sg_profile(s, SG_FAM, ft(SG_FLOOR, s) + ft(0.4, s), t + SG_FIT);
        sg_profile(s, SG_FAM, ft(SG_FLOOR, s), t + SG_FIT + t);
        translate([-ft(8, s), ft(sill, s) - inch(1, s)]) square([ft(16, s), ft(head - sill, s) + inch(2, s)]);
    }
}

// ---- end ../../../common/single_level_shell.scad ----

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "III";
CAR_NUMBER = "9250";
CAR = "AM-10-P633 Dome-Sleeper-Lounge 9250-9252";

// x in feet from the A end; windows [x, w, side (0 both), sill, head]
WINDOWS = [
    [1.69, 2.57, 0, 7.55, 9.2],
    [5.42, 2.94, 0, 7.49, 9.2],
    [9.31, 2.87, 0, 7.49, 9.14],
    [15.45, 4.65, 0, 7.43, 9.14],
    [19.86, 2.08, 0, 7.55, 9.2],
    [30.35, 2.75, 0, 7.49, 8.89],
    [34.69, 2.87, 0, 7.49, 8.89],
    [40.19, 4.1, 0, 7.49, 8.83],
    [47.75, 4.77, 0, 7.43, 9.08],
    [56.19, 3.3, 0, 7.43, 9.08],
    [62.33, 3.12, 0, 7.36, 9.02],
    [67.29, 3.49, 0, 7.36, 9.02],
    [75.85, 1.28, 0, 7.36, 8.95],
    [80.93, 1.77, 0, 8.4, 10.36]];
PANELS = [
    ];
SPLICE_WIN = [7.36, 10.36];
BAND = [10.0, 10.6];   // paint band, ft above rail (ESTIMATE)

OPENINGS = concat([for (w = WINDOWS) [w[0], w[1]]], [for (p = PANELS) [p[0], p[1]]]);
L  = sg_L(SCALE);
J  = section_plan(L, sg_piers(SCALE, OPENINGS));
JF = section_plan(L, [], len(J) + 1);
Z0 = ft(SG_SILL, SCALE);
// for render_amtrak.py
R_L = L; R_W = sg_W(SCALE, SG_FAM); R_H = ft(sg_H(SG_FAM), SCALE); R_ZB = Z0;
R_BAND0 = ft(BAND[0], SCALE); R_BAND1 = ft(BAND[1], SCALE);
module ghost_trucks() sg_truck_ghost(SCALE);

module body()  sg_body(SCALE, WINDOWS, PANELS);
module floor_() sg_floor(SCALE);

amtrak_print_report(str(CAR, " ", CAR_NUMBER), L, R_W, R_H - Z0, SCALE, joints = J);
echo(str("body joints mm: ", [for (j = J) round(j)], "  floor joints mm: ", [for (j = JF) round(j)], "  splice bands: ", len(J)));

if (PART == "all") {
    color("#B0B4B8") body();
    color("#777") floor_();
    ghost_trucks();
    for (sd = [-1, 1]) phase_band(L, R_BAND0, R_BAND1, PHASE, y = sd * (R_W/2 + 0.2) - (sd < 0 ? 0.05 : 0));
}
else if (PART == "body") {
    translate([0, 0, -Z0]) if (SECTION < 0) body(); else keep_section(SECTION, J, L) body();
}
else if (PART == "floor") {
    translate([0, 0, -sg_floor_z0(SCALE) + kadee(SCALE)[2]]) if (SECTION < 0) floor_(); else keep_section(SECTION, JF, L) floor_();
}
else if (PART == "splice") {
    sg_splice(SCALE, SPLICE_WIN[0], SPLICE_WIN[1]);
}
