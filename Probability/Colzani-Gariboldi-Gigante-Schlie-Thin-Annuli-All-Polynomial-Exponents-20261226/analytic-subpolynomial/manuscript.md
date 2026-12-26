# Analytic-boundary extension: variance asymptotics for a uniform subpolynomial thinning rate

Companion strengthening to the all-positive-polynomial-exponents theorem for translated thin lattice annuli, same source question Colzani–Gariboldi–Gigante (2021), arXiv:1807.06889v1, and Schlie arXiv:2611.16769v1. Independent internal mathematical audits passed; priority provisional. Not an independent named problem count.

## 1. Statement

Assume K⊂R^d, d≥2, is a convex body containing 0 in its interior, whose boundary is real analytic and has everywhere positive Gaussian curvature. Define A(r,t), m, N and S exactly as in the main translated-annulus theorem (translation uniform on [0,1)^d, no rotation). There exist c,C>0 and r_0>e^e depending on K,d such that for all r≥r_0 and
  0<t≤exp(−20 log r/loglog r),
one has
  |Var N(r,t)−m(r,t)|≤C m(r,t) exp(−c(log(1/t))^{3/4}).
In particular the source variance asymptotic holds uniformly even for the indicated subpolynomial rate t=r^{−20/loglog r}. This improves the rate threshold beyond every fixed polynomial bound for the analytic subclass, while the main all-positive-exponents theorem holds for all smooth C⁺ bodies. No claim of optimal constant 20, sharp subpolynomial threshold, or full probability-law convergence. The proof uses classical van der Corput with its explicit uniform-in-derivative-order bound rather than variable-order constants of modern mean-value estimates.

## 2. Uniform quantitative derivative geometry for analytic support functions

Let H,W,a have the same meaning as main paper (H degree-one support, W=H(x)+H(−x)). Analytic boundary and positive curvature imply by analytic inverse Gauss map that H and W are real analytic on R^d\{0}. On a fixed larger closed scaled annulus 1/4≤|y|≤3 they obey uniform Cauchy-type derivative estimates
  ||D^j H(y)||, ||D^j W(y)||≤ j! exp(C_0 j+C_0), j≥1.
Here ||·|| is the full multilinear tensor operator norm, not just directional pure derivative. To justify the bound, real-analytic functions extend holomorphically to some complex polydisc locally; finite subcover of the compact real annulus gives a common positive radius and bounded functions on uniformly smaller neighborhoods. Cauchy estimates bound all order-j partial derivatives by j! C^j. The multilinear norm is at most d^j times the largest coefficient (or use polarization), absorbed into C_0. We may take a larger annulus containing all neighboring cube segments used below. Fixed a(y) is smooth with bounded C¹ norm on that annulus.

Positive support Hessian is uniformly positive on unit tangential directions in the annulus. As in main Lemma1,
  D^k W(y)[y,…,y,z,z]=(−1)^{k−2}(k−2)! D²W(y)[z,z]
for any unit z⊥y. Thus operator norm ||D^k W(y)||≥c(k−2)! 3^{−(k−2)}≥k! exp(−C_1 k), after adjusting fixed constants for k≥2. For a symmetric k-linear tensor T, the polarization identity implies ||T||≤(k^k/k!) sup_{|u|=1}|T[u^k]|: apply the usual signed-sum formula with unit argument vectors, and ||sum||≤k. Also k!/k^k≥e^{−k}. Therefore
  sup_{|u|=1}|D^k W(y)[u^k]|≥k! exp(−C_2 k)
uniformly in y. Since the polynomial u↦D^kW(y)[u^k] has Lipschitz constant ≤k ||D^kW(y)|| on the unit ball/sphere, approximate such a good unit direction by the normalized vector of an integer vector obtained by rounding Q_k u coordinatewise, Q_k=ceil(exp(C_3 k)), C_3 sufficiently large. The normalized direction changes by O_d(Q_k^{-1}), so its pure derivative magnitude remains ≥k! exp(−C_4 k). Divide integer vector by gcd to obtain primitive v with 1≤|v|≤exp(C_5 k); write v̂=v/|v|.

Partition the scaled annulus 1/2≤|y|≤2 by axis-parallel half-open cubes of side ℓ_k=exp(−C_6 k); consider all cubes that meet the annulus, their closures lie in the larger 1/4≤|y|≤3 annulus for C_6 sufficiently large. Number ≤exp(C_7 k). At a point of each such cube in the annulus select a good v as above. Variation across its closure of the function D_v̂^k W, by next-order derivative bound, is at most diameter times (k+1)! exp(C_0(k+1)+C_0). Choose C_6 sufficiently large to make this less than half the pointwise lower bound uniformly. Consequently throughout each cube's closure
  k! exp(−C_8 k)≤|D_v̂^k W(y)|≤k! exp(C_8 k),
and the derivative has constant sign. All constants here depend only on K,d, not on k.

For perturbed homogeneous phase
  W_η(y)=W(y)+η(s_+ H(y)+s_- H(−y)), s_±∈{−1,1},
the same bound (with widened C_8) holds if |η|≤exp(−C_9 k), by Cauchy derivative bounds. This will hold for η=0 and η=t/(2r) used below.

## 3. Adaptive derivative order and uniform classical saving

Use the smooth dyadic shell decomposition of S from the main proof, scale L=2^j≥1 and M=1/t. The low shells L<M^{1/2} contribute O(t^{3/2}) exactly as before. For any high shell L≥M^{1/2}, put p=log r/log L and use adaptive integer order
  k=ceil(p+3/2)≥2.
Then δ=k−1−p∈[1/2,3/2). From assumed t-rate and L≥M^{1/2},
  log L≥10 log r/loglog r,
  p≤0.1 loglog r.
For all sufficiently large r (uniformly over these L), loglog L≥0.9 loglog r, hence k≤0.2 loglog L after absorbing the additive ceiling constant; also k≤0.1 loglog r+3. Thus t/(2r)≤exp(−C_9 k) uniformly for r large for every fixed C_9, since t itself bounded by exp(−20 log r/loglog r).

On any cube from §2 and any lattice line n=n_0+jv, phase f(j)=rW_η(n_0+jv) has kth derivative
  f^{(k)}(j)= r L^{1−k} |v|^k D_v̂^k W_η((n_0+jv)/L).
Therefore choose positive magnitude lower bound
  Λ=r L^{1−k}|v|^k k! exp(−C_8 k)
(the C_8 widened for the perturbation), and ratio A≤exp(2 C_8 k). These can be used throughout the closed dilated cube, where derivative sign is fixed. Since |v|≤exp(C_5 k), log k!≤k log k,
  log Λ=−δ log L+O_K(k²).
For large r, k≤0.2 loglog L ensures the O(k²) term is uniformly bounded by 0.1 log L. Consequently
  L^{−1.6}≤Λ≤L^{−0.4}.

The classical kth derivative van der Corput estimate in D.R. Heath-Brown, arXiv:1601.04493v3 Eq.(1) p.1 (exact formula and uniformity confirmed in the rendered page), is
  |Σ e^{2πif(j)}| ≤ C [ A^{2^{2−k}} N Λ^{1/(2^k−2)}
                         + N^{1−2^{2−k}} Λ^{−1/(2^k−2)} ],
where the implied numerical constant is independent of k and dependence on A explicit, k≥2. For negative derivative apply it to −f. All intervals in the dilated cube have length N≤C L, and both powers of N nonnegative. Endpoint rounding costs O(1). Inserting the bounds for Λ and A gives, uniformly for every partial interval,
  |Σ e^{2πif(j)}|≤C e^{Ck} L exp(−c log L/2^k).
Indeed normalized first term saves at least 0.4/(2^k−2) in the exponent of L. The second saves at least 2^{2−k}−1.6/(2^k−2)≥c/2^k, since (2^k−2)2^{2−k}=4−2^{3−k}≥2 for k≥2. The A factor at most e^{Ck} (in fact bounded uniformly for k large). The inequality includes N<1 via the trivial O(1) bound, which is smaller than the displayed L-times-saving for large L. This establishes a quantitative line-sum estimate whose constants are controlled for growing k.

## 4. Summing line/cube slices with all amplitude regimes

In each scaled cube choose the assigned primitive v. Distinct cosets n_0+Z v meeting its dilation can be counted without a potentially ill-conditioned integer basis. Pick a coordinate s with |v_s| maximal; after reversing v if necessary take v_s>0. Each line has a unique representative n′ along it with n′_s∈{0,…,v_s−1}. For a line that meets the dilation, choose one point n in the dilation, so |n_i|≤C L. Obtaining n′ by adding an integer multiple of v changes each coordinate by at most (|n_s|/v_s+1)|v_i|≤C L+|v_s|. As |v_s|≤exp(C_5k)≤L for large L, each other coordinate remains O(L). Thus there are at most v_s O(L^{d−1})=O(exp(C_5k)L^{d−1}) line cosets. This bound does not require disjointness of line families between different cubes, since we sum cube contributions separately.

The intersection of a half-open axis-aligned cube and a line is an interval with possible open endpoints. The scaled smooth amplitude from the dyadic decomposition and curvature factors, including the factor |y|^{-d−1}, has fixed C¹ bound inside that cube. When z=tL≤1 retain both sine factors in amplitude; its C¹ bound is O(z²). When z>1 expand the sine product into four exponentials and use phase W_η with η=t/(2r) and fixed sign choices; remaining amplitude C¹ bound O(1). In either case write D=min(1,z²). Along each line the amplitude sup norm O(D), first derivative in the integer parameter j is O(D |v|/L), and interval length O(L/|v|), so total variation O(D). Abel summation applies the uniform partial interval bound from §3 with this factor. Including the extracted prefactor L^{-d−1}, line count, and number of cubes gives
  |S_L| ≤ C D L^{-1} exp(C_K k−c log L/2^k).
Here e^{C_K k} absorbs all geometric/counting overhead; even e^{C_K k²} would be acceptable.

Now k≤0.2 loglog L gives 2^k≤(log L)^{0.2 log 2}, with 1−0.2 log 2>3/4. Thus for large L the last exponential is at most exp(−c′(log L)^{3/4}), absorbing C_K k. This holds uniformly for all high shells once r sufficiently large. Since L≥M^{1/2}, this factor is ≤exp(−c′′(log M)^{3/4}). The dyadic sum of D L^{-1} over all L is O(t), as in the main proof. Therefore the total high contribution is O(t exp(−c′′(log(1/t))^{3/4})), and low O(t^{3/2}) is smaller. This bounds S with the claimed relative error. Colzani's prior diagonal and remainder bounds and the mean expansion are smaller as well, since t log(2/t) and t² decay faster than exp(−c(log(1/t))^{3/4}). This proves the theorem.

## 5. Scope and attribution

Exact CGG source Theorem1.1 regularity and thinning condition same as main paper. Here the strengthened subpolynomial rate requires analyticity to control derivative tensors, cover growth and integer direction size uniformly as k increases. The main all-α theorem does not need analyticity. Classical kth derivative estimate (Heath-Brown arXiv1601.04493v3 Eq1, credited to Titchmarsh classical estimates) is used in its numerical-constant-uniform-in-k form; the modern Theorem1 is not invoked at growing k. Do not claim that all subpolynomial rates are allowed: recurrence counterexamples rule this out even for balls. Constant 20 and exponent 3/4 are convenient nonsharp choices. This is a companion strengthening of the same research program, not a new separate named problem resolution. Priority remains provisional, no formal verification or external approval.