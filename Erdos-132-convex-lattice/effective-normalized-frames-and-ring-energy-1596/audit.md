# Independent internal audit: normalized frames and rare distances

**2026-12-12. Verdict: PASS on the stated quantitative theorem.**
A classical argument using specified earlier results, not a new Lean
verification, external peer review or priority assertion. A realized
positive distance is rare when its multiplicity in unordered pairs of
the n given distinct planar points is at most n.

Frozen SHA-256:

    theorem.md  46d765d1822149113bcfb6cc089ca0b4a787747986061a60170ab0ee6d2ece08
    verify.py   2f7601b29ee873207b36747eff9f33eca6b6dd6d77d9da4f378b08f2d6a4d6ed
    replay.txt  3da1636bffe706f878af2df67f22d2224890b7e9439fe71a2d75c201c0cc70f8

For each integer K ≥ 1, n ≥ 2^24072 K^(441/2) forces **more than K**
rare distances. In particular the uniform lower bound is Ω(n^(2/441)).
The separate K = 1 argument gives at least two for n ≥ 10^933. This
does not prove the first question for every n ≥ 5, the optimal threshold,
or nearly linear growth.

## New steps reconstructed

**Product of two circles.** Fix the two target radii throughout a single
incidence count. Proportional hyperplane equations force a *common*
nonzero scalar u on both pins. The equation for u is
(u−1)(u(|p|²−|q|²)−(a²−b²)) = 0. It is nontrivial off the matched locus,
including if the radii are equal or the constant term of the hyperplane
vanishes. For any affine plane in that hyperplane, projections both of
rank ≤ 1 give at most 2·2 points. With a rank-two projection the other
coordinate is affine in the first. Its norm constraint has at most four
zeros on the unit circle unless identically satisfied. The latter either
makes one coordinate constant, contradicting nonzero pins, or gives an
orthogonal map. Then equal products and equal sums of squares force the
same two positive radii as multisets, excluded by definition.

On each axis cut a cyclic block partition at the two cosine extrema.
There are at most t+2 pieces including any seam, with endpoints assigned
once. On each arc pair the solution indices, after reversal if necessary,
are ordered in both axes. Summing the two list sizes over four arc pairs
visits at most 4t+8 cells, not an upper bound on the number of solutions.
The product lies on a sphere, so triples of different points cannot be
collinear. Each s-point hyperplane contribution gives at least
(s−4)₊⁴ ordered affine-independent quadruples, each determining one
hyperplane and hence at most two ordered pin pairs. Hölder in each cell
and over t² cells, using Vᵢ ≤ 4m²/t² and ΣNᵢ ≤ 12tn², gives exactly
48tn² + 4·2^(1/4)·12^(3/4) m²n^(3/2)t^(−3/4). The latter coefficient
is below 32. No generic-position assumption on the targets was used.

**Circle energy.** A center in the set removes at most one pin. For one
positive shell the degree-two chord bound applies; only the radius itself
can acquire further pairs. For m ≥ 3n/4 and at least two shells, use
distinct pin radii with the same largest target. The overlap input from
[1213 §1](../effective-anchor104-1213/theorem.md) does not presuppose
absence of heavy circles. I checked [CircleAuxCommon](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L250-L346)
and [ENRElem](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ENRElem.lean#L225-L236):
eight convex/concave pieces, five exceptional values, constant 16, and
difference-product ≤ 9n². At e = 1/32, δ = 1/512 each of
512³·81/(e²δ³), 5120/(e²δ) and 10/δ is below 2^72; 4K+4 ≤ 128K.
Thus the stated overlap ≤ n/512 and union contradiction apply.

Below 3n/4 the lower energy includes coincidences and is at least
(127/128)²/(33/64) times nM², exceeding 15nM²/8. Equal target radii
force equal pin radii on the matched locus; choosing the second target
then has at most two possibilities. For r ≤ m/2 this costs at most
m²(n+m). With two targets the cross matches force reversed pin radii;
their total ≤ 4mr² ≤ rnM. The full matched coefficient relative to nM²
is then ≤ (2m+r)/(m+r) ≤ 5/3. Hence unmatched energy ≥ nM²/8 in both
regimes. From n^(1/3) ≥ 2^32 Q² we have 1 ≤ t ≤ m and each ordered
radius-pair contribution ≤ (19/2048)nm². Four such contributions are
less than nM²/8. There is no need to assume o(n) distinct distances.

**Frame moment.** The total number of coincidences is at least m³/(4T)
by Cauchy–Schwarz on the union, so the second moment over m² choices
(z,k) is at least m⁴/(16T²). For fixed i,j,k the common input
h_k⁻¹ h_j z lies in P and is injective in z; its image under
h_k⁻¹ h_i h_j⁻¹ h_k is h_k⁻¹ h_i z in P. We only need an upper bound
by the full domain size, not an equality. Distinct i give distinct
frames. Diagonal and translation terms together are ≤ 3m³ by the
translation bound for strictly convex P; compare [AnchorsAux3](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux3.lean#L167-L171).

For a fixed nonidentity rotation the conjugates have a common nonzero
angle and centers h_k⁻¹ w. Two different centers make their values at a
common input differ by a fixed nonzero vector, so at most two inputs can
be shared. Equal centers repeat the same domain at most f_w times. This
gives H²/m ≤ f_w H + 2m², hence H ≤ mf_w + √2 m^(3/2). The rotation
center w cannot be zero since the two frames have different preimages
of zero. Thus each inverse-image class is on a genuine circle of radius
|w|. Distinct classes intersect in at most one index: two direct isometries
agreeing on two distinct inputs coincide. If L counts incidences with
classes larger than 2√m, Cauchy–Schwarz gives L²/m ≤ L + L²/(4m),
even yielding L ≤ 4m/3. The sum of f_w E_w over small maxima costs at
most 2m^(5/2); over large maxima use E_w ≤ 2m^(3/2)+R L_w and
Σ f_w ≤ Σ L_w ≤ 2m to get 4m^(5/2)+2mR². This proves the claimed
upper moment. The hypothesis √m ≥ 512 T² absorbs the 16m^(7/2)
term and gives R ≥ m/(8T). This estimate counts ordered indices and
does not assume that the same z works for different triples.

**Sparse anchors.** As in the cited [Mehta statement](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L25),
the chain consists of points **of A**. This matters for both distances
being in D₀. Every application below is to such a chain. On each side
of a point the distance grows by at least half the next step; the sector
also works in reverse. Positions in one half-open interval of length s
span a consecutive stretch of total length < 2s. Cutting out the step
that first crosses cumulative length s leaves at most two subchains of
length ≤ s. This proves the bound 4B+1 including the starting point.
Each distance belongs to at most three interval neighborhoods. At most
n/(2(4B+1)q) intervals are heavy, removing at most m/2 sites per
frame. The second distance is in the three-interval neighborhood by the
triangle inequality, including exact endpoints. The two distances give
at most two intersection points since s > 0. Thus T = 2^9 b q² suffices
by 12·41 ≤ 512. The frame size requirement costs n ≥ 2^54 b⁴q⁹;
the circle call at Q = 2^12 bq³ costs n ≥ 2^168 b⁶q^18, which dominates.

## Audit of substitutions, not of the old global cutoffs

I used the pinned [repository tree](https://github.com/blakestone-x/math/tree/358f0ebb3a367140066c986d73221d21bda84e90/Erdos-132-convex-lattice)
and [Mehta source](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances).
The older large envelopes are not assumptions of the local calculations
after replacing the actual sparse-anchor and circle calls.

- [1218 §§1–5](../effective-three-column-1218/theorem.md) uses the finite
  normalized 3-by-5 rigidity bound (K35ClassesAux and K35Classes), not a
  large-n lemma. In the noncollinear case the fixed-length realization
  is isolated; a singular irreducible factor uses a nonzero derivative,
  while a smooth one needs a third column cutting it. The factors, charts
  and intersections give 8192 shapes per recording. Collinear bases use
  the varying projection formula. In particular, retaining the marked
  neighbors and the extra collinear-row lists gives the stated class
  bounds, not merely a list of unmarked distances. For the split-row
  reflection case the second core neighbor rules out a row through p,
  and the strict cross-support projections place the opposite neighbors
  off the first row. Thus the combined pool gives a shared witness.
- [1214 linear extraction](../effective-linear-power-1214/linear.md)
  orients every induced top-length graph with outdegree ≤ 10J², and the
  fixed transverse-support fiber has size ≤ J by the monotone angular
  comparison. The two conflict tests leave a fraction ≥ 1/(2^10 J³).
  The respective losses in powers of J are 2+6+3 or 0+8+3, both 11.
  The separation and shared/split arguments of [1209](../effective-transverse-power-1209/theorem.md)
  use no additional threshold; see also DeepAuxSep lines 78–109.
  Thus ρ⁻¹ = 2^47 L J^11. ChainSelect gives q = 12J/ρ, B = 5,
  since n ≥ 4J/ρ absorbs its 2J additive error. With J = 2^105 K
  and L ≤ 2^17 K^(1/4), this gives q ≤ 2^1328 K^(49/4) and the
  leading size 2^24072 K^(441/2).
- [1211 §§1–3](../effective-pooled-power-1211/theorem.md) uses the
  [simple-graph crossing inequality, Theorem 1](https://www.cs.tau.ac.il/~michas/szekely.pdf)
  with threshold 4N and denominator 100N². The constant 900 is enough
  both below the preliminary cutoffs and after the arc thinning. The
  translated grid then gives |T| > n/(30720 K^(1/4)) > 2n/L.
  For each short length the subchain cap 8K²+2 follows from two
  anchors with at most 2K distances. With q = 24KJL and b = K² the
  threshold is at most 2^2454 K^(105/2). The 2J chain-selection error
  per length is absorbed by n ≥ 8KJL.
- For the three layers [1199 §3](../effective-mehta-threshold-1199/theorem.md)
  and FewAuxMain lines 332–349 require two circle densities, a pair
  bound and the explicit ceiling. The 36 directions and 81 width bins
  use N = 8748 arcs in total. Disjoint assignment preserves all arc
  conditions and one recomputes the boundary ranks. The two reciprocal
  circle densities are ≤ 2^227 K², costing at most 2^1458 K^12.
  FewAuxPair lines 185–269 and FewAuxBad lines 24–32, 130–139 use
  separate lists of block lengths and an anchor call with B = 1.
  Substituting 2^14 J⁹ for the list size costs reciprocal density at most
  2(32N²J²+1)(2^14 J⁹+1) ≤ 2^1203 K^11 and size 2^21822 K^198.
  In fact 2^1202 suffices in that density bound. The remaining size
  ceiling is ≤ 2^245 K². Explicit two-anchor, core and chain thresholds
  are all smaller than the leading size. The previous deep-vertex and
  many-band thresholds are not invoked.
- For the mean over rich top lengths retain the *sharper*
  L ≤ 65537 K^(1/4) in 1211 §4. In particular
  65537(6·46656+1) < 2^35. The layer mean ≤ n/L, nonexceptional
  exterior mean ≤ n/(4L), and exceptional exterior contribution
  ≤ 80n/(2^12 L) < n/(8L) contradict the core lower bound > 3n/(2L).
  The floor in the asymptotic inversion preserves the asserted lower
  bound since the number of rare distances is an integer strictly above K.

**Two-distance cutoff.** For [1215](../effective-opposite-bins-1215/theorem.md)
use the [1218 replacement lists](../effective-three-column-1218/two-distance.md).
The diameter and second-distance bounds are for arbitrary planar sets;
see [Morić and Pritchard, introduction](https://arxiv.org/pdf/1103.0412#page=1).
All second-largest edges occur in B₂, which still realizes both top
lengths. For J = 10⁴, h = 10⁻⁸, the direct circle input 10J² and
minimum-distance chain input 12J/h are below 10^49. The opposite-bin
argument uses strict slope exclusion at the angular boundary; separation
of the two arcs suffices for FewAuxPair.occ_no_cross, without a width
hypothesis. The bad-cell subset inherits the same ordering constraint.
The maximum reciprocal density 10^49 uses B = 1; the minimum-distance
chain uses B = 2. With b = 1 the largest threshold
2^168·10^882 is strictly below 10^933. The unordered lower coefficient
is 3325.00070001, above 3320. The boundary, good and bad terms are
respectively below 15, 3210 and 95, including the additive 288-cell
error. No appeal to the older 10^5357 or 10^7650 thresholds remains.

## Reproduction and prior art

The submitted program reproduced replay.txt byte for byte. Independently,
crosscheck.py computes directed coefficient ceilings and rational bounds
including the original 1215 good-cell, boundary and bad-cell terms. Run
with Python 3 and assertions enabled; neither checker verifies geometry.

[Mehta's pinned development](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md)
proves divergence, not this rate. [Sheffer, Zahl and de Zeeuw,
*Few distinct distances implies no heavy lines or circles*](https://arxiv.org/pdf/1308.5620),
Theorem 1.5 and §4, give the circle threshold at exponent 5/6 under the
different condition of o(n) distinct distances. Here the available count
is only n/2+K; the matched-shell accounting is essential. [Cinna Davis,
*A power lower bound for the number of rare distances in the plane*](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/)
reports exponent 1/32768 (11 December 2026), a separate written argument.
No assertion about the correctness of that independent proof or about
absolute priority follows from this comparison.
