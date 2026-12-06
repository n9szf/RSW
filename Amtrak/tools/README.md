# Amtrak car tools (Claude, 5 Dec 2026)

Run in the cloud workspace (Python 3, OpenCV, tesseract, OpenSCAD), not on Shops.

- single_level_car.tpl + mkcar.py: write a single-level car design file from a JSON (CODE, TITLE, FAMDIR, FOLDER, SLUG, FAM, NUM, PROTO, SRC, DATA, BAND).
  NOTE: CAR_L_BODY / CAR_TRUCK_CTR / CAR_DOMES must sit ABOVE the shell include (OpenSCAD reads top-level values in order) - the gen scripts insert them there; mkcar.py alone does not.
- fitg.py: 1-D perspective fit for photo measuring (equal windows at equal pitch).
- parse.py: reads a CMO-117 page (150 dpi): wheels, truck centres, body ends, window/door outlines. full(page, zmax).
- dome.py: dome extents, height and panes on a CMO-117 page.
- runall.py / overlay.py: run parse over every page, draw check overlays.
- genh.py (plain cars), gend.py (domes), genhl.py (Hi-Level), gen3.py (p.41, 509, 511 by hand): write the AM-10-Pxxx design files.
- all_built.json: every CMO-117 car built (page, code, folder, file, sizes).
Kits: python3 ../common/make_amtrak_kit.py <design.scad> writes _G/_O/_HO.
