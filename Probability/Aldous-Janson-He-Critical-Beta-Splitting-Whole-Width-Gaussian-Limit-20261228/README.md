# Whole-profile Gaussian fluctuations of the bottom-aligned critical beta-splitting tree

Two independent mathematical/source audits passed. This is a strict extension of a prior result, not a first solution of the original width-profile question. Historical priority and external review remain provisional.

## 1. Exact source and priority

D. Aldous and S. Janson, The Critical Beta-splitting Random Tree II: Overview and Open Problems, arXiv:2303.02529v3, https://arxiv.org/pdf/2303.02529v3, §6.1.1 after Eq. (75), Open Problem 15 and Appendix E. Their bottom-aligned drawing assigns a leaf height zero and every parent one plus the larger of its children's heights (72). The width at real level h≥0 counts vertical edges with child height ≤h and parent height ≥h+1. The original question asks about this entire process, not ordinary width measured at graph depth from the root.

**Mandatory exact priority:** Zixuan He, Occupation, length, power and width laws for critical beta-splitting trees, WRS-P006607-v1, first published December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P006607/v/1/ ; direct live primary text and PDF extraction examined. Theorem 4, PDF pp. 6–9, and Appendix B, pp. 12–14, already give the integer/open-interval width identities, precise deterministic profile, unweighted L²(ℓ¹) LLN, finite-dimensional Gaussian fluctuations and covariance series, and bounds on its stretched-exponential deterministic tail. In particular they prove liminf (-log w_j)/√j≥1/√2 and limsup ≤1/√C_ht, where C_ht is Ma's limiting scaled tree height. Their PDF p. 9 Scope explicitly states the Gaussian law is only for a fixed finite set of heights; the live summary expressly lists the Gaussian limit in a whole-profile norm as remaining open. Their Theorem 2 gives linear expected drawn length with identical coefficient. None of these prior results are attributed to the present work. We prove the whole-profile Gaussian theorem in an exponentially weighted ℓ¹ space, quantitative uniform large-height variance, stronger weighted LLNs, and consequent joint Gaussian limits including drawn length and every polynomially weighted observable. We do not determine the exact deterministic profile tail constant.

He Theorem 1 also explicitly predates internal counterexamples to both clauses of Ansatz 20, OP8: f(m)=√m 1_{m=2^j} has summable limiting occupation reward but infinite limsup finite-start sum; g(m)=m1_{m=2^j} gives divergent limiting sum and infinite limsup ratio. Both persist omitting the initial state by taking n=m+1. His Theorem 3 gives leading subcritical/critical and nonreal critical or supercritical complex power random limits and their second moments. Those priority corrections are separate from the present result. The exact positive potential inversion and all-scale occupation asymptotics in internal Dec26 OP8 paper are stronger, distinct from He's explicit pointwise upper bounds and sparse counterexamples. We do not need that new kernel below.

Other direct priors: Brandenberger–Chin–Mossel arXiv:2505.24821 paper Eq. (1.4), Theorem 1.1 and Corollary 1.4, https://arxiv.org/pdf/2505.24821, give the harmonic descent occupation limit, positivity of finite-start error and fixed-clade CLTs. Aldous–Janson–Li harmonic descent chain and Aldous–Janson exchangeable fringe construction are earlier sources. Ma, The height of discrete-time critical beta-splitting trees, arXiv:2609.14329, Theorem 1.1, https://arxiv.org/pdf/2609.14329, gives H_m/(log m)^2→C_ht almost surely and in every finite L^p under the common coupling; we use no new height constant. He Eq. (5) is explicit prior for the uniform dyadic occupation estimate used below; we repeat its elementary proof.

Aldous's direct December 2026 author-homepage status document https://www.stat.berkeley.edu/~aldous/beta_bibliography.pdf has a shifted numbering and misses the independent archive work above; it cannot override direct He priority. Current repository search for source arXiv:2303.02529 at indexed main 51a4a247... found own OP8 all-scale kernel, joint spatial clocks and superlinear power papers, but no whole-width Gaussian norm. Targeted current indexed searches for critical beta-splitting whole-profile Gaussian, width Gaussian profile, Project Diderot, Luminary Archive and Evidence Press returned related balance-index, leaf-height, and collision papers, no exact whole-profile sequel. A live WRS title/summary search 'drawn width' among 13,749 works identified He P006607 above, not a later whole-profile sequel in that query. Priority remains provisional (registry indexing and other unpublished work not exhaustive). No first-OP15 or first-drawn-length claim.

## 2. Model and results

For m leaves the ordered split size i has probability

 q_m(i)=m/[2 H_{m-1} i(m-i)], 1≤i<m,

where H_r=Σ_{j=1}^r 1/j; conditional on their sizes the child trees are independent copies of the same recursive model. Write T_n for the discrete tree, |v| for the descendant leaf count at vertex v, B_v for the height of its subtree, and B_m for a fresh size-m tree's height. Set b_m(j)=P(B_m>j) for integers j≥0, m≥2; B_1=0. Define

 A_n(j)=Σ_{v internal} 1_{B_v>j},   J_n(j)=1_{B_n>j}.

The previously established exact identities are

 W_n(j)=A_n(j)+J_n(j),                                      (1)
 W_n^∘(j)=2A_n(j+1)-A_n(j)+J_n(j),                          (2)

where W_n^∘(j) denotes the common value W_n(h) for j<h<j+1. In particular there is no added edge above the root. The prior deterministic profile is

 w_j=Σ_{m≥2} a(m)b_m(j)/m,   a(m)=H_{m-1}/[(m-1)ζ(2)],        (3)
 w_j^∘=2w_{j+1}-w_j.

For η≥0 let ℓ¹_η be the real Banach space of sequences with norm ‖x‖_η=Σ_{j≥0} exp(η√j)|x_j|.

**Theorem.** There exist universal constants c,C>0 and η_*>0 for this fixed tree model such that:

(a) Uniformly for all n≥1 and integers j≥0,

 Var(A_n(j))≤ C n exp(-c√j).                                  (4)

(b) For every 0≤η≤η_* there is a centered Gaussian random element G=(G_j)_{j≥0} in ℓ¹_η with finite expected norm, and

 ((W_n(j)-n w_j)/√n)_{j≥0} ⇒ G   in ℓ¹_η,                    (5)

 jointly with the open-interval profile

 ((W_n^∘(j)-n w_j^∘)/√n)_{j≥0} ⇒ (2G_{j+1}-G_j)_{j≥0}.

The covariance is uniquely determined by He's directional finite-dimensional variance series, equivalently by the bounded-size stopping-frontier martingale in Section 5 below. The limit may have deterministic coordinates; G_0=0. Centering by exact means yields exactly the same limits. The finite-dimensional covariances converge, and all continuous linear functionals on ℓ¹_η have the corresponding Gaussian limits. At η=0 this is the explicitly outstanding whole-profile norm question in He Theorem 4. The exponentially weighted version is stronger.

(c) For every finite p≥1 and every fixed polynomial weight u_j=(1+j)^r, r≥0, the full normalized profile converges to (3) in L^p(ℓ¹_u), jointly for integer and open-interval bands. In addition, for each p there exists η_p>0 for which this LLN holds in L^p(ℓ¹_{η_p}). We do not assert all p simultaneously at a prescribed positive η.

(d) In particular the actual total drawn vertical length L_n^draw=Σ_j W_n(j) has

 (L_n^draw - n C_draw)/√n ⇒ Σ_j G_j,
 C_draw=Σ_j w_j=Σ_{m≥2} a(m)E B_m/m.                          (6)

The coefficient and prior first-order expectation law are He's Theorem 2. More generally, all fixed polynomially weighted sums of W_n(j), and any finitely or countably jointly considered linear functionals continuous in the indicated Banach space, are represented by the single Gaussian process limit. The limiting variable in (6) has variance given by the absolutely convergent sum of its covariance matrix entries (Section 6). We do not assert nondegeneracy of every functional or an explicit positive value of the drawn-length variance without a separate argument.

## 3. Occupation and height estimates

A uniform tagged leaf's successive clade sizes follow the strictly descending harmonic chain with P(m→i)=1/[(m-i)H_{m-1}]. Let a(n,m) be the probability of visiting size m from n, zero if m>n and including the starting state. For m≥2, a(n,m)≥a(m) for n≥m, and a(n,m)→a(m) as n→∞ (BCM Theorem 1.1). Counting tags through a clade gives

 E N_n(m)=n a(n,m)/m,   Σ_{m=2}^n a(n,m)/m=1-1/n.           (7)

The second equality holds since there are precisely n-1 internal vertices. Also Σ_{m≥2}a(m)/m=1: writing a(m)/m=H_{m-1}/[ζ(2)m(m-1)], interchange the nonnegative series; Σ_{m>r}1/[m(m-1)]=1/r gives Σ r^{-2}/ζ(2). In particular positivity supplies the useful uniform exact total-error identity

 Σ_{m=2}^n [a(n,m)-a(m)]/m = Σ_{m>n}a(m)/m -1/n
                           = O(log(en)/n).                   (8)

No fictitious uniform pointwise bound near m=n is used.

Dyadic occupation (He Eq. (5), repeated): D_r={2^r,...,2^{r+1}-1}, r≥1. On any visit in this band, probability of immediately exiting below it is at least (2^r-1)/[2^{r+1} H_{2^{r+1}-1}]≥1/(4 H_{2^{r+1}-1}). The chain cannot reenter, so conditionally on entering the count of visits has a geometric upper bound and mean ≤4H_{2^{r+1}-1}. Therefore

 sup_n Σ_{m∈D_r}a(n,m)≤C(r+1).                               (9)

Consequently for any fixed s≥0 and M≥2,

 sup_n Σ_{m>M} a(n,m) log^s(em)/m
 ≤ C_s log^{s+1}(eM)/M.                                      (10)

Indeed each dyadic band has maximum weight C_s(r+1)^s 2^{-r}, then sum the geometric series with polynomial factors; the partially included first band is bounded by the whole band. Also

 sup_n Σ_{2≤m≤2^j}a(n,m)≤C (1+j)^2.                           (11)

For the height we need only the following rough universal tail, derivable directly without Ma's sharp limit:

 P(B_m>j)≤min(1, exp(C_0 log(em)-c_0 j/log(em)))              (12)

for m≥2 and j≥0, some fixed C_0,c_0>0. To prove it, consider the tagged size chain started at m. Whenever current size r≥2, the probability of going to i≤⌊r/2⌋ is at least ⌊r/2⌋/[r H_{r-1}]≥1/[3H_{m-1}]≥c_0'/log(em). Each successful halving reduces size by at least a factor two, so at most K=⌈log_2 m⌉ such successes suffice for absorption at 1. Extend the process after absorption by independent Bernoulli successes of the lower parameter; before absorption couple successive success indicators to uniforms or use the conditional Laplace bound. If tagged depth exceeds j, fewer than K successes have occurred. Hence P(tag depth>j)≤P(Bin(j,p)<K)≤exp(K-(1-e^{-1})pj) by exponential Markov, with p=c_0'/log(em). The expected number of leaves with depth>j is m times this tag probability, so a union by expected count proves (12). This result is deliberately not called a new maximal-height theorem; it is a rough form of the source/prior height bounds.

It follows that constants a,c_b>0 exist with

 M_j=exp(a√j),  sup_{2≤m≤M_j} b_m(j)≤ C exp(-c_b√j)          (13)

for j≥1. Indeed log(em)≤1+a√j and for large j this is ≤2a√j; exponent (12) is at most (2C_0 a-c_0/(2a))√j. By choosing a sufficiently small, we may ensure c_b>2a, and handle finitely many small j by enlarging C. If M_j<2, take empty sup zero. Splitting at M_j, using (7) for the small sizes and (10) for the large sizes, gives uniform

 U_j:=sup_k Σ_{m=2}^k a(k,m)b_m(j)/m ≤ C exp(-c_1√j)         (14)

after possibly reducing c_1. No unproved independence of subtree height and tag occupation is required.

We also record a moment consequence. For each fixed r≥0 and δ>0 there is η(r,δ)>0 such that

 E[(1+B_m)^r exp(η√B_m)] ≤ C_{r,δ} m^δ, m≥1.               (15)

All polynomial moments separately satisfy E(1+B_m)^r≤C_r log^{2r}(em). To see this, write L=log(em) and x=√B_m. Bound P(x>t) by min(1, e^{C_0 L-c_0 t²/L}). Choose K large so t≥K L implies C_0 L-c_0 t²/L≤-c_0 t²/(2L)≤-c_0 K t/2. Below K L the weighted integrand is bounded by (1+K²L²)^r e^{η K L}; choose η K<δ/2, absorb the polynomial into m^{δ/2}. Above K L integrate the derivative of (1+t²)^r e^{η t} against the tail, finite uniformly if η<c_0 K/4. For the unweighted polynomial moment the same split proves the log bound. This proves (15), including the root correction that will be needed for mean centering.

## 4. Main new uniform large-height variance

Fix j≥1 (for j=0 A_n(0)=n-1 deterministic). Decompose the count of tall clades into a size-only sum and a subtree-shape residual:

 D_n(j)=Σ_{v internal} b_{|v|}(j),
 R_n(j)=Σ_{v internal} r_v(j),
 r_v(j)=1_{B_v>j}-b_{|v|}(j).
 Then A_n(j)=D_n(j)+R_n(j).                                 (16)

### 4.1 Size-only part

For m≥1 let μ_m=E D_m(j). By conditional branching and (7),

 μ_m = m Σ_{k=2}^m a(m,k)b_k(j)/k.

With w_j from (3), positivity of a(m,k)-a(k), 0≤b≤1 and (8) yield

 |μ_m-m w_j|≤C log(em)                                     (17)

uniformly in j. For m=1 use μ_1=0 and w_j≤1.

Reveal splits one at a time in any deterministic exploration order (e.g. depth-first), always after revealing the parent sizes, stopping once all singleton leaves are known. The Doob martingale for final D_n(j) has one difference for each revealed internal node of size m and split i:

 Δ_m(i)=b_m(j)+μ_i+μ_{m-i}-μ_m.

The mean is zero conditional on current sizes and the revealed tree, by the exact mean recursion. Previously revealed terms and other active blocks' conditional means cancel, so these are precisely the increments. Bound (17) gives |Δ_m(i)|≤C log(em) uniformly. For m≤M_j, all subtree tolls below size m are bounded by B_j:=sup_{2≤k≤M_j}b_k(j); hence |μ_r|≤(r-1) B_j for r≤m and |Δ_m(i)|≤C m B_j. Orthogonality of martingale differences, (7), and these bounds imply

 Var(D_n(j))/n
 ≤ C M_j² B_j² Σ_{2≤m≤M_j}a(n,m)/m
     + C Σ_{m>M_j}a(n,m)log²(em)/m
 ≤ C exp(-c_2√j).                                          (18)

The first occupation sum is ≤1 by (7), and c_b>2a in (13) suffices. The second is controlled by (10) with s=2; polynomial log factors are absorbed by decreasing the exponent. Cases M_j≥n simply have an empty large-size sum. Thus no near-diagonal assumption on a(n,m) enters this bound.

### 4.2 Shape residual

One cannot treat the residuals r_v as all independent; an ancestor's height depends on descendants. We use exact orthogonality for disjoint subtrees and an absolute estimate for nested pairs.

Index potential vertices by finite binary addresses, use zero if the vertex does not exist or is not internal. Given the ancestor splits exposing an existing vertex's size m, the conditional subtree has distribution T_m. Thus E r_v conditional on existence and size is zero, E r_v²≤b_m(j), and E|r_v|=2 b_m(j)(1-b_m(j))≤2b_m(j). For two incomparable binary addresses, condition on the finite revealed ancestor splits determining both sizes and existence. Their descendant split randomness is independent and each residual is conditionally centered; hence their product expectation is zero. For comparable addresses, |r_ancestor|≤1. Moreover r_ancestor=0 deterministically when its size k>2^j, because a full binary tree of height at most j has at most 2^j leaves. (Also b_k=1 then.) This deterministic cutoff is essential to bound the number of potentially influential nested ancestors; there is no assumption of independence for nested pairs.

Conditional on an ancestor having size k, the expected sum of absolute residuals over its size-m descendants, including itself if m=k, is

 [k a(k,m)/m] × E|1_{B_m>j}-b_m(j)|
 ≤ 2k a(k,m)b_m(j)/m.

Indeed at each descendant address first expose existence and size, then use the fresh branching law; the count identity (7) gives the expectation. Multiplying by the expected number n a(n,k)/k of size-k ancestors and summing, including the diagonal and both ancestor–descendant orders, bounds the entire variance by

 Var(R_n(j))/n
 ≤ C Σ_{k=2}^{min(n,2^j)} a(n,k) Σ_{m=2}^k a(k,m)b_m(j)/m
 ≤ C (1+j)^2 U_j
 ≤ C exp(-c_3√j).                                          (19)

All finite sums are justified by the tree having at most n-1 internal vertices. The first bound includes diagonal r_v² via |r_v²|≤|r_v|, and counts only nested pairs because incomparable products canceled exactly. The inner bound (14) is uniform in starting size k; the outer quantity is at most C(1+j)^2 by (11), even if n is astronomically larger than 2^j. This is the new variance mechanism. In particular an estimate based only on the tag average would not automatically supply √n-scale variance; the size/shape separation explicitly pays nested dependence.

Combining (18)–(19) with Var(D+R)≤2Var D+2Var R proves (4).

## 5. Finite-height Gaussian law (prior and alternative derivation)

He Theorem 4 and Appendix B already supply the finite-dimensional Gaussian law and covariance limit. For completeness, a direct martingale proof is included because it also clarifies possible degenerate directions and avoids requiring a root-dependent toll independent from its child trees.

Fix a finite cap d and real coefficients t_0,...,t_d. For n>2^d the root has height>d, and (1) gives W_n(j)=n-Z_n(j) where Z_n(j)=Σ_{v internal}1_{B_v≤j}. Thus the centered linear combination is the negative of the centered additive functional X_n=Σ_v g(T_v) with g(T)=Σ_{j=0}^d t_j 1_{B_root(T)≤j}; it is supported on sizes 2≤m≤B=2^d. Mean μ_n=E X_n is a finite sum n Σ_{m≤B} a(n,m) E g(T_m)/m. Positivity (8) gives μ_n=n μ+O(log(en)) for a deterministic μ (and the stronger fixed-m occupation prior gives O(1), not needed here).

Reveal splits down to the first vertices with size≤B; their sizes and existence are known before their interior split variables are sampled. Reveal each terminal block's entire independent subtree together at one step thereafter. The total X_n is the sum of its terminal blocks' X-values, since all upper sizes>B have zero toll. The Doob increments at upper size m>B are μ_i+μ_{m-i}-μ_m, bounded by C_d log(em). At terminal size m≤B they are centered X_m, bounded by a constant depending only on d and t. Pad zero increments to a deterministic 2n length (there are at most n-1 upper splits plus n terminal blocks). The conditional variance bracket is

 V_n=Σ_{v:|v|>B} v_{|v|}+Σ_{m=1}^B C_n(m) τ_m²,
 v_m=Var_{i~q_m}(μ_i+μ_{m-i}),
 τ_m²=Var(X_m),

where C_n(m) is the number of terminal blocks of size m. We have v_m≤C_d log²(em).

For each fixed size, N_n(m)/n→a(m)/m in probability. One proof, independent of a multivariate fixed-pattern CLT: the preceding Doob argument for any bounded toll supported below a fixed cap yields Var≤C n log²(en), since at most 2n increments have size O(log(en)). Its normalized mean converges by (7) and the fixed-size branching law, giving the LLN. Apply to the size indicator. The same proof applies to all finite-pattern indicators. For terminal C_n(m), count all size-m vertices (N_n(1)=n) and subtract those size-m children whose parent is itself of size≤B. The latter is a finite-toll sum of the number of size-m children, supported on parent sizes≤B. The identity also counts correctly when n≤B (then only the root is a terminal block). It follows that C_n(m)/n→c_m deterministically in probability, with c_m computed from the finite toll means.

Now truncate the upper sum in V_n at size K. By (7), (10), its omitted expectation divided by n is at most C_d log³(eK)/K, uniformly in n. Fixed-size LLNs and Markov therefore give

 V_n/n → σ_t² := Σ_{m>B} a(m)v_m/m + Σ_{m=1}^B c_m τ_m²

in probability and in L¹ (the finite-size terms are bounded after dividing by n, the tails uniformly integrable in L¹ by (10)). This is a convergent nonnegative covariance-direction series, equivalent to He Appendix B's variance recursion. The Lindeberg condition holds since the maximum increment/√n≤C_d log(en)/√n→0, and the conditional variance converges as above. The martingale array CLT gives (X_n-E X_n)/√n⇒Normal(0,σ_t²); if σ_t²=0, expectation of bracket gives convergence to zero in L². Standard conditional variance isometry gives convergence of Var(X_n)/n to σ_t² in all directions. Cramér–Wold and polarization yield consistent finite-dimensional centered Gaussian laws and the covariance limits. We do not claim novelty for this finite-dimensional conclusion; it is He's established result, with a short alternative derivation.

## 6. Whole-profile CLT and centering

Put Y_n(j)=(A_n(j)-E A_n(j))/√n. By (4), for every sufficiently small η>0,

 sup_n E Σ_{j>J} e^{η√j}|Y_n(j)|
 ≤ √C Σ_{j>J} exp((η-c/2)√j)→0 as J→∞,                     (20)

provided η<c/2. For each finite J the joint laws converge by Section 5 (the difference A-W is at most one per coordinate). The consistent finite-dimensional Gaussian distributions define a countable Gaussian process G, for which E G_j²≤C e^{-c√j} by the variance limits just proved. Tonelli gives E‖G‖_η<∞ and the same tail control. For a bounded Lipschitz test function on the separable Banach space ℓ¹_η, truncate at J; the error on both expectations is at most its Lipschitz constant times the corresponding expected tail norms. Let n→∞ for fixed J and then J→∞. This proves Y_n⇒G in ℓ¹_η. The limit is genuinely a Banach-space Gaussian random element: any continuous linear functional applied to truncated G is Gaussian and converges in L² (by Minkowski and the summable standard-deviation bound), hence its limit is Gaussian as well. No finite-dimensional convergence alone is used to assert tightness.

We must pay the deterministic centering and the root correction in whole norm. Define K_η(b)=Σ_{0≤j<b} e^{η√j}≤ b e^{η√b}, K_η(0)=0. By taking η sufficiently small in (15) with r=1 and a fixed δ∈(0,1/2), we have E K_η(B_m)≤C m^δ. Branching and (7) give E A_n(j)=nΣ_{m≤n}a(n,m)b_m(j)/m. Thus, using positivity and Tonelli,

 Σ_j e^{η√j}|E A_n(j)-n w_j|
 ≤ nΣ_{m≤n}[a(n,m)-a(m)] E K_η(B_m)/m
      +nΣ_{m>n}a(m)E K_η(B_m)/m
 ≤ C n^δ log(en) = o(√n).                                  (21)

For the first bound use m^δ≤n^δ and (8); for the second use a(m)≤C log(em)/m and sum the convergent tail of log(em)m^{δ-2}, yielding O(n^{δ-1}log(en)) before multiplying by n. The term at n=1 is irrelevant in the limit. Furthermore

 E‖(J_n(j))_j‖_η=E K_η(B_n)≤Cn^δ=o(√n).                    (22)

Choose η_* positive small enough for both (20) and (21)–(22). The same bounds apply to all 0≤η≤η_*. Equations (1), (20)–(22) prove (5), both with n w and exact mean centering. In view of (2), subtracting n w_j^∘ and dividing by √n gives the bounded linear map x_j↦2x_{j+1}-x_j applied to (A_n-nw)/√n plus the negligible J term. The map is bounded in ℓ¹_η because the weights increase with j. Joint convergence follows as both follow from the same random element. All real heights are represented by these two countable arrays of integer and open-interval ordinates, using precisely the original full-band convention.

For any continuous linear functional ℓ in this weighted space, ℓ(G) is Gaussian. In particular every polynomially weighted functional with coefficients dominated by e^{η_*√j} is continuous. The drawn length is the sum of integer widths because each edge of integer height difference contributes to exactly that many integer bands, as already established by He. The variance of the limiting sum is Σ_{j,k}Cov(G_j,G_k), absolutely convergent by |Cov|≤√(Var G_j Var G_k) and the summable bound (4). We assert convergence in distribution of the drawn-length CLT. If desired convergence of its variance/n also follows: apply (20) in L² by Minkowski, not just L¹, to Y_n; the deterministic centering does not affect variance. The root term in L² divided by √n tends to zero by (15) taking r=2 and replacing η by 2η while preserving δ<1. Reduce η_* further if needed for this optional covariance assertion for all continuous functionals. This proves (6) including convergence of its variance/n, without assuming the variance is strictly positive.

## 7. Weighted LLNs

For fixed p≥1, let u_j=(1+j)^r for any r≥0 or u_j=e^{η_p√j} with η_p>0 sufficiently small. Put K_{u,J}(b)=Σ_{J<j<b}u_j, zero for b≤J+1. For exponential weights choose η_p small in (15) with polynomial exponent p, exponential parameter pη_p and δ∈(0,1); for polynomial weights the same moment estimate follows directly from the log-power bound (15). In both cases

 E K_{u,0}(B_m)^p ≤ C m^δ.

The index j=0 adds at most one per internal node, harmless; one may replace K_{u,0} by sum over all j≥0. For a tree with n leaves, W_n(j)≤2 A_n(j) (if the root indicator is positive then A_n(j)≥1, otherwise both vanish). Jensen over the n-1 internal nodes with a dummy zero to make n terms gives

 E[(n^{-1}Σ_{j>J}u_j W_n(j))^p]
 ≤ 2^p Σ_{m=2}^n a(n,m) E K_{u,J}(B_m)^p/m.                 (23)

For each fixed m, height≤m-1 deterministically, so its contribution vanishes for J sufficiently large. Uniformly over n the omitted m>M tail is bounded by C Σ_{m>M} a(n,m)m^{δ-1}; applying (9) on dyadic bands yields O(log(eM) M^{δ-1})→0. Thus the left side of (23) tends uniformly to zero with J. The deterministic limit tails vanish too by (3), Tonelli and the same summability with a(m)≤a(n,m) or its explicit formula. At each fixed level, variance (4), exact mean convergence and boundedness W_n(j)/n≤1 imply convergence in every L^p. First truncate the level index, then let J grow; the uniform tail control proves the asserted whole weighted L^p LLN. The open-interval arrays follow by (2), the bounded shift map and the analogous negligible root terms (or direct W_n^∘(j)≤W_n(j)). This includes every polynomial moment of the vertical drawing's empirical height profile, not a claim about graph-distance width.

## 8. Scope and extension over previous work

He WRS-P006607 Theorem 4 already obtained all-level first-order LLN in unweighted L²(ℓ¹), exact profile formula, deterministic tail bounds, open-band identity and mixed fixed-level Gaussian limit. All are acknowledged. The new argument is (16)–(19), yielding uniform variance at the correct n scale with summable stretched-exponential dependence on height despite nested dependence, followed by (20)–(22). This upgrades precisely the whole-profile Gaussian norm explicitly left open there; weighted CLTs and the actual drawn-length fluctuation law follow from it. No exact deterministic tail constant, variance positivity for arbitrary functionals, optimal exponential weight threshold, CRT scaling or root-depth width claim. No Lean, numerical, or external peer-review claim. Independent audit should particularly reconstruct the incomparable-address cancellation, conditional nested-pair expectation, cutoff k>2^j, mean-error identity (8), and root/noninteger correction. 


[Exact covariance nullspace](Gaussian-Nondegeneracy.md) · [Geometry audit](Audit-Geometry.md) · [Prior audit](Audit-Prior.md).

## Exact deterministic stretched-exponential width-tail rate

[Uniform tail proof and parent-size concentration](Exact-Width-Tail-Constant.md) establishes the exact log-tail constant 1/√C_ht for both integer and open bands, strict exponential square-root-height threshold, and parent clade log-size concentration. The source He prior width inequalities and Ma's exact maximum-height constant are credited. Two independent mathematical/source audits ([Hypercube](Audit-Tail-Hypercube.md), [Geometry](Audit-Tail-Geometry.md)). No first original width-profile/height claim or joint varying-n,j limit.
