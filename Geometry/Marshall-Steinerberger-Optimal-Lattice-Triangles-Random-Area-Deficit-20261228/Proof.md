# Optimal lattice-point triangles: explicit asymptotic distribution of the globally optimized deficit over random areas

Independently internally audited companion to the Marshall–Steinerberger optimal triangle problem, not a claim of full recurring-slope set classification. Independent cold review needed.

## 1. Primary source, scope and prior

Nicholas F. Marshall and Stefan Steinerberger, *Triangles capturing many lattice points*, Mathematika 64 (2018), 551–582, DOI10.1112/S0025579318000219, current arXiv:1706.04170v4 https://arxiv.org/abs/1706.04170 and direct PDF https://arxiv.org/pdf/1706.04170. Their Theorem2 establishes infinitely many optimal slopes recur at arbitrarily large areas; Theorem3 establishes worst subsequential optimized deficit −1 under their sign convention. Section2.7 asks full exact recurring-slope set S and extended cluster set. The present theorem instead gives the exact full distribution of the globally optimized normalized deficit when the area parameter is sampled uniformly far out, including a finite computable product formula at every interior threshold. It is a substantive distributional strengthening of their liminf result, not full S or extended-S classification.

Mandatory prior explicitly used: primary Lemma5 (fixed irrational slope count), Lemmas10–11 (§5.1–5.2, pp15–16 as printed) give uniform localization of every substantially good slope near one of finitely many rational slopes within O(1/alpha). Primary Lemma4 gives the exact leading floor oscillation at fixed rational slopes; Lemma13 uses Kronecker equidistribution/density for squarefree radicals. Our limit optimizes also all moving O(1/alpha) slope perturbations, which can improve the first-order term; then gives the exact squarefree product law. No claim of initial localization or radical independence. Laugesen–Liu *Optimal stretching for lattice points and eigenvalues*, Ark.Mat.56 (2018),111–145, §9 discusses the original p=1 shape question and MS results. Direct searches by title/source ID, optimal triangle random area, sawtooth deficit, WRS/AIProofWatch/LeftToSolve indexing and conventional recent followups found no exact distributional theorem; current blakestone-x/math exact ID1706.04170 returned zero. Priority provisional; direct registry queries may be needed by independent reviewer.

## 2. Statement

Use exactly source normalization: for alpha>0, beta>0,
 N_beta(alpha) = #{(k,m)∈Z_{>0}² : m+beta k≤alpha sqrt(beta)}.
Area is alpha²/2; boundary of slanted side included and axes excluded. Define D(alpha)=[alpha²/2−max_beta N_beta(alpha)]/alpha, the positive deficit. Let U_T be uniform on [T,2T] (or [0,T], with arbitrary definition at alpha=0, a null event).

For a reduced pair p≥q≥1 write r=p/q, pq=b s², b positive squarefree (including1) and s positive integer. Let (V_b) be mutually independent uniforms on [0,1], one for each squarefree b. Define
 g(theta)=theta, 0≤theta≤1/2;
 g(theta)=theta−1+1/(2theta), 1/2<theta<1,
and use fractional part theta in [0,1) for periodic extension. Set
 C_{p,q}(v)=(sqrt(r)+1/sqrt(r))/2 + [g({s v})−1/2]/sqrt(pq),
 D_infty=min(1, inf_{p≥q≥1,(p,q)=1} C_{p,q}(V_b)).
Then D(U_T) converges in distribution to D_infty, with every finite positive moment converging. In fact for any x<1, the survival function is the following **finite** product:
 P(D_infty>x)= ∏_{b} |{v∈[0,1]: C_{p,q}(v)>x for all reduced p≥q≥1 with pq=b s² and (p+q−1)/(2sqrt(pq))≤x}|.
Only pairs with pq≤1/[4(1−x)²] can appear, and empty factor=1. Every factor is an elementary finite interval calculation from linear and quadratic inequalities, no infinite-dimensional numerical approximation needed at a fixed interior x.

D_infty has no atoms, its support lies in [1/2,1] with both endpoints in the support, and for 1/2≤x<1/sqrt(2),
 P(D_infty≤x)=x−1/2.
In particular near-best areas have an exact linear proportion, not just isolated subsequences. The near-worst deficit has positive limiting survival probability at every x<1 but P(D_infty=1)=0.

## 3. Uniform local moving-slope expansion

The fixed-rational formula in source Lemma4 does not capture all possible optimizers. Fix rational r=p/q as above and H finite. Put beta=r+h/alpha, |h|≤H, and L=alpha/sqrt(beta). Exact sum
 N_beta(alpha)=Σ_{k=1}^{floor L} floor(alpha sqrt(beta)−beta k).
The sum of the unfloored terms is alpha²/2−alpha sqrt(beta)/2+O_r,H(1), by direct arithmetic progression and writing floor L=L−{L}. Thus the deficit is sqrt(beta)/2 + alpha^−1 Σ_{k≤L} {alpha sqrt(beta)−beta k}+O(1/alpha).

Split k by residues j mod q. For each residue j sample x=k/L on a mesh q/L in [0,1]; its summand is frac(alpha sqrt(beta)−p j/q−h L x/alpha). This sawtooth function of x has uniformly bounded total variation when |h|≤H; all affine slopes bounded and jump count bounded, independently of alpha and the phase. The elementary bounded-variation Riemann error on a mesh, including at most two incomplete endpoint intervals, is O_r,H(1/L) after normalization by L. Summing the q classes gives
 (1/L)Σ_{k≤L} frac(...) =
 ∫_0^1 (1/q) Σ_{j=0}^{q−1} frac(alpha sqrt(beta)−p j/q−h L x/alpha) dx + O_r,H(1/L).
Coprimality makes pj residues permute all q, and exact identity
 (1/q)Σ_{j=0}^{q−1}{y−j/q}=(q−1)/(2q)+{q y}/q
holds including integer yq. Define J(theta,c)=(2c)^−1∫_{theta−c}^{theta+c}{z}dz for c>0, J(theta,0)={theta}, periodic in theta; c nonnegative. The above integral therefore equals (q−1)/(2q)+J(theta_alpha,c_alpha)/q, where
 theta_alpha=q alpha( beta+r)/(2sqrt(beta)),
 c_alpha=q|h|/(2sqrt(beta)).
Note theta_alpha=alpha sqrt(pq)+O_r,H(1/alpha) by direct Taylor (linear term cancels). Consequently
 D_beta(alpha)=(sqrt(r)+1/sqrt(r))/2 + [J({alpha sqrt(pq)}, q|h|/(2sqrt(r)))−1/2]/sqrt(pq) + o(1)    (1)
uniformly |h|≤H whenever distance(alpha sqrt(pq),Z)≥eta>0. Justification: J continuous for c>0 by integration; at c=0 it is continuous in theta away from integers, and is thus uniformly continuous on any compact phase range separated from integers and c bounded. This handles also h approaching zero or a jump crossing. Uniformity is not claimed at integer phases c→0; those times will be removed at arbitrarily small measure cost under random alpha.

## 4. Exact local envelope including tilted rational gains

For theta∈[0,1), min_{c≥0} J(theta,c)=g(theta).
Indeed the signed centered integral K(theta,c)=∫_{theta−c}^{theta+c}({z}−1/2)dz is unchanged if c increases by any positive integer, since the added intervals have integer length and mean zero. If K≥0 then J≥1/2; otherwise replacing c=m+c0 by c0∈(0,1) can only reduce J. Hence it suffices to consider 0≤c≤1. For theta≤1/2, c≤theta gives J=theta, theta≤c≤1−theta gives J=theta+(c−theta)/(2c)≥theta, and c≥1−theta gives J=theta+(1−2theta)/(2c)≥theta. Thus min theta, attained at c=0 (theta=0 included separately). For theta>1/2, c≤1−theta gives J=theta; 1−theta≤c≤theta gives J=theta−1/2+(1−theta)/(2c), decreasing in c; theta≤c≤1 gives J=theta+(1−2theta)/(2c), increasing in c. At c=theta the shared value is theta−1+1/(2theta), at most theta and strictly smaller when theta>1/2. Thus minimum as stated, attained with c≤1. A positive perturbation h=2sqrt(r)c/q realizes it even for r=1 under beta≥1. In particular theta>1/2 can give better leading value using a moving slope than its unperturbed rational value. This is why merely minimizing the primary fixed-rational Lemma4 coefficients does not give the global distribution.

Away from the finitely many selected phase discontinuities, (1) therefore gives uniform local infimum at least C_{p,q}({alpha sqrt(b)})−o(1) on every bounded |h|≤H, and a matching upper by selecting h≥0 bounded as above. We need no measurable optimizer selection; global count maximum exists: outside beta∈[alpha^−2,alpha²] there are no lattice points, and on the compact interval upper semicontinuity of a finite sum of closed-inequality indicators yields attainment for alpha≥1. D is Borel (on each alpha-bounded range finite combinatorics, or explicit existence of beta satisfying finitely many continuous inequalities over compact interval). Symmetry beta↔1/beta lets us restrict to beta≥1.

## 5. Uniformly finite truncation, then squarefree torus

Every local profile satisfies
 C_{p,q}≥(p+q−1)/(2sqrt(pq))≥1−1/(2sqrt(pq)).
Fix threshold x<1 and choose ε>0 sufficiently small that x+2ε<1. Source γ-good means D_beta<1−γ/2. Choose γ=2(1−x−ε)>0 and η=γ/2 in their Lemma11. Thus for alpha sufficiently large, **every** slope with deficit ≤x lies within |beta−p/q|≤H/alpha of a rational 1≤p/q≤4, q<1/η, with common finite H depending only on x,ε. Take finite family F to contain all such rationals and all pairs with pq≤1/[4(1−x−ε)²], possibly enlarging H to allow the explicit local minimizers with c≤1. The same finite F works for all alpha. Pairs outside F have C>x+ε regardless of their phase. If all phases of F stay at distance at least δ>0 from integers, uniform (1) gives, for alpha→∞,
 {min_F C({alpha sqrt b})≤x−ε} ⇒ {D(alpha)≤x} ⇒ {min_F C({alpha sqrt b})≤x+ε}.
The first uses one explicit admissible tilted slope; second applies the cited source localization to an attaining slope. The proof is not relying on convergence of arbitrarily large denominators or unbounded h.

Distinct squarefree radicals sqrt b (including1) are linearly independent over Q, primary Lemma13 uses this classical fact. For continuous uniform U_T on [T,2T] or [0,T], finite phase vector ({U_T sqrt b}) converges in law to product Haar on torus: Fourier coefficient at integer vector k is an average exp(2πi alpha Σ k_b sqrt b), tending to zero for k≠0 by exact integration and independence. Thus marginal bad phase {dist(U_T sqrt(pq),Z)<δ} has asymptotic probability 2δ for each selected pair, and finite union bound goes to zero δ→0. Each C_{p,q} evaluated at uniform V_b has no point masses because g is piecewise strictly monotone on finitely many intervals (split at derivative zero theta=1/sqrt2), with no constant intervals. Hence finite minima have no atoms. Their threshold events are continuity sets of product Haar as all discontinuities/threshold level sets null; no need for independence within a squarefree group. Sending δ→0 then ε→0 proves convergence of D(U_T) CDF at x<1 to exact product.

For each fixed irrational slope beta arbitrarily close to1, primary Lemma5 gives limsup D(alpha)≤(sqrt(beta)+1/sqrt(beta))/2, so limsup D(alpha)≤1. Also D(alpha)≥0 because disjoint unit cells (k−1,k]×(m−1,m] for counted points lie inside the triangle, total area at most alpha²/2. For alpha≥1 the isosceles formula N_1=floor(alpha)(floor(alpha)−1)/2 yields D≤3/2, and alpha<1 gives D=alpha/2≤1/2. These bounds establish tightness and uniform moment convergence once CDF at x<1 known. Exact product follows by finite reduction for each x, independent V_b across classes, and strict inequality survival.

## 6. Properties of the limiting distribution

For all p,q, C≥(p+q−1)/(2sqrt(pq))≥1/2; if p≥q≥1 and p q≥2, use ≥1−1/(2sqrt(pq)) only gives a weaker value. Directly prove ≥1/sqrt2 for (p,q)≠(1,1): if q=1, (p+1−1)/(2sqrt p)=sqrt p/2≥1/sqrt2; if q≥2 and p≥q, pq≥4 gives ≥3/4>1/sqrt2. Thus for x in [1/2,1/sqrt2), only p=q=1 can realize C≤x. Then C_{1,1}=1/2+g(V_1), with g theta>1/2 branch minimum sqrt2−1>.2072; on theta≤1/2 the probability g≤x−1/2 is exactly x−1/2. This gives stated exact lower-end law and support lower endpoint.

For any x<1, only finitely many pairs matter, and choose every relevant V_b sufficiently near 1 from below so that all {sV_b} close to1 from below, hence g→1/2. Then all C≥(sqrt(r)+1/sqrt(r))/2−o(1)≥1−o(1)>x, on open box of positive probability. This proves upper endpoint belongs to support.

No atom below1 because at any threshold x<1 one can enlarge finite subset to include all profiles capable of being ≤x+ε. To prove no atom at1, take infinitely many integers q with q(q+1) squarefree. Elementary existence positive lower density: among 1≤q≤M, each prime p≤sqrt(M+1) removes at most 2(M/p²+1) values when p² divides q or q+1. Sum_{p primes} 1/p²≤1/4+Σ_{odd j≥3}1/j²=π²/8−3/4<1/2. Total removed ≤(2Σ_p 1/p²)M+O(sqrt M)<M by a fixed fraction for large M. Their squarefree indices b=q(q+1) are distinct, and s=1. For p=q+1 and V_b<1/4, g(V_b)≤1/4 and
 C_{q+1,q} =1+(sqrt(q+1)−sqrt q)²/(2sqrt(q(q+1))) +(g(V_b)−1/2)/sqrt(q(q+1)) <1
for q≥1 since (sqrt(q+1)−sqrt q)^2<1/2. Independent events probability1/4 occur infinitely often a.s.; thus D_infty<1 a.s. Atom-free limit and all positive moments follow as above. This does not assert density strictly positive everywhere between endpoints, nor exact optimizer recurrence at individual exceptional phases.

## 7. Limits and interpretation

This proves a fully explicit distribution of the global objective, including the moving-slope correction at near rational phase, beyond the source's subsequence existence and fixed-slope counts. The scaling is uniform alpha (square root of twice area), exactly source area parameter: one can also sample area uniformly on [T²/2,2T²], then alpha density proportional to alpha on [T,2T], and the same Fourier integration by parts yields the same law. We do not claim the exact set of fixed recurring slope maximizers or the general polygonal extension. No external edits or priority guarantee.