# Cyclic-depth sweep / exact Fourier architecture for even-path domination (Dec 22 2026)

Primary prior: Behague–Crudele–Noel–Simbaqueba, arXiv:2305.16542v2, Lemmas 2.6/2.12 and Conjecture 8.1, https://arxiv.org/html/2305.16542v2. Repository read: 4248 mirrored signed-depth layering, 4274 exact interlacing CDF, 4281 folded LP, 4147 mixed terminal arms, 4346 near-path classification, 4303 comb obstruction. The following is an exact reduction for **one specified architecture** of folded homomorphisms, not general domination. It yields positive multi-winding cyclic layer certificates and a broad exact failure of a natural random-phase proposal. No priority claim or external review.

## Setup and exact criterion

Let T be any tree rooted at r, E edges, and let m=2H+1 be odd. Let n_d denote its number of vertices at distance d from r; n_0=1. On the cyclic group Z/m define integer K_j=sum_{d≥1: d−1≡j mod m}n_d, sum K=E. Define folded target g(j)=min(j,m−j) for the representative 0≤j<m. The cycle edge H to H+1 folds onto the top loop; each other undirected folded edge has two distinct cycle-edge preimages. For each root phase x in Z/m map every vertex v to folded level g(x+dist(r,v)). This is a folded homomorphism. Such a folded map lifts to either original path orientation by the source bipartition (as in 4281); use each lift fairly. Choose phases with probabilities p_j, sum p=1.

Write e_j=(K*p)_j= Σ_d n_{d+1}p_{j-d}, with indices modulo m. These are expected cycle-edge loads (edge j between j and j+1). Before folding, the expected vertex charge c=d_T−2 at cycle vertex i is
C_i=e_i−e_{i−1}−2p_i.
Indeed root charge n_1−2 and level d≥1 charge n_{d+1}−n_d, where n_d is zero beyond the radius. Uniform folded edge loads are equivalent to e_j+e_{m−1−j}=2E/m for all j, including e_H=E/m. Under this symmetry e_i−e_{i−1}=e_{−i}−e_{−i−1}. Thus folded charges are
C^F_0=e_0−e_{m−1}−2p_0,
C^F_i=2(e_i−e_{i−1}−p_i−p_{−i}), 1≤i≤H.
The exact LP certificate requires C^F_i≥0 at all i≥1, and C^F_0≥−2E/m. For i≥1 the incident uniform folded edge degree load is 4E/m (also at top due to loop counted twice), so vertex cap 2E/m is equivalent to nonnegative charge. At bottom degree load 2E/m gives the stated lower bound. Therefore these equations are necessary and sufficient **within the phase-shift architecture**. This directly computes the certificate from only the distance histogram, with no restrictions on how each layer branches.

Equivalent Fourier control: write D e_i=e_i−e_{i−1}, R p_i=p_{−i}. For a symmetric signed vector b_i=b_{−i}, require b_i≥0 for i≠0, sum b_i=−2, and b_0≥−2E/m. Then solve
D(K*p)=p+Rp+b, p≥0, sum p=1.
The left derivative being symmetric automatically implies edge symmetry: let t_j=e_j+e_{m−1−j}; t_j−t_{j−1}=D e_j−D e_{−j}=0, hence t constant 2E/m. Conversely the charge formulas identify b_0=C^F_0 and b_i=C^F_{g(i)}/2 otherwise. This Fourier version lets one eliminate all root phase variables except singular modes by one real symmetric charge vector.

Use \hat f(k)=Σ_j f_j exp(−2πikj/m), z=exp(−2πik/m), A_k=(1−z)\hat K(k). For each nonzero frequency,
(A_k−1)\hat p(k)−overline{\hat p(k)}=\hat b(k)
with \hat b real. If |A_k|²−2Re A_k ≠0, unique solution
\hat p(k)=\hat b(k) overline{A_k}/(|A_k|²−2Re A_k).
In the special zero-interior-charge architecture b=−2δ_0, this fully determines p at nonsingular modes; use the original two real linear equations at singular modes. k=0 is p-hat=1, b-hat=−2. Positivity of the inverse transform and the singular compatibility conditions are necessary and sufficient. The exact physical proof is the real cyclic convolution, no floating arithmetic needed. For example A_k=0 implies 2Re p-hat=−b-hat.

## Positive multi-winding cyclic-width theorem

Suppose the cyclic width K satisfies K_j+K_{m−1−j}=2E/m for all j and K_0≤K_1≤…≤K_H (including K_H=E/m). If additionally K_0≥1, then T dominates the m-edge path. Use p=δ_0. Exact edge symmetry is given. Interior folded charges C^F_i=2(K_i−K_{i−1})≥0; at root level zero C^F_0=2K_0−2E/m−2≥−2E/m. This applies to arbitrary radius well beyond m: individual depth-layer widths can oscillate, provided their sums over residues meet the equations. In particular if E=q m and all K_j=q for integer q≥1, this is immediate. A root-depth period m may have wildly unbalanced widths in one sweep, canceled by another; e.g. for q≥3 pick any positive width sequence a_1,…,a_m in [1,q−1] and its complement q−a_1,…,q−a_m in the second sweep. Any choices of parents at consecutive nonempty layers realize a tree with radius 2m and E=q m, regardless of local branching/termination. This is a multi-winding exact lift, unlike the one-sweep signed-layer guard of 4248. No exclusion against all other certificates claimed.

## Exact random-phase barrier for uniform-width spiders (all surplus allowed)

Let T have w≥2 disjoint arms of length R from its root, E=wR, and assume gcd(R,m)=1. Within the same fixed-hub root-depth phase-shift architecture, the cyclic histogram K is w times the interval 0,…,R−1 counted cyclically, hence D(K*p)_i=w(p_i−p_{i−R}). Uniform folded edge loads force symmetry of this derivative, so
p_i−p_{i−R}=p_{−i}−p_{−i−R}.
Relabel x_k=p_{kR mod m}. For cyclic increments Δ_k=x_k−x_{k−1}, the last identity is Δ_k=Δ_{−k}. It follows that x_k+x_{m−1−k}=S is independent of k: consecutive differences are Δ_k−Δ_{m−k}=0. Summing over k gives S=2/m. The nonnegative interior folded charges imply for any i≠0 that w(p_i−p_{i−R})≥p_i+p_{−i}. For k=1,…,m−1 use x_{m−k}=S−x_{k−1}, so the inequality becomes
(w−1)Δ_k≥S.
Sum over these m−1 indices. Since x_0+x_{m−1}=S and x_0≥0,
S ≥ x_{m−1}−x_0 ≥ (m−1)S/(w−1).
Thus w≥m is necessary, even with arbitrary allowed interior surplus.

Conversely for w≥m set
p_{kR mod m}=(w−m+2k)/(m(w−1)), 0≤k≤m−1.
All entries are nonnegative, sum to one, and pair sums x_k+x_{m−1−k}=2/m. For k≠0, Δ_k=2/[m(w−1)] is constant; Δ_0=−(m−1)2/[m(w−1)]. Thus derivative symmetry holds and forces uniform folded edge loads by the general criterion. At k≠0, wΔ_k=x_k+x_{m−k}, so every interior folded charge is zero. Total charge −2 gives bottom charge −2≥−2E/m because E=wR≥m. This is an exact if-and-only-if architecture theorem, not full domination.

In contrast 4147 proves actual domination for sufficiently large aggregate pendant reach. Choose m prime, w=ceil(64 sqrt(m)), R=ceil(sqrt(m)); E≥48m and total usable even reach ≥64m, R<m and gcd(R,m)=1 for all sufficiently large primes. Then actual domination holds but w<m eventually, so no fixed-hub random-phase depth certificate exists, even allowing arbitrary interior surplus. This is not nondomination, and does not exclude other root choices or independently shifting distinct arms. It rules out a particularly natural stationary/cyclic proof strategy on a simple class of already positively solved sources.

**All gcd cases.** Let g_*=gcd(R,m) and d=m/g_*. For a coset of the subgroup generated by R that does not contain 0, all its sites i are nonzero. Sum the interior inequality w(p_i−p_{i−R})≥p_i+p_{−i} on that coset; its left side telescopes to zero, so the nonnegative right side forces p to vanish on that coset. Consequently p is supported on the subgroup of order d. Relabel x_k=p_{kR}, k=0,…,d−1. The preceding derivative symmetry proof now gives x_k+x_{d−1−k}=S=2/d and summation forces w≥d. Conversely for d≥2 and w≥d set p_{kR}=(w−d+2k)/(d(w−1)) on the subgroup, zero elsewhere. The pair sums and increment checks are identical, and the equations outside the subgroup have both sides zero because the coset and its opposite are nonzero. Derivative symmetry again forces uniform folded edge loads on the entire original Z/m; zero interior charge and E=wR≥dg_*=m finish. If d=1 (m divides R), simply use p=δ_0, since K is constant, and this works for every w≥1. The necessity summation also applies to w=1 whenever d≥2, giving the sharp contradiction (w−1)Δ_k≥S>0. Thus the exact theorem for all positive w,R is: fixed-hub random-phase depth architecture is feasible **if and only if w≥m/gcd(R,m)**. This is in marked contrast to genuine dominance and is an arithmetic obstruction entirely specific to the restricted maps.

**Independent directions do not help equal spiders.** Even allow each arm to choose its own monotone cyclic walk direction from the common folded hub, with arbitrary dependence on hub level and other arms. A negative-direction cyclic walk starting at x has exactly the same folded image as a positive-direction cyclic walk starting at −x, by g(−z)=g(z). Average the distributions of these effective starting phases over the w arms to get p. The hub folded law is the pushforward of p, since every arm has that same folded starting hub. All arms have the same length R; linearity of expected edge and vertex loads (count the hub once and every arm's nonhub vertices separately) shows that this architecture has exactly the statistics of the synchronized phase mixture. Thus the theorem is also an exact obstruction to arbitrary independent choices of direction for equal-length arms without within-arm reversals. Genuine within-arm reversals/backtracking or other more flexible routing is essential in the known dominating sparse spiders.

Reproduction: the explicit positive family was checked by direct BigInt map enumeration over all m odd 3–41, 1≤R≤2m coprime to m, and m≤w≤m+5 (4,272 parameter profiles). Each sampled phase x maps each vertex to g(x+d) at depth d. The checker verified every reflected edge load and interior occupancy equality and bottom occupancy cap in integer arithmetic. The necessity is the elementary exact sum argument above, independent of computational checks.

## Why this is useful but not the target conjecture

The Fourier reduction gives an auditable periodic architecture with precise spectral compatibility conditions, and the spider obstruction rules out relying on random root phase shifts to prove a universal linear threshold (even in very simple source trees already known to dominate). A genuinely nonuniform depth evolution or separate arm activation is indispensable. The full forest LP still has vertex-specific CDFs and is strictly stronger. No universal linear threshold or improved global counterexample ratio claimed.

Independent cold reconstruction and exact all-gcd replay checked 5,280 profiles over odd m=3–41, R=1..2m, w=d..d+5. The architecture obstruction and actual four-arm family are logically separate.
