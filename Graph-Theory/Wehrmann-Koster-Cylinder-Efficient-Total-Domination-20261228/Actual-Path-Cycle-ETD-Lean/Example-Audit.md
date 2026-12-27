# Exact independently checked illustrative cylinder examples

At fixed height m=4, the three invariants have different circumference behavior. For ETD this illustration asks only for efficient total 1-domination (each open neighborhood has exactly one marked vertex). The second value is total-domatic number; the third is injective chromatic number.

| circumference | ETD1? | max coupon colors | min injective colors |
|---:|---:|---:|---:|
|5|Yes|3|4|
|6|No|3|5|
|8|No|2|4|

I independently generated the wrapped path-cycle adjacency from coordinates, with north/south edges only when the row lies inside the path, and left/right columns reduced modulo n. I solved the finite CSP by complete depth-first search of finite color domains with necessary propagation: ETD exact-one forced/possible count, coupon every color must have a possible vertex in each open neighborhood and unique candidate forces that color, injective duplicate singleton conflict and removal of singleton colors from other neighbor domains. It branches on all values of a minimum remaining non-singleton domain and terminates at a completely assigned valid coloring or exhaustive conflict. Color permutations justify fixing vertex0=0 in coupon/injective searches; no fixed first bit in ETD. Every positive witness was then independently tested directly against every original neighborhood. Boundary degree3 and interior degree4 give the appropriate general upper/lower number bounds in the table. Exact search outcomes and witnesses (row strings, top to bottom, wrapping horizontally):

- n=5, etd, k=2: YES, direct witness validity PASS, 4 visited search nodes; witness 00011 / 01000 / 01000 / 00011.
- n=5, dom, k=2: YES, direct witness validity PASS, 12 visited search nodes; witness 00000 / 11111 / 00000 / 00111.
- n=5, dom, k=3: YES, direct witness validity PASS, 13 visited search nodes; witness 00112 / 12202 / 10200 / 20112.
- n=5, inj, k=3: NO, complete branch exhaustion, 3 visited search nodes.
- n=5, inj, k=4: YES, direct witness validity PASS, 8 visited search nodes; witness 00113 / 12203 / 13302 / 00112.
- n=5, inj, k=5: YES, direct witness validity PASS, 19 visited search nodes; witness 00112 / 32203 / 14301 / 00122.
- n=6, etd, k=2: NO, complete branch exhaustion, 7 visited search nodes.
- n=6, dom, k=2: YES, direct witness validity PASS, 14 visited search nodes; witness 000000 / 111111 / 000000 / 001111.
- n=6, dom, k=3: YES, direct witness validity PASS, 29 visited search nodes; witness 001122 / 122001 / 001122 / 122001.
- n=6, inj, k=3: NO, complete branch exhaustion, 3 visited search nodes.
- n=6, inj, k=4: NO, complete branch exhaustion, 34 visited search nodes.
- n=6, inj, k=5: YES, direct witness validity PASS, 17 visited search nodes; witness 001122 / 122033 / 133044 / 001122.
- n=8, etd, k=2: NO, complete branch exhaustion, 23 visited search nodes.
- n=8, dom, k=2: YES, direct witness validity PASS, 20 visited search nodes; witness 00000000 / 11111111 / 00000000 / 00110011.
- n=8, dom, k=3: NO, complete branch exhaustion, 823 visited search nodes.
- n=8, inj, k=3: NO, complete branch exhaustion, 3 visited search nodes.
- n=8, inj, k=4: YES, direct witness validity PASS, 12 visited search nodes; witness 00113013 / 12203223 / 13301100 / 20122332.
- n=8, inj, k=5: YES, direct witness validity PASS, 29 visited search nodes; witness 00112013 / 12203423 / 13301100 / 20122332.

The ETD witness at n=5 obtained here differs by a column shift from the dreamer’s witness. It and the classification of all three cases are illustrations, not additional novelty. The positive height4 circumference5 ETD case was already present in Kuziak–Peterin–Yero §5 (DMTCS 2014). No claims about proper coloring or ordinary graph-square coloring.
