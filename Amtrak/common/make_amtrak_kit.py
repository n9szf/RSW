#!/usr/bin/env python3
"""RSW Amtrak kit maker (AM-03-01 thread, 1 Dec 2026).
Turns a design file that uses include<common/...> into stand-alone kit
files, one per scale, with every include pasted in (kits must stay single
files). Works on Windows, Mac and Linux.

  python3 make_amtrak_kit.py <design.scad> [outdir]

Writes <name>_G.scad, <name>_O.scad, <name>_HO.scad next to the design
(or in outdir), each with SCALE set.
"""
import os, re, sys

def inline(path, seen):
    path = os.path.normpath(path)
    if path in seen:
        return f"// (already included: {os.path.basename(path)})\n"
    seen.add(path)
    here = os.path.dirname(path)
    out = []
    for line in open(path, encoding="utf-8").read().splitlines():
        m = re.match(r'\s*(include|use)\s*<([^>]+)>', line)
        if m:
            inc = os.path.join(here, m.group(2))
            out.append(f"// ---- begin {m.group(2)} ----")
            out.append(inline(inc, seen))
            out.append(f"// ---- end {m.group(2)} ----")
        else:
            out.append(line)
    return "\n".join(out) + "\n"

def main():
    if len(sys.argv) < 2:
        print(__doc__); sys.exit(1)
    src = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else os.path.dirname(os.path.abspath(src))
    base = os.path.splitext(os.path.basename(src))[0]
    print(f"RSW Amtrak kit maker: {base}")
    text = inline(os.path.abspath(src), set())
    for s in ("G", "O", "HO"):
        kit = re.sub(r'^SCALE\s*=\s*"[A-Z]+"\s*;', f'SCALE   = "{s}";', text, count=1, flags=re.M)
        if kit == text and f'SCALE   = "{s}";' not in text:
            print("  WARNING: no SCALE = line found"); 
        hdr = (f"// RSW stand-alone kit, {s} scale - made by make_amtrak_kit.py from {base}.scad\n"
               f"// Edit the design file, not this one.\n")
        out = os.path.join(outdir, f"{base}_{s}.scad")
        open(out, "w", encoding="utf-8", newline="\n").write(hdr + kit)
        print(f"  wrote {out}")
    print("Done.")

if __name__ == "__main__":
    main()
