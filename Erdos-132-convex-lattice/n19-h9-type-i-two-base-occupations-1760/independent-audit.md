# Independent internal review: Type I base occupations

**Verdict: PASS.** I reviewed the following exact files, SHA-256:

```
197a08701797517aed4bc6e82135d18541c90d1cb42ed9ab66cf80aeaf46820e  theorem.md
f1a503c4599da107ec2a1508c4236039196c0ddfdefa0dcda49377ea204e3dca  masks.py
e6d1061f75ea39b7448df53adf99aa6446a788dd0c888dbcfc63f17c278f11c2  ranks.cpp
b9c0f7bc90f2db0caf4e45d07d438dfc37b888c18a4f844095bf2992ccd9aa6a  replay.txt
```

* The census generator agrees with 1754, with precisely its Type I
  restriction: 17 rows at six marks, slots 0345, and four at
  seven marks, slots 034. I independently decoded every transcript
  row using sets of unordered pairs and a cyclic sort about B.
  The signs and tested diameter, mark, low and occupied pairs
  agree: 0 positive 10, 0 negative 5, 1 positive 1, 2 positive 2,
  3 positive 3. In particular the reflected word BEPWFQA uses
  original Q,F,E,W,P,B,A; the extra gap is then at chart Q.
* In the common chart, components along D and R(D) of A are h
  and L₁. The QA intersection is therefore (v/2,L₁−z) in that
  frame. I checked the rationalization and the F turn about B
  in modes 0 and 1. The extra gap follows from monotonicity
  up to the half-turn: the relevant sine at the half-offset
  is at least the sine of half the first step. Mode 0 retains
  the union, not the intersection, of the two necessary gaps.
* In mode 2 the direction TA rotates clockwise by the chord-t
  turn. In the H,R(H) basis, A−T=(k,−L₂). Thus the AB contact
  relative to T is (y/2,w−L₂), with the signed difference used
  by the verifier. In mode 3 the clockwise turn ET to EB gives
  T−B=tH. F is on the left of BT by cyclic order, giving the
  positive perpendicular component. I matched the low array
  indices, including BP and FQ used as junction denominators.
* Endpoint widening and clipping use the stated lower floor,
  weak-gap bound and rank constraints. Low slots from earlier
  recursive extensions are either fixed or overwritten before
  testing, and denominators used at a live node have positive
  lower endpoints. In modes 0 and 1 the seven intervals used
  for completion must be disjoint and account for all seven
  low ranks. Of ten nonvertices exactly three are fixed in that
  chart; all others are low to W, Y, U and Z and at most d to
  each selected center. Both intersection signs are tried.
  A box is charged with capacity one only under a strict
  squared-diagonal check against the first rank. Overlapping
  boxes can only weaken the rejection.

Cold reproduction from the reviewed source:

```sh
g++ -std=c++20 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined ranks.cpp -o check
(python3 -B masks.py && ./check) | diff -u replay.txt -
```

The diff was empty, with no sanitizer diagnostics. All 348,758
primary leaves closed, with zero unresolved in each mode.
This internal audit supports exclusion of simultaneous BP and
FQ occupations in Type I and thus excludes its six-mark branch;
it does not by itself exclude Type I with fewer occupations,
Type II or the nineteen-point case.

