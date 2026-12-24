#!/usr/bin/env python3
# Rib Side Works - MILW 40'-6" rib side box car decal sheets, G 1:29, O 1:48, HO 1:87.1   (17 Dec 2026)
# Writes MILW_ribside_box_<series>_<scale>_decals.pdf next to this script. Needs: pip install reportlab
#   python make_ribside_decals.py                  both series, all three scales, default car numbers
#   python make_ribside_decals.py 1944 G 21376     one series, one scale, your car number
# White lettering on a MILW boxcar red background: print on CLEAR or WHITE decal paper with an inkjet,
# trim close to the letters - the red edge blends into the car. (On an ALPS / white-ink printer, turn
# BACKGROUND off and print white on clear.)
# The lettering table is the same as LETTERS in the scad (keep them the same). Layout from the MPL builder's
# photo of 21329 (MilwRoad 8669, 26 June 1944); the 1939-40 figures are from diagram p.19 (TDQ-963).
import glob, os, sys
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import letter
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont

BACKGROUND = True
RED = (0x5E / 255, 0x1F / 255, 0x17 / 255)     # MILW boxcar red (decal background) - match your paint
WHITE = (0.95, 0.95, 0.92)
SCALES = {"G": 29, "O": 48, "HO": 87.1}
HERE = os.path.dirname(os.path.abspath(__file__))

def font(name, files, fallback):
    for f in files:
        for g in glob.glob(f):
            pdfmetrics.registerFont(TTFont(name, g)); return name
    return fallback
SERIF = font("SERIF", ["/usr/share/fonts/truetype/liberation/LiberationSerif-Bold.ttf", "C:/Windows/Fonts/timesbd.ttf",
                       "/System/Library/Fonts/Supplemental/Times New Roman Bold.ttf"], "Times-Bold")
SANS = font("SANS", ["/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf", "C:/Windows/Fonts/arialbd.ttf",
                     "/System/Library/Fonts/Supplemental/Arial Bold.ttf"], "Helvetica-Bold")
SCRIPT = font("SCRIPT", ["/usr/share/fonts/truetype/liberation/LiberationSerif-BoldItalic.ttf", "C:/Windows/Fonts/timesbi.ttf",
                         "/System/Library/Fonts/Supplemental/Times New Roman Bold Italic.ttf"], "Times-BoldItalic")
FONTS = {"serif": SERIF, "sans": SANS, "script": SCRIPT}

def table(series, no):
    s39 = series == "1939"
    # (text, font, cap height in, centre x in, panel row, line offset in) - same as LETTERS in the scad
    return [
        ("THE", "serif", 5, -142, 5, 0), ("MILWAUKEE", "serif", 7, -142, 4, 0), ("ROAD", "serif", 5, -142, 3, 0),
        ("MILW", "serif", 7, -142, 2, 0), (no, "serif", 7, -142, 1, 0),
        ("CAPY 100000", "sans", 2, -142, 0, 3.2),
        ("LD LMT 126200" if s39 else "LD LMT 126800", "sans", 2, -142, 0, 0),
        ("LT WT 42800 NEW 2-40" if s39 else "LT WT 42200 NEW 6-44", "sans", 2, -142, 0, -3.2),
        ("ROUTE OF", "serif", 5, 130, 5, 0), ("THE", "serif", 5, 78, 4, -1), ("Hiawathas", "script", 8, 150, 4, 0),
        ("EXW 10-4  H 13-6" if s39 else "EXW 10-8  H 13-6", "sans", 2.5, 196, 2, 2),
        ("EW 9-10  H 14-1" if s39 else "EW 9-9  H 14-5", "sans", 2.5, 196, 2, -2),
        ("IL 40-6", "sans", 2.5, 190, 1, 5.4), ("IW 9-2" if s39 else "IW 9-6", "sans", 2.5, 190, 1, 1.8),
        ("IH 10-6" if s39 else "IH 10-9", "sans", 2.5, 190, 1, -1.8), ("CU FT 3898" if s39 else "CU FT 4136", "sans", 2.5, 190, 1, -5.4),
        ("XM", "serif", 5, 196, 0, 3), ("BLT 2-40" if s39 else "BLT 6-44", "sans", 2.5, 196, 0, -3),
        ("1-W-WRT STL WHEELS", "sans", 2, 112, 0, -3)]

def row_z(series, r):   # same as row_z() in the scad (panel centres, inches above rail)
    s39 = series == "1939"
    sill = 36; eave = 168 + 0.72 if s39 else 169.8125; n = 6; rib_p = 1.25
    rz = lambda i: sill + (eave - sill) * i / (n + 1)
    return (rz(r) + (rz(r + 1) if r < n else eave)) / 2 - (rib_p if r == n else 0)

def cap_of(fnt, fs):
    try: return pdfmetrics.getAscent(fnt) / 1000 * fs * 0.92
    except Exception: return fs * 0.66

def sheet(series, key, no):
    ratio = SCALES[key]
    P = lambda i: i * 25.4 / ratio * mm          # prototype inches -> PDF points
    rows = table(series, no)
    # one decal strip per panel row and side of the door, so each fits between two ribs
    keys = sorted({(r[3] > 0, r[4]) for r in rows}, key=lambda k: (k[0], -k[1]))
    groups = [(f"{'Right' if right else 'Left'} of the door, panel {row + 1} (counting up from the sill)",
               [r for r in rows if (r[3] > 0) == right and r[4] == row]) for right, row in keys]
    out = os.path.join(HERE, f"MILW_ribside_box_{series}_{key}_decals.pdf")
    c = canvas.Canvas(out, pagesize=letter); W, H = letter
    title = f"MILW {no} 40'-6\" rib side box car ({'18000-21187, 1939-40' if series == '1939' else '21188-22187, 1944'}) - {key} scale 1:{ratio:g}"
    c.setFont("Helvetica-Bold", 11); c.drawString(15 * mm, H - 15 * mm, title + " decals (print at 100%)")
    c.setFont("Helvetica", 7.5)
    c.drawString(15 * mm, H - 20 * mm, "Rib Side Works 12/17/26. White on boxcar red: clear or white decal paper, trim close. One strip per panel row - each fits between two ribs. Layout: MPL builder's photo of 21329 and colour photos of 18094, 19945, 21571 (top panel empty).")
    c.setLineWidth(0.5); c.line(15 * mm, H - 25 * mm, 65 * mm, H - 25 * mm); c.drawString(67 * mm, H - 26 * mm, "check: this bar must measure 50 mm")
    y = H - 34 * mm
    for label, items in groups:
        # block bounds in inches (x across, z up), from each line's width at its cap height
        def width_in(t, f, cap):
            fs = 100.0; return pdfmetrics.stringWidth(t, FONTS[f], fs) * cap / cap_of(FONTS[f], fs)
        boxes = [(it, row_z(series, it[4]) + it[5], width_in(it[0], it[1], it[2])) for it in items]
        x0 = min(it[3] - w / 2 for it, z, w in boxes) - 1.0; x1 = max(it[3] + w / 2 for it, z, w in boxes) + 1.0
        z0 = min(z - it[2] / 2 for it, z, w in boxes) - 1.0; z1 = max(z + it[2] / 2 for it, z, w in boxes) + 1.0
        bw, bh = P(x1 - x0), P(z1 - z0)
        per_row = max(1, int((W - 30 * mm + 6 * mm) // (bw + 6 * mm)))
        count = 3
        c.setFillColorRGB(0, 0, 0); c.setFont("Helvetica", 7.5)
        if y - 5 * mm - bh < 15 * mm: c.showPage(); y = H - 20 * mm
        c.drawString(15 * mm, y, f"{label} - {count} (2 sides + 1 spare)")
        y -= 4 * mm
        for n in range(count):
            col = n % per_row
            if n and col == 0:
                y -= bh + 6 * mm
                if y - bh < 15 * mm: c.showPage(); y = H - 20 * mm
            bx = 15 * mm + col * (bw + 6 * mm); by = y - bh
            if BACKGROUND:
                c.setFillColorRGB(*RED); c.rect(bx, by, bw, bh, stroke=0, fill=1)
            for it, z, w in boxes:
                fnt = FONTS[it[1]]; fs = 100.0
                sc = P(it[2]) / cap_of(fnt, fs)
                c.saveState(); c.translate(bx + P(it[3] - x0), by + P(z - z0) - P(it[2]) / 2); c.scale(sc, sc)
                c.setFillColorRGB(*WHITE); c.setFont(fnt, fs); c.drawCentredString(0, 0, it[0]); c.restoreState()
        y -= bh + 9 * mm
    # ends
    c.setFillColorRGB(0, 0, 0); c.setFont("Helvetica", 7.5)
    if y - 20 * mm < 15 * mm: c.showPage(); y = H - 20 * mm
    c.drawString(15 * mm, y, "Ends - MILW and the number, high on each end near the corner without the ladder - 3 (2 ends + 1 spare)."); y -= 4 * mm
    eb_w, eb_h = P(20), P(14)
    for n in range(3):
        bx = 15 * mm + n * (eb_w + 6 * mm); by = y - eb_h
        if BACKGROUND: c.setFillColorRGB(*RED); c.rect(bx, by, eb_w, eb_h, stroke=0, fill=1)
        for t, dz in (("MILW", 9.5), (no, 3.5)):
            sc = P(4) / cap_of(SERIF, 100.0)
            c.saveState(); c.translate(bx + eb_w / 2, by + P(dz) - P(2)); c.scale(sc, sc)
            c.setFillColorRGB(*WHITE); c.setFont(SERIF, 100.0); c.drawCentredString(0, 0, t); c.restoreState()
    c.save(); print("wrote", out)

if __name__ == "__main__":
    a = sys.argv[1:]
    series = [a[0]] if a else ["1939", "1944"]
    scales = [a[1]] if len(a) > 1 else list(SCALES)
    for s in series:
        no = a[2] if len(a) > 2 else ("19331" if s == "1939" else "21329")
        for k in scales: sheet(s, k, no)
