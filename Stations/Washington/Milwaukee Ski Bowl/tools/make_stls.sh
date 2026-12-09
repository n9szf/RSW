#!/bin/bash
# usage: make_stls.sh <scad> <outroot> <NAME> <SCALE>
SRC="$1"; OUT="$2"; N="$3"; SC="$4"
one(){ era=$1; part=$2; dir=$3; mkdir -p "$dir"
  e=$(openscad -D ERA=$era -D SCALE=$SC -D "PART=\"$part\"" -o /tmp/echo_$N_$part.echo "$SRC" 2>&1 >/dev/null; cat /tmp/echo_$N_$part.echo)
  t=$(echo "$e" | grep -o "tiles [0-9]* x [0-9]*"); nx=$(echo $t | cut -d' ' -f2); ny=$(echo $t | cut -d' ' -f4)
  for ((i=0;i<nx;i++)); do for ((j=0;j<ny;j++)); do
    if [ $nx -eq 1 ] && [ $ny -eq 1 ]; then f="$dir/Ski_Bowl_${part}_$N.stl"; tl="[-1,-1]"; else f="$dir/Ski_Bowl_${part}_${N}_tile$i$j.stl"; tl="[$i,$j]"; fi
    openscad -D ERA=$era -D SCALE=$SC -D "PART=\"$part\"" -D "TILE=$tl" -o "$f" "$SRC" >/dev/null 2>&1
    [ -s "$f" ] && [ $(stat -c%s "$f") -lt 400 ] && rm -f "$f"
  done; done; }
for p in walls roof verandah stairs details passage shed_front shed_back shed_roof shed_end shed_room platform; do one 2 $p "$OUT/$N"; done
for p in walls roof stairs details; do one 1 $p "$OUT/$N/1938"; done
echo DONE $N
