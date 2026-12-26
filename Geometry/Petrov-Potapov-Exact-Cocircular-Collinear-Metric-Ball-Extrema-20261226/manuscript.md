# Extremal counts of centered metric balls in collinear and cocircular point sets

26 December 2026. Independently internally audited; priority provisional.

Primary sources: Evgeniy Petrov and Igor Potapov, *On the maximum number of balls in finite metric spaces*, arXiv:2612.38716v1, https://arxiv.org/html/2612.38716v1; and *On the minimum number of balls in finite metric spaces*, arXiv:2612.39688v1, https://arxiv.org/html/2612.39688v1. Both are new December 2026 preprints. The maximum paper proves general n-point metric values n²−n for even n≥4 and n²−n−1 for odd n≥5, with initial values 1,3,6, and thereby disproves original Keller–Petrov ordinal-space Conjecture 6.1 as stated. The minimum paper gives the sharp value 1+n(m+1)−2^m where m=ceil(log₂n), under the condition that distances from a fixed center to all other points are distinct. Those full unrestricted results are credited. Here we determine the corresponding extremal values in two Euclidean subclasses, with a genuinely different cocircular maximum. No claim to re-solve either original general-metric conjecture, no arbitrary-plane maximum.

## 1. Statement

For a nonempty n-point set X⊂R² with restricted Euclidean distance let B(X) be all distinct nonempty metric balls, centered at a point of X, identified as subsets. Open and closed families agree on finite metric spaces, as in the source. Denote by a_k the number of distinct k-point balls.

**Theorem A.** For collinear X, max |B(X)|=n(n+1)/2. For cocircular X on a positive-radius circle, simultaneously all the following cardinality upper bounds are sharp:
- a_n=1;
- a_k≤n for 1≤k<n odd;
- a_k≤n−1 for 1≤k<n even.
Consequently the exact maximum for cocircular n-point sets is
    n(n−1)+1−floor((n−1)/2).
Both maxima can be attained with all unordered-pair distances distinct (not just all distances from a fixed point distinct).

**Theorem B.** Restrict to point sets having no distance ties from each fixed center. Then the minimum among collinear sets and among cocircular sets is identical to the Petrov–Potapov general-metric minimum
    β(n)=1+n(m+1)−2^m, m=ceil(log₂ n).
The same minimum can be attained even with all unordered-pair distances distinct.

These are Euclidean restrictions, not new proofs of the credited unrestricted extrema. We prove the maximum and a geometric realization of the minimum.

## 2. Collinear maximum

On the line any ball is an interval in the sorted point list, so at most n(n+1)/2 are possible. Choose points in increasing order with nearly equal but strictly increasing successive gaps, each in [1,1+ε], and ε>0 sufficiently small that j(1+ε)<j+1 for all integers 0≤j<n. At each center, points j steps away (if existent) precede points j+1 steps away in distance order; in any equally stepped pair, the left point is nearer because gaps increase. For an interval of odd size 2j+1 choose its middle vertex as center; exactly the j points on both sides are the nearest 2j other points. For an interval of even size 2j choose its right middle vertex as center, so its j left points and j−1 right points make up the closest 2j−1 others: the j-th left is nearer than the j-th right, if the latter exists. These statements also hold for intervals touching an end; any missing exterior competitor is irrelevant. Every interval is consequently a ball. Because the finitely many ordering margins are strict, a sufficiently small generic perturbation of coordinates preserves all witness balls and avoids all equal unordered-pair distances (a finite union of proper affine hyperplanes in the ordered-coordinate domain). Thus the maximum is attained with full distance distinctness.

## 3. The cocircular obstruction at every even size

Scale the circle to unit radius and choose angles x_i∈R indexed by all integers with x_i<x_{i+1} and x_{i+n}=x_i+2π. A proper ball centered at x_i cuts out an angular arc of half-angle radius r<π symmetric about the center. The Euclidean chord distance is 2 sin(t/2) for angular distance t∈[0,π] and is strictly increasing there. For any proper positive-radius ball containing a given subset, we may choose the angular half-radius strictly between the largest included and smallest excluded angular distance. This is possible for both open and closed balls because an equal-distance shell is included whole or excluded whole. Thus every proper k-point ball is a cyclic interval I_l={x_l,...,x_{l+k−1}} modulo n, for some l∈Z/nZ, and there are only n such intervals.

Choose the unique lifted start l∈Z for which the angular interval centered at the actual lift x_i contains x_l,...,x_{l+k−1}. Then l≤i≤l+k−1. The previous and next vertices x_{l−1} and x_{l+k} lie strictly outside this angular interval. Comparing the rightmost included angular distance x_{l+k−1}−x_i with the left exterior distance x_i−x_{l−1}, and vice versa, gives strict inequalities
    M_{l−1}<x_i<M_l, where M_l=(x_l+x_{l+k})/2.
These comparisons use lifted clockwise/counterclockwise arc distances; an excluded neighboring lift may be farther than π, which still guarantees the strict inequality. The radii are <π, so no point has more than one included lift. This also handles k=n−1, when the two excluded lifts represent the same physical point.

The sequence M_l is strictly increasing with M_{l+n}=M_l+2π. Hence whenever centers produce balls of size k, their lifted starts are nondecreasing with the centers. Suppose that a_k=n for some k<n. Because each of the n centers has at most one ball of this size and there are only n possible intervals, every center must produce one, with different starts modulo n. Write its start as l(i). Then l(i+n)=l(i)+n, and strict monotonicity follows from the midpoint inequalities and distinctness. Each increment l(i+1)−l(i) is an integer ≥1, with sum n over a period, so every increment is exactly 1. Consequently l(i)=i−a for a fixed integer 0≤a≤k−1. The displayed strict midpoint comparisons now say
    x_i−x_{i−a−1} > x_{i+k−1−a}−x_i,
    x_{i+k−a}−x_i > x_i−x_{i−a}.
The sum over i modulo n of each j-step clockwise or counterclockwise length equals 2π j (by summing each periodic gap j times). Summing the two inequalities therefore gives
    a+1 > k−1−a,   k−a > a,
equivalently (k−2)/2<a<k/2. No integer a satisfies these if k is even. This proves a_k≤n−1 for every proper even k without any distance distinctness assumption. For odd k the n-start trivial upper bound is enough. The full set occurs exactly once.

## 4. One cocircular construction attaining all cardinality bounds

For n≥3 choose a phase φ such that cos(2πi/n+φ)≠0 for every i. Put
    x_i=2πi/n+ε cos(2πi/n+φ)
for small ε>0, periodically lifted. Choose ε so small that angular order is strict, and for each j≤floor((n−1)/2) both j-step clockwise and counterclockwise arcs are <π and all j-step distances precede (j+1)-step distances whenever both shells exist. For example, choose 0<ε<π/(10n); every j-step arc differs from 2πj/n by at most 2ε, and the nearest possible antipodal shell at n even has angular distance ≥π−2ε. This establishes the strict shell gaps including the last shell.

For odd proper size k=2j+1, the ball is exactly the center plus j neighbors on either side, realizable with radius between this shell and the next. These n cyclic intervals are distinct.

For even proper size k=2j (j≥1), the unique k-ball is the center plus j−1 neighbors on both sides and the nearer one of the two j-step neighbors. The difference of the clockwise and counterclockwise j-step angular lengths is
    x_{i+j}+x_{i−j}−2x_i
       =2ε(cos(2πj/n)−1) cos(2πi/n+φ).
It never vanishes, and its sign as a function of i is independent of j. The cosine takes positive and negative values on the equally spaced phases for n≥3 (sum zero and no zeros). Its positive indices form a single nonempty circular consecutive run, as do its negative indices. Thus for each even k the choice between adding a left and adding a right endpoint switches exactly twice around the circle.

Precisely, write l(i)=i−j if the left j-step point is selected and l(i)=i−j+1 if the right point is selected. Then increments l(i+1)−l(i) are 1 except at the two switches, where they are respectively 0 and 2. Over a period, the nondecreasing sequence therefore takes exactly n−1 distinct values modulo n: one repeated start at the right-to-left switch, and one skipped start at the left-to-right switch. Hence a_k=n−1 exactly. This proof also covers k=n−1 for n odd. For n even the size n−1 is odd and excludes the unique opposite shell. Singletons are always present, and the full set occurs once. For n=1 or 2 the formulas hold directly; no phase argument needed.

The construction uses only strict finite distance-order inequalities within every center's shells and for every potential cutoff. These persist under sufficiently small angular perturbation. The locus of equality of two distinct unordered-pair chord distances is the zero set of a nonidentically-zero real analytic function on the open domain of ordered angles (equivalently a finite union of angle-difference equalities modulo 2π, each with signs ±); it has empty interior. There are only finitely many pairs of unordered pairs. A generic sufficiently small perturbation avoids every equality and retains all balls. This proves the stronger distance distinctness assertion.

Summing the bounds from §3 and the equalities achieved in §4 gives n for each of n−1 proper sizes, minus one for each of the floor((n−1)/2) even sizes, plus one for the whole set. This is the announced exact count.

## 5. Geometric realization of the general minimum

Theorem 2.5 and Proposition 2.9 of the credited minimum paper establish the universal lower bound β(n) under centerwise distinct distances, and the identity β(n)=1+n(m+1)−2^m=n+sum_{k=2}^n ceil(log₂ k). Use their lower bound directly.

To attain it on the line, inductively split n into p=floor(n/2) and q=ceil(n/2) (n≥2). By induction realize optimal p- and q-point sets as disjoint intervals, putting the p-point set L entirely to the left of the q-point set R. Arrange their separation so every cross-cluster distance exceeds every within-cluster distance, for instance place scaled copies of diameter ≤1 at separation >2. Each center's distances first exhaust its own cluster, then take points of the other cluster in their left-to-right order if the center is in L, and their right-to-left order if the center is in R. Therefore the additional balls beyond the β(p)+β(q) within-cluster families are all L∪(nonempty prefix of R) (q choices), and all R∪(nonempty suffix of L) (p choices). The two additional families intersect only in X, hence exactly q+p−1 additional balls. By the source recurrence β(n)=β(p)+β(q)+n−1, the result is optimal. For n=1 the sole ball gives the induction base. The inductive constructions use strict within-cluster distances and separation and strict cross-cluster order; a sufficiently small generic coordinate perturbation makes all pairwise distances distinct without changing any ball, by the same finite argument as §2.

To realize the same minimum on a circle, map this finite line set monotonically to an angular arc of total length <π by an affine transformation of the line coordinates. Angular distance then equals the line distance times the common factor, and chord distance strictly increases with angular distance on [0,π]. Thus every centerwise distance ordering and every distinctness relation is preserved, so the ball family is exactly the same. This proves Theorem B.

## 6. Prior and open scope

Conventional exact source, author/title and keyword searches on 26 December 2026 located the two primary Petrov–Potapov papers and their general metric results, but did not locate this cocircular every-even-size obstruction or matching sinusoidal construction. This is provisional; specialist archive priority not checked and no first-proof assertion. All unrestricted lower/upper extremal constants and the minimum's binary-tree recurrence are fully credited. The collinear maximum is elementary, the minimum realization is a small geometric follow-on; the main distinct statement is the exact simultaneous cocircular upper and lower bounds by cardinality.

For arbitrary finite planar Euclidean point sets, the cocircular construction gives a lower bound of n(n−1)+1−floor((n−1)/2) while the source's general-metric bound gives an upper. Whether the cocircular value is also the planar maximum is not proved. No computational evidence is used as proof or published claim. The cyclic interval argument relies critically on a common circle; disks on arbitrary planar point sets need not cut out a consecutive interval. A stronger arbitrary-plane theorem would require a new structural argument, not this proof.
