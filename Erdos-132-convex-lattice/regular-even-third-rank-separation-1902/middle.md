# A forbidden middle contact across an empty distance interval

## A local rule

Let a finite set of distinct planar points have diameter D. Suppose
d<L are positive lengths with no pair length strictly between them,
and D<√2 d. At **any** pin X the directions from X to points at
distance d lie in an arc of width <π/2: all pairwise angular differences
are <π/2 by the chord bound. Unwrap in the interval of width π centered
at one such direction; then the extreme difference is itself <π/2.

Take three d-targets E,W,F in this angular order, not necessarily
consecutive. If P is any site with |PW|=L, then
```
                      max(|PE|, |PF|) > L.                  (1)
```
There is no requirement that P be farthest from W or that the four
targets and witnesses be hull vertices.

To prove (1), translate X to zero. Write e,w,f for the three unit
directions and p for the vector to P. Then p≠0 since L>d. For a
direction v in the triple the inequality |p−dv|≤d is equivalent to
```
                     p·v ≥ |p|²/(2d) =: c > 0.
```
It fails for w. Since w is a positive linear combination of e,f
with coefficient sum strictly greater than one (strict convexity of
the unit circle), it must fail for e or f, say e. If (1) fails,
the empty interval now gives |p−de|=L=|p−dw|. Thus p is parallel
to e+w. If it points along e+w, f makes strictly greater angle
with this bisector than e,w do, giving |p−df|>L. If it points
oppositely, all three projections onto p are negative, by the acute
arc. We get |p−df|>d, hence also |p−df|=L. Two circles of distinct
radii cannot have the three common points d e, d w, d f. Both
possibilities are contradictions.

## The third-largest rank

Normalize the second-largest distinct length to 1, and suppose
the third-largest d exists with D<√2 d. Count unordered pairs.
Write A for the diameter endpoints, B for all other sites incident
to a unit pair, and I for the rest. Put a=|A|, b=|B|, n=a+b+|I|.
The d-graph has an edge between sites exactly d apart. Let I₁ be
vertices of positive degree in the d-graph on I alone, and put
I₀=I∖I₁. Write i₀,i₁ for their sizes and ℓ for the number of
vertices of degree one in this graph on I.

1. Every X, even outside B, sees at most two B targets at d. Indeed
   apply (1) to any three B targets and a unit partner of the middle
   one. Both extremes, not in A, are within one of every site.
   More generally no B target is middle among targets outside A.
2. If X is outside I₁ it sees at most two targets at d in B∪I₁.
   To see the additional constraint, let W∈I₁ be a middle target
   and P∈I any d-neighbor of W in I. If P≠X then p≠0 and the
   directions e,w,f as above satisfy p·e,p·f≥|p|²/(2d), since
   every site is within d of P. Thus p·w>|p|²/(2d), impossible.
   This holds even if the bracketing targets belong to A.
   Consequently such a middle W is possible only at the pin X
   that is its **sole** d-neighbor in I.
3. Therefore the number of induced d-edges on B∪I₁ is at most
   b+i₁+ℓ/2. Indeed over those pins the extreme positions count
   at most 2(b+i₁) and the middle exceptions at most ℓ, before
   dividing by two.

If the diameter graph is a matching, there is also a precise
necessary exception for a middle B target W among **all** d
targets. For every unit partner P of W, all earlier targets or
all later targets must be diameter mates of P, by (1) applied to
every choice of one target on each side. In particular W is second
or penultimate in the list and P is the mate of a corresponding
outer A target. For three targets the two sides may account for
different partners. This is only a necessary condition.

For an incidence bound let e_A count d-pairs in A, and let c₀
bound the number of d-targets in A from each site of I₀. Write
μ(d) for the total d count. The preceding results give
```
        μ(d) ≤ e_A + b+i₁+ℓ/2 + 2a + (2+c₀)i₀.              (2)
```
Indeed each A source contributes at most two edges to B∪I₁,
and each I₀ source contributes at most two to B∪I₁ and c₀ to
A. No I₀–I₀ or I₀–I₁ edges occur. All three claims and the
bound (2) are independent of the matching hypothesis.

For the regular even polygons in the [companion separation
argument](theorem.md), when r>1/2 and the second rank is heavy,
```
        d > x = D cos(π/k) ≥ D/√2.
```
Thus e_A=0, and one may take c₀=2: a circle of radius d intersects
the circumcircle of radius R<d in at most two points. In particular
```
                  μ(d) ≤ n+a+ℓ/2+3i₀.                       (3)
```
This is a structural upper bound, not a proof of μ(d)≤n. The
forbidden-middle rule applies at any gap satisfying its hypotheses,
not just in regular configurations or at the third rank.
