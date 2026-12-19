# Infinite obstruction to preserving cyclic affine-unit orbits in the four-mark median

December 19, 2026 UTC. Independently internally checked. This does not disprove the global Li–Roberts median conjecture. It disproves a long-range repair of the orbitwise injection strategy, allowing changes both to the annihilator lattice and to the unordered gap multiset.

For a primitive pair (p,q) in degree b, define the cyclic affine-unit orbit of the triple {0,p,q} on Z/bZ: choose any point as origin, multiply differences by any unit, take least nonnegative residues, and sort the resulting two nonzero values. This is exactly the normalized portion of the affine orbit under x↦ux+c, u a unit. Let G denote the ordinary number of minimal generators of the corresponding projective monomial curve ideal.

## The infinite family

For every b=2^k≥4096, let r=b/2−1 and start at {0,1,r}. The orbit has 3b/4 distinct pairs, of which at most b/4+336 have G≤5. In particular no injection from the bad members into the good members can preserve this orbit.

Origin 0 gives A. For an odd unit u, r u=b/2−u modulo b. Hence both marks are odd and their least residues sum to b/2 or 3b/2. The involution u↦r u has no fixed units for b≥16: a fixed unit forces r=1 modulo b, which is false. Exactly the two multipliers u and r u give each pair. Thus |A|=b/4. Reflection (p,q)↦(b−q,b−p) preserves G and bijects the two sum lines, so take p+q=b/2.

The primitive short vector along (1,1) is v=(2,2), of norm squared 8. The 3874 positive short-vector formula applies when p≥64 and q−p≥64 (automatically b−q≥64). Its two middle roots differ by (4q−b)/6=(q−p)/3: the middle roots in the first active-coordinate variable are −q and −(b−q)/3, divided by the longitudinal first-coordinate step 2. Thus G≥(q−p)/3+2>5 in the guarded region. There are at most 32 odd p<64 and at most 16 odd p with q−p<64 because these satisfy b/4−32<p<b/4. The two reflected halves together have at most 96 good pairs.

Origin 1 gives B. Origin r gives the same set: multiplication by r permutes the original triple and swaps 1 and r, since r²≡1 modulo b. The two marks for origin 1 and unit u are b−u and (b/2−2u) mod b. Their parity distinguishes them (the latter is never zero), and the odd mark uniquely recovers u. Thus |B|=b/2, disjoint from A. Among those u, the two intervals 0<u<b/4 and 3b/4<u<b contain b/4 odd units in total. They give, up to reflection, (t,b/2+2t) with 0<t<b/4 odd. For 0<u<b/4 use t=u after reflection; for 3b/4<u<b use t=b−u without reflection.

For these weights v=(4,−2) comes from A=2,B=1,g=2 in 3867, since 2t−(b/2+2t)=−b/2. Its norm squared is 20. The 3867 negative-level short-vector formula applies when t≥160 and b/2−2t≥160, because the middle gap exceeds b/2. It gives G≥b/8+1>5. At most 80 odd t fail the first inequality and at most 40 odd t fail the second, in each interval. Thus B has at most b/4+240 good pairs, establishing the asserted total. For b≥4096, b/4+336<3b/8. Asymptotic upper good fraction ≤1/3+448/b.

Inputs: [3874](https://github.com/blakestone-x/math/blob/a5ec6c48f6be15a2398d776e29dab7c5b23a0198/Additive-Sumsets/exact-same-sign-and-moving-local-generator-atoms-3874/theorem.md), [3867](https://github.com/blakestone-x/math/blob/f3de5ff877c0b928230ce69a58b9db3e55033986/Additive-Sumsets/exact-plateau-generator-unit-window-3867/theorem.md), and the [Li–Roberts questions](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf), section 3(6). Prior audit explored unit orbits and gap permutations separately; those are strictly narrower strategies.

## Small independent witness

Degree b=42 and triple {0,1,11} yield 36 distinct pairs, 16 good and 20 bad. Direct monomial support-graph enumeration (no sails) gives in lexicographic order:
```
(1,11):3 (1,20):9 (1,23):8 (1,32):10 (2,19):8 (2,25):8
(4,17):7 (4,29):8 (5,13):3 (5,16):6 (5,31):8 (5,34):9
(8,13):4 (8,37):9 (10,11):3 (10,41):10 (11,16):3 (11,37):8
(13,17):3 (13,38):8 (17,19):3 (17,40):8 (19,20):3 (19,41):8
(22,23):3 (22,41):9 (23,25):3 (23,40):8 (25,29):3 (25,38):7
(26,31):3 (26,37):6 (29,34):4 (29,37):3 (31,32):3 (31,41):3
```
At monomial bidegree (h,t) a support vertex i is present if (h−1,t−w_i) is reachable; a support edge i,j is present if (h−2,t−w_i−w_j) is reachable. This graph computes components of the common-variable monomial graph by collapsing the clique of monomials containing a given variable. The number of generators in a nonempty positive-degree fiber is components minus one. The cutoff h≤2b suffices: any difference between representatives of distinct connected components has no conformal proper relation, so pairing their h marks gives a minimal zero-sum sequence of nonzero integers in [−b,b]. Start with a positive term and continually choose opposite sign to the current sum. The h−1 intermediate partial sums are distinct nonzero integers in [−b+1,b], so h≤2b.

Run `node check-fibers.cjs` for the exact degree-42 replay and the separate 44 middle-half witnesses at degrees 8 through 40 divisible by four. The latter test verifies a generator count of at most three by direct fiber enumeration, without using the displayed explicit generating moves.

## All degrees divisible by four and the exact limiting good fraction

For every b divisible by 4 with b≥8, the same orbit consists of 3φ(b)/2 pairs. The counts for origin 0 and origin 1 become φ(b)/2 and φ(b), respectively. Translating odd units by b/2 preserves primitivity because b/2 is divisible by every prime divisor of b. Together with negation, this acts transitively on the four open quarter intervals of units; the endpoints are nonunits. Thus the two outside intervals in B contain φ(b)/2 pairs and the guarded bad proof excludes all but 240 of them. There are still at most 96 exceptions in A. The orbitwise majority fails whenever φ(b)>1344, and the corresponding upper good fraction is 1/3+224/φ(b).

In fact every B member from the two middle intervals is good, so the good fraction tends to exactly 1/3. After reflection if needed, a middle member has 0<p<q<b with p=2q−b/2 and b/4<q<b/2. (For b/4<u<b/2 reflect and put q=u; for b/2<u<3b/4 use q=b−u.) Put v=(-2,4), with lifted difference V=(-1,-2,4,-1) in the order (0,p,q,b). It is primitive in the lattice: the primitive ambient direction (-1,2) has residue b/2 and exact order two. Extend v to a basis by choosing w with det(v,w)=b. The equation −2w_y−4w_x=b forces w_y even, and adding a multiple of v gives s=w_y in {0,2} and w_x=−b/4−s/2.

In any nonnegative monomial fiber, repeated subtraction of V normalizes the exponent of q to {0,1,2,3}; this only increases the other exponents. At each transverse index m in the lattice-coset fiber there is one normalized integral point (it need not yet satisfy the other nonnegativity constraints). Consecutive normalized points differ by W or W−V, where W is the lift of w, because the q coordinate changes by s or by s−4 on wrap. For W the other three coordinates are W_1=−b/4−s/2, W_0=(b−p)/4−s/4, and W_3=p/4−s/4; for W−V they increase by 2, 1, and 1, respectively. Both alternatives therefore make the p exponent nonincreasing and the 0 and b exponents nondecreasing, using b≥8, p≥2 and b−p≥2. The indices yielding entirely nonnegative normalized points form an integer interval. Every consecutive pair is connected by W or W−V. Thus the three moves V,W,W−V connect every monomial fiber, proving that the three corresponding binomials generate (in any field). If s=0 there is no wrap and two suffice. This proves that at least φ(b)/2 of the 3φ(b)/2 orbit members are good, bounding the fraction between 1/3 and 1/3+224/φ(b).
