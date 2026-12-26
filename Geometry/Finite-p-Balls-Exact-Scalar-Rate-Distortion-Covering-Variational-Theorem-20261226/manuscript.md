# Worst-case scalar rate-distortion characterizes all finite-p asymptotic homothetic covering exponents

26 December 2026. Independent cold mathematical audits passed; priority provisional. No peer-review, Lean, or first-priority claim.

## 1. Statement

For 1≤p<∞, let B_p^n={x in R^n:sum |x_i|^p≤1} and N(B_p^n,rB_p^n) be the number of arbitrary translates of rB_p^n needed to cover the entire body (not almost all its volume). For a Borel probability law P on R with finite p-th absolute moment, define its scalar rate-distortion function in nats by
$$R_P(D)=\inf\{I(X;Y):X\sim P,\ {\mathbb E}|X-Y|^p\le D\}.$$
Here Y ranges over all real-valued reconstructions; mutual information is relative entropy to the product of marginals. Set
$$S_p(D)=\sup_{P:\ {\mathbb E}_P |X|^p\le1} R_P(D).$$

**Theorem A.** For every fixed p∈[1,∞) and r∈(0,1), the limit exists and
$$\lim_{n\to\infty}n^{-1}\log N(B_p^n,rB_p^n)=S_p(r^p).$$
S_p is finite, nonincreasing, convex and continuous for D>0. The formula gives an exact scalar variational characterization, not a closed form for arbitrary p.

**Theorem B.** Among finite p≥1, the identity
$$\lim_{n\to\infty}n^{-1}\log N(B_p^n,rB_p^n)=\log(1/r)\qquad \text{for every }r\in(0,1)$$
holds exactly for p=1 or p=2. For every 1<p<∞, p≠2 there exists a nonempty open interval of fixed radii on which the covering exponent is strictly larger than the elementary volume lower bound. We do not assert the strict gap for every r, or a numerical location of the gap. In particular we do not infer any specific p≠1,2 value of Γ_{2^n} from this existence statement.

For p=∞ the corresponding exact covering number is ceil(1/r)^n, so the exponent is different, log ceil(1/r). This endpoint is not part of Theorem A.

## 2. Primary context and material prior

Chen, He and Wu, *Dimension-free estimates for covering functionals of simplices and ℓ_p balls*, arXiv:2606.01082v2 (20 November 2026), https://arxiv.org/html/2606.01082v2, defines the unrestricted-center Γ_m in the Introduction and proves dimension-free estimates, including Γ_{2^n} simplex limit 1/2 (Theorem 1.1), cross-polytope limsup ≤0.641... (Theorem 1.3) and a common constant <1 for all ℓ_p balls. Our variational theorem should be compared with this exact source; it does not claim first priority for p=1 or p=2.

**Material prior on p=1:** Yangfan Zhong, Fady Alajaji and L. Lorne Campbell, *A Type Covering Lemma and the Excess Distortion Exponent for Coding Memoryless Laplacian Sources*, 23rd Biennial Symposium on Communications, 2006 pp100–103, https://mast.queensu.ca/~communications/Papers/QBSC06-Laplace.pdf, Lemma3 asserts exact worst-case ℓ1 shell achievability with exponential rate log(α/Δ). By a finite union of shells and a small inner ball, this claimed theorem implies the full ℓ1 ball rate log(1/r). Its statement is thus prior even if the newer geometric papers do not cite it. The later paper by the same authors, *Joint Source-Channel Coding Excess Distortion Exponent for Some Memoryless Continuous-Alphabet Systems*, IEEE Trans. Inf. Theory 55(3) (2009), source author preprint https://mast.queensu.ca/~communications/Papers/con-jscc-exp2.pdf, Appendix H Lemma5 repeats the shell claim and cites exactly the 2006 paper [28]; no replacement proof is given there. Appendix I explicitly notes the lack of general-continuous-source counterparts and uses quantization and discrete type covering for a probabilistic excess-distortion theorem. We credit the prior shell statements, not claim a first geometric exponent result.

There is a specific gap in the displayed 2006 proof, not a disproof of that lemma: p3 top asserts that the shell centered at (1-D/α)^2 s with radius D-D²/α is contained both in a near-(α-D) radial shell and the D-ball about s. Set α=1, D=1/2, s=(1,...,1), and c=0. The normalized distance of c from the proposed center s/4 is 1/4, exactly the conditional shell's radius. Thus c lies in that conditional shell for every ε>0. But the radial mean of c is zero, outside T_ξ(1/2) for ξ=(1+1/4)ε<1/2; and the distortion from s to c is 1>1/2. Both claimed inclusions fail, so their uniform volume bound (5) is not established by that argument. A direct Laplace/exponential type-tilt proof in our separate cross-polytope/simplex companion repairs the gap independently. No assertion of an accepted erratum or invalidity of other results.

Standard information-theory type covering and Shannon lower bounds are credited, in particular I. Csiszár and J. Körner, *Information Theory: Coding Theorems for Discrete Memoryless Systems*, 1981/2011, type covering lemma, and I. Csiszár, *The method of types*, IEEE Trans. Inf. Theory 44 (1998), 2505–2522, §VI. General worst-case rate-distortion-to-metric-entropy comparisons are known, e.g. Y. Polyanskiy and Y. Wu, *Information Theory: From Coding to Learning* (2025), §27.6 Theorem 27.16 and Remark 27.4, author PDF https://people.lids.mit.edu/yp/homepage/data/itbook-export.pdf#page=567. These compare metric-entropy bounds with worst-case distributions on a metric space, generally with radius/multiplicative losses. We do not claim the broad conceptual connection is new; Theorem A is the exact deterministic all-point asymptotic formula for the moment-constrained product balls. D. L. Donoho, Wald Lecture I: Counting Bits with Kolmogorov and Shannon (Stanford technical report 2000-38), author PDF https://davedonoho.stanford.edu/wp-content/uploads/2025/03/KolmogorovShannon.pdf §2 and §8.2, explicitly develops p=2 and discusses the non-L² extension requiring coding ℓp balls and minimax scalar rate-distortion. The finite-moment ball formula addresses this ingredient, not the full weighted infinite-dimensional Sobolev entropy program. A. Dytso, Bustin, Poor and Shamai, On Lossy Compression of Generalized Gaussian Sources, author PDF https://shamai.net.technion.ac.il/files/2018/12/C.2-Alex-Dytso-Ronit-Bustin-H.-Vincent-Poor-and-Shlomo-Shamai-Shitz-On-Lossy-Compression-of-Generalized-Gaussian-Sources-Paper.pdf, §V and Thm5, already establishes the scalar backward additive-noise equality criterion; we independently derive it for geometric clarity and do not claim it as new. Full specialist priority remains provisional.

For the critical non-self-decomposability fact, A. Dytso, R. Bustin, H. V. Poor and S. Shamai, *Analytical properties of generalized Gaussian distributions*, J. Stat. Distrib. Appl. 5 (2018), article6, DOI 10.1186/s40488-018-0088-5, Theorem5 gives infinite divisibility exactly for shape p∈(0,1]∪{2}, and Appendix K/Theorem6 recalls that all self-decomposable laws are infinitely divisible. Primary publisher search extraction directly verified Theorem5 and full proof excerpt; publisher PDF Appendix K confirms the implication. The scaling convention for their density differs by a positive constant only, irrelevant to self-decomposability. Neither ID nor Shannon equality criterion is claimed novel.

## 3. Scalar regularity

Fix p≥1. For any D>0 choose g∈(0,D^{1/p}]. For |X|^p moment at most one, the deterministic reproducer Y=g trunc(X/g) (round toward zero) has error≤g and thus distortion≤D. K=Y/g is integer and E|K|≤E|X|/g≤1/g by Hölder. Its discrete entropy satisfies H(K)≤log Z+1/g where Z=sum_{j∈Z} exp(-|j|)<∞, using the entropy bound relative to the Gibbs mass exp(-|j|)/Z. For completeness, the Gibbs bound holds for countable alphabets by the log-sum inequality on finite truncations with a single tail cell followed by monotone convergence of the entropy of these coarsenings; their Gibbs cross-entropies are bounded by E[-log q(K)] because q(tail)≥q(j) for each j in tail. Hence this is a uniform finite bound on I(X;Y) and R_P(D).

For each fixed P, R_P is nonnegative, nonincreasing and convex in D: mix any two joint kernels by an independent Bernoulli selector, discard the selector at output, and data processing gives I no greater than the weighted sum, while distortion mixes linearly. Taking infima gives convexity. Thus R_P is finite and continuous on (0,∞) for laws in the moment class. The supremum S_p is finite by the same uniform entropy bound, nonincreasing and convex (supremum of convex functions), hence continuous there. It vanishes for D≥1 by constant reproduction zero; it is positive at D<1 by the generalized Gaussian lower bound below or the elementary volume bound plus Theorem A.

## 4. Theorem A: lower bound

Scale original bodies by n^{1/p}, so the source body becomes K_n={x:sum|x_i|^p≤n} and the distortion condition for any cover is sum |x_i-y_i|^p≤nr^p. Take arbitrary fixed law P with E|X|^p≤1 and iid X_1,...,X_n∼P. For any a∈(0,1), the vector aX^n lies in K_n with probability →1 by the law of large numbers (even the threshold 1/a^p>1 strictly exceeds its mean). Choose any covering of K_n with M_n=N(B_p^n,rB_p^n) centers. On this event encode aX^n by the first center covering it and reproduce its coordinates divided by a. Otherwise reproduce zero. This is a measurable map (finite closed balls, Borel event), with at most M_n+1 distinct reproduction vectors. Its average expected distortion D_n satisfies
$$D_n = n^{-1}\sum_i {\mathbb E}|X_i-Y_i|^p \le r^p/a^p + {\mathbb E}[U_n\,1_{\{U_n>1/a^p\}}],\quad U_n=n^{-1}\sum_i|X_i|^p.$$
The tail term tends to zero: U_n converges in L^1 to E|X|^p≤1 by the L^1 law of large numbers for an integrable random variable, and P(U_n>1/a^p)→0 since the threshold is strictly above the limiting mean. Explicitly that expectation is at most E|U_n-E|X|^p|+E|X|^p P(U_n>1/a^p).

Mutual information satisfies
$$\log(M_n+1)\ge I(X^n;Y^n)\ge\sum_i I(X_i;Y_i)\ge\sum_i R_P({\mathbb E}|X_i-Y_i|^p)\ge n R_P(D_n).$$
The middle chain inequality uses independent X_i: the chain rule gives I(X^n;Y^n)=sum I(X_i;Y^n|X^{i-1})=sum I(X_i;(Y^n,X^{i-1}))≥sum I(X_i;Y_i) by data processing; these are finite because Y^n takes finitely many values. If any scalar distortion is zero, the convexity inequality applies on the extended domain by the same mixture argument; alternatively add a common tiny positive distortion allowance in each R_P. Using monotonicity and continuity, liminf log M_n/n≥R_P(r^p/a^p). (The difference log(M_n+1)-log M_n≤log2.) Let a↑1 and take the supremum in P to prove ≥S_p(r^p). This argument uses no asymptotic source coding theorem or assumption of bounded support.

## 5. Theorem A: upper bound, finite alphabet type covering

Fix 0<D_0<r^p and η>0. Select g,h>0 with
$$D_0^{1/p}+h+2g<r.$$
Keep them fixed. Then choose T>2 sufficiently large as in section 6. The input alphabet A is gZ∩[-T,T], and output alphabet B is hZ∩[-T,T]; both contain zero and are fixed independently of n. Write m=|A|, l=|B|. Choose D_1 with
$$(D_0^{1/p}+h)^p<D_1<(r-2g)^p.$$
For every empirical type P of n-word vectors in A with p-moment≤1, choose a joint law X∼P, Y arbitrary satisfying expected distortion≤D_0 and I(X;Y)≤R_P(D_0)+η≤S_p(D_0)+η. This is possible from the definition of infimum and finite upper bound. Clip Y to [-T,T], decreasing all coordinatewise error since X∈[-T,T], then quantize toward zero on hZ, increasing the L^p root mean error by at most h (Minkowski). Let the resulting finite output be V∈B. Data processing gives I(X;V)≤S_p(D_0)+η and its distortion at most (D_0^{1/p}+h)^p.

For each input symbol α∈A with count n_α=nP(α), round the joint row counts n P(X=α,V=β), β∈B, downward to integers for all but one fixed β; put the integer remainder into the final cell to preserve n_α. Rows with n_α=0 remain zero. Let J_n be the resulting joint empirical measure. The ℓ1 distance to the original joint distribution is at most 2ml/n because in each row rounded errors are <1 for l-1 cells and their sum is the last-cell increase. Both marginals are valid, and its input marginal is exactly P. The distortion differs by at most (2T)^p·2ml/n; for all sufficiently large n it is≤D_1. Mutual information of a finite joint law is continuous on the whole finite simplex (sum of marginal entropies minus joint entropy, with 0log0=0); compactness makes this uniform over J and P. Thus for sufficiently large n, I(J_n)≤S_p(D_0)+2η. All thresholds depend only on p,D_0,g,h,T,η and not on the types.

Let Q_n be the output marginal of J_n. For fixed word x of type P, select a random output codeword uniformly from all words of type Q_n. Probability that the pair has joint counts nJ_n is exactly
$$\frac{\prod_{\alpha\in A}\binom{n_\alpha}{(nJ_n(\alpha,\beta))_{\beta\in B}}}{\binom{n}{(nQ_n(\beta))_{\beta\in B}}}
\ \ge (n+1)^{-ml}\exp[-n I(J_n)].$$
To verify the elementary multinomial estimate, for integer counts k_i summing to N the coefficient lies between (N+1)^{-l}exp(NH(k/N)) and exp(NH(k/N)). The upper follows by bounding a single multinomial probability with probabilities k_i/N by 1. The lower follows because the count vector k is a mode under those probabilities: from any count vector with positive probability that differs from k, moving one count from a surplus i to a deficit j multiplies its probability by (m_i/(m_j+1))(k_j/k_i)≥1, since m_i>k_i and m_j+1≤k_j, with k_i>0 for positive probability. Iteration reaches k. There are at most (N+1)^l count vectors, hence its probability≥(N+1)^{-l}. The N=0 row has coefficient1. In the ratio, the entropy difference is H(V|X)-H(V)=-I(J_n); multiplying row lower bounds proves the displayed estimate.

Every jointly typed pair has distortion≤D_1. Draw L_n=ceil(exp[n(S_p(D_0)+4η)]) independent such words. Each fixed x is hit with probability per trial≥(n+1)^{-ml}exp[-n(S_p(D_0)+2η)], so its miss probability is at most
$$\exp[-(n+1)^{-ml}\exp(2n\eta)].$$
The union bound over at most m^n words of this type is <1 for all sufficiently large n, uniformly in the type. Therefore there exists a deterministic codebook of size L_n covering the entire type. There are at most (n+1)^m types; taking their union covers all grid points in A^n with average p-cost≤1. This yields a bounded-grid cover of size at most (n+1)^m L_n with L^p radius D_1^{1/p} n^{1/p}.

## 6. Theorem A: unbounded coordinates and final parameter order

For any x∈K_n split x=u+v with u_i=x_i 1_{|x_i|>T} and v=x-u. Both have p-cost≤n and support(u)≤floor(n/T^p). Round each toward zero on gZ to u',v', with separate p-costs still≤n and each L^p distance to its unrounded vector at most g n^{1/p}. The v' lies in A^n. List every possible sparse u' of these constraints as a possible translation. Such a vector with k nonzero coordinates has integer positive magnitudes j_i=|u_i'|/g≥1 with sum j_i^p≤n/g^p. Because p≥1 we also have sum j_i≤n/g^p. Thus the total number M_n of needed sparse grid vectors is bounded by
$$M_n\le\sum_{k=0}^{\lfloor n/T^p\rfloor}\binom nk 2^k \binom{\lfloor n/g^p\rfloor}{k}.$$
This counts supports, signs, and integer compositions with slack (stars and bars); k=0 contributes one. For k>0, z=k/n, the binomial upper bounds give each term≤exp[n z log(2e²/(g^p z²))]. Choose T (after fixing g, h and η) large enough that the supremum of the latter exponent divided by n over z≤T^{-p} is≤η, using the continuous extension zero at z=0. Then M_n≤(n+1)exp(nη). All parameter sizes fixed independent of n; the subsequent finite alphabet / uniform type thresholds are allowed to depend on this T.

Add each sparse u' to all bounded-grid codebook centers. Given x, pick a center y covering v'. Minkowski gives
$$\|x-(u'+y)\|_p\le (2g+D_1^{1/p}) n^{1/p}<r n^{1/p}.$$
Thus all points in K_n are covered with centers numbering at most M_n(n+1)^mL_n. It follows that limsup log N/n≤S_p(D_0)+5η. Let η↓0 then D_0↑r^p (continuity from section3). Together with the lower bound this proves Theorem A, including existence of the limit. The proof requires neither typical-source approximation for the upper bound nor any uniformity in T or h as n changes. All centers are unrestricted as in the source geometry convention.

## 7. Theorem B: precise Shannon equality obstruction

Let G_p have density f(x)=Z_p^{-1}exp(-|x|^p/p) on R, normalized by finite Z_p. Integration by parts on the positive half line (derivative of x exp(-x^p/p)) gives E|G_p|^p=1. For 0<r<1, let g_r be the density of rG_p, g_r(e)=(rZ_p)^{-1}exp(-|e|^p/(p r^p)). For any joint law X∼G_p,Y with E|X-Y|^p≤r^p and finite I(X;Y), let E=X-Y. Relative entropy against the independent reference with the same Y marginal and noise density g_r satisfies
$$D_{\rm KL}(P_{Y,E}\|P_Y\otimes G_{p,r})=I(X;Y)+\log r-\frac1p+\frac{{\mathbb E}|E|^p}{p r^p}.$$
Indeed the map (y,x)↦(y,x-y) transports P_Y⊗P_X to P_Y(dy)f(y+e)de. The latter and P_Y(dy)g_r(e)de are mutually absolutely continuous (strictly positive densities). Adding the log density ratio to the finite mutual information gives the displayed identity. The added log ratio is integrable by the two finite p-moments of X and E. This reasoning also handles arbitrary singular Y laws; no differential entropy of Y is needed. If mutual information is infinite the resulting lower bound is automatic. Nonnegative divergence proves R_{G_p}(r^p)≥log(1/r).

Suppose equality holds. Choose joint laws with this distortion bound and I_j→log(1/r). Their above divergences are between zero and I_j+log r→0, so by Pinsker the total variation distances to the independent laws P_{Y_j}⊗G_{p,r} tend to zero. Each Y_j has p-moment bounded by 2^{p-1}(1+r^p), using |Y_j|^p≤2^{p-1}(|X|^p+|X-Y_j|^p). Thus P_{Y_j} tight; choose a weakly converging subsequence to law Q. Then P_{Y_j}⊗G_{p,r} converges weakly to Q⊗G_{p,r}; by total variation proximity the actual (Y_j,E_j) law has the same weak limit. By the continuous addition map, the law of Y+E in this limit is the fixed law G_p. Hence the distribution admits the decomposition G_p =_d Z + rG_p' with Z∼Q and G_p' an independent copy of G_p. This proves exact equality forces additive independent noise, even when the infimum was not initially known attained.

Conversely if such a decomposition exists, use this joint X=Z+rG_p', Y=Z. Its distortion exactly r^p. In the preceding reference measure calculation the actual (Y,E) distribution is the independent product, so I(X;Y)=log(1/r) (the reverse density ratio has integrable logarithm and gives finite information directly); thus the scalar bound is tight exactly at those r with this factorization.

If the geometric exponent equaled log(1/r) at all r, then by Theorem A and S_p≥R_{G_p}, the preceding equality and factorization would hold at all r∈(0,1). That is exactly self-decomposability of G_p. Every self-decomposable law is infinitely divisible, and the exact Dytso–Bustin–Poor–Shamai Theorem5 excludes infinite divisibility for 1<p<∞ other than p=2. So for each such p, some r has no such independent decomposition, forcing strict R_{G_p}(r^p)>log(1/r) and then strict larger geometric exponent. Continuity of S_p(r^p)-log(1/r) ensures the strict inequality persists on a nonempty open interval. No claim of the set of all such r is needed.

For p=1 the sharp all-radius formula holds by the prior shell claim and independent rigorous Laplace tilting proof in the separate companion, which supplies full-ball covering without the false shell inclusions. For p=2, an elementary scalar Gaussian upper bound gives S_2(D)=1/2 log(1/D) for 0<D<1: for arbitrary X with E X²≤1, let Y=(1-D)X+sqrt(D(1-D))Z, with Z independent N(0,1). Then E(X-Y)²≤D²+D(1-D)=D. The Gaussian entropy maximum with fixed variance gives
$$I(X;Y)=h(Y)-h(\sqrt{D(1-D)}Z)\le \tfrac12\log\frac{(1-D)^2+D(1-D)}{D(1-D)}
=\tfrac12\log(1/D).$$
The convolution with Gaussian makes h(Y) finite (bounded density gives a lower bound and finite variance gives upper bound), and additive independent Gaussian noise gives this information identity. The scalar lower bound above with r=√D matches. Theorem A now yields equality for p=2, a classical geometric result not presented as new.

For p=∞, put k=ceil(1/r). A product of k equal subintervals on each coordinate covers [-1,1]^n by k^n boxes of side≤2r. Conversely k equispaced points on [-1,1] have spacing 2/(k-1)>2r because k−1<1/r, and their k^n products are pairwise separated in ℓ∞ by >2r. Each translate of rB_∞^n covers at most one of them; hence N=k^n. The elementary volume exponent is attained exactly when 1/r is an integer.

## 8. Priority status / limitations

Searches on 26 Dec 2026 included classical type-covering, worst-case rate-distortion and metric entropy, moment-constrained source quantization and homothetic ℓ_p balls, generalized Gaussian self-decomposition. They found the primary 2006/2009 Laplace shell prior, general metric-entropy comparison in Polyanskiy–Wu, and exact Dytso et al divisibility. Existing continuous-source work in the cited 2009 paper uses discrete type arguments for probabilistic excess distortion, not the all-point moment-ball limit in Theorem A. No exact all-p asymptotic variational theorem or volume-sharpness classification was identified in this limited conventional search, but priority is unresolved. The exact finite-p formula is a geometric consequence of standard information theory plus explicit deterministic control of sparse unbounded coordinates. Two independent cold audits checked the prior scope, tensorization and tail L1, finite channel rounding, uniform types, scalar continuity and Shannon KL identity. This does not assert a closed form for S_p for p≠1,2 or settle finite-dimensional Hadwiger covering, and does not count a new proof of previously stated p=1 or p=2 cases.


# All sufficiently small rates have a strict volume gap for finite-p balls, except p=1,2

26 Dec 2026. Independently audited exact addendum to the finite-p variational theorem; no separate result count or priority claim. Dependencies: Theorem A and scalar Shannon equality obstruction in the frozen finite-p variational manuscript, 20707 bytes SHA256 b5f3f78c765a93b783cb980f7cf0fbd8201f1896441506ae676de9e222280a6f. Dytso–Bustin–Poor–Shamai 2018 Theorem 5 non-ID and self-decomposability implication credited there.

**Theorem.** For each finite p∈(1,∞)\{2}, there exists r_0∈(0,1) such that every fixed r∈(r_0,1) has exact covering exponent strictly larger than log(1/r). In particular there exists R_0>0 such that for every fixed R∈(0,R_0),
$$\lim_{n\to\infty}\Gamma_{\lceil e^{Rn}\rceil}(B_p^n)>e^{-R}.$$
No explicit value of r_0 or R_0, nor strictness at R=log 2, is asserted.

**Proof.** Let G denote the generalized Gaussian law with density proportional to exp(-|x|^p/p) and p-th absolute moment one. Define
$$\mathcal D=\{s\in(0,1):G=_d Y+sG',\quad Y\text{ independent of }G'\sim G\}.$$
This set is multiplicatively closed: for admissible s,t with residual laws A,B, take independent variables A and B and G' with G'∼G, then A+s(B+tG') has law G, and A+sB is independent of G', giving admissible factor st.

It is relatively closed in (0,1). Indeed suppose s_j→s∈(0,1), with residual laws Q_j and independent decompositions. On the joint probability space of the j-th decomposition,
$$\mathbb E|Y_j|^p\le 2^{p-1}(\mathbb E|Y_j+s_jG'|^p+\mathbb E|s_jG'|^p)=2^{p-1}(1+s_j^p)\le2^p.$$
Hence the Q_j are tight and have a weakly convergent subsequence Q_j→Q. The independent products Q_j⊗Law(G') converge weakly to Q⊗Law(G'), and multiplication by the deterministic s_j→s followed by addition preserves weak convergence. Since the sums all have law G, the limit gives an independent decomposition at s. Thus s∈D.

If D contained a sequence s_j→1 from below, then for any t∈(0,1) put m_j=floor(log t/log s_j), a positive integer eventually. We have |m_j log s_j−log t|≤|log s_j|→0, hence s_j^{m_j}→t. Multiplicative closure gives these powers in D, and relative closure then gives t∈D. As t arbitrary, G would be self-decomposable, impossible for the stated p because self-decomposable laws are infinitely divisible and Dytso et al Theorem5 rules it out. Therefore no element of D lies in (r_0,1) for some r_0∈(0,1). The scalar Shannon lower bound equality criterion from the main theorem yields R_G(r^p)>log(1/r) for every r in this interval. The exact variational formula S_p(r^p)≥R_G(r^p) proves the first statement.

For the rate form, by the main theorem S_p(D) finite continuous convex for D>0, S_p(1)=0 and S_p(D)≥−(1/p)log D>0 for 0<D<1. It is strictly decreasing on (0,1): if 0<D<D'<1, convexity with endpoint1 gives S_p(D')≤[(1−D')/(1−D)]S_p(D)<S_p(D). The logarithmic lower bound gives S_p(D)→∞ as D↓0. Thus for every fixed rate R>0 there is unique D_R∈(0,1) with S_p(D_R)=R. The covering exponent limit and volume comparison imply
$$\Gamma_{\lceil e^{Rn}\rceil}(B_p^n)\to D_R^{1/p}.$$
Explicitly for r>D_R^{1/p} the covering exponent is strictly below R, so N_n(r)<ceil(e^{Rn}) for large n and Γ≤r; for r<D_R^{1/p}, the exponent is strictly above R, so N_n(r)>ceil(e^{Rn}) for large n and Γ≥r (if infimum of covering radii were <r, a radius less than r would cover and imply N_n(r)≤m by dilation about each center). Let r approach the threshold from both sides.

Finally choose R_0=log(1/r_0)>0. For 0<R<R_0, e^{-R}>r_0, hence S_p(e^{-pR})>log(1/e^{-R})=R. Strict monotonicity gives D_R>e^{-pR}, exactly the second claim. No quantitative location of the low-rate transition follows from this abstract factorization argument. □

This addendum uses the standard multiplicative factor set of a fixed distribution and does not assert original probability-theory priority. Its geometric consequence should be treated as a strengthening of the same prior-aware variational program only.

