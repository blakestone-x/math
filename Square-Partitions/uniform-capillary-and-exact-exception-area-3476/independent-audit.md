# Independent audit: uniform bulk cuts and the inverse-period area polynomial

**Date:** December 17, 2026. **Verdict:** PASS for the exact manuscript
SHA-256 `184d7ba4d848df6290673c4321e9c2fbfb4aa8a63e84ccd7b0d493b8e127784b`.
This is an internal mathematical audit, not formal verification or
external peer review.

I matched the immutable bytes and SHA-256 digests of [P], [V] and [L]
listed in the manuscript, and checked their invoked hypotheses. I used
the already established all-volume opposite-end bridge result [P] as
input, not a new verification of its numerical certificate. I checked
[Deng–Li–Liu, Theorem 1.2](https://arxiv.org/pdf/2610.08644v3#page=2)
and the three bisections giving [V, (2)]; multiplying the half-box
formula by eight gives exactly the scalar terms in §3. A bounded
axial truncation embeds into a sufficiently long period with zero
additional boundary, and the period can be chosen so its scalar
volume is the smaller side.

## Cuts and purity

* In the normalized coordinates \(\ell_2=1\) the slice test indeed
  divides by \(B=\ell_1\). In the contractible-loop branch the
  factor \(B^{-1/2}\ge1\) only strengthens the stated bound. For
  essential loops, homology cancellation forces at least two of
  length at least \(B\). Slicing and the triangle inequality applied
  to the two normal-component lengths give the Euclidean *sum
  of squares* estimate (5), not merely separate estimates.
* At threshold \(1/20\), \(3h_{1/20}<3.596<4\). Each bulk therefore
  has a good slice of deficiency below that threshold and the other
  deficiency there exceeds \(19/20\). The circular variation exceeds
  \(1.8\), leaving at most \(2.4\) for the slice integral. Four
  alternating good levels below \(1/10\) for their respective
  labels would cost more than \(3.2\) variation, impossible.
  Between two low levels of one color the nonempty opposite low set
  must lie entirely in one of the two arcs. The opposite-set-free
  arc is unique. Any two chosen arcs of different colors have
  distinct endpoints and neither contains an endpoint of the
  other, so they are disjoint. Cutting at one opposite low level
  linearizes all choices for the first color.
* Filling two such arcs removes the entire open-window perimeter.
  At each end the new mismatch to the outside trace costs exactly
  \(B\) times that endpoint deficiency, by the good-level choices.
  This need not preserve the three masses and does not claim to:
  the bridge bound (4) applies to **all** new bulk volumes, with
  remaining finite-label mass precisely \(a-\sum\delta\), including
  zero. Disjoint windows suffice even for a component intersecting
  both cuts. The original candidate cost, (4), the envelope for the
  filled cost and subadditivity rule out one strict gain plus a
  second neutral or strict choice. There is no reassembly or hidden
  use of connectedness here.
* For a single label failing the alternative, the truncated
  complement has volume \(Bm\) and perimeter at most \(P_J+Be\).
  Since \(F\) is nondecreasing, (9) has the correct direction.
  The two coefficient differences before allowing for
  \(B^{-1/3}\ge1\) exceed \(1.554\) and \(1.328\). For
  \(0<y\le1/10\), the ratio of the candidate square bound in (11)
  to its \(3/2\)-power bound increases with \(\sqrt y\) and is
  below one at the upper endpoint. Taking extreme levels in the
  linearized order recovers (12) up to null sets. Two good zero
  levels give an entire pure interval by the same estimate, which
  justifies discarding \(d=0\) in the layer calculation. Direct
  integration gives the claimed kernel identity. Even using
  the rounded upper bounds, \(2.4(0.804)+4.15(0.491)=3.96725<4\).
* Both windows now exist. Strict decrease of \(F(x)/x\) follows
  from the three strictly decreasing ratios and finiteness of the
  minimum. Thus equality cannot split positive finite mass between
  both bridges. The zero-mass bridge has only one common horizontal
  jump and the other is an actual minimizing bridge of [P]. The
  bulk widths in §1 accommodate the listed centered geometries and
  tie cases. The sufficient threshold is not claimed sharp.

## Area and quantifiers

The small-label edge trial uses exactly the wrapped-lens clearance
in [V]. If two coordinates are below \(u\), the extruded disk fits,
and the chord bound is strict since \(2(\pi+1)^2<9\pi D\).
The edge union is the complement of the translated simplex of side
\(H-3u\); it contributes \(6u/H-9u^2/H^2\) with overlaps counted
only once. In the remainder, [V] forces some coordinate below
\(v\) for deficiency, and Theorem 1 forces two below four because
the remaining mass is at least \(uL\), hence on [P]'s plateau.
This gives the claimed upper cover even if the three squares
overlap. For the small lower squares the seam cost is the larger
end width: overlap contributes just one interface and the rest
is exposed. Direct integration gives \(x_i=w_i/2+\pi/12-\sqrt3/8\);
the peak width is less than \(0.587\) and the perimeter expression
is strict for \(\max x_i<t\). These squares are disjoint because
\(H>3t\).

For \(H>12\) all three \([u,4]^2\) corners are present and disjoint.
On a fixed base, \([Lu,4L]^2\) is a compact subset of the positive
**physical** mass quadrant. Thus [L, Theorem 1] gives one common
period bound for all pairs, identifying the corner profile with the
two-finite-chamber infinite-product profile, not the opposite-end
bridge. Each corner contributes exactly \(|\mathcal C_N|\); dividing
by \(H^2/2\) and adding the edge contribution gives precisely the
coefficient \(6|\mathcal C_N|-9u^2\). Neither an evaluated corner
constant nor a uniform stabilization period over all bases is claimed.
