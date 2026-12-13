# Independent internal audit: five-vertex path and larger star

**PASS, batch 2303.** Independent forest referee (AI, 2026-12-13 UTC).
Scope reviewed: nineteen sites, at least twelve strict hull
vertices, a five-vertex path and one star with at least three
leaves off the isolates, at least one unit cut. In these cases
either the unit or the minimum distance occurs at most nineteen
times. That is a two-rank dichotomy, **not** a claim about the
third-largest distance. Internal review is not formal verification
or external peer review.

## Inputs

```
16eaa8863e312956c4f18af0433630d1d3fdd440f4f9d7c16daf9b16b73fb012  replay.txt
e38ce06c241df574d7dea4a6fa944068d38ec9c6e3d0e1afe4e6d83277d70db0  theorem.md
01e40a24b0ae2e54fb8b785bc8fbd27c2ed81ac8efff15b0fb349c767d5841eb  verify.py
```

SHA-256 of these files concatenated in this order:
`e647a74a99f2e40f25ca7ebe5fdcfcf068de288fff78dc86bc1485d51035a3ff`.
A cold run of the supplied verifier matched [replay.txt](replay.txt)
exactly. I checked the five cited local inputs at commit
`dbc4137f03d35c208495fb8eb2623bcbf4227971`.

## Reconstruction

1. Every spoke crosses a diameter of the other component.
   In the unit lens of that diameter, two same-side mates
   have separation strictly below one by comparison from the
   higher mate to the farther endpoint. This supplies three
   distinct lengths without invoking a rank census. For any
   site other than the star center, the squared distance on
   the leaf circle is strictly convex in angle on the entire
   short span of leaf directions: their dot products with
   the given site's direction are positive by the diameter
   bound. The extreme leaves have no other diameter mate.
   Thus 2156 §1 removes no unit pair, and restores all
   possible original minimum edges when we bring the leaves
   back for the short count.
2. Path crossings and reversal give the indicated order.
   The terminal path edges 04 and 25 together with 36
   induce exactly three independent diameters. At least one
   projective direction gap is at most π/3, so exchanging
   heads proves D≤2/√3<1.16. The inequalities
   w<p/√3≤1/(3√3)<√3/8 are strict where needed; the last
   comparison squared is 1/27<3/64.
3. The second inactive site required by 1030 always exists.
   Retained arcs have a strict interior witness in their
   common intersection. If a retained mate has a second
   mate, the point F in the proof has squared distance
   1+hVZ² to Z, exactly unit distance to V and all other
   required distances below one since D(D−1)<1. Interpolating
   to the strict midpoint gives positive arc length. The
   tight normal order and absence of a third active contact
   give at most one double per transition. The two occupied
   gap pairs are disjoint, and a double cannot bridge a cut.
   Applying 1960 to the retained graph uses two nonsingle-edge
   components and zero fan-interior defects. It leaves
   6−2r active marks, 4r arms and c−r cut edges **as upper
   bounds**; counting all inactives then gives
   u+i≤s+o+r−3 and 2(u+i)≤8−c+r. These force i≤2 and a
   selected seam, hence m<w. There is no equality case m=w.
4. On the original forest 2106 §1 leaves only sibling
   minimum edges among the actives. Their count is at most
   u+1, not u. In 2221(a) the matching covers only B sites
   whose supports can all be diameter mates of their matched
   active. In particular the two forbidden categories, cut
   endpoints and ordinary doubles, are disjoint. The B graph
   has at most ten vertices and no cycle. The cover deduction
   on I pays its only possible internal edge. Thus
   9−2i≤9+u−2i+k−ε≤q≤11−u−i−c−o.
   The **lower** estimate o≥u+i−r−1 from the unit count
   and **upper** estimate u+c+o≤2+i from the minimum count
   give 2u+c−r≤3. In the other direction c≥2r and u,r≥1
   give 2u+c−r≥2u+r≥3.
5. Equality forces u=r=1,c=2,o=i−1 and every upper bound
   in those two chains to be tight. In particular s=4,
   k=1, ε=2 and q=b−c−o. The last identity exhausts every
   eligible site, not merely four unspecified matches.
   Each actual seam double must be matched precisely at its
   common pivot, unique in a forest. Consequently F(z)=m
   at all four seams. Strict monotonicity equalizes their
   spans, while the extreme leaf span is at most 2m because
   both consecutive sibling gaps are minimum.
6. Expanding the difference of squared lengths on 0,4,1,5
   gives exactly 2(Z₀−Z₁)·(Z₅−Z₄). The outer length 05
   is at most one. Hence p≤2d₀₁d₄₅≤8m², whereas
   m<√3/8 and p=w²+√3w give 8m²<√3m<p. This uses neither
   a third-rank condition nor an assumption that all short
   labels are rich.

The optional 39-pair check is consistent: a matched pair
forces m≥σ, the two consecutive sibling edges exclude a
third short active edge by the double-angle chord comparison,
the ten-isolate plane graph has at most 27−b edges, and
the closed-threshold part of 2221 contributes at most 18
more. This optional check is unnecessary for equality of
the seam spans.

## Independent calculation

Run `python3 -IB diagnostic.py` and compare to
[diagnostic.txt](diagnostic.txt). No author code is imported.
I inserted the third original star leaf explicitly before
testing cut gaps; 24 crossing embeddings become eight with a
fixed interior leaf. Testing all strict diagonal sums recovers
the six candidate marks and the two separate two-mark losses.
Enumerating subsets of labeled transitions and the available
single populations gives six labeled survivors, two for i=1
and four for i=2, each with zero slack in both counts. The
supplement also checks the signed hinge coefficients and
the rational scale margins.
