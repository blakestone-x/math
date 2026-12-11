# Tight 18-point nine-distance branch: symmetry and collinearity exclusions

## Scope
Assume an 18-point planar set has exactly nine positive distances, its diameter is rare (multiplicity at most 18), and the other eight distances each occur at least 19 times. Since there are 153 unordered pairs, the multiplicities are exactly (1,19,19,19,19,19,19,19,19). The results below are necessary restrictions, NOT a full exclusion of this branch or a solution of Erdős #132. They use no 17-point core or covering hypotheses.

## Theorem 1: no central symmetry
More generally, no centrally symmetric set of 2m distinct Euclidean points has exactly m positive distances all of odd multiplicity if m>=3.

Translate its center to zero. The center is absent, as the cardinality is even. Negation acts on unordered pairs. Its fixed pairs are precisely the m antipodal pairs. Each of the m odd distance classes must contain an odd number of fixed pairs, so contains exactly one. Consequently the entire distance palette is 2r_1<...<2r_m, the distinct radii of the antipodal representatives v_i.

Both |v_2+v_1| and |v_2-v_1| are positive and strictly less than 2r_2. They must equal 2r_1. The parallelogram identity gives r_2^2=3r_1^2. Similarly each of |v_3+-v_1| has squared length in {4r_1^2,12r_1^2}. Their average is r_3^2+r_1^2, so r_3^2/r_1^2 belongs to {3,7,11}. Replacing v_1 by v_2 gives r_3^2/r_1^2 in {1,5,9}. These sets are disjoint.

## Theorem 2: no fixed-point-free reflection
For a reflection with no fixed set point, the nine fixed unordered pairs are precisely its nine mirror pairs. The same parity argument assigns exactly one mirror pair to each distance. Their positive heights from the axis are distinct, say h_1<...<h_9; the palette is {2h_i}. A point at height h_9 and the opposite-side point of the pair at height h_8 have separation at least h_9+h_8>2h_8. They therefore either exceed the diameter or have length 2h_9. The latter creates a second diameter pair, also impossible.

## Theorem 3: no ten collinear points
There cannot be more than ten collinear points, since k ordered collinear points determine at least k-1 distances from an extreme point. If ten occur, translate the first to 0 and scale the least positive line distance to 1. Their nine positive coordinates exhaust the entire palette. This coordinate set is closed under positive subtraction. Repeated subtraction of its least positive coordinate shows that every coordinate is an integer, and subtracting 1 repeatedly from the largest coordinate shows there are no gaps. Thus the ten points are 0,1,...,9 and the entire palette is {1,...,9}.

The pair 0,9 is the unique diameter. Any off-line point P=(x,y) has endpoint distances a,b in {1,...,8}. Hence x=(a^2-b^2+81)/18 and y^2=a^2-x^2>0. Its squared distance to line point 1 is a^2-2x+1, which must be one of {1,4,...,64}, since the diameter is unique. Here is a fully analytic obstruction. Put c=|P-1| in {1,...,8}. The distance equations give 9c^2=8a^2+b^2-72, so b^2=a^2 modulo 9. For integers a,b in {1,...,8}, the four square-residue classes are {1,8}, {2,7}, {3,6}, {4,5}; hence b=a or b=9-a. If b=9-a, the expression for x gives x=a and y^2=0, contradiction. If b=a, then c^2=a^2-8, so (a-c)(a+c)=8. Both factors are positive integers of the same parity. The sole choice is 2 and 4, giving a=3,c=1. But x=9/2 and y^2=9-81/4<0, contradiction.

As a redundant certificate, the accompanying exact rational checker exhausts all 64 ordered endpoint pairs: 28 have y^2>0, and NONE has this allowed distance to point 1. Therefore an off-line point cannot exist. But an 18-point collinear set determines at least17 distances, contradiction.

## Corollary: restricted planar symmetry
Every isometry preserving a finite set fixes its centroid. A nonidentity orientation-preserving planar isometry preserving the set is therefore a rotation. It must preserve the unique diameter pair setwise, so must exchange its two endpoints and be a half-turn, forbidden by Theorem1. Two distinct reflections would compose a nonidentity rotation. Thus the symmetry group is trivial or consists of the identity and a single reflection. In the latter case its number k of fixed set points is even, is positive by Theorem2, and is at most9 by Theorem3. Hence k belongs to {2,4,6,8}.

## Literature/status audit
The primary paper Clemen, Dumitrescu and Liu, On multiplicities of interpoint distances, arXiv:2505.04283v5 (3 February 2026), states the general conjecture and proves the convex-position case, among other restrictions. Sources: https://arxiv.org/abs/2505.04283 and https://arxiv.org/html/2505.04283v5 . These exclusions are independent deductions for this tight branch, not a claim of priority or global resolution. No theorem for 17 points has been extended without proof.
