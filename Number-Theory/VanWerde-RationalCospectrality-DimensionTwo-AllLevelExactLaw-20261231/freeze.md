# Exact rational cospectrality law in dimension two

Source: A. Van Werde, *Exact cospectrality probabilities for uniform random matrices*, arXiv:2602.00233v1, §1.2 Corollary 1.8 and following paragraph p.6 explicitly ask exchange of the limits even for size two, and Conjecture 1.9 asks a positive nonconjugacy probability at all fixed dimensions. We resolve the dimension-two clause, with an exact limiting probability and full distribution of admissible denominator exponents, including convergence rates. We do not claim the conjecture at n≥3, ordinary real orthogonal cospectrality, or novelty on the source's fixed-denominator counting formula Theorem 1.6. Van Werde's later *Finding all cospectral mates over a number field*, arXiv:2608.12410v1, §6 p.27 and Table 1, reports experiments supporting Conjecture 1.9 including n=2 (74/1000 in a symmetric integer box). Lvov–Van Werde arXiv:2603.26932 studies profinite models and proposes a squarefree-discriminant frequency conjecture; we do not invoke that unproved conjecture. Classical Gaussian unique factorization and lattice counting are credited.

## 1. Complete arithmetic characterization

Let X=[[a,b],[b,c]] for a,b,c independent uniform on {1,...,K}. Put z=a-c+2ib≠0, and T=a+c. For every prime p≡1 mod4 choose a Gaussian prime π_p of norm p (the other is its conjugate). For a Gaussian prime ρ write v_ρ(z) for its valuation, and define d(z) to be the integral Gaussian ideal

  d(z)=∏_{p≡1 mod4} (π_p)^{floor(v_{π_p}(z)/2)} (barπ_p)^{floor(v_{barπ_p}(z)/2)}.

This is the split-prime square part of z. Its norm N d(z)≤|z|≤√5 K. All ideals below are integral in Z[i], and split-only means every prime factor lies over an odd rational p≡1 mod4.

Every rotation Q∈SO(2,Q) corresponds bijectively to a rational Gaussian unit in the norm-one torus, u=r+is∈Q(i), r²+s²=1; explicitly Q=[[r,-s],[s,r]]. The trace is unchanged under orthogonal conjugation. Direct multiplication of the traceless matrix gives z'=bar u² z for Q^T X Q (the opposite convention u² z makes no difference to the admissible set). Every determinant-minus-one Q is a unique such rotation times a fixed signed permutation, and integrality is unchanged by right multiplication by any signed permutation.

In Q(i) Gaussian unique factorization and u bar u=1 give

  u=ε ∏_{p≡1 mod4} (π_p/barπ_p)^{t_p}, ε∈{1,-1,i,-i}, t_p∈Z,

with finite support. At primes fixed by conjugation (ramified over 2 and inert p≡3 mod4), the valuation must vanish, and opposite primes have opposite valuations. Conversely every such expression has norm one. Its least positive rational denominator is ℓ=∏ p^{|t_p|}: multiplying by this integer clears both valuations at each split p, whereas any smaller p-adic power leaves a negative valuation at one prime. Thus ℓ is odd, and ℓ=1 precisely for the eight signed permutations in O(2,Q), including determinant-minus-one rotations times the fixed reflection.

The condition z'∈Z[i] is exactly

  -floor(v_{barπ_p}(z)/2) ≤ t_p ≤ floor(v_{π_p}(z)/2)

for all p with the bar u² convention. This condition is also sufficient for the original conjugate matrix to be integral: z' must have Re z'≡T mod2 and Im z'≡0 mod2. An odd denominator ℓ gives u=(R+iS)/ℓ with R²+S²=ℓ², so R,S have opposite parity and u² ≡1 in Z[i]/2 (invert ℓ mod2). Multiplying the integral identity ℓ² z'=(R−iS)² z and reducing mod2 therefore gives z'≡z mod2. Hence its real/imaginary parity is exactly as required. In particular the trace imposes no extra odd-prime restriction.

Consequences for every nonscalar X:
* A nonintegral rational Q preserving integrality exists iff d(z)≠(1), equivalently some split Gaussian prime square divides z. This is precisely the event in the source's Conjecture 1.9, which concerns Q not merely the number of distinct transformed matrices.
* At each p let E_p=floor(v_{π_p}(z)/2), F_p=floor(v_{barπ_p}(z)/2). The possible level exponents are exactly all a_p∈{0,...,max(E_p,F_p)}, independently for each p. The number of Q at a given level ℓ=∏p^{a_p} is

  N_2(ℓ;X)=8 ∏_{p:a_p>0} (1_{a_p≤E_p}+1_{a_p≤F_p})

if no forbidden prime divides ℓ, and zero otherwise. An empty product gives N_2(1;X)=8. The total number is 8 ∏_p (1+E_p+F_p). In particular all admissible levels divide the maximum ∏p^{max(E_p,F_p)}, and any nontrivial admissible level implies a prime-level conjugacy.

## 2. Uniform lattice estimate

For any split-only integral ideal d with norm h, choose a generator η with |η|²=h; its square ideal is the rotated square lattice η² Z[i] of spacing h and covolume h². The imaginary-even sublattice L_d={z∈d²: Im z even} has index 2, because reduction of multiplication by η² on Z[i]/2 is invertible (h odd). Its covolume is 2h², and it has a fundamental parallelogram of diameter at most C h for an absolute C: in coordinates before rotation/scale its parity constraint is a nonzero F_2 linear functional, and each of the three possible kernels has a basis of integer vectors of length at most two. This uniform shape bound avoids dependence on the direction of η.

The sampled point z=x+iy has probability (K−|x|)/K³ for x∈Z, |x|<K and y∈{2,4,...,2K}; all other points have probability zero. Define the planar weight W_K(x,y)=(K−|x|)_+ 1_{0<y≤2K}, so ∫W_K=2K³. The weighted lattice count over L_d is exactly K³ P(d²|z). Tile the plane by fundamental parallelograms with a lattice point as distinguished vertex, assigning boundaries consistently. Cells intersecting the rectangle [-K,K]×[0,2K] or with a distinguished vertex in it number O((K/h+1)²). Away from the horizontal jump boundaries, W_K is constant in y and 1-Lipschitz in x; the weighted value at the distinguished point differs from the cell average by O(h). Cells meeting the horizontal jump boundaries number O(K/h+1), each discrepancy at most K; this count follows by the uniform diameter, area and disjoint interiors (the strip area is O(Kh+h²)). Thus total discrepancy is O(h(K/h+1)²+K(K/h+1))=O(K²/h+K) for h≤√5 K. Integrating over all cells and dividing by the covolume, then K³, yields

  P(d²|z)=h^{-2}+O(1/(K h)+K^{-2})    (1≤h≤√5 K),       (1)

uniformly over the ideal, including d=(1). For h>√5 K there is no nonzero z∈d² in the sample, since |z|≤√5 K and every nonzero lattice vector has length at least h. The number of all integral Gaussian ideals of norm ≤x is O(x), by counting nonzero Gaussian integers in a radius √x disk up to four units. Consequently the number of ordered pairs of integral ideals with product norm ≤x is O(x log(2x)) by summing O(x/Nd); Abel summation gives

  ∑_{Nd≤x} 1/Nd=O(log(2x)), ∑_{Nd>x}1/(Nd)²=O(1/x),
  ∑_{Nd Ne≤x}1/(Nd Ne)=O(log²(2x)),
  ∑_{Nd Ne>x}1/(Nd Ne)²=O(log(2x)/x).                          (2)

All restrictions to split-only ideals preserve these bounds.

## 3. Full limiting distribution in total variation

On an auxiliary probability space take mutually independent nonnegative integer random variables E_p*,F_p* for all p≡1 mod4, with tails P(E_p*≥j)=P(F_p*≥j)=p^{-2j} for j≥0. Since ∑_p p^-2<∞, only finitely many nonzero exponents occur almost surely. Set D*=∏(π_p)^{E_p*}(barπ_p)^{F_p*}. In particular P(d|D*)=(Nd)^−2 for each split-only ideal d. For D_K=d(z), P(d|D_K)=P(d²|z). We claim the exact distribution converges in total variation at rate

  d_TV(Law(D_K),Law(D*))=O(log²(2K)/K).                       (3)

For a fixed split-only ideal d, Möbius inversion on its prime divisibility poset gives

  1_{D_K=d}=∑_{e split-only} μ(e) 1_{de|D_K},
  P(D*=d)=∑_{e split-only} μ(e)/(N(de))².

Here μ is the ordinary ideal Möbius function, and the first identity is finite individually since D_K has finite norm. The series for the second is absolutely convergent, using (2), and expectation can be exchanged by absolute summability of expected absolute terms. Thus the sum of absolute probability differences over d is bounded by

  ∑_{Nd Ne≤√5 K} [C/(K Nd Ne)+C/K²] + ∑_{Nd Ne>√5 K} 1/(Nd Ne)²
  = O(log²(2K)/K)

by (1)–(2). This proves (3). The entire random level-count sequence of §1 is a deterministic function of the corresponding ideal, so its law has the same total variation upper bound. This gives joint distributions of all possible levels, not separate fixed-level means.

For the no-conjugacy event D_K=(1) one can use the single-ideal sum instead of double sum to sharpen error to O(log(2K)/K). Hence

  P(no nonintegral rational Q preserves integrality)
    = ∏_{p≡1 mod4}(1−p^-2)² + O(log(2K)/K).                  (4)

The positive product equals P(D*=(1)) and is strictly between zero and one. In particular the source's limsup is 1 minus this product and is strictly below one. The order-of-limits exchange explicitly asked after Corollary1.8 follows as well: for the level cutoff L≥2 the event equals the existence of a split prime p≤L with E_p+F_p>0 (any admissible nontrivial level has an admissible prime factor). Its limit for each fixed L is 1−∏_{p≤L,p≡1 mod4}(1−p^-2)²; as L→∞ this is exactly the unrestricted limit (4). The result applies jointly to an arbitrary cutoff L=L(K) via (3), including L≫K.

The total mean number of Q also converges with rate O(log(2K)/K), though its unboundedness is not controlled solely by (3). Indeed index each possible rotation modulo its four unit factors by the signed sequence (t_p), or equivalently by the ideal d_t=∏_{t_p>0}(π_p)^{t_p}∏_{t_p<0}(barπ_p)^{−t_p}. These are precisely split-only ideals having at most one factor above each split p. The admissibility indicator is 1_{d_t²|z}; the total count is eight times their sum. Apply (1) and the single-ideal estimates in (2) to conclude

  E[∑_{ℓ≥1}N_2(ℓ;X)] = 8 ∏_{p≡1 mod4} (1+p^-2)/(1−p^-2)
                         + O(log(2K)/K).                     (5)

This also recovers the source's fixed-level limiting expectation 8·2^{ω(ℓ)}/ℓ² for split-only ℓ. In fact the source gives its exact finite equality when entries are uniform mod ℓ²; we do not claim priority for that expectation. Equation (5) strengthens the summation over all levels, not merely an interchange of finite sums by boundedness.

## 4. Distinction between a conjugating matrix and a genuinely new mate

In the source event one counts non-signed-permutation Q, even if its output is signed-permutation-equivalent to X. The probability that these two notions differ tends to zero. Since b≥1, X has distinct eigenvalues (z≠0). A rotation commuting with X must act by a scalar ±I on the plane: z'=z forces u²=1. A reflection commuting with X has u²=z/bar z (or inverse under our orientation convention), hence u=±z/|z| (or conjugate). Such a reflection is rational only if |z| is rational, and since |z|² is a positive integer this requires |z| to be an integer. If a nonintegral rational Q conjugates X to a signed-permutation conjugate, composing on the right by the inverse signed permutation gives a nonintegral rational orthogonal centralizer element, necessarily such a rational reflection. Thus an event discrepancy implies x²+y² a square with |x|≤K, 0<y≤2K. There are O(K log(2K)) such lattice points: the x=0 points are O(K), and nonzero solutions are multiples of primitive Pythagorean triples (r²−s²,2rs,r²+s²), up to signs and coordinate swap, with integers r>s≥1; each contributes O(K/(r²+s²)) multiples because the hypotenuse is ≤√5 K. Summing over r≤O(√K) and s<r is O(K∑_r 1/r)=O(K log(2K)). Each such z has probability at most K^{-2}, giving O(log(2K)/K). Therefore (4) also holds for the event that there is a conjugacy by a rational orthogonal matrix to an integral matrix not equivalent under signed permutations. It does not assert ordinary real orthogonal spectral determinacy, which has a different arithmetic condition.

## Prior scope

Direct primary Van Werde arXiv2602.00233v1 p.6 explicitly states the limit-exchange issue and Conjecture1.9; source Theorem1.6 already computes fixed level counts using classical primitive Pythagorean triples. Later author arXiv2608.12410v1 Theorem2.1 uses squared discriminant divisibility for general fields; §6/Table1 reports experiments supporting the cited conjecture, not a proof. Wang–Yu arXiv1608.01144 and Wang–Yang–Zhang DOI10.1016/j.disc.2024.114002 prove deterministic sufficient conditions for general dimension (squarefree discriminant etc.), not a density law here. Gaussian squarefree counting and rational-circle parametrization are classical. Current/historical exact source-title and term queries, author page, own repository exact ID (2602.00233), raw WRS (14,045)/AIRR (5,021) title/author/source queries and targeted Hexagon did not yield the all-level n=2 law or a previous proof of the source's dimension-two clause. Exact overlap with source fixed-level formula explicitly credited; novelty scoped to complete arithmetic and all-level joint distribution/limit exchange and convergence estimate in n=2. No general n claim.
