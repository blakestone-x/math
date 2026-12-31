# Pure cubic Mahler: exact finite real/complex arithmetic

Companion to Eldredge–Petersen cubic spectrum paper, immutable main `d1d852cd2398600ff52d85651346b4651db47391`, near-balanced parameter proof (Sections 2–3). The actual Lean propositions formalize the finite conjugate and Farey obstruction independently of number-field integral bases and analytic counting.

For every real B,J,b,h,Q with 1≤B, 1≤J, J²≤B, B≤b≤2B, J≤h≤2J, Q≥0 and b(Q³−1)=h, define U=bQ and V=bQ². For every integer triple x,y,z with y or z nonzero, define actual complex W and real R by the source formulas, and H=max(1,|R|)max(1,‖W‖)². Lean proves:

* all literal parameter inequalities, including V−U in [J/7,h], Q−1≤J/B, U,V∈[B,8B];
* existence of an integer k with H(3k,3,3)≤100BJ², via actual nearest-integer floor selection;
* if H(x,y,z)<BJ²/100000, there are m,n∈ℤ with B/(2J)≤n≤J², 1≤m≤2nJ/B and |Q−(1+m/n)|≤J/(Bn√n). Signs of y,z are treated by an exact negation symmetry; the nonzero difference m is forced;
* corresponding cubed rational interval radius 27J/(Bn√n) (slightly more conservative constant than manuscript, same count order);
* if these witness fractions are all avoided, every nonconstant integer triple has H≥BJ²/100000. In particular J²<B/(2J) is enough for the unconditional lower estimate.

Entry theorems `low_measure_witness`, `exists_upper`, `avoided_lower`, `endpoint_lower`, `rational_bad`, `literal_height`. These are deterministic statements on the actual real and complex conjugate formulas. The integral basis and primitive-element correspondence, eligible-pair sieve, final finite union count, global density/discriminant spectrum and unbalanced branch remain outside this module. The prior companion `QuarticStrip` separately formalizes reusable reduced-fraction spacing and inverse-square-root summation.

## Reproduction
Pinned Lean version 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT to compiled checkout and LEAN_BIN to matching executable, then `bash build.sh`. The script checks exact sources, compiles a named module and fresh importer, and compares 14 axiom reports allowing standard axioms only. No native_decide or admitted proof.
