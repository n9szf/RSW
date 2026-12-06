// RSW stand-alone kit, HO scale - made by make_amtrak_kit.py from AM-05-03_superliner_i_sightseer_lounge.scad
// Edit the design file, not this one.
// =====================================================================
// RSW  AM-05-03  Amtrak Superliner I Sightseer lounge   (5 Dec 2026, draft 1)
// RSW\export\Passenger cars\Amtrak\Superliner\AM-05-03 Superliner I Sightseer lounge\scad
//
// Prototype: Pullman-Standard 1980-81, cars 33000-33024 (later 33000-33024
// rebuilt); lounge up with big side and roof-edge windows, cafe below.
// Model number 33016 (the measured car).
// Scales: SCALE = "G" (1:29), "O" (1:48), "HO" (1:87)
// PART = "all" | "body" | "floor" | "splice";  SECTION = -1 or piece no.
//
// Layout from a broadside photo of 33016 (actionroad.net), perspective-
// corrected (fit 1.3 px): upper level 11 pairs of tall panes, first starts
// 5.53 ft from the A end, pitch 6.75 ft, pair 5.27 ft wide, sill 8.9 ft,
// head 11.75 ft, with a second row of small panes above (12.85-13.75 ft).
// Lower: side door 26.4-29.8 ft, four windows (pitch 6.75) 32.7-58.0 ft,
// sill 3.4 head 6.2, grille 75.3-79.9 ft. Heights scaled from the photo
// (car 16 ft 2 in high) - ESTIMATE. Side B copied from side A - ESTIMATE.
// =====================================================================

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
  ["VII", "#B0B4B8", "#14213D", "#FFFFFF", "#C8102E", "2022 on: midnight blue and red separated by white arcs; door accent colour by class"]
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
// ---- begin ../../../common/superliner_shell.scad ----
// =====================================================================
// Rib Side Works - Superliner shared body  (AM-03-01 thread, 1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\superliner_shell.scad
// Used by every Superliner kit: AM-03 coaches, AM-04 sleepers,
// AM-05 diners and lounges. Needs amtrak_common.scad first.
//
// Coordinates: X along the car from the A end (0) to the B end,
// Y across (0 = centre line), Z up from top of rail. Kits move each
// print piece down to Z = 0.
//
// KNOWN (Wikipedia, Amtrak History): 85 ft 0 in over couplers,
//   10 ft 2 in wide, 16 ft 2 in high; one side door each side on the
//   lower level, set off centre toward the A end (Amtrak Unlimited
//   forum); boarding on the lower level, centre stair to the upper level;
//   upper-level end doors and diaphragms; Superliner I trucks Waggon
//   Union MD-76, Superliner II GSI-G70.
// ESTIMATE (until a diagram turns up - TDQ-AM-21x): body length, truck
//   centres, the drop-centre "well" ends, floor heights, window sizes and
//   spacing, door size, roof curve. Each value below is marked.
// =====================================================================

// ---------- prototype numbers (feet) ---------------------------------
SL_L_COUPLERS = 85;            // KNOWN over couplers
SL_L_BODY     = 83 + 8/12;     // ESTIMATE body over end sills
SL_W          = 10 + 2/12;     // KNOWN
SL_H          = 16 + 2/12;     // KNOWN, top of rail to roof
SL_ROOF_R     = 16 + 2/12;     // KNOWN roof arc radius, centred at rail level (Amtrak B 066-00050)
SL_CORNER_R   = 1.5;           // KNOWN roof corner radius R1'-6" (B 066-00050)
SL_TRUCK_CTR  = 59 + 6/12;     // KNOWN truck centres (B 066-00050 note 3A)
SL_WELL_IN    = 17 + 6/12;     // ESTIMATE well starts this far from each end
SL_WELL_BOT   = 10/12;         // ESTIMATE underside of the well; clearance allows 9.38 in (B 066-00050)
SL_END_BOT    = 4 + 0/12;      // ESTIMATE underside of the ends over the trucks
SL_LOWER_FLOOR= 15/12;         // KNOWN lower level floor 15 in above rail (FRA platform-gap study)
SL_UPPER_FLOOR= 8 + 8/12;      // ESTIMATE upper level floor

// upper level windows: sill and head (feet above rail)
SL_UW_SILL = 10 + 4/12;  SL_UW_HEAD = 13 + 0/12;   // ESTIMATE
// lower level windows
SL_LW_SILL = 3 + 8/12;   SL_LW_HEAD = 6 + 2/12;    // ESTIMATE
// Paint band (letterboard stripe): bottom at the top of the side door, 1 ft 3 in high
// (photos of 31013 and 33016, 5 Dec 2026) - ESTIMATE.
SL_BAND_Z0 = 7.6;  SL_BAND_Z1 = 8.85;
// side door (lower level)
SL_DOOR_W = 3 + 4/12;    SL_DOOR_TOP = 15/12 + 75.5/12;   // width ESTIMATE; door 75.5 in high (Amtrak Fleet Strategy)
// end door / diaphragm opening on the upper level
SL_END_DOOR_W = 2 + 10/12; SL_END_DOOR_H = 6 + 4/12; // forum: door 76 in high

SL_WIN_R = 4;   // ESTIMATE window corner radius, inches

SL_CLEAR_MARGIN_IN = 0.5;   // body kept this far inside the B 066-00050 outline
// ---- begin amtrak_clearance_bilevel.scad ----
// =====================================================================
// Rib Side Works - Amtrak bi-level (Superliner) clearance outline
// RSW\export\Passenger cars\Amtrak\common\amtrak_clearance_bilevel.scad
//
// SOURCE (full-size, Amtrak): Drawing B 066-00050 Rev A "Clearance Diagram
// Bi-Level Pass. Car", sheet 1 "Static Outline", 10/23/06, rev A 05/15/07
// (supersedes A-06-7577). From the NGEC/PRIIA document library. Copy in
// RSW\reference\Amtrak.
//
// Drawing notes: horizontal dimensions are based on an 85'-0" car over
// buffers with 59'-6" truck centres; vertical dimensions are the maximum
// excursion (car construction outline must be reduced for worn wheels,
// suspension travel and full load); the hatched zone between 2.50" and
// 1'-1.50" above rail is for truck parts only.
// =====================================================================

// Car body outline, one side, inches: [half-width from track centre,
// height above top of rail], from the roof down. The roof between the
// centre line and 3'-11.68" is an arc of radius 16'-2" centred at rail
// level; the roof corner is R1'-6".
BL_ROOF_R    = 194;            // 16'-2"
BL_CORNER_R  = 18;             // 1'-6"
BL_HALF_W    = 61.25;          // 5'-1.25"  (10'-2.5" wide)
BL_SIDE_TOP  = 170.5;          // 14'-2.5"  bottom of the roof corner
BL_STEP_W    = 63;             // 5'-3"     (10'-6") between 4'-4" and 7'-0"
BL_STEP_Z    = [52, 84];       // 4'-4" to 7'-0"
BL_LOWER = [                   // below the side, outside the truck zone
    [61.25, 27.88],            // 5'-1.25" x 2'-3.88"
    [58.25, 15.88],            // 4'-10.25" x 1'-3.88"
    [56,    15.88],            // 4'-8"     x 1'-3.88"
    [56,    13.56],            // 4'-8"     x 1'-1.56"
    [38.75, 13.56],            // 3'-2.75"  x 1'-1.56"
    [35,     9.38],            // 2'-11"    x 0'-9.38"
    [0,      9.38]             // centre, lowest car body point
];
BL_TRUCK_ZONE_LOW = 2.5;       // 0'-2.50"  truck parts only

// 2D car body outline in inches (both sides, solid).
module bl_clearance_in() {
    union() {
        // upper body: roof arc clipped to the side width, corners rounded
        intersection() {
            offset(r = BL_CORNER_R) offset(delta = -BL_CORNER_R)
                intersection() {
                    circle(r = BL_ROOF_R, $fn = 720);
                    translate([-BL_HALF_W, -60]) square([2 * BL_HALF_W, BL_ROOF_R + 60]);
                }
            translate([-BL_HALF_W, 27.88]) square([2 * BL_HALF_W, BL_ROOF_R]);
        }
        // side step (10'-6" wide band)
        translate([-BL_STEP_W, BL_STEP_Z[0]]) square([2 * BL_STEP_W, BL_STEP_Z[1] - BL_STEP_Z[0]]);
        // lower part
        polygon(concat([for (p = BL_LOWER) p],
                       [for (i = [len(BL_LOWER) - 1 : -1 : 0]) [-BL_LOWER[i][0], BL_LOWER[i][1]]]));
    }
}

module amtrak_clearance_bilevel_2d(s) {
    scale([inch(1, s), inch(1, s)]) bl_clearance_in();
}

module amtrak_clearance_bilevel_frame(s, x = 0, t = 0.6) {
    color("red", 0.6) translate([x, 0, 0]) rotate([90, 0, 90])
        linear_extrude(t) difference() {
            offset(delta = 0.6) amtrak_clearance_bilevel_2d(s);
            amtrak_clearance_bilevel_2d(s);
        }
}

// ---- end amtrak_clearance_bilevel.scad ----

// ---------- derived, in mm for the chosen scale ----------------------
function sl_L(s)  = ft(SL_L_BODY, s);
function sl_W(s)  = ft(SL_W, s);
function sl_wall(s) = s == "G" ? 2.4 : s == "O" ? 2.0 : 1.4;

// Cross-section (Y,Z) of the body, solid, from z0 up to the roof.
// Shape from Amtrak B 066-00050: roof arc R16'-2" centred at rail level,
// R1'-6" corners, straight sides 10'-2" apart. inset shrinks it (for the
// hollow inside and the splice bands).
module sl_profile(s, z0, inset = 0) {
    W = sl_W(s); R = ft(SL_ROOF_R, s); rc = ft(SL_CORNER_R, s);
    offset(delta = -inset) intersection() {
        offset(r = rc) offset(delta = -rc) intersection() {
            circle(r = R, $fn = 720);
            translate([-W/2, -R]) square([W, 2 * R]);
        }
        translate([-W/2, z0]) square([W, 2 * R]);
        // lower sides taper in below 2'-3.88" as the outline does
        offset(delta = -inch(SL_CLEAR_MARGIN_IN, s)) amtrak_clearance_bilevel_2d(s);
    }
}

// The outer solid of the body: full length, then the ends notched up
// over the trucks.
module sl_outer(s) {
    L = sl_L(s);
    difference() {
        rotate([90, 0, 90]) linear_extrude(L) sl_profile(s, ft(SL_WELL_BOT, s));
        for (x0 = [-1, L - ft(SL_WELL_IN, s)])
            translate([x0, -sl_W(s), -1])
                cube([ft(SL_WELL_IN, s) + 1, 2 * sl_W(s), ft(SL_END_BOT, s) + 1]);
    }
}

// Rounded window opening punched through one side (side = +1 / -1).
// x = centre of the window from the A end (feet), w = width (feet).
module sl_window_cut(s, side, x, w, sill, head, r_in = SL_WIN_R) {
    r  = min(inch(r_in, s), ft(w, s) / 2 - 0.01);
    xw = ft(w, s); z0 = ft(sill, s); z1 = ft(head, s);
    y  = side * sl_W(s) / 2;
    translate([ft(x, s), y, 0]) rotate([90, 0, 0])
        linear_extrude(4 * sl_wall(s) + 2, center = true)
            hull() for (dx = [-xw/2 + r, xw/2 - r], z = [z0 + r, z1 - r])
                translate([dx, z]) circle(r = r, $fn = 24);
}

// Side door: recessed panel with a window in it (cars carry a window in
// the entry door - actionroad.net).
module sl_door_cut(s, side, x) {
    w = ft(SL_DOOR_W, s); z0 = ft(SL_LOWER_FLOOR, s); z1 = ft(SL_DOOR_TOP, s);
    rec = sl_wall(s) * 0.5;
    y = side * (sl_W(s) / 2);
    translate([ft(x, s) - w/2, side > 0 ? y - rec : y - 1, z0]) cube([w, rec + 1, z1 - z0]);
    sl_window_cut(s, side, x, SL_DOOR_W * 0.55, SL_LW_SILL + 0.4, SL_LW_HEAD, 3);
}

// Recessed side panel (baggage door) or louvred HVAC grille, lower level.
// p = [x_centre_ft, w_ft, z0_ft, z1_ft, side, type]; type 0 = plain recessed
// door panel, 1 = louvre grille (horizontal slots, G and O only).
// Photo-measured positions (actionroad.net, 5 Dec 2026) - ESTIMATE.
module sl_panel_cut(s, p) {
    x = ft(p[0], s); w = ft(p[1], s); z0 = ft(p[2], s); z1 = ft(p[3], s);
    side = p[4]; rec = sl_wall(s) * 0.5; y = side * sl_W(s) / 2;
    yy = side > 0 ? y - rec : y - 1;
    translate([x - w/2, yy, z0]) cube([w, rec + 1, z1 - z0]);
    if (p[5] == 1 && s != "HO") {
        pitch = inch(2.5, s); slot = inch(1.0, s);
        for (z = [z0 + pitch : pitch : z1 - pitch / 2])
            translate([x - w/2 + inch(2, s), side > 0 ? y - rec * 1.6 : y - 1, z - slot/2])
                cube([w - inch(4, s), rec * 0.6 + 1, slot]);
    }
}

// ---------- the body shell -------------------------------------------
// UPPER  = [[x_ft, w_ft, side], ...]   side +1, -1 or 0 (both)
// LOWER  = same, lower-level windows
// DOORS  = [[x_ft, side], ...]          side entry doors
module superliner_body(s, UPPER, LOWER, DOORS, PANELS = []) {
    L = sl_L(s); t = sl_wall(s);
    difference() {
        sl_outer(s);
        // hollow: inner profile, open at the bottom, closed ends
        translate([t, 0, 0]) rotate([90, 0, 90]) linear_extrude(L - 2 * t)
            sl_profile(s, ft(SL_WELL_BOT, s) - 1, t);
        // inner of the end sections over the trucks (open underneath)
        for (x0 = [t, L - ft(SL_WELL_IN, s)])
            translate([x0, -sl_W(s)/2 + t, ft(SL_END_BOT, s) - 1])
                cube([ft(SL_WELL_IN, s) - t, sl_W(s) - 2 * t, ft(SL_UPPER_FLOOR, s)]);
        // windows and doors  (window = [x_ft, w_ft, side, sill_ft, head_ft]; sill/head optional)
        for (w = UPPER) for (sd = w[2] == 0 ? [-1, 1] : [w[2]])
            sl_window_cut(s, sd, w[0], w[1], len(w) > 4 ? w[3] : SL_UW_SILL, len(w) > 4 ? w[4] : SL_UW_HEAD);
        for (w = LOWER) for (sd = w[2] == 0 ? [-1, 1] : [w[2]])
            sl_window_cut(s, sd, w[0], w[1], len(w) > 4 ? w[3] : SL_LW_SILL, len(w) > 4 ? w[4] : SL_LW_HEAD);
        for (d = DOORS) for (sd = d[1] == 0 ? [-1, 1] : [d[1]])
            sl_door_cut(s, sd, d[0]);
        for (p = PANELS) sl_panel_cut(s, p);
        // upper-level end doors
        for (x = [-1, L - t - 1])
            translate([x, -ft(SL_END_DOOR_W, s)/2, ft(SL_UPPER_FLOOR, s)])
                cube([t + 2, ft(SL_END_DOOR_W, s), ft(SL_END_DOOR_H, s)]);
    }
}

// ---------- floor (prints separately, fits inside the body) ----------
// The well bottom is a closed skin of the body; the floor piece sits on it.
function sl_floor_z0(s) = max(ft(SL_WELL_BOT, s) + inch(SL_CLEAR_MARGIN_IN, s) + sl_wall(s) + 0.2,
                              ft(SL_LOWER_FLOOR, s) - max(inch(3, s), 1.6));
// Well floor plus the two end decks over the trucks, with a truck
// bolster boss and a Kadee pad at each end.
SL_FIT = 0.3;   // clearance to the inside of the body, mm
module superliner_floor(s) {
    L = sl_L(s); t = sl_wall(s);
    w  = sl_W(s) - 2 * t - 2 * SL_FIT;
    ft_th = max(inch(3, s), 1.6);                    // floor plate thickness
    wi = ft(SL_WELL_IN, s);
    zl = sl_floor_z0(s);                             // bottom of the floor piece
    ze = ft(SL_END_BOT, s);
    tc = (L - ft(SL_TRUCK_CTR, s)) / 2;              // truck centre from each end
    // keep every floor piece inside the body's inner surface
    intersection() {
    translate([-1, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2)
        sl_profile(s, -ft(5, s), t + SL_FIT);
    difference() {
        union() {
            // well floor (only where the body's own bottom skin is below floor level)
            if (ft(SL_LOWER_FLOOR, s) - zl >= 0.6)
                translate([wi, -w/2, zl]) cube([L - 2 * wi, w, ft(SL_LOWER_FLOOR, s) - zl]);
            // end decks
            for (x0 = [t + SL_FIT, L - wi]) translate([x0, -w/2, ze]) cube([wi - t - SL_FIT, w, ft_th]);
            // risers joining the well floor to the end decks
            for (x0 = [wi, L - wi - ft_th]) translate([x0, -w/2, zl]) cube([ft_th, w, ze - zl + ft_th]);
            // bolster bosses (underside of the end decks)
            for (x = [tc, L - tc]) translate([x, 0, ze - ft_th]) cylinder(d = ft(1.6, s), h = ft_th, $fn = 32);
        }
        // truck pivot screw holes (M3 in G/O, M2 in HO)
        for (x = [tc, L - tc]) translate([x, 0, ze - 2 * ft_th])
            cylinder(d = s == "HO" ? 1.8 : 2.6, h = 4 * ft_th, $fn = 20);
    }
    }
    // Kadee pads under the end sills
    for (x = [t + SL_FIT + kadee(s)[0]/2 + 1, L - t - SL_FIT - kadee(s)[0]/2 - 1])
        translate([x, 0, ze]) coupler_pad(s);
}

// stand-in truck for previews only (real trucks come from the truck library)
module superliner_truck_ghost(s) {
    L = sl_L(s); tc = (L - ft(SL_TRUCK_CTR, s)) / 2;
    for (x = [tc, L - tc]) color("#333") translate([x - ft(4.5, s), -ft(4.2, s), 0])
        cube([ft(9, s), ft(8.4, s), ft(3.4, s)]);
}

// Section piers: put joints only where no window or door is cut.
// openings = list of [x_centre_ft, w_ft]; returns candidate x (mm) every
// 6 in that clear every opening by 3 in.
function sl_piers(s, openings) =
    [for (xf = [3 : 0.5 : SL_L_BODY - 3])
        if (len([for (o = openings) if (abs(xf - o[0]) < o[1]/2 + 0.25) 1]) == 0) ft(xf, s)];

// ---- end ../../../common/superliner_shell.scad ----
// ---- begin ../../../common/superliner_shell_splice.scad ----
// Rib Side Works - Superliner splice band (AM-03-01 thread, 1 Dec 2026)
// Glues inside the body across each section joint, so the joint needs no
// pins in a thin wall. It is a U (both sides and the roof) with the upper
// window strip cut away, so it never shows through a window.
// Needs amtrak_common.scad and superliner_shell.scad first.

module superliner_splice(s, len_mm = 0) {
    t = sl_wall(s);
    l = len_mm > 0 ? len_mm : max(ft(2, s), 16);
    rotate([90, 0, 90]) linear_extrude(l) difference() {
        sl_profile(s, ft(SL_UPPER_FLOOR, s) + ft(0.5, s), t + SL_FIT);   // just inside the wall
        sl_profile(s, ft(SL_UPPER_FLOOR, s), t + SL_FIT + t);             // band thickness = wall
        // window strip (plus a 1 in margin) left open
        translate([-sl_W(s), ft(SL_UW_SILL, s) - inch(1, s)])
            square([2 * sl_W(s), ft(SL_UW_HEAD - SL_UW_SILL, s) + inch(2, s)]);
    }
}

// ---- end ../../../common/superliner_shell_splice.scad ----

SCALE   = "HO";
PART    = "all";
SECTION = -1;
PHASE   = "VII";
CAR_NUMBER = "33016";
CAR = "AM-05-03 Superliner I Sightseer lounge";

// ---- shared Superliner I shell layout (photo-measured 5 Dec 2026, ESTIMATE) ----
// x in feet from the A end. A end = the end nearer the side door
// (door centre 47.45 ft from A = 36.2 ft from B). Side +1 = side A in
// claude/Amtrak photo measurements - Superliner (2026-12-05).md.
// Upper level: 11 windows a side, 5.62 ft wide, first starts 4.93 ft
// from the end, pitch 6.83 ft (coach-baggage 31013, sleeper 32065, coach 34050).
SL_UW_HEAD = 13.85;  // lounge: splice bands clear both window rows
SL_UW_SILL = 8.85;   // lounge: puts the paint band (sill - 1.6 to sill - 0.25) below the tall windows, as on 33016
LG_X0 = 5.53; LG_P = 6.75; LG_W = 5.27; LG_PANE = 2.55;
UPPER = concat(
    [for (i = [0 : 10]) for (d = [-1, 1]) [LG_X0 + LG_W/2 + i * LG_P + d * (LG_W - LG_PANE)/2, LG_PANE, 0, 8.9, 11.75]],
    [for (i = [0 : 10]) for (d = [-1, 1]) [LG_X0 + LG_W/2 + i * LG_P + d * (LG_W - LG_PANE)/2, LG_PANE, 0, 12.85, 13.75]]);
DOOR_X = 28.1;   DOORS = [[DOOR_X, 0]];          // lounge: door 26.4-29.8 ft (33016)
GRILLE_Z = [3.8, 7.5];                           // louvre grille sill / head (ft above rail)
GRILLES = [[77.6, 4.6, GRILLE_Z[0], GRILLE_Z[1],  1, 1],
           [77.6, 4.6, GRILLE_Z[0], GRILLE_Z[1], -1, 1]];   // side B copied, ESTIMATE

LOWER = [for (k = [4 : 7]) [LG_X0 + LG_W/2 + k * LG_P, 5.2, 0, 3.4, 6.2]];   // cafe windows 32.7-58.0 ft
PANELS = GRILLES;

OPENINGS = concat([for (u = UPPER) [u[0], u[1]]], [for (l = LOWER) [l[0], l[1]]],
                  [[DOOR_X, SL_DOOR_W]], [for (p = PANELS) [p[0], p[1]]]);

L  = sl_L(SCALE);
J  = section_plan(L, sl_piers(SCALE, OPENINGS));      // body joints, between openings
JF = section_plan(L, [], len(J) + 1);                 // floor joints, offset from the body's
Z0 = ft(SL_WELL_BOT, SCALE);                          // lowest point of the body

module body()  superliner_body(SCALE, UPPER, LOWER, DOORS, PANELS);
module floor_() superliner_floor(SCALE);

amtrak_print_report(str(CAR, " ", CAR_NUMBER), L, sl_W(SCALE), ft(SL_H, SCALE) - Z0, SCALE, joints = J);
echo(str("body joints mm: ", [for (j = J) round(j)], "  floor joints mm: ", [for (j = JF) round(j)],
         "  splice bands: ", len(J)));

if (PART == "all") {
    color("#B0B4B8") body();
    color("#777") floor_();
    superliner_truck_ghost(SCALE);
    for (sd = [-1, 1]) phase_band(L, ft(SL_BAND_Z0, SCALE), ft(SL_BAND_Z1, SCALE), PHASE, y = sd * (sl_W(SCALE)/2 + 0.2) - (sd < 0 ? 0.05 : 0));  // paint band, both sides
}
else if (PART == "body") {
    translate([0, 0, -Z0])
        if (SECTION < 0) body(); else keep_section(SECTION, J, L) body();
}
else if (PART == "floor") {
    translate([0, 0, -min(sl_floor_z0(SCALE), ft(SL_END_BOT, SCALE) - max(inch(3, SCALE), 1.6))])
        if (SECTION < 0) floor_(); else keep_section(SECTION, JF, L) floor_();
}
else if (PART == "splice") {
    superliner_splice(SCALE);
}
