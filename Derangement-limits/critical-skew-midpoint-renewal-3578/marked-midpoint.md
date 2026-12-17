# Marked midpoint renewal at a critical skew-closed permutation class

December 17, 2026. Research manuscript with independent internal audit. The unmarked bridge law has precedent, described below; the claim is a transfer of local displacement marks to derangement limits, not a new stable regenerative set scaling theorem.

Let C be an infinite skew-sum-closed permutation class. Let L_l be its skew-indecomposable elements of size l, a_l=|L_l|, and c_n=|C_n| with c_0=1. Suppose r>0 is such that p_l=a_l r^l is a probability distribution and, as l→∞,
     
    p_l ∼ c l^(−1−α) L(l),  with 0<α<1, c>0, and L positive slowly varying.
     
The hypothesis forces infinite mean and eventual a_l>0. Let f_l(t) be the fraction of L_l whose set of displacements β(k)−k contains integer t, taking f_l(t)=0 if a_l=0. For a length parity a∈{0,1} and offset parity e∈{0,1}, assume weak convergence on [−1,1] of
     
    ν_{l,e}=(2/l) Σ_{|t|<l, t≡e mod 2} f_l(t) δ_{t/l},  as l→∞ with l≡a mod 2.
     
Denote the four limits by h_{a,e}(s) ds, where any a.e. versions of the densities may be used. Such densities exist and lie in [0,1], because the same parity lattices with all f_l(t)=1 converge to ordinary Lebesgue measure there. Define on 0<x,y<1/2
     
    k_α(x,y) = [α sin(πα)/π] x^(α−1) y^(α−1) (1−x−y)^(−1−α).
     
**Theorem.** On n≡p mod 2, the derangement ratio converges to
     
    1 − (1/2) Σ_{a=0,1} ∫_0^(1/2)∫_0^(1/2)
       k_α(x,y) h_{a,p−a mod 2}((x−y)/(1−x−y)) dx dy.
     
Thus under the stated profile hypotheses convergence holds exactly when the two given parity integrals agree. In particular one common occupancy profile guarantees ordinary convergence. Total occupied-offset mass tending to zero on both length parities (or just its average with no parity resolution) guarantees ratio 1. The theorem is a conditional answer in an infinite-mean critical regime, not a global classification and not an assertion that these profiles follow merely from skew closure.

## 1. Exact combinatorial decomposition and local renewal asymptotics

Skew cuts are the positions whose initial entries are exactly the largest values. Cutting at all such positions factors a permutation uniquely, and by heredity the factors lie in C. Conversely all sequences of letters are allowed by skew closure. Therefore u_n=c_n r^n is the renewal mass associated with p_l, with u_0=1. The singleton is in C, and local asymptotics give strictly positive successive p_l for large l, so the distribution has lattice span one (also it is not supported on a shifted proper lattice).

The tail is Σ_{l>n}p_l ∼ (c/α) L(n)n^(−α) by Karamata. The local size bound p_l=O(Pr{law>l}/l) meets (1.15) of [Caravenna–Doney, *Local large deviations and the strong renewal theorem*](https://arxiv.org/abs/1612.07635), whose local (SRT) display, with unit lattice spacing and the constant from (1.9), gives
     
    u_n ∼ C_α n^(α−1)/L(n),    C_α=α sin(πα)/(π c).
     
The lattice spacing of the unit intervals is one. In particular u_n→0.

For a full permutation with an n/2-straddling block β, let i and j be the lengths before and after this block. It contributes a fixed point exactly when β(k)−k=i−j for some local position k, because the skew concatenation adds j−i to its local displacement. Any such displacement has absolute value <l, and that condition is equivalent to i<n/2<i+l, or equivalently i,j<n/2. Hence this strict middle block is unique; if n/2 is itself a cut, there is no fixed point anywhere. At n=2m the probability of that cut is u_m²/u_n=o(1) by local renewal asymptotics. For the unique straddling case, summing counts by the prefix and suffix, the unmarked probability of the prescribed lengths is u_i p_l u_j/u_n, and the probability of a fixed point at those lengths is this weight times f_l(i−j).

## 2. Continuum law and uniformly negligible boundary strips

On any closed region with i/n, j/n, l/n bounded below by fixed ε>0, regular variation uniformly gives
     
    u_i p_l u_j/u_n = n^(−2)(k_α(i/n,j/n)+o(1)),
     
with uniformly bounded kernel and uniform additive o(1). Here l=n−i−j; cancellation of constants uses c C_α=α sin(πα)/π.

For completeness all omitted strips have small mass uniformly in the limit. If i≤εn, ε<1/4, straddling forces j<n/2 and l≥(1/2−ε)n. Thus p_l≤C L(n)n^(−1−α) uniformly, and Karamata for u gives
     
    (1/u_n) · C L(n)n^(−1−α) · Σ_{i≤εn}u_i · Σ_{j≤n/2}u_j,
     
with limsup ≤C' ε^α; the same holds with i and j exchanged. Here and below constants multiplying asymptotic powers may be chosen independently of fixed ε because L(εn)/L(n)→1 as n→∞. If l≤ε n, both i and j range in [(1/2−ε)n,n/2] and the number of (i,j) pairs for that l is at most l. Hence its total mass is bounded by
     
    C n^(α−1)/L(n) · Σ_{l≤εn} l p_l,
     
whose limsup is O(ε^(1−α)) by Karamata. These bounds apply to every mark bounded by one. They also show that the unmarked law converges to k_α(x,y) dx dy, including that its total integral is one, since the middle-cut atom vanishes. Tightness away from the edges x=1/2 and y=1/2 where the other three variables are ≥ε follows by ordinary Riemann-sum comparison there (bounded kernel and an O(n²h+n) count in a strip of width h); compact cutoffs inside the square may therefore be used.

## 3. Transfer of parity-resolved marks

For fixed size l, put z=l/n and s=(i−j)/l. Then
     
    x=(1−z+zs)/2,     y=(1−z−zs)/2.
     
The map between the strict physical domain and (z,s) has Jacobian magnitude z/2, with 0<z<1/(1+|s|), |s|<1. The t=i−j values compatible with n,l have parity e≡n−l modulo 2. With a continuous compact cutoff χ(x,y) supported inside (0,1/2)², put
     
    H(z,s) = (z/2) χ(x,y) k_α(x,y),
     
zero outside its support. This extends continuously across the cutoff boundary for (z,s)∈[0,1]×[−1,1]. The uniform local approximation and the definition of ν give the χ-weighted fixed-point probability up to o(1) as
     
    (1/n) Σ_l ∫ H(l/n,s) dν_{l,(n−l mod 2)}(s).
     
Indeed multiplying the 2/l in ν by (l/n)/2 and by 1/n gives 1/n². For each parity a the measures have total mass bounded by 2 and converge weakly as assumed. Their integrals converge uniformly for the compact family {H(z,·): 0≤z≤1}, by a finite uniform-norm net. The compact cutoff forces l≥εn, so replacing each ν_l by its weak limit has net error o(1). The length Riemann sums on each parity give their factor 1/2. Changing variables back gives the displayed integral with χ included. Let the cutoff increase to one, using the boundary estimates and domination by the unmarked kernel. Removing the cutoff establishes the theorem. If total occupied offset density tends to zero without a parity resolution, the two parity masses are both bounded by twice the total occupied-offset mass divided by l; thus all weak limits are zero.

## Scope and provenance
The unique potentially occupied diagonal block is the same combinatorial principle as the finite-mean theorem in batch 3566. Here the responsible block is macroscopic rather than a finite size-biased sample: ordinary dominated convergence over individual lengths would give zero for each term but cannot exchange limit and sum. The unmarked bridge law corresponds to the stable regenerative-set bridge investigated by [Caravenna, Sun and Zygouras, *The continuum disordered pinning model*](https://doi.org/10.1007/s00440-014-0606-4); the elementary proof above keeps the marks on their exact parity lattices. The theorem does not exhibit an explicit permutation alphabet satisfying both the local critical hypothesis and nonzero profiles; establishing these for concrete classes is separate. This addresses a regime of the convergence question in [Vatter, published Question 4.3, p.18](https://dmtcs.episciences.org/en/articles/17543/download#page=18), not separable derangement density or attainability of an arbitrary limit. No originality or external verification claim.
