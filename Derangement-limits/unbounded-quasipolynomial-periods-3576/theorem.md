# Exact derangement counts in polynomial-growth classes have unbounded periods

**Theorem.** For every integer s≥1 there is an explicit hereditary permutation class G_s of polynomial growth degree s whose derangement fraction tends to 1, yet whose exact eventual derangement-count quasipolynomial has minimum period divisible by s+1. If s≥2 its minimum period is divisible by both s and s+1, hence by s(s+1). An upper bound for the minimum period is lcm(1,2,…,s+1). In particular the period can be divisible by any prescribed positive integer. We do not claim that every positive integer is itself realized as a minimum period.

## Construction and unique descriptions

Let I_x be the increasing permutation of length x, with I_0 empty. Use ⊕ for direct sum (later entries above earlier entries) and ⊖ for skew sum (later entries below earlier entries). A cell is either I_x or I_x⊖1 for x≥0. Let P_s be the direct sums of at most s cells. Define
     
    G_s = {π⊖I_z : π∈P_s, z≥0}.
     
Both P_s and G_s are hereditary: selecting entries in a cell retains an increasing part and keeps or deletes its minimum singleton, and selecting in a tail leaves an increasing tail.

The canonical sum factors of π∈P_s are singleton factors and letters B_x=I_x⊖1, x≥1. Every B_x is sum indecomposable since its final value is the minimum. By uniqueness of sum factorization, the minimum number of cells needed is the number of B letters plus the number of maximal nonempty singleton runs: each B needs its own cell, each entire singleton run can be one increasing cell, and no cell may contain two such pieces. Thus P_s is indexed without duplication by words W of length at most s over token types R (a nonempty run of singleton sum factors) and B (one letter B_x), with no consecutive R tokens, together with a choice of each token's size. The empty word is included. Write r(W), b(W) for the two token counts.

For z≥1, I_z is always skew indecomposable. The canonical skew factorization of π⊖I_z therefore recovers z and π uniquely as last factor and preceding part, also if π is empty. Its overlap with representations with z=0 is exactly the positive-length increasing permutations and the individual B_x. Indeed if π⊖I_z has nonempty π it is skew decomposable, and no nontrivial direct-sum decomposition can coexist with a nontrivial skew decomposition (the first entry would need to be both below and above the last). The only skew decomposable members of P_s are the single B letters, and B_x is realized with tail I_1 and prefix I_x. Empty prefix produces exactly the positive increasing overlaps. The empty permutation is not in the z≥1 part.

## Exact generating functions

Write t for size, U=t/(1−t) for an R token or a positive increasing tail, and V=t²/(1−t) for a B token. Let W_s be the finite set of words of length at most s in the preceding token types with no consecutive R. Then
     
    P_s(t) = ∑_(W∈W_s) U^r(W) V^b(W),
    G_s(t) = (1+U)P_s(t)−U−V.
     
For z≥1, a nonempty prefix means the increasing tail is shifted away from its own positions and has no fixed point. In the prefix a displacement is increased by z. A singleton had displacement zero, and a B_x has displacement +1 for each entry before its last and −x for the last; thus the prefix forbids exactly the letters B_z. An empty prefix gives an increasing permutation, never a derangement for z≥1. For z=0, a prefix is a derangement if and only if it has no singleton, and the single B letters have already been counted with positive tails. With D_s(t) the exact derangement series we obtain
     
    D_s(t) =
     1 + ∑_(k=2)^s V^k
       + ∑_(W∈W_s, W≠empty) U^r(W)
           ∑_(j=0)^b(W) (−1)^j binom(b(W),j) V^(b(W)−j)
                            t^(2j+1)/(1−t^(j+1)).
     
The inner formula expands (V−t^(z+1))^b(W) and sums t^z over z≥1. It therefore counts actual distinct permutations, not the possibly redundant original cell representations.

## Degree, convergence, and exact periods

The maximal word length s is attained (e.g. B^s). Since every token has a simple pole at 1 with `lim_(t→1)(1−t)U=lim_(t→1)(1−t)V=1`, P_s(t) has pole order s at 1 with positive leading Laurent coefficient. The series G_s(t) has only that root-of-unity pole and order s+1, so its coefficients are eventually a polynomial of degree s with positive leading term. In D_s(t) the j=0 terms contribute U(P_s(t)−1), which has the same leading term as G_s(t). Every j≥1 term has pole order at 1 at most r(W)+b(W)−j+1≤s, and every pole off 1 in every term is at most simple. Thus the non-derangement count is O(n^(s−1)), and both parity limits, and the unrestricted limit, equal 1.

The only term that can have a pole at a primitive (s+1)-st root of unity is the j=s term from B^s. This is (−1)^s t^(2s+1)/(1−t^(s+1)), with nonzero numerator at every such root. If s≥2, similarly isolate j=s−1 for a primitive s-th root: among j+1≤s+1 the only positive multiple of s is s itself. There is one word B^(s−1), s words with s−1 B and one R, and one word B^s giving binomial factor s. Consequently the relevant numerator after extracting (−1)^(s−1)t^(2s−1) is
     
    1+sU+sV = [1+(s−1)t+s t²]/(1−t).
     
The numerator quadratic has no zero on the unit circle: a nonreal unit zero would force its conjugate to be the other zero with product 1, contrary to the product 1/s, and at t=±1 its values are 2s and 2. Thus primitive s-th roots are genuine poles too. All denominators are products of powers of 1−t and factors 1−t^j with 1≤j≤s+1, so expansion by partial fractions gives an eventual quasipolynomial with a period dividing lcm(1,…,s+1). Conversely an eventual quasipolynomial of period d has poles only at d-th roots, since it is a finite sum of polynomial sequences on those residue progressions plus finitely many exceptional coefficients. This gives the asserted divisibilities of the minimum period.

## The five-block class (s=2) in closed form

At s=2 the positional and value orders are precisely A,P,B,Q,C and C,P,A,Q,B. The nonempty W are R, B, RB, BR, BB. Substitute them into the two series to get
     
    G_2(t) = (1−2t+2t²+2t³)/(1−t)^3,
    D_2(t) =
      (1−2t+t²+t³+3t⁴+t⁵−2t⁶−t⁷+t⁸−3t⁹)/
      [(1−t)^2(1−t²)(1−t³)].
     
For n≥3 their coefficients are respectively (3n²−7n+6)/2 and (3n²−15n+23+(−1)^n)/2 + 1[n≡2 mod 3]. Exact numerical replay of the separate canonical-run certificate for this class recovers the same series. The general divisibilities and upper bound force minimum period exactly 6.

This supplements the [leading-parity theorem for polynomial classes](https://github.com/blakestone-x/math/tree/3a9176c05ef0eca7a6f783d3aa02b5b2015b0c47/Derangement-limits/convergence-by-parity-3566); it does not change the fact that the leading limit, whenever present here, is 1. Background on canonical permutation decompositions and polynomial enumeration: [Albert–Atkinson](https://doi.org/10.1016/j.disc.2005.06.016) and [Homberger–Vatter](https://arxiv.org/abs/1308.4946). The fixed-point ratio questions are in [Vatter's survey, p.18](https://dmtcs.episciences.org/en/articles/17543/download#page=18). A focused search did not locate this period construction. No priority or external peer-review claim.
