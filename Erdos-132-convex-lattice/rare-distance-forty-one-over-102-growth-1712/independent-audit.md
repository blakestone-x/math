# Independent proof audit: all local placements and the 41/102 bound

**Verdict: internal mathematical review passed on the fixed files below.**
I did not author this argument. I checked the transfer to many placements
per site, the comparison and concentration estimates, the class trimming
and the final motion contradiction. I found no unresolved mathematical
objection. This is neither outside peer review nor machine verification
of the proof. The replay is a diagnostic, not an exhaustive proof.

## Scope

For planar sets with at most n/128 rare positive distances, the theorem
bounds the total multiplicity of the top J distances by o(nJ) for growing
J = O(n^(41/102)/log(2n)^8). The resulting rare-distance lower bound
grows faster than n^(41/102)/log(2n)^8. The comparison with n^(2/5)
uses the positive power difference 1/510. There is no evaluated onset
and no claim settling the two-distance assertion for every finite size.

## Proof checks

1. **Input pool and widths.** The proof takes the smaller growing J
   range from 1693. On the remaining contradiction sequence D ≫ J,
   the inherited hereditary and biclique estimates yield H/D ≪ L.
   The circle deletion cost n^(11/12) is negligible compared with n/L.
   The supporting-slope argument keeps the original witnesses and
   trims the undirected violation degrees, so the long-index-gap
   displacement and line bounds are inherited by every ordered
   subsequence. This is the necessary part of the 1640 transfer; its
   older restrictions on parameters are not needed for these steps.

   Rebuilding groups on P does not drop the final incomplete group's
   tests. Each radial-order inversion on a fixed side forces a steep
   pair; the extreme inversion spans at most 3B+2 sites including
   excluded ones. Thus a column splits usable anchors in O(1) groups.
   The 1664 disk-packing count 342/δ² at δ = 256√(s/B) is below
   B/(100s). A part subdivision retains order m anchor sites. A
   placement has O(B) bad tests regardless of how often its owner
   recurs. Weighting each group by O(Bs^(l−1)) placements yields
   total usable width O(Mn√(Bs)), so the narrow records have the
   asserted support. Two distinct anchors give at most two tests per
   record even for collinear triples and zero-distance entries.

2. **Selection and repeated owners.** With placement count M, support
   V and cross-shape cost O(M² C_*), assigning records to a largest
   shape erases at most O(M√(V C_*)) incidences. For triples,
   V/m² ≪ Xs/n, exactly the required normalization. After assignment
   the shape supports are disjoint. The high-support deletion cuts
   few placements, and the surviving shape chosen by average retains
   a constant fraction of its placement count on one orientation.
   Fixing the normalized ordered triple makes the preimage under each
   frame unique. The frame is determined by owner and first partner,
   hence r = O(ms), not necessarily O(m). The two union bounds in
   (A4) are respectively O(Vr/M) and O(nq√(Bs)) before division
   by m. No distinct-owner or distinct-third-partner assumption is
   required.

3. **Conics.** For a collinear triple the affine relation between
   difference coordinates fixes the signed ratio and the squared
   first length, or else comparisons cost at most a line's worth
   of sites. For noncollinear triples each F_G+δ_j has a unique zero
   and is nonnegative everywhere. If three different F_G lay on a
   coefficient line, one would be a strict convex combination of
   the others, forcing common zeros for all three j and identical
   ordered shapes. Thus for a fixed first placement there is no
   proportionality among the nondegenerate comparison conics of
   different comparing shapes.

   In a circular comparison the affine test map has linear part μU.
   Equality around the full circle forces the anchor radii μa and a
   about the respective comparison centers, while the test radii
   are a and μa. These are the actual circumcenters by
   noncollinearity. A common weak sign at each placement's own
   center rules this out, since μ ≠ 1. This is not a sign taken
   about one unrelated external center.

   I checked [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1)
   for the parameter-space hypothesis and exponents. The incidence
   exponent with ε applies to the **number of curves**. Summing
   integer weight layers with total W ≤ n² pays at most n^(2ε)
   for that loss. For d=5 the light-shape cap √M yields, after
   division by M, the terms m^(2/3) M^(−1/6) and
   n^(2ε) m^(10/21) M^(−1/21). For two heavy shapes the canonical
   noncircular conic has bounded isometry stabilizer: its quadratic
   eigendirections are distinct and a preserving nonzero translation
   is impossible. Images among first placements therefore have
   multiplicity at most eight, even allowing reflections and repeated
   owners. Dividing by the first multiplicity >√M and then summing
   with the full second multiplicity gives the same bounds. Empty,
   singleton and line-pair cases do not need this stabilizer bound.

4. **Concentration.** A single dyadic range can satisfy both lower
   bounds (C2) because the sum over ranges of the proposed lower
   bounds is O(n/L²). For the radial case a fixed image of the shell
   center admits at most 2T owners, and the owner and that image
   determine the direct frame since the center is not in P. The lift
   has fibers of size at most two, with distinct lines for distinct
   center-radius pairs. The first term of (C5), cubed, uses the
   product of the two bounds on η, not the square of either estimate
   separately. This gives B^(3/2) q^5/(√s T); the dyadic correction
   is (T/t)^(−1/6).

   In the other case the two center coordinates, first half-width,
   common radial order and projected half-width in the sum direction
   recover the ordered Gram entries and test radius. The owner
   shell cap times two partner choices gives weight ≤4T. The
   degree-eight equation is homogeneous: H_j has degree two and
   U_j degree four. Subtracting the two monic quadratics and
   eliminating without division covers equal center coordinates;
   the derivative at the given smooth example is −4 in N₂.
   Distinct nondegenerate ellipses in this fixed family meet the
   no-common-component requirement. At d=4, (Q1) has the nonlinear
   term n^(2ε) V^(1/2) (Mk)^(7/8) T^(1/8). Its critical power
   before ε is −1/272 using the **same** shell exponent in k and
   T. The resulting concentration is uniform over centers before
   any pins or frame deletions.

5. **Pins and removal.** The co-occurrence graph on a union subset
   uses at most n distances even though the union need not be a
   subset of the original point set: each counted pair occurs in
   one rigid image. [Guth–Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5)
   applies on the union subset itself, and the zero term is at most
   its cardinality squared. The logarithm stays O(L) because r m is
   polynomial in n. The dyadic selection provides both a density
   floor and a fractional power of u: the sums of 1/L and u^(1/20)
   over retained classes are each bounded. Cauchy–Schwarz gives
   at least p²νm/2 eligible pin points, hence the row bound of (P1).

   The cap at m frames is imposed **after** pin one by retaining the
   largest sets. It preserves density and leaves a₁ ≫ ns/X since
   ns/X ≤ m. Nonsingleton inverse classes are finite and distinct
   ones share at most one frame. Double-counting memberships above
   2√a₁ gives total ≤2a₁. The uniform little-o shell loss is thus
   o(a₁ n/L²), smaller than p₁ a₁ m. Trimming also deletes each
   class's point w, including w=0. For any surviving large class
   and pin two, x≠w, and the preimages of x in that class are
   distinct because two inverse direct isometries agreeing on w
   and x would coincide. These preimages lie on a positive-radius
   circle with at most t sites; the cap persists under further
   index restrictions. The earlier pin need not remain in the sets.

   Substituting the third and second pin bounds in that order gives
   powers of u₃, u₂, u₁ equal to z+3/4, (7+57z)/40 and (45z−9)/80.
   All are positive for z = 1/2, 1, 2. After using the bounds for
   a₁ and η, the X and s powers are (1+11z)/8 and (1−5z)/8.
   In particular the square-root motion term uses √B=√X/q².

6. **Motion count.** In the inverse-line projection the same real
   functional is used on both complex coordinates after rotating
   away the exceptional slope. Distinct parallel intercepts and
   finitely many distinct intersections can be separated even when
   original intercepts repeat. Thus small-class pair totals have
   the stated 3/2 moment, including classes over zero.

   For aligned rotations, owners are distinct **inside that rotation
   fiber** and their counts sum to the number of frames over fibers.
   Long-gap displacement multiplicity and short-gap total pair
   count give the stated ℓ² bound for each subset in the original
   index order. Summing Cauchy–Schwarz over fibers and k gives
   O(Bma²), including identity translations.

   For nonidentity angles, fixing a common input makes the output
   injective in the rotation center. The squared output weights
   over small classes sum to at most a+S_w. The O(B) short-gap
   neighbors per output and the fixed displacement for long gaps
   give O(m√B a^(5/2)) after summation, using a≤m at this stage.
   Large target classes with small sources cost O(ma^(5/2)).
   For large sources at w, fixing the rotation and first frame
   determines the second, giving multiplicity ≤W_w. With two
   different target centers their output displacements lie on a
   fixed positive-radius circle, distinct for distinct rotations.
   Summing displacement counts over that circle is O(m^(4/3)) by
   equal-radius incidences on the m translated circles. The resulting
   quadratic bound on Z_w gives the two final terms of (M1). This
   reasoning never aggregates repeated owners as distinct points.

The five critical log powers are all negative, as below. The theorem
uses the earlier geometric and incidence inputs as cited; this review
does not independently reprove those external theorems.

## Files reviewed (SHA-256)

```
1f8fd731493d23f8bdf80fa0dc700d72f6fad2e3df348d4956c3a6d5522b956c  concentration.md
ab7f3b4eb4c03231467a80c769b05dee5d40479fadaf01006ecf3b3db389e882  conics.md
5165d6d0f35a2e1d06dcff868517580643bd7c4b8da4c3f6830aaf6e80afb135  motions.md
550f6c631acd56fe0a4b0878290c9aa2e7af38c9ce2cdc0f99c9ec482ae331c6  pins.md
aab268d23bf4783c35762eee9040e0144fec8f6c386f3ee501e4026d0e6cc7d7  placements.md
002efa54044854ca6f8d963a8c206db2dcdfeda785610b35ffc6d5cccf619ca2  theorem.md
74bb6cd662f47fe6742affe145cb9fc4f0e311cfc514585695a4f14bc74b6c16  verify.py
a5c0abf126196a26681ced416e5160368e147eaeead797234f6bd3511d92fdb1  replay.txt
```

## Cold replay

Python 3 with assertions enabled: `python3 -B verify.py | diff -u replay.txt -`.
No differences. Exact diagnostic output:

```
exponents: 21 checks; critical log powers: conic ST=-1/6, radial selection=-1, lifted line cube=-1/2, small class=-17/8, large class=-7/4
ellipses: 101376 records, 2273 primitive curves, 40 ambiguities before ordering, 18550 retained repeats, 2112 ties; max weight 16
circumcenter signs: 60480 strict swaps; 20160 ties
motions: 40 frames, 2 owners, 42 sites, 382 inverse classes of size >=2, 2 large at zero, 420 post-trim pins; second moment 413200
```
