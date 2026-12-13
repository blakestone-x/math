# Independent internal audit: long diameter tree plus one edge, both jumps occupied

**PASS, batch 2278.** Signed by the independent forest referee
(AI, 2026-12-13 UTC). This is internal review, not external peer
review or a formal proof. The tree has graph diameter at least
five edges, both jumps have cuts, and the minimum is at least w.
The third-rank bound under unit richness uses δ≤p. For δ>p the
two-witness conclusion uses 2160, not a third-rank assertion.
Neither a vacant jump nor a minimum below w is covered.

## Exact input

SHA-256:

```
88d3855869df1d0881d9379d47cf3713216cc1890b0268e51bc4195123ad8d95  replay.txt
7fcfeeba5ef2a355bde39eed12cd3b26faf91de4633e404268513caaa15b0382  theorem.md
486fde19e6550c9a8c3a07b51b4ac34a8f6777e23051e585f64b30efb0577608  verify.py
```

Raw files concatenated in that order:
`8c53e977054a653b6d4e9c215504736abaf7516ac1b8d559aa924350b8742340`.
The supplied verifier reproduced the supplied transcript exactly.

## Checks and reconstruction

* I checked the local portions of 1960, 2101 and 2243 used here.
  Neither the high-deficit hypothesis of 2101 nor D+d≥2 from
  2243 is needed for the original switch count, fan suppression,
  positive unit arcs or seam witnesses. A non-cut isolate
  cannot use an inner fan mate, by strict inclusion of the
  short diameter arc between the extremes. No ordinary double
  can cross the separating cut with both unit spokes. A seam
  has span strictly below one by the other diameter component;
  the distance from its eligible unit junction to the pivot
  is strictly below w, excluding even equality m=w.
  The saturation ledger is on original sites: replacing e by
  r−3 leaves one unit of excess before debiting omissions,
  unsupported sites, missing arms and simultaneous steps.
  Thus no missing leaves or arms remain, and each path
  three-step chord is unit.
* The three disjoint diameters give D<6/5 by summing the
  three lower bounds on the half-gaps modulo π. The resulting
  D²<1+d² suffices for the acute scan. For a five-step pair
  the central diameter is disjoint and noncrossing, excluding
  D+d≥2 by strict diagonal sum. Below this threshold the
  strict increase in either hinge variable follows from
  positivity of cos(α+β/2) and its reverse. Alternation
  follows, and I checked the five-step identity independently
  by Laurent coefficients. If q≥π/3, the larger turn α lies
  between π/6 and α*<π/3, strictly below α*. Lowering β to
  π/3−α gives a product decreasing strictly after the midpoint.
  At α* the second sine is at least 1/2−sin(α*/2)=σ/D.
  This forces p>2√3(2−D)σ>(D+1)σ, impossible. The squared
  chord is thus strictly below 1−p even at δ=p.
* At adjacent pivots the unique supports give the two
  non-support comparisons with M,N at **d or less**, fixing
  the positive signs of both sines. For g the second
  derivative is positive separately in both angles. When
  δ≤σ the mixed maximum needs a zero angle. For the middle
  regime truncating at sine .9σ gives lower diagonal
  g<σ² and strictly negative mixed and upper corners.
  In the last regime the two roots straddle the full sine
  range strictly: the denominator D+√(2−D²) decreases to
  a value above 1.94 and the lower root is below 1.14σ.
  These strict margins cover the stated internal thresholds.
* I checked the polygon witnesses and the exterior scan using
  1899, 1963 and the local arguments of 2200 and 2243. In a
  connected cut staircase consecutive entries of one list
  share an opposite partner. At a side joining a cut site to
  an active, the facing cut partner and the diameter mate
  supply the two inner witnesses. Thus an eligible ray is in
  the angle at its support. The two single-arc bounds bracket
  the actual ray because its distances to **both** neighbors
  are strictly below one; their angular separation is the sum
  of the two acos offsets minus the polygon angle, below π.
  A virtual bound need not itself be an actual site. A cut
  arm bound is within d of the other single, while failure of
  a virtual seam bound requires that other single to use
  the seam pivot. Reciprocal failures therefore require
  adjacent pivots, already excluded.
* For h connected cut cells an internal non-high mutual flank
  between lists completes a turn. There are at most h−2
  turns for h≥2 and at most one extra active contact at
  either end, since the two alternatives demand incompatible
  first or last steps. A leg needs singleton lists in both
  directions. This gives the stated c−2+τ estimate. At an
  external cut flank use the active arm **from the cut side**:
  only the four distinct path row ends can supply an inward
  slot, or both ends of the isolated edge supply a slot
  each. For the latter I recover precisely X-last/T-first
  and Y-last/Z-first, using disjoint slot pairs. Extra
  possible descriptions of a contact are unnecessary.
  A single uses one slot per mixed pair. Summing gives
  the external budget r+2+s, hence n−2+τ≤n.

## Reproduction

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). This independent supplement
uses no author code. It checks the formal five-step expansion
and rational scalar margins, then builds every mutual flank
from the full high-neighbor sets in 45,067 finite tests.
These include all binary staircase step words with combined
length through eight, every split of the words, and eleven
path sizes. Ninety-six additional tests stress much longer
chains. The unbounded cases rely on the arguments above,
not on extrapolation from these tests.
