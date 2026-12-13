# Independent audit: exact diameter-matching support budget

**Internal nonauthor verdict: PASS, second version, in the stated scope.**
This concerns the finite extrema of the second rank and the classification
of equality for matching number at least two, not a lower-rank assertion,
formal verification, external peer review or a claim of priority.

Reviewed SHA-256, with terminal newlines included:

```
theorem.md  93fb8bca93a24520b3f13ec8f24a6376a1341d6f448f5a3babc30b757fa1a7c8
verify.py   97aff55150c5abaac01781779ae52be0a851360c5798fb9cb70cf7ddee2d877e
replay.txt  72ca25d10a99a0acfbb97575f141f450c19507a6563e7388d1570b6db9578554
```

I independently checked the public inputs 1964 §§1–3 (including zero
or one supported site), 1966's stated example, 1878 §1 (1), and
2255 §§2–4. The last input is used for interior disk intersections,
not for the degenerate case. In particular:

* The loss in the pruned-path inequality at order 2r is
  r+[r≥2], and at order 2r+1 it is r−1 for r≥1. Thus every
  retained forest component has order three at equality; every
  removed mate had a pivot retaining degree two. No removed leaf
  can have been attached to an endpoint of a retained path.
  In the cyclic case the two tests 5ν≤2T and ν≥⌊T/2⌋ leave
  only T=5 when ν≥2. Matching one deleted leaf to its pivot would
  already force ν≥3.
* An actual cut pair occupies opposite caps of the active polygon.
  By 2255, different occupied cap pairs use disjoint pairs of
  qualifying corners, and any selected qualifying corner participates.
  The m participants of a single pair have at most m−1 cuts and
  four incidences to active sites, costing two corner opportunities.
  This gives the actual +q gain above T, rather than charging for
  all potentially available cap pairs. 1878 charges −2q on the active
  side. When K has no interior, at most one site is available and at
  most T active constraints are tight there, by strict clipping of
  the inner mates. Neither this nor empty K can attain the extremum
  for ν≥2.
* At maximal active count, inserting a unit chord in K would retain
  exactly the same diameter graph (even if other inactive sites are
  first discarded). The two added points are necessarily outside A.
  Thus the −2q loss forbids such a chord, and compactness and convexity
  give diameter less than one. Every corner must and can be used;
  arbitrary extra interior points and smooth boundary points do not
  disturb the count. For a bare five-cycle the diagonals are forced
  by crossing, then five equal sides and equal inscribed vertex angles
  force regularity.
* For ν=1 a star with at least two leaves has at most one active unit
  edge, between its extremes. Any cut separates all leaves from the
  hub; the two gaps are fixed, and a unit chord between two leaves
  would be disjoint and noncrossing with the cut, impossible since the
  four endpoints are exposed and all four cross distances are at most
  one. This gives e+q≤1 without assuming a half-lens for a diameter
  triangle. The triangle permits no cut by odd parity. For the single
  edge the two oriented gaps give only one cut group. In the explicit
  two-leaf realization, the indicated interior point has distances
  1/2, √(1/2), √(1/2) to the centers; the one active unit chord
  precludes all cuts in K, so three added corners give N=7, n=6.
* For h≥2 the endpoint tests are strict: at α=0 the squared
  length is cos²(π/(2h−2)), and at α=π/(2h) its excess over one is
  (tan α−tan(α/2))²/4. In particular the first endpoint gives zero
  when h=2, which causes no degeneracy at a strictly interior root.
  At such a root 2x−β>β and 2(h−1)x+β<π; the only mixed unit
  chords use adjacent hub indices and the nearer choice of sign.
  The two same-row unit chords are uniquely the extreme chords.
  Inserting extra leaves strictly between the earlier extremes
  changes neither these counts nor K: the unit disk at each old
  nonhub point and at each point of K contains the open fan arc
  strictly. This also holds inductively for leaves sharing a hub.
  No coincidences among distances below one affect the statement.
  For two leaves per hub, the minimum prescribed support count
  3h and 2h−1 interior sites give N−n=1; the second extremum
  is saturated precisely by simultaneous equality in both bounds.

The author verifier produced the exact supplied replay. For independent
diagnostics run `python3 -IB independent.py` and compare
`independent.txt`. The two-star sign test here uses the polynomial
1+3y−40y²+96y³−64y⁴ with y=cos²β, not the author's tangent bracket.
The symbolic comparisons and path-composition dynamic program are
finite cross-checks only; the all-order justification is analytic.
