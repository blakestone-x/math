# Type II simultaneous bases: independent internal audit

**PASS.** Reviewed SHA-256 values:

```
07db25c5108c2a750e87a023054fc50edabfe7d91366406005889e87a555dd86  theorem.md
6a5f4efd684fae3e44ba6d43bad20ef27ccb025f0c7672f88a7e33f67f85d695  masks.py
fea913485c49165539c719d9b9164041e0be6d0f51411478ed01ea8e57126029  ranks.cpp
d0907aab6f3d1e264df961f1b6f250e6c8e68505b250f36dcc3d1785566cee25  replay.txt
```

1. Source ledger: the Type II generator is identical to 1754
   through its yield. The assumptions are those of 1750 and
   1754, not a transfer of the Type I closing result. In particular
   the EF vacancy and simultaneous QB,PE give 80 rows at six marks
   and 12 at seven, counting full occupied sets. The possible
   unsupported rows at seven marks, slots 1345, enter mode 0
   twice and mode 2 once. No mode 0–3 imposes the weak-gap
   lower bound; the two pivot tests and modes 4–8 use it only
   at six marks, where all ten nonvertices are supported.
2. Independently decoded all 92 records as unordered-pair
   status tables, applying the exact substitutions and a cyclic
   sort about chart B in reflected or original order. Checked
   every induced edge of each word, requested slots and both
   arms, low base and occupied slot of each pivot. Counts matched:
   36+2 pivot rows, then mode 0–8 counts 22,0,6,0,5,2,2,2,3 at
   six marks and 5,3,2,2,0,0,0,0,0 at seven. For the pivot the
   shorter bisector difference increases strictly in the base;
   the sum is above the diameter. Thus the low base contradicts
   the weak minimum bound strictly.
3. Checked the right-hand junction formula and common
   trapezoid directly. In the D,R(D) frame, A has components
   (h,L₁); subtracting u/2 from the first and z from the second
   gives Z. At F, the ray FB precedes FE clockwise in modes
   0–3. In mode 4 PE precedes PQ, justifying the opposite
   rotation. Mode 5 uses clockwise AW to AT; in the H,R(H)
   frame A−T=(k,−L₂), giving the signed U difference w−L₂.
4. For modes 6–8 the word puts A,B below WF and E,T above.
   The oriented EF edge gives the minus sign on R(H) for B.
   AT to AP and TA to TQ in modes 6,7 are clockwise; the
   unmodeled fourth endpoint is not used. In mode 8 the
   diagonal difference is strictly greater than 2p, hence
   v<WT and v is not treated as a measured low. The AW to AT
   turn is clockwise, and P is left of TA. Both the sign and
   scale of the last trapezoid follow. Checked low pairs,
   FA overlap rather than a low rank in modes 2–3, junction
   nonsupports, extension-dependent slots, and seven-rank
   clips. The subcalls overwrite variable slots before use;
   no inherited order from a different dynamic low list is
   needed. The tests relax uncertain boxes, not exact signs.

Cold replay from these sources:

```sh
g++ -std=c++20 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined ranks.cpp -o check
(python3 -B masks.py && ./check) | diff -u replay.txt -
```

Empty diff and no sanitizer diagnostics: 1,171,956 primary
leaves, no open box in any of the nine modes. This internal
review supports exclusion of the simultaneous QB,PE occupations
and therefore the six-mark row in this exact setting. It
does not exclude layouts with a vacant base at seven marks.

