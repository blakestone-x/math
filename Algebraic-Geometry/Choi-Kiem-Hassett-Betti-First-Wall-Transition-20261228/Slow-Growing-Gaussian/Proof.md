# All divergent slow symmetric Hassett collision cutoffs: Gaussian CLT and exact variance

Candidate same-program completion for weak convergence, variance and all absolute polynomial moments. The final higher-moment surgery refinement was independently suggested by the hypercube worker and is included below. Source Choi–Kiem, PNAS123 (2026), DOI10.1073/pnas.2601111123, arXiv2601.08369v2 §5.3 asks where Gaussian Betti shape emerges along the odd symmetric Hassett sequence. Exact prior topology Kiem–Moon arXiv1002.2461 Thm1.1 and Li arXiv math/0611459 Thm3.1, plus HK polygon formula, credited. The previous fixed-cutoff, proportional-cutoff and fast-growing-cutoff manuscripts establish the positive forest formula and asymptotic regimes. Direct registry gate Project Diderot live Browse all 325 submissions, search Hassett and Dombry no matches, polygon space only irrelevant metric geometry Batch26; earlier web/registry/repo gate remains as in dependencies. No external priority certification.

## Theorem

Let odd n=2m+1 tend to infinity, cutoff integer 3≤r≤m, and assume r→∞ and r log r=O(log n). Under normalized even Betti weights of the actual labeled smooth symmetric Hassett stage Y_(n,r), let K be half-degree. Then

 (K−(n−3)/2)/√n ⇒ N(0,1/12),       Var K ~ n/12,

with convergence of every absolute polynomial moment. Together with the preceding fast-growing theorem (r log r/log n→∞), fixed r and proportional stage results, this closes Gaussian-vs-nonGaussian classification in distribution and variance for every diverging sequence: for r=o(n), ratio r/√n→c<∞ yields Gaussian N(0,1/12)+c(U1+U2); ratio→∞ yields triangular at scale r. For r/n→α>0, triangular on scale n with coefficient α. Variance uniformly asymptotic n/12+r²/6 over all r→∞, by subsequence arguments; standardized Gaussian iff r=o(√n) for diverging cutoffs. Fixed r retains explicit ν_r from previous companion. Higher moments in the slow range follow from marked surgery power recursions below.

Exact dependencies: fixed-r manuscript 20875B SHA8340a220c6e371b84a6899725e278fa825203811b5747ff2f11e142f81986c65; proportional 13823B SHA063acd0321a5667652e61529a83bcb4587a609663d444f8b290b7abf998ebed9; fast-growing 16141B SHA16e33b860d75b6cece3a8ebd6fb93eafb2531c99d4fd16628976033e78d. The last supplies exact unary-chain renewal-pole expansion and uniform skeleton representation, which are used here.

## 1. Exact positive forest laws

From fixed-r theorem, each laminar forest with all internal cluster sizes in [r,m] and child counts D≥3 has positive total weight B_core ∏(D−2), where core has k root groups of sizes at most m, and 1≤B_core≤k2^k, mean half-degree center (k−3)/2 by duality. Conditional decorations independent uniform integers 1..D−2, centered by (D−1)/2, independent core. Their exact total center is (n−3)/2. Under total Betti weight probability, Q denotes number of minimal internal clusters; b nontrivial roots, l singleton roots, k=b+l. Remove singleton attachments and contract unary internal-child stretches. The remaining plane skeleton (artificial ordering overcounts) has Q terminal internal nodes, ≤Q−b branch nodes, ≤2Q stretches, and ≤C^Q shapes. For d≥2 internal children a branch attachment GF P_d(z)=Σ_(q≥max(0,3−d))(d+q−2)z^q/q!, value P_d(1)=e(d−1). Product ≤(2e)^Q since Σ(d−1)=Q−b. Each minimal node GF B_r(z)=Σ_(c≥r)(c−2)z^c/c!, B_r(1)≤Cγ, where γ=(r−2)/r!. Each maximal unary stretch GF C(z)=e^(-z)/(1−z), nonnegative coefficients bounded1; c0=1,c1=0,c_j≥1/3 j≥2. These exact facts from fast-growing theorem.

Always two-chain lower divided total weight B_(n,r)/n!≥c γ² in slow range: take two root sizes m,m, l=1, each chain coefficient≥γ/3 because m−r≥2 eventually. Thus denominator ≥n^(-C) under slow assumption. For Q≥1, improve former crude skeleton coefficient bound: coefficient of C(z)^p (p≤2Q) at any N≤n is ≤binom(n+2Q,2Q) ≤(C n/Q)^(2Q), using nonnegativity and C coefficients ≤1 (also p=0). Other factors summed at1 as before. Sum over singleton roots of core upper/l! bounded C^Q. Therefore unnormalized divided weight at Q bounded [Cγ(n/Q)^2]^Q. For q0=ceil(n/r³), γ r^6→0 by Stirling, and for Q≥q0 the base ≤Cγ r^6≤1/2 eventually. After dividing by lower cγ²≥n^(-C), P(Q≥q0)≤C n^C 2^(-q0), superpolynomial, since r=O(log n) and q0≫log n. Consequently

 E Q=O(n/r³),   r² E Q=o(n), and E Q^j=O_j((n/r³)^j) for each fixed j>0, by the superpolynomial tail and deterministic Q≤n/r.                           (1)

Q=0 poses no issue; all its labels are singleton core roots.

## 2. Uniform core root count: triangular Galton–Watson lower bound

At v=0 rooted component EGF T(z)=z+Ψ(T(z))−P_r(z), Ψ(y)=(y−2)e^y+y+2, P_r truncates Ψ at degree r−1. Set R=R_r from fixed-r critical point: T(R)=1, R−P_r(R)=e−2, 0<R<1. Put d=1−R. (This d denotes a small positive scalar, not node degree.) Then
 B_r(R)=d−[Ψ(1)−Ψ(R)]∼e d²/2.
Indeed Ψ'(1)=1, Ψ''(1)=e. R→1 since P_r→Ψ uniformly on [0,1] and y−Ψ(y) strictly increasing there up to its unique max at1. As B_r(R)≤Cγ, d≤C√γ; therefore rd→0, R^r→1, B_r(R)∼γ by leading-term factorial ratio. Hence d∼√(2γ/e).

Write a_s=[z^s]T(z) R^s≥0, Σ_s a_s=1. Exact total forest formula after scaling mass by n!R^(-n):
 Z=Σ_(k≥3) 1/k! Σ_(s_i≤m, Σ s_i=n) B_core(s)∏ a_(s_i).
As a_s probability weights, summand ≤k2^k/k!, for every k, with no dependence on r. We show polynomial lower Z≥n^(-C) uniformly.

If nd≤log n, two-chain lower gives Z≥cγ²R^n≥n^(-C), since log R≥−2d for small d. If nd>log n, use the following elementary triangular lattice LLT.

Put U=T−z, defining all nonsingleton rooted components. At critical z=R, U(R)=d. A Boltzmann tree of nonsingleton vertices has independent node marks (B,A), where B is internal-child count and A singleton-child count, law

 p_(b,a)=(b+a−2) R^a d^(b−1)/(b!a!)                  (2)

for b≥1, a≥0, b+a≥3, and for b=0 additionally a≥r, with same displayed formula. This is a probability law by the exact nonnegative equation U=B_r(z)+Ψ(z+U)−Ψ(z). Root weights in EGF accounted by unordered children, hence b!a! denominators. Equivalently ordered plane internal descendants with these weights generate the same ordinary total-label law; shuffle of labels accounted by EGF. Mean B=Ψ'(R+d)=Ψ'(1)=1 exactly, variance Θ(d), so critical nondegenerate offspring dies out a.s. The total singleton attachments S of this finite marked tree satisfy P(S=s)=a_s/d for s≥r: the generating function of S solves (2) recursively, and equals U(R z)/d by coefficient uniqueness (or monotone finite-height iteration). No singleton-only component in this tree. Explicit total count formula, by cyclic lemma for a queue with B−1 increments and exchangeable marks, is
 P(S=s)=Σ_(h≥1) (1/h) P(Σ_(i=1)^h B_i=h−1, Σ_(i=1)^h A_i=s),       (3)
where iid marks (2). The event ΣB=h−1 guarantees exactly one cyclic starting index whose queue stays positive through h−1; also ΣA invariant. This proves (3), including periodic words by counting starting positions.

As r→∞, p_(1,a)→(a−1)/a! for a≥2, a probability law with mean e and strictly positive variance σ_A². For b≥2, summation of factorial bounds in a,b gives all fixed positive b and a moments weighted by O(d); for b=0, total probability B_r(R)/d=O(d) and E[A^j;B=0]≤C_j d r^j from factorial tail. Thus E A→e, Var A→σ_A²>0, E|A−EA|³=O(1) because d r³→0. Also E|B−1|³=O(d), and Var B/d tends a finite positive constant (the b=0 and b=2 probabilities each ∼e d/2). Cov(B,A)=O(dr), so Cov(B,A)/√d→0.

Let h be nearest integer to s/EA for s∈[0.30n,0.40n], hence h~s/e and hd→∞. We claim uniformly
 P(Σ B=h−1, Σ A=s) ≥ c/(h√d).                       (4)
To prove, use characteristic function φ(u,t) of (B,A). The atoms (1,2),(1,3) have probabilities bounded below by fixed positive constants, (2,2) has probability ≥c d. The pairwise formula for 1−|φ|² gives ≥c[(1−cos t)+d(1−cos u)] (all terms nonnegative), so for u,t∈[-π,π], |φ(u,t)|^h≤exp[−c h(t²+d u²)]. Scale u=x/√(hd), t=y/√h in Fourier inversion. Centering phases by h EB, h EA, target normalized discrepancies (−1/√(hd),(s−hEA)/√h)→0 uniformly. Second-order characteristic expansion of centered variables has third-order remainder after multiplication by h bounded C(|x|³/√(hd)+|y|³/√h), tending0 on compact x,y, by moment bounds and |a+b|³≤4(|a|³+|b|³). Limiting exponent −(e x²+σ_A² y²)/2 (or use only positive limiting variance constants); cross term vanishes. Dominated convergence over scaled rectangles, with Gaussian bound above, gives a positive Gaussian integral times 1/(h√d). Uniformity follows along arbitrary chosen sequence of s in stated interval. This proves (4) without invoking external uniform LLT.

Choose this single h in (3); then a_s=d P(S=s)≥c√d/n². In nd>log n case d≥log n/n, so bound ≥c n^(-5/2). Three roots near n/3 whose sum n (all ≤m and ≥r eventually) with core triangle B_core=1 yield Z≥c n^(-15/2) even taking only one feasible triple. This is the required polynomial lower; no detailed asymptotic needed.

Combining regimes, original normalized probability of k bounded by Cn^C k2^k/k!. Stirling yields P(k>ceil(10 log n)) superpolynomial and E k²=O(log²n), E k=O(log n). More generally E k^j=O_j((log n)^j) for each fixed j>0 by that tail and k≤n. In particular core centered degree variance ≤E k²/4=o(n), l≤k and E l=o(n). This also handles forests with no internal cluster.

## 3. Local surgeries prove negligible non-unary decorations

The probability measure here is on true labeled unordered forests, weighted by B_core∏(D−2); do NOT assume a uniform plane skeleton. All surgeries leave root label groups unchanged, hence preserve B_core, and preserve Q. They create legal clusters by nesting existing child blocks; new cluster size always≥r and ≤its parent≤m. Distinct selected labels or child blocks yield marked surgery choices; count images with inverse marks.

(a) Minimal internal cluster with c≥r+2 singleton children: choose two singleton children, introduce new child cluster containing the other c−2 labels; old cluster becomes unary internal-child node plus the chosen two singleton children. New internal counts c−2 and 3, weight ratio (c−4)/(c−2)≥1/3 since c≥5. Former root group unchanged. Inverse marked unary directly above a minimal child with exactly two singleton children; at most Q inverse positions and chosen pair recovered from image. Counting weighted marked images and dividing by total gives E Σ_min binom(c,2)1_(c≥r+2)≤3 E Q. Sizes c=r,r+1 give at most (r+1)²Q, so E Σ_min c²≤C r² E Q=o(n).

(b) Branch with b≥2 internal children and q≥3 singleton children: choose two singleton children, split off a new unary parent above this branch with those two singletons, and keep original branch with other children (original cluster becomes unary parent, its new child is branch). Branch total child degrees D=b+q≥5, after removing two D−2≥3; weight ratio (D−4)/(D−2)≥1/3. Inverse unary parent directly above a branch with exactly two singleton children; at most Q inverse positions. Thus E Σ_branch binom(q,2)1_(q≥3)≤3 E Q, and E Σ_branch q²≤C E Q=o(n), including q≤2.

(c) Branch with b≥5 internal children: choose three internal children, group them inside new ternary child cluster with no singleton attachments; parent degree decreases by2 and is still≥3. Weight ratio again (D−4)/(D−2)≥1/3. Inverse contract a ternary branch child with no singleton attachments, whose parent is a branch. At most Q inverse positions, since number of branch nodes≤Q−b_roots. Consequently E Σ_branch binom(b,3)1_(b≥5)≤3 E Q; binomial controls b² for b≥5, and b≤4 costs O(Q). Therefore E Σ_branch b²≤C E Q and E Σ_branch (b+q)²=o(n).

Every map is counted with multiplicity: inverse recovers the original cluster plus all chosen labeled children uniquely, so the weight comparison gives the stated expectations; no independence among surgeries required. From (1), total expected conditional variance of all minimal and branch twists is o(n), since centered uniform twist variance≤D²/12. They have conditional mean zero. Their total centered contribution divided √n goes to0 in L², regardless of dependence of their sizes. Also E total singleton labels at minimal nodes and branches is o(n), by c≤c² and q≤q². Alongside E l=o(n), the remaining labels J attached on unary stretches satisfy J/n→1 in L¹.

### Higher-moment surgery recursion

All surgeries preserve Q exactly, so the weighted counting arguments also apply conditionally on any Q of positive probability. The bound for Σ_min c², Σ_branch q² and Σ_branch b² extends to every fixed even power 2p by induction, as follows (when Q=0 sums vanish).

For (a), weight each forward marked pair by c^(2p−2), so forward total dominates c^(2p) up to absolute factor when c≥r+2. Each inverse corresponds to one minimal child of current size c' and unique possible unary parent meeting the criterion; c=c'+2. Its added weight ≤C_p (c')^(2p−2). Comparing original and image forest weights by factor ≤3 as before and summing images proves, conditionally on Q, E Σ_min c^(2p)≤(r+1)^(2p)Q+C_p E Σ_min c^(2p−2). Induction gives ≤C_p r^(2p)Q.

For (b), similarly weight pair by q^(2p−2); inverse branches have current q'=q−2 (possibly1), at most one eligible unary parent per branch. Added weight ≤C_p(1+(q')^(2p−2)); including q≤2 costs only O_p(Q). Hence E Σ_branch q^(2p)≤C_p Q by induction.

For (c), weight each forward triple by b^(2p−3) for p≥2, so binom(b,3)b^(2p−3)≥c b^(2p) for b≥5. A particular inverse marked parent of current internal degree b'=b−2 has at most b' eligible ternary children. Total added weight there ≤b'(b'+2)^(2p−3)≤C_p (b')^(2p−2). Thus E Σ_branch b^(2p)≤C_p Q+C_p E Σ_branch b^(2p−2)≤C_p Q. Base p=1 already proved, and b≤4 costs O_p(Q). In all cases weighted inverse multiplicities explicitly accounted, and no distributional independence of degree variables needed.

Let S_D be the sum of squares of total child degree over all minimal and branch nodes. There are at most 2Q such nodes. For integer p≥1 convexity of positive powers gives S_D^p ≤(2Q)^(p−1) Σ D^(2p) for Q≥1. Conditional bounds just proved show E[S_D^p | Q]≤C_p r^(2p)Q^p. Using strengthened (1), E S_D^p / n^p = O_p(r^(2p)/r^(3p))→0. Conditional on the entire forest the centered twist degrees are independent and bounded in absolute value by D, hence their centered sum W satisfies E[|W|^(2p)|forest]≤C_p S_D^p. For instance Hoeffding's bounded centered mgf inequality yields a Gaussian tail with scale √S_D and direct moment integration (S_D=0 gives W=0). Thus these pieces vanish after √n scaling in every fixed absolute polynomial moment. Core does also, from |centered degree|≤k/2 and E k^j=O_j(log^j n).

## 4. Universal Gaussian unary part and variance

Condition on contracted skeleton, terminal sizes, branch attachment counts, root group label sizes (and allocation among stretches). Each maximal unary stretch with total attachment count J_i has composition-dependent centered decoration mgf μ_(J_i)(v) independent of others under this conditioning. This follows from labeled EGF factors: fixing group labels assigned to a stretch leaves multinomial splitting coefficients J_i!/∏q!, exactly the renewal composition law, core weights depend only on unchanged root groups. All cluster size constraints automatic within a root size≤m once minimum descendant leaf ≥r; no extra inter-stretch restrictions. Centered decoration choices independent. Conditional law for core/branch/minimal pieces unaffected. Number p≤2Q, possible J_i=0 or≥2.

From fast-growing companion exact analytic renewal theorem, uniformly in every possible J_i and complex small v,
 log μ_(J_i)(v)=J_i v²/24+O(J_i |v|⁴+|v|²).
At v=iθ/√n, product characteristic function has log −θ² J/(24n)+O_θ(n^-1+p/n), with J=Σ J_i and p≤2Q. We have J/n→1, p/n→0 in probability, so the conditional characteristic function converges to exp(−θ²/24) in probability, its unconditional expectation converges by boundedness. The other centered degrees (minimal/branch/core) vanish in L² at √n scale by §2–3 and conditional mean zero. Therefore total standardized degree converges to N(0,1/12).

Variance: from renewal expansion sum conditional unary variances J/12+O(p), with E J=n−o(n), E p=o(n). All conditional centers zero including other pieces; no conditional covariance, and total expected other variances o(n). Thus exact Var K~n/12. Weak convergence and second-moment equality give second absolute moment convergence. For any fixed real θ the same unary log-mgf expansion at θ/√n bounds the conditional mgf uniformly by exp(C_θ), since J≤n and p≤2Q≤2n. Both signs give uniform exponential absolute moments for unary normalized part. Its weak CLT therefore converges in every fixed absolute polynomial moment. The previously controlled other pieces vanish in all such moments; triangle/reverse triangle in L^j for j≥1 (and subadditivity for j<1) transfers the conclusion to the full degree.

## 5. Combining all regimes (including moment convergence)

For any r→∞, every subsequence has further subsequence on which r/n, r/√n (extended nonnegative), and (r log r)/log n (extended nonnegative) converge. If last finite, current theorem (r≪√n); if last infinite and r/n→0, previous fast-growing exact crossover; if r/n→α>0, proportional triangular theorem. They give a uniform asymptotic variance n/12+r²/6, with convergence of every fixed absolute polynomial moment in each stated normalized regime, and all subsequential standardized laws determined by c=r/√n∈[0,∞], with α>0 always c=∞. Fixed r bounded sequences can be handled by constant-r subsequences and their explicit ν_r. The full odd labeled symmetric-stage source question now has exact Gaussian threshold in distribution: every r=o(√n) is standardized Gaussian, and if r/√n fails to tend0, some subsequence has a nonGaussian limiting law (negative fourth cumulant in finite positive c, triangular at ∞). For bounded r, variance coefficient ν_r may vary but standardization still Gaussian. All claims refer to original positive even Betti measure on generic odd symmetric Hassett weights; no even n or arbitrary nonsymmetric chamber claim. Independent scrutiny required before publication.
