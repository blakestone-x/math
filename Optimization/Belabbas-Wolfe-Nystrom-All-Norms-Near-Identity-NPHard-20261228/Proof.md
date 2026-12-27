# Every unitarily invariant landmark and projection-residual norm is hard, on one almost-identity kernel family

Independent internal mathematical and source audits passed; external priority provisional. Stronger restricted-regime and all-norm result; generic Frobenius column subset / trace Nyström hardness explicitly prior. No claims fixed-small-k hardness, PTAS lower bound, or physical implementation.

## 1. Sources and precise scope

Mohamed-Ali Belabbas, Patrick J. Wolfe, *On landmark selection and sampling in high-dimensional data analysis*, arXiv0906.4582v1 (2009), https://arxiv.org/abs/0906.4582, https://arxiv.org/pdf/0906.4582, published Phil Trans R Soc A, available direct https://pmc.ncbi.nlm.nih.gov/articles/PMC2865880/. Physical p8 Problem1: choose J cardinality k to minimize norm(Q−Qtilde)=norm(Z−Y^T Q_J^−1Y), asks whether any unitarily invariant norm permits exact algorithm in fewer than O(n³) operations. Data Q arbitrary symmetric PSD kernel. Their Proposition4.3 p10 gives trace norm error as squared Frobenius column-projection residual, prior exact equivalence.

Yaroslav Shitov arXiv1701.02764v1 https://arxiv.org/pdf/1701.02764 Thm2.2, LAA2021 DOI10.1016/j.laa.2020.09.015 proves rational-matrix Frobenius CSSP NP-complete via 3-coloring. Consequently unrestricted trace Nyström exact NP-hard is already prior by Gram identity; we explicitly do not claim first generic trace resolution. Çivril JCSS2015 DOI/source UGC hardness of Frobenius CSS prior (conditional inapproximability, not our small-gap result). Recent Ipsen–Saibaba arXiv2511.02740v2 April10 2026 https://arxiv.org/pdf/2511.02740, LAA752 (2027)422–453 DOI10.1016/j.laa.2026.09.005, Table1 explicitly credits Shitov residual, principal new Thms9–14 concern norm/pseudoinverse/condition/volume of selected columns rather than error residual. Kozyrev et al arXiv2507.20435 concerns optimizing pseudo-inverse of sampled submatrix, distinct. We do not claim any of those other selection criteria new.

Our distinct result is simultaneous hardness under **every** unitarily invariant norm for Nyström residual and actual column approximation residual, by same normalized, nonnegative, rational, full rank nearly-orthogonal family; strict weak majorization and uniform relative gap independent of norm. Input k variable, norm fixed (or arbitrary prescribed norm family; same optimizer reduction even if norm allowed to vary) with standard bit model for algorithms outputting an approximate landmark subset. No claim of decision NP membership for arbitrary noncomputable norm.

Classical NP-hard source independent set in 3-regular simple graphs: e.g. Alimonti–Kann *Some APX-completeness results for cubic graphs*, Theor Comput Sci237 (2000)123–134, direct primary https://www.cs.yale.edu/homes/aspnes/pinewiki/attachments/MarkovChains/alimanti-mis-cubic.pdf, Section3; also Lozin–Monnot–Ries J Discrete Algorithms31(2015)104–112 DOI10.1016/j.jda.2014.08.005 explicitly APX-complete in more restrictive 3-regular Hamiltonian graphs. No new independent-set hardness.

Direct source-ID/current conventional searches for exact residual all-norm near-identity hardness and CSS conditioning found above and general CSSP, not this strict all-prefix dominance result. Indexed specialty exact source ID/topic on WRS/LTS/certXiv/AIProofWatch/Hexagon/aiXiv found no matching proof; no complete direct registry coverage. Live repo exact ID 0906.4582 zero before work; generic CSSP prior distinguished. Priority remains provisional.

## 2. The uniform theorem

Let n vertices cubic simple graph G with adjacency A, and integer m∈{1,...,n−1}, k=n−m. Let ε rational, 0<ε≤1/(1000n), define Q=I_n+ε A. For unselected T⊂[n] |T|=m and J=complement selected k, define

    S_T=Q_TT−Q_TJ Q_JJ^−1 Q_JT,
    =I_m+ε A_TT−ε² A_TJ (I_k+ε A_JJ)^−1 A_JT.

Q positive definite since ||A||₂≤3; S_T positive definite Schur complement. Diagonal Q identically1, nonnegative entries, off-diagonals only {0,ε}, each row exactly3 positive off-diagonals, κ₂(Q)≤(1+3ε)/(1−3ε)→1 as ε small.

For **every** exponent r∈[1/2,1], every independent I of size m, every nonindependent T of size m,

    (1+ε²/(4m)) λ(S_I^r) ≺_w λ(S_T^r),                 (2.1)

where eigenvalues ordered nonincreasing and weak majorization means sum of first j≤ for every 1≤j≤m. In fact each prefix is strictly dominated before scaling. In particular for every unitarily invariant matrix norm,

    ||S_T^r|| ≥ (1+ε²/(4m)) ||S_I^r|| > ||S_I^r||.     (2.2)

If no independent set size m exists, trivially no optimizer has independent unselected set; if any exists, every exact optimizer for any of these norms/exponents must choose an independent unselected set. Even every subset within ratio 1+ε²/(8m) of optimum must do so. Thus polynomial-time optimizer for *any* of these criteria would decide cubic independent set, impossible unless P=NP. r=1 exactly source landmark norm; r=1/2 yields all UI norms of actual projection residual, with rational Gram factor below. The same Q works simultaneously for every norm, not a different reduction for each p, UI gauge or exponent. No computability restriction on mathematical inequality; algorithmic hardness applies to any algorithm that claims such optimizer for some norm family, not norm evaluation when inaccessible.

## 3. Eigenvalue and trace estimates, exact margins

Let C_T=number edges crossing T,J and e_T=number edges induced by T. By cubic regularity C_T=3m−2e_T. Set B_T=A_TJ and K_T=(I+ε A_JJ)^−1. Norms of principal and rectangular compressions of A ≤3, so ||K_T||≤1/(1−3ε), ||K_T−I||≤3ε/(1−3ε). Set H=S_T−I=ε A_TT−ε² B_T K_T B_T^T. Then

    ||H−ε A_TT||≤9ε²/(1−3ε)≤10ε²,
    ||H||≤4ε,
    |Tr H+ε² C_T|≤ ε² ||K_T−I|| Tr(B_T^T B_T)
                    ≤10m ε³,                           (3.1)

using Tr A_TT=0, squared cross entries =C_T≤3m. Also

    |Tr H²−ε² Tr A_TT²|
       ≤m ||H−ε A_TT|| (||H||+ε||A_TT||)
       ≤70m ε³,                                       (3.2)

since H²−ε² A_TT² = H(H−ε A_TT)+(H−ε A_TT) ε A_TT (noncommutativity harmless). Tr A_TT²=2e_T.

For 1/2≤r≤1, |x|≤1/2, scalar Taylor gives uniformly

    |(1+x)^r−1−rx|≤x²,
    |(1+x)^r−1−rx−r(r−1)x²/2|≤|x|³.

Indeed second derivative abs ≤(1/4)2^(3/2)<1 and third derivative abs ≤(3/8)2^(5/2)<3, divide by factorial gives these loose bounds. Spectral calculus for symmetric H (||H||≤4ε<1/2) yields

    ||S_T^r−I−rε A_TT||≤26ε²,                          (3.3)
    |Tr S_T^r−[m−3r m ε²+r(r+1)e_T ε²]|≤100m ε³.     (3.4)

For (3.3), Taylor operator remainder≤||H||²≤16ε² and linear perturb≤10ε². For (3.4), combine (3.1),(3.2), |r(r−1)|/2≤1/8 and scalar cubic remainder≤64m ε³, total ≤10+70/8+64<100. Substitute C_T=3m−2e_T and Tr A_TT²=2e_T to obtain coefficient r(r+1)e_T (correct sign). Both uniform for all T and r.

If I independent, A_II=0 and therefore S_I=I−ε² B_I K_I B_I^T≼I. It is positive definite as before, so eigenvalues of S_I^r in (0,1], irrespective of operator monotonicity (only spectral power of one matrix used). Every prefix sum≤j.

If T nonindependent, induced adjacency A_TT has at least one edge, so principal 2×2 submatrix [[0,1],[1,0]] gives λmax≥1, λmin≤−1 by Cauchy interlacing or direct test. Trace0. For sorted eigenvalues α1≥...≥αm, prefix sums P_j concave in discrete j (increments decreasing), P_1≥1 and P_(m−1)=−α_m≥1. Thus P_j≥1 for each 1≤j<m, including m=2. Weyl or Ky Fan perturbation inequality with (3.3) yields

    Σ_{i≤j} λ_i(S_T^r) ≥ j+r ε P_j−26j ε²
                       ≥ j+ε/2−26n ε²
                       ≥ j+ε/4                     (j<m).

For j=m use trace (3.4); comparison with any independent I gives

    Tr S_T^r−Tr S_I^r ≥ r(r+1) e_T ε²−200m ε³
                      ≥ (3/4)ε²−200n ε³
                      ≥ ε²/2.

The independent prefix sums positive and ≤j≤m. Multiplying them by (1+ε²/(4m)) adds at most ε²/4, less than both gaps ε/4 (ε<1) and ε²/2. This proves (2.1). The Fan dominance theorem (equivalently symmetric gauge monotonicity under weak majorization; classical matrix norm fact) gives (2.2) after scaling by positive homogeneity. No assumed strictly convex or strictly monotone particular norm: uniform positive relative gap handles even spectral/Ky Fan, trace etc. For m=1 nonindependent nonexistent, implication trivial; cubic reduction uses unrestricted size m input and nontrivial 1≤m≤n−1 (outlying cases decidable).

## 4. Recover the exact source Nyström residual

With selected J and reorder (J,T), source approximation Qtilde=Q_:J Q_JJ^−1 Q_J:, so Q−Qtilde=diag(0_k,S_T) by block multiplication. Its nonzero singular values are the positive eigenvalues of S_T. Appending common k zeros preserves weak majorization, all prefixes beyond m follow full sum. Thus (2.2) at r=1 directly for any UI norm of n×n residual, even if definitions on m×m matrices not consistent across dimension (apply same n×n gauge to padded vectors). Source equality of two residual norm notations standard under consistent UI family; our conclusion separately on either fixed size m or n. Rank selected k exactly, no hidden singular principal blocks.

Choose ε=1/(1000n) or smaller computable rational inverse polynomial; O(log n) bits, constructing dense rational Q polynomial. Condition number tends to1, and arbitrarily prescribed fixed closeness to1 or any fixed inverse-polynomial closeness achieved by choosing still smaller inverse-polynomial ε. NP-hardness despite well-conditioned inputs; no exact subcubic polynomial algorithm in general variable k Turing model unless P=NP. This stronger result doesn't rule out fast algorithms for fixed k or special kernels (e.g. some geometric radial families).

For r=1 trace decision NP-complete on this family via rational threshold
    t=m−3m ε²+ε²:
by (3.4) independent trace≤m−3m ε²+0.1ε², nonindependent≥m−3m ε²+1.9ε². Certificate J and exact rational matrix inverse/trace polynomial bits and arithmetic, so NP membership for rational SPD trace problem. Spectral norm decision threshold1: independent S≼I, nonindependent λmax(S)>1 by j=1 estimate for m≥2. Rational PSD test of I−S polynomial via exact symmetric elimination/inertia, so spectral decision NP-complete. These are special decision claims; no NP-membership claim for unspecified norms. More generally the inverse-polynomial relative gap also excludes FPTAS for subset-output version of any fixed UI norm if P≠NP ( choose accuracy ε²/(8m), inverse accuracy polynomial for our choice ε). Does not exclude ordinary PTAS or approximate on other scales.

## 5. All actual column-subset residual norms with rational nonnegative normalized input

Choose rational t0=1/(100n), set
    s=(1−3t0²)/(1+3t0²),   t=2t0/(1+3t0²),
so s,t>0, s²+3t²=1 exactly. Let ε=t²≤4/(10000n²)≤1/(1000n). Form real rational nonnegative X of size (n+|E|)×n by stacking s I_n atop t times the unsigned edge–vertex incidence matrix of G. Each column has exactly four positive entries, one s, three t, Euclidean norm1; X^TX=I+ε A exactly. Full column rank and κ₂(X)≤sqrt[(1+3ε)/(1−3ε)]→1. This is a direct rational input, not symbolic square-root factor with possibly irrational entries. All entries O(log n) bits, matrix dimension polynomial. Also n≥4 cubic graph, so chosen ε small as required; inverse ε polynomial (t0 scale).

For selected J size k, orthogonal projection P_J=X_J(X_J^TX_J)^−1 X_J^T well-defined. Residual R_J=X−P_J X has zero columns on J. Its Gram R_J^T R_J=Q−Qtilde=diag(0,S_T) after reorder, so singular values are √λ(S_T) with k zeros. By (2.1) at r=1/2 true for every UI norm of this rectangular residual, same independent-set dominance factor, same NP-hard variable-k optimization and FPTAS obstruction. Frobenius norm squared equals Tr S, rational decision threshold as above; spectral decision threshold1 on squared norm likewise. Note source Shitov classical Frobenius CSS hardness already covers unrestricted matrices; new is all norms simultaneously and these stringent rational unit-norm near-orthogonal sparse conditions.

If CSSP formulated as minimizing ||X−X_J C|| over arbitrary coefficient matrix C for each J, orthogonal projection realizes optimum for every UI norm: residual decomposes R_J + X_J(X_J^† X−C), two summands have orthogonal column spaces. Gram equals R_J^T R_J plus PSD Gram of second; each singular value therefore at least corresponding singular value of R_J by Hermitian eigenvalue monotonicity. Thus exact equivalent, same hardness. No assumption that minimizing coefficients differ by norm complicatedly.

The common strict dominance reduces independent-set existence by inspecting the returned unselected vertices, no evaluating unknown gauges necessary. Even if an algorithm could choose any UI criterion per input yet return an exact optimizer for that criterion, independent-set recovery still works on yes instances. This is stronger than just a separate NP-hardness reduction for trace, operator, or each fixed Schatten p. Known general CSS approximability results remain distinct. No public edit or external claim.