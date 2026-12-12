# Five-distinct-deficit subcubic diameter pentagons have at most one free algebraic parameter

**Theorem.** Consider a planar set with at most eight distances, diameter vertex-cover number at least four, maximum diameter degree at most three, and a diameter five-cycle with five distinct turn deficits. Up to Euclidean similarity and finite choices of distance labels, a witness consisting of the five trunk vertices and three required leaves belongs to an algebraic family of dimension at most one. The whole set, at size seventeen, also has an algebraic completion of dimension at most one. This does not exclude the remaining curves or assert that such a set exists.

A **deficit** is the acute angle between the two diameter spokes at a trunk vertex. By the [odd-trunk reduction](../diameter-odd-trunk-two-deficits.md), all deficits are strictly between zero and π/3, sum to π, and the directed unit-edge rotation across a deficit t is `−exp(−it)`. By the [three-leaf witness lemma](../c5-nonregular-shape-and-finite-support.md#2-a-three-leaf-witness-always-exists-with-consecutive-hosts), three consecutive trunk sites in diameter traversal can be chosen with distinct leaves. Indeed all additional diameter edges are leaves at the trunk, and subcubicity permits at most one per site. For any set of supported sites J the diameter cover number is `|J|+τ(C5−J)`. This is at most three for |J|≤2; for |J|=3 it is at least four exactly when the unsupported pair is trunk-adjacent. If there are four or five supported sites, one can choose three consecutive ones. Neither direction uses a diameter-multiplicity bound.

## 1. Three triangular split relations

At a supported trunk vertex O, the two old unit neighbors L,R are consecutive in the ordinary convex boundary order. The new leaf W lies strictly in their intervening arc on the unit circle about O. For example, after putting O at convex index zero, its old neighbors have indices 2,3. The leaf edge OW is disjoint from both diameter edges (2,4) and (1,3), and must cross them properly, forcing W into the intersection of the two corresponding boundary arcs, namely (2,3). This argument uses the strict convexity of diameter endpoints noted in the [diameter-edge crossing proof](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support).

Angleify a nonunit distance d by `2arcsin(d/2)`. The trunk has exactly five nonunit levels, its distinct deficits, since each deficit is the chord angle of one ordinary boundary side. Apart from the unit label, at most two extra (novel) angleified levels can occur. At each of the three chosen leaves, its distances to the two unit trunk neighbors have angleified values a,b that satisfy
```
a+b = θ_O,   0<a,b<θ_O.
```
Fix the angle labels in these three equations. The corresponding rows are linearly independent: order the target deficits by their sizes, and in any purported row dependence take the largest target whose row has nonzero coefficient. No smaller target row has it as an addend. Its coefficient cannot cancel.

The two novel columns have rank at most two. Therefore a nonzero integer row combination eliminates them, leaving a nontrivial homogeneous linear relation among the five old deficits. Explicitly, the old coefficient vector is nonzero by independence of the split rows, and it cannot be a nonzero constant vector on any physical chart: all five old deficits sum to π, whereas its homogeneous relation equals zero. If only one novel level occurs, one simply omits the vacant column. The exact combinatorial checker confirms all possible novel-column shapes arising from a split into two addends.

## 2. No nontrivial monomial relation is automatic on the closure surface

Normalize the first directed unit edge to 1 and denote the other four edge directions by x,y,t,z in traversal order. Since they have unit modulus, closure and its conjugate give
```
1+x+y+t+z=0,    1+x^(-1)+y^(-1)+t^(-1)+z^(-1)=0.
```
Write `P=1+x+y` and `Q=xy+x+y`. On `PQ≠0` one may eliminate z to get
```
z=−P−t,       t²+Pt+Pxy/Q=0.
```
All physical supports are in this open set: P cannot vanish because three consecutive unit directions would then form an equilateral triple, contradicting the strict star turning interval `(2π/3,π)`; also Q/(xy)=conj(P) on the unit torus. The discriminant is
```
Δ=P(PQ−4xy)/Q.
```
At the divisor P=0 it has valuation one: under x=−1−y, Q=−(y²+y+1) and xy=−y(1+y), both nonzero polynomials. In particular gcd(P,Q)=1, and the original cleared t equation is primitive (its top coefficient is Q and its constant term is Pxy). Hence it is not a square in the rational function field C(x,y). The localized closure surface is irreducible of dimension two: the equation is monic quadratic over the localized base ring and irreducible over its fraction field. The quotient embeds in its fraction field extension by the degree-two division algorithm.

There is no nontrivial monomial constant on this surface. Suppose `x^a y^b t^c z^d∈C*` for integers a,b,c,d. Quadratic conjugation interchanges t,z and fixes x,y. Dividing the two identities gives `(t/z)^(c−d)=1`. The ratio cannot be a constant root of unity: if it were, either t+z=0 (impossible in this open set) or t would be rational in x,y. Thus c=d. As `tz=Pxy/Q`, the valuation at P now gives c=0, and the independent x,y then give a=b=0.

For any nonzero homogeneous old relation `Σ c_i θ_i=0` obtained above, multiply the unit step ratios across the turns with those integer exponents. Since each step ratio is `−exp(−iθ_i)`, this yields a monomial equation `x^a y^b t^c z^d=±1`. The exponents of the edge directions are the successive cyclic differences of the c_i, so at least one is nonzero. The equation is not automatic by the preceding argument. It cuts the irreducible surface to an algebraic subset of dimension at most one. There are only finitely many possible label choices, and at least one such equation in every feasible choice.

## 3. Each leaf adds only finite ambiguity above the trunk

If the novel columns have rank two, both novel angles used in the splits are determined by the trunk angles (rational linear equations in angular variables, giving finite power relations after exponentiation). All leaves are now determined on their specified arcs. The same is true if no novel variable appears, or if rank one uses just one novel label and determines it; the entirely unused other label does not enter leaf placement.

The only remaining chart is rank one with both novel angles actually used. Each row has nonnegative novel multiplicities adding to at most two. Thus all its nonzero rows must be (1,1), and there can be only one such row because the three target deficits are distinct. Its mixed leaf has its endpoint-chord angles a,b equal to the two novel levels. One of its distances to a different trunk vertex must be an **old** nonunit distance. In fact consider the convex predecessor of L relative to O. As the point moves from L to R on the unit arc, the angleified distance to that predecessor has endpoint values given by its old side level and the unit angle U=π/3. It strictly contracts angular spans: if the predecessor's radius from O is r<1 and E=(1−r²)/2, then differentiation of the cosine rule gives for the angleified distance λ
```
|dλ/dφ|² = 1 − 2E/(1+cos λ) − E²/sin² λ < 1.
```
The last denominator is nonzero on the positive length range. Accordingly at W that angleified distance exceeds U−b. The convex successor of R on the other side gives a second distance exceeding U−a. Since a+b=θ_O<U, the larger of these two strict lower bounds exceeds max(a,b). Therefore one of the two distances is old (all other nonunit possibilities are a,b), and its known circle together with the unit host circle determines at most two positions. All leaf positions are thus finite algebraic choices above each trunk, including in this exceptional rank-one chart.

## 4. Scope and completion

The three-leaf witness realizes five old nonunit levels and the unit, even if neither novel value has yet been measured. The [finite completion pool](../c5-nonregular-shape-and-finite-support.md#3-a-finite-completion-pool-without-assigning-any-unknown-lengths) places any additional point in finitely many intersections of known circles or perpendicular bisectors, or among reference-triple circumcenters. It applies here because all eight witness points are distinct diameter endpoints in strict convex position. These constructions are algebraic and preserve the dimension bound; any further diameter and palette tests can only restrict the locus. Hence the entire seventeen-point residual is at most one-dimensional, but no claim is made that all components or their isolated extensions are excluded.

**Replay:** run `python verify.py`. The small exact checker verifies the closure identities and the six possible row types for the two novel columns, including the sole mixed rank-one pattern. The nonconstant-monomial argument and the geometric completion are analytic.
