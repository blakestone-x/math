# Exact box dimension 3/4 of recurrent globally optimal lattice-triangle slopes

Candidate partial answer to Marshall–Steinerberger §2.7 on the recurrent exact optimizer set; complementary to the global random-area deficit law, same source program. Neither full membership classification nor extended-limit-set equality claimed.

## Source and prior

Marshall–Steinerberger, *Triangles capturing many lattice points*, Mathematika64 (2018), 551–582, current arXiv:1706.04170v4 https://arxiv.org/pdf/1706.04170, §2.3 Defines S = intersection over all R>0 of union over alpha>R of argmax_beta N_beta(alpha), i.e. slopes which themselves are exact maximizing slopes at arbitrarily large alpha. Theorem2 proves infinitely many elements of Λ∩S, and its proof implies at least one for every squarefree product kernel. §2.7(1) asks complete classification; no classification asserted here. Theorem1 gives only upper Minkowski bound 3/4 for Λ, the fixed rational slopes with limsup normalized count excess greater than −1, not exact box dimension of S. This prior and their Lemmas4–5,10–11,13 are fully credited. Direct title/source-ID and fresh phrase searches for exact Minkowski dimension of optimal triangle slopes and recent followups surfaced the original results and Laugesen–Liu discussion only, not this sharp S dimension; repo exact ID previously zero. Direct AI registry checks may still be needed before novelty claims. Priority provisional.

Companion dependency exact13618B SHA79fe7c1a3864d966ca571ec68d1de851debd886686324fcc774a17a0d2efe03d Marshall-Steinerberger-Optimal-LatticeTriangles-RandomArea-Exact-GlobalDeficit-LimitLaw-SquarefreeTorus-SawtoothEnvelope-Companion-20261228.md, §§3–5, gives uniform local moving-slope expansion based on elementary residue sums and source Lemma11; use that reviewed result but recall exact needed forms here.

## Theorems

Write N_beta(alpha) as in source, positive integer lattice points in triangle m+beta k≤alpha sqrt(beta). Axes excluded, slanted boundary included.

For every positive squarefree integer b, take nearest factor pair p≥q with pq=b (equivalently q greatest positive divisor ≤sqrt b). If (sqrt p−sqrt q)^2<1/2, then r=p/q belongs to S, as does reciprocal. More strongly the set of alpha for which r is itself an exact global maximizer has positive lower asymptotic Lebesgue density, both over [0,T] and [T,2T]. The chosen r need not be unique because nearby perturbations can count exactly the same lattice points. This is not merely accumulation of approximate slopes.

The lower and upper box-counting (Minkowski) dimensions of S and of S∩Λ and Λ themselves are all exactly **3/4**. In particular the sharp order exponent concerns the genuine optimal slope set, not just the larger fixed-rational good set. This substantially strengthens the primary upper bound for Λ and existence of infinitely many recurrent slopes. It does not answer full membership problem, nor the extended closure question; the dimension of the latter is not asserted here.

## 1. Uniform local toolkit

For reduced p≥q, r=p/q, write pq=b s² with b squarefree and s positive integer. The exact local expansion from companion §3 is, for beta=r+h/alpha and |h|≤H fixed, whenever theta={alpha sqrt(pq)} remains in a compact subset of (0,1),
 D_beta(alpha)=[alpha²/2−N_beta(alpha)]/alpha
 = A_r + [J(theta,c)−1/2]/sqrt(pq)+o(1), uniformly in h,
where A_r=(sqrt(r)+1/sqrt(r))/2, c=q|h|/(2sqrt(r)), and J(theta,c) is the centered interval average of fractional part on [theta−c,theta+c] for c>0, J(theta,0)=theta. Its minimum over c≥0 is g(theta): theta for theta≤1/2; theta−1+1/(2theta) for theta>1/2. In particular the optimized moving local profile is
 C_r(v)=A_r+[g({sv})−1/2]/sqrt(pq), v={alpha sqrt b}.
These statements are elementary residue-sum BV Riemann approximations and explicit piecewise average optimization; all uniformity is restricted to compact phase intervals away from integers. Always C_r(v)≥(p+q−1)/(2sqrt(pq))≥1−1/(2sqrt(pq)).

Primary §5.1–5.2 Lemmas10–11: for any γ>η>0, all sufficiently large alpha and any beta≥1 with D_beta(alpha)<1−γ/2, there is reduced p'/q'∈[1,4], q'<1/η and |beta−p'/q'|≤H/alpha, common H depending only on γ,η. Fixed N count symmetric under reciprocal slope, so global optimizers may be sought only beta≥1. Exact maximum attained on [alpha^-2,alpha²] for alpha≥1 by upper semicontinuity of the finite point count. We use this primary uniform localization, not an unjustified optimization over fixed slopes.

## 2. Exact local, not just leading-order, optimality

Fix any reduced rational r=p/q≥1 and phase interval I=[u,v]⊂(0,1/2). For every fixed H and all sufficiently large alpha with theta={alpha sqrt(pq)}∈I, we claim
 N_{r+h/alpha}(alpha)≤N_r(alpha) for every admissible |h|≤H.
This is crucial: local expansion alone cannot justify the claim because J(theta,c)=theta has a whole interval of c minimizers.

Choose ζ>0 with 2v+2ζ<1. Split by c=q|h|/(2sqrt(r)).
If c≤theta+ζ, let beta=r+h/alpha and L=alpha/sqrt(beta). Every positive integer lattice point (k,m) in beta triangle has 0≤k≤L and
 qm+pk ≤ q alpha sqrt(beta)−q(beta−r)k ≤ q alpha (beta+r)/(2sqrt(beta)) + q|h|/(2sqrt(beta)).
The right-hand side is alpha sqrt(pq)+c+O_r,H(1/alpha): first expression has no linear Taylor term, the c difference is O(1/alpha). Since theta+c≤2v+ζ<1−ζ, for sufficiently large alpha the integer left side must be ≤floor(alpha sqrt(pq)); equivalently m+rk≤alpha sqrt(r). Thus **every** included positive lattice point is already counted at r, exactly, irrespective of any perturbation near integer cut line. No new lattice point can enter.

If c>theta+ζ, the local averaged profile has strict gap J(theta,c)>theta. To verify: c≤1 with c>theta uses the explicit formulas J=theta+(c−theta)/(2c) up to c≤1−theta and J=theta+(1−2theta)/(2c) thereafter, both strictly greater. For c≥1 write c=m+c0 (m integer≥1, 0≤c0<1); centered integral of frac−1/2 unchanged from c0, hence J(theta,c)=1/2+(c0/c)(J(theta,c0)−1/2)>theta since J(theta,c0)≥theta, theta<1/2 and c0/c<1. If c0=0 then J=1/2. By continuity on compact theta∈I and c bounded with c≥theta+ζ, the gap has strictly positive infimum (if empty range nothing to check). Uniform (1) at h and h=0 proves D_beta>D_r for sufficiently large alpha. This proves the exact local optimality claim, including all h→0 and endpoints of the plateau. If r=1 restriction beta≥1 suffices, reciprocal covers the rest.

## 3. Infinite explicit squarefree closest-factor family in S

Take squarefree b=pq with closest pair, and δ=(sqrt p−sqrt q)^2<1/2. The base value at r as its phase approaches zero from above is
 d0=(p+q−1)/(2sqrt b)=1−(1−δ)/(2sqrt b)<1−1/(4sqrt b).
Every other rational with this same squarefree kernel b and product b s'², s'≥2, has profile at least 1−1/(2s' sqrt b)≥1−1/(4sqrt b), uniformly in phase. For s'=1 there are finitely many other factor pairs (ordered p'≥q'), with strictly larger p'+q' because our closest pair is unique among ordered factors; hence every one has minimum value strictly larger than d0. Thus there is a common gap Δ>0 to **all** other same-kernel profiles, including arbitrarily large numerator and denominator. The first gap bound is uniform for all s'≥2. The case b=1 and r=1 is included.

Choose ε>0 small so d0+4ε<1 and 4ε<Δ. Choose a tiny compact phase interval I⊂(0,1/2) such that C_r(v)=d0+v/sqrt b≤d0+ε throughout I (s=1). At h=0 uniform asymptotic yields actual D_r≤d0+2ε≤1−2ε for all large alpha with phase in I. Any competing beta that attains a count at least as large as N_r must satisfy D_beta≤1−2ε, and hence meet the primary γ-good criterion with γ=2ε, η=ε. Lemma11 therefore confines it to O(1/alpha) of a finite rational family F, independent of alpha. Enlarge F to contain r and use common H. For large alpha these distinct neighborhoods are disjoint.

The same-squarefree-kernel profiles for F are all ≥d0+Δ, except r. Shrink I to a nonempty compact interval of positive length whose finitely many phases {s'v} for F avoid integers: remove finitely many rational phase boundaries and choose inside a remaining subinterval. This preserves the gap. For every other squarefree kernel b' of this finite F, choose a compact positive-length interval I_{b'} just below 1 such that all {s'v} simultaneously stay near 1 from below, hence g→1/2 and all corresponding profiles exceed 1−ε>d0+2ε. Choose the interval strictly separated from the finitely many integer phase breaks; existence uses finite s'.

On the product box of these positive-length intervals, the local expansion gives D_beta≥C_{p',q'}−o(1) for all |h'|≤H in any other F-neighborhood (strict uniform gap to D_r), excluding all these competitors for sufficiently large alpha. In the r-neighborhood, exact local optimality from Section2 excludes every strictly better competitor. Therefore r itself attains globally maximal integer count for every sufficiently large alpha with torus phase vector in this box. Distinct squarefree radicals are Q-linearly independent (primary Lemma13's classical basis fact); averages of nonzero Fourier characters along alpha over [0,T] or [T,2T] tend to zero by explicit integral. Product box is Haar continuity set, with strictly positive volume, and hence such alphas have positive limiting proportion within those intervals. This proves recurrence with positive lower density, not just a near-r sequence.

Example: whenever q(q+1) is squarefree, nearest factors are q,q+1 (the consecutive integers straddling sqrt b), and δ=(sqrt(q+1)−sqrt q)^2<1/2. Each such ratio belongs to S. More generally the construction below uses many near-factor pairs, then replaces by closest pair; no assertion every near-factor ratio qualifies if a different closer factor pair exists.

## 4. Many distinct squarefree products of near-equal factors

Let Q be a large positive integer, M=floor sqrt Q. Examine pairs (q,h) with Q≤q≤2Q, 1≤h≤M and p=q+h. We prove a fixed positive fraction have pq squarefree, i.e. p,q individually squarefree and gcd(p,q)=1.

For each prime ℓ, the allowed residue pairs (p,q) modulo ℓ² are those with neither divisible by ℓ² and not both divisible by ℓ. Their exact proportion is
 1−3/ℓ²+2/ℓ³.
Indeed independent residues have probability (1−1/ℓ²)² of individually acceptable; among those both multiples of ℓ probability (ℓ−1)²/ℓ⁴, subtract. The map (q,h)↦(q+h,q) is bijective modulo ℓ². By CRT the proportion of pairs in our growing rectangular integer ranges satisfying these constraints for all ℓ≤L (L fixed) tends to P_L=∏_{ℓ≤L}(1−3/ℓ²+2/ℓ³). The side lengths Q+1 and M both tend to infinity, so counts per residue are asymptotically equal for the fixed modulus. The infinite product P is positive: every factor positive and sum of deficits bounded by 3Σ_{ℓ}ℓ^-2 finite; for large ℓ logarithms dominated by constant deficit. Hence P_L≥P>0 for all fixed L.

For remaining primes ℓ>L, bound number of bad pairs by union. If ℓ²|q, count ≤(Q/ℓ²+1)M; if ℓ²|p=q+h, for each h count ≤Q/ℓ²+1 similarly. Both only ℓ≤sqrt(2Q+M), so summed ≤2 Q M Σ_{ℓ>L}ℓ^-2 + O(M sqrt Q)=O(QM/L+Q). If ℓ divides both p and q, it divides h, so ℓ≤M, and count ≤(Q/ℓ+1) floor(M/ℓ)≤QM/ℓ²+M/ℓ; sum ≤QM/L+O(M log M). Use sums over all integers ≥L if desired. Choosing L sufficiently large fixed so leading tail constant divided by L <P/4, the total tail removes <P/2 fraction for large Q. Small prime proportion tends P_L≥P. Thus at least c Q M≥c' Q^{3/2} pairs have squarefree product, with absolute c'>0.

Each resulting product b≤(2Q+M)² has at most divisor-count d(b) representations by these pairs. Standard elementary bound d(b)=O_e(b^e) for any e>0: for all sufficiently large primes ℓ, (a+1)≤2^a≤ℓ^{ea} for all integer exponents a≥0; for finitely many small primes, sup_{a≥0}(a+1)/ℓ^{ea} finite, multiply constants. Therefore number of distinct squarefree products is ≥c_e Q^{3/2−2e} for every e>0. No distribution of primes or unproved squarefree-pair conjecture needed.

For each distinct b, select closest factor pair p_b≥q_b. This makes q_b≥q≥Q and p_b≤p≤2Q+M; individual factors coprime since b squarefree. The difference squared δ_b=(sqrt p_b−sqrt q_b)^2 is no larger than that of original pair, ≤M²/(sqrt p+sqrt q)^2≤1/4. Strictly <1/2 as required. Section3 places r_b=p_b/q_b in S∩Λ; membership Λ follows d0<1 and source Lemma4. Distinct products give distinct reduced fractions because p_b,q_b coprime. Their denominators at most 3Q, so distinct ratio separations ≥1/(9Q²). For every e>0 we have a separated subset of S∩Λ of size ≥c_e Q^{3/2−2e} at separation 1/(9Q²), for every sufficiently large integer Q.

## 5. Box dimensions and upper containment

For a bounded E⊂R let N(E,ε) be minimum number of intervals of length ε needed to cover E. Lower and upper box dimensions are liminf and limsup of log N(E,ε)/log(1/ε), respectively.

The separated subsets of Section4 with ε≈1/(10Q²) give N(S∩Λ,ε)≥c_e Q^{3/2−2e}≥c'_e ε^{−3/4+e}. For arbitrary small ε choose Q=floor(1/(10sqrt ε)) (and adjust constants); then 1/(9Q²)>ε and Q comparable to ε^-1/2. Hence lower box dim at least3/4−e for every e>0, thus ≥3/4. This is an actual liminf statement, not merely a special-scale limsup.

For upper containment, the primary fixed irrational slope asymptotic Lemma5 gives D_beta→A_beta=(sqrt beta+1/sqrt beta)/2>1 for irrational beta. In contrast global optimized deficit limsup≤1 by selecting fixed irrational slopes arbitrarily near1 (same lemma). Therefore no fixed irrational belongs to S. For fixed rational p/q, primary Lemma4 gives asymptotic lower bound d0=(p+q−1)/(2sqrt(pq)) on its own normalized deficit, all alpha (including integer boundary), up to O_{p,q}(1/alpha). If d0>1 it cannot be recurrent either. Thus S contained, after possible reciprocal, in rational p≥q satisfying (sqrt p−sqrt q)^2≤1. The fixed good set Λ likewise contained in those satisfying strict inequality, by Lemma4.

Condition implies p−q≤2sqrt q+1 and r≤4. For any large Q, there are O(Q^{3/2}) such reduced pairs with q≤Q (sum count O(sqrt q) each). Their ratios cover by O(Q^{3/2}) intervals of any given length. For q>Q all ratios lie within O(Q^-1/2) of1, cover by O(1+Q^-1/2/ε) intervals. With Q=ceil ε^-1/2, total O(ε^-3/4). Reciprocal map on [1,4] is 1-Lipschitz, giving same bound for slopes below1. Consequently upper box dims of S and Λ ≤3/4. Since S∩Λ subset of each and lower dimension≥3/4, all three have coinciding box dimensions exactly3/4.

For completeness, the equality case d0=1 outside Λ consists only of p,q consecutive squares: p+q−1=2sqrt(pq) implies sqrt(pq) rational, hence pq a perfect square; coprimality implies p=a²,q=c² and (a−c)²=1. No claim whether all these are recurrent. Nor does our sufficient squarefree nearest-factor criterion classify all of S; products with higher square multipliers and ties of same-kernel local profiles remain. This exact dimension and large explicit sufficient family are substantial partial answers to §2.7. No public edits or external priority guarantee.