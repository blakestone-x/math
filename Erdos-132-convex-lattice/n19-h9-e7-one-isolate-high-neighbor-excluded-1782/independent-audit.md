# Independent internal audit: 1782

PASS for the stated e=7 one-isolate partner theorem. Combining
with 1777 leaves the stated 20 and 71 selections only; nothing
here proves realizability or an e=7 exclusion.

```
91de5a49ea3b0e4415c0cec3d760cc78a48edfcdfd75f4cb240af3bda6156211  theorem.md
313d8eed43d8b07ab185cd9b8cd3b0114a2e4af4b22c92ade555d3a22307a8cc  masks.py
b4035f4477b00cc43310993d4789f551d9fe21d98aa9e3a550c876ba7116c89e  ranks.cpp
065ecc2487244d68007911bbb440e4484d6f903644dc76920703367918252827  replay.txt
```

1. Both isolate flanks are forced by the non-EF counts of
   1743/1750 and simultaneous-base exclusions 1760/1768, as
   in the 1777 audit. Neither the 1777 center bound nor
   full support is needed for these two genuine occupations.
   Re-enumerated diameter graphs first, then centers, then
   marks and incidences. The 870 and 2542 labels give
   respectively 601 and 1923 with a forbidden W. In Type II
   175 labels have two such W, and each substitution and sign
   was checked for both before counting the first. Applying
   the independent 1777 bound leaves 217 and 648, of which
   197 and 577 are forbidden. Every remaining two-mark set
   and multiplicity reproduced. See verify1782/literal.py.
2. The Type II cyclic shift and optional reversal put A between
   Q and B as claimed, preserving both occupations. All three
   high-pair modes are needed overall. WA, BE, PQ are diameters
   in the chart. With W at 0 and A at (1,0), Q,E are above
   WA, B,P below. P lies left of AQ. The inequality for p/u
   follows by polarization with QP=AW=1, AP≤d, QW≤1.
   In the D,R(D) frame the two d-circle equations when PA=d
   give P=(h−j₀,L₁−√(d²−j₀²)), j₀=(u−y)/2, choosing this
   root by that left-side condition. It specializes to yD
   when WQ=d and the stated rationalization when WQ=1.
   The signed quarter-turn terms for U and Z have opposite
   signs because the occupied bases are QA and AB. QW to
   QP is counterclockwise and BW to BE clockwise. The four
   F turn signs in variant order are −,+,+,− by sorting
   each circular list about O; OF=ON=1 and NF is the scaled
   chord. WP, WE low imply t,r<1 since dᵢ≥d.
3. Optional entries are recomputed after each fixed prefix;
   clipping an inherited fixed slot uses only its universal
   low bounds and parent d², with child-varying entries
   overwritten. In particular the initial conditional BQ
   is overwritten by WP before the P scan. WF is omitted.
   Four variant tables agree with the F code. All denominators
   used are positive and the dyadic intervals, component
   bisections and rank tests are outward. A fresh GCC C++20
   -O3 and Python replay matched the receipt byte for byte:
   six modes, 495,578 primary leaves, zero open.
