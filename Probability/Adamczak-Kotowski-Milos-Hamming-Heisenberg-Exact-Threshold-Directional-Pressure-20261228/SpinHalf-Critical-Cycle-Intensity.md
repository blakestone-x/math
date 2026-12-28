# Exact critical cycle intensity of the cycle-weight-two complete-graph interchange model

Internally audited theorem, 2026-12-28. Two independent cold mathematical/source reviews and director reconstruction passed. Companion to exact q=2 quartic color / N^{3/4} largest cycle / ℓ²-tightness result (15,042 B frozen same program). No full PD limit, no proof of unique ranked spectrum, no claim for arbitrary expanders. External peer review and historical priority remain provisional.

## 1. Primary exact formula and scope

Gil Alon, Gady Kozma, *The mean-field quantum Heisenberg ferromagnet via representation theory*, Ann. Inst. H. Poincaré Probab. Statist. 57 (2021) 1203–1228, DOI 10.1214/20-AIHP1067, arXiv:1811.10530v1, https://arxiv.org/html/1811.10530. Theorem 17 directly gives weighted expected cycle counts for every length via three incomplete beta terms, and Theorem 2 gives derived exact magnetization. The paper explicitly leaves finer analysis of that formula to future work (HTML lines 92–108), estimating strict phases only in its §7. Below we directly analyze their exact theorem on the mesoscopic critical window. Credit exact finite formula and all strict-phase results to the source. Tóth/Penrose transition, BFU transform, Basso et al arXiv:2607.21798v1 quartic spectral bounds are prior as explained in parent. Direct conventional search for critical-window weighted cycle intensity and Alon–Kozma formula refinements returned these works, no exact intensity located. Luminary direct search interchange one unrelated phylogenetic NNI, Heisenberg zero. Direct WRS exact IDs, source names, interchange, Heisenberg and mesoscopic-cycle searches, and Diderot searches were negative for this intensity law; He WRS-P000921-v1 December 1 gives related Davies crossover and static quartic radial law, explicitly credited, not the cycle intensity. Live repository gate found only our own current parent. No external priority assertion.

## 2. Statement and normalization

Let N vertices on K_N have independent Poisson bridges of rate t_N per edge on time [0,1), law tilted by 2^{#cycles}. This is equivalently source unit-rate edge process observed at t_N. Put L=N+1, b_N=L t_N and suppose √L(b_N−2)→τ∈R. Let α_k=# cycles of integer length k, ℓ_{N,i} sorted lengths, and R_τ positive random variable with density
 p_τ(r)= [∫_0^∞ u² exp(τ u²−4u⁴/3)du]^{-1} r² exp(τ r²−4r⁴/3), r>0.
The parent critical Schur theorem proves this density and all moments of J_N/N^{3/4} where J is spin label.

For **every** integer sequence k_N/N^{3/4}→x∈(0,∞),
 k_N E_{weighted} α_{k_N} → 2 E[(1−x/(2R_τ))_+].                  (I)
This convergence, interpreted as functions on the lattice x=k/N^{3/4}, is uniform on each compact subinterval of (0,∞). Thus expected random point measure of mesoscopic normalized cycle lengths, μ_N=E∑_i δ_(ℓ_{N,i}/N^{3/4}), converges vaguely on (0,∞) to continuous density
 μ(dx)= [2/x] E[(1−x/(2R_τ))_+] dx.                               (II)
For p≥2, all moment sums satisfy
 E∑_i(ℓ_{N,i}/N^{3/4})^p → [2/(p(p+1))] E(2R_τ)^p.             (III)
Every subsequential ℓ² limit a of the parent theorem has expected point intensity μ, belongs to ℓ¹ almost surely and satisfies E∑_i a_i=2 E R_τ. Note that actual finite-N ℓ¹ norm is N^{1/4}, which diverges, so there is no ℓ¹ tightness claim. The intensity agrees with the first-moment measure of random mass 2R_τ times a PD(2) partition, but only first moment and colored-series consequences are proved, not PD or independence of scale and shape.

## 3. Rewrite the exact Alon–Kozma formula against the Schur weights

Write k=k_N, t=t_N, y=exp(−tk). Source Thm17 states exactly
 E_unweighted[α_k 2^{#cycles}]=(2/k)∑_{j=0}^{floor((N−k)/2)} ψ(j,k),
where for j>0 put a=N−k−j (a≥j). Let d_0=a+1−j, d_1=a+k+1−j=N+1−2j, d_3=a+1−j−k. Source formula:
 ψ(j,k)=d_0 binom(N;k−1,a+1,j) exp[−t(aj+j)] ×
  [ d_0 y^{a+j+2}(1−y)^{k−1}/k
    + y^j d_1 ∫_y^1 v^{a+1}(1−v)^{k−1}dv
    + y^{a+1} d_3 ∫_y^1 v^j(1−v)^{k−1}dv ].
Call these ψ1,ψ2,ψ3 after multiplication by outside factors. ψ3 can have either sign; no dropping signed terms as though individually positive.

The exact loop partition function Z=E_unweighted 2^{#cycles} is classical two-row Schur sum for full partitions (N−j,j), 0≤j≤floor(N/2). With l=(N−j+1,j) define
 B_N(l_1,l_2)= [N!/(l_1!l_2!)] exp(−t l_1 l_2), l_1+l_2=L,
 W_j=(N+1−2j)² B_N(N−j+1,j).
Then Z=∑_{j≤N/2} W_j. The Poisson normalizer exactly cancels the class sum at λ=(N−j,j) to give the displayed exponent: binom(N,2)−κ_λ=j(N−j+1). At t=0 the sum equals 2^N, confirming convention. B_N also defined on unordered nonnegative l_i for convenience since it is symmetric. It differs from the shifted multinomial weight in the parent Schur theorem only by common L^-1 exp(−b_N L/2). All calculations below use source bridge t, no extra spin or factor of 2 inserted.

Let P_2(j)=P(Beta(a+2,k)≥y), P_3(j)=P(Beta(j+1,k)≥y), using conventional two-parameter beta distributions. Multiplying full beta integrals by the exact multinomial and exponential gives
 ψ2(j,k)= d_0 d_1 B_N(a+k+1,j) P_2(j)
         = W_j (1−k/d_1) P_2(j),                                (1)
 ψ3(j,k)= d_0 d_3 B_N(a+1,j+k) P_3(j).                           (2)
These identities are exact, also when d_3<0. For (1), ∫_0^1 v^{a+1}(1−v)^{k−1}dv=(a+1)!(k−1)!/(a+k+1)!; for (2) integral=j!(k−1)!/(j+k)!. The exponent multiplications use y=exp(−tk) and (a+1)(j+k) in (2). No singular division by d_3; its possible zero is handled by signed product. In particular rewriting (1) as ordinary binom(N,j) has denominator N−j+1, not the approximate displayed denominator N−k appearing in the source's subsequent heuristic formula around HTML lines736–737; our proof uses original exact Theorem17 directly, not that heuristic.

For j=0, Theorem17 separately gives
 ψ(0,k)=(N−k+1) binom(N,k) [ y^{N−k+1}(1−y)^{k−1}+ k∫_y^1 v^{N−k}(1−v)^{k−1}dv ].
This term nonnegative bounded by (N+1)(1+k) binom(N,k), hence exp(o(N)) for k~x N^{3/4}=o(N). Z grows exponentially, as shown below, so negligible.

## 4. Critical Schur envelope and incomplete beta cutoffs

Set x_N=k/L^{3/4}→x>0, r_j=(N+1−2j)/(2L^{3/4})=(J+1/2)/L^{3/4}. Then admissible j gives d_1≥k+1, i.e. r_j≥x_N/2+1/(2L^{3/4}); d_0=L^{3/4}(2r_j−x_N), d_1=2 L^{3/4} r_j, d_3=2 L^{3/4}(r_j−x_N). The Schur law W_j/Z for full partitions has r_j⇒R_τ by parent. For completeness the uniform estimates used here follow directly from Stirling and the same quartic entropy:
 Put F_N=L(log 2−b_N/4).
 For l_1+l_2=L and v=(l_1−l_2)/(2L^{3/4}) (either sign), if |v|≤L^{1/4}/4 then
 B_N(l_1,l_2)≤C e^{F_N} L^{-3/2} exp(T v²−4 v⁴/3),              (3)
 where T bounds |√L(b_N−2)|. On bounded v equality asymptotically holds with prefactor 2/√(2π) and exponent τv²−4v⁴/3. Indeed B_N=(1/L) binom(L,l_1) exp(−t l_1 l_2), use uniform Stirling p_i≥1/4 and the binomial entropy H(1/2+w)=log2−2w²−(4/3)w⁴−nonnegative higher terms for |w|≤1/2. Outside this central region, binomial≤exp(LH) implies B_N≤e^{F_N} poly(L) exp(−cL), because |v|≥L^{1/4}/4 with T bounded. Summing W_j=e^{F_N} [constant×r_j² exp(τr_j²−4r_j⁴/3)+o(1)] on mesh L^{-3/4} shows Z/(e^{F_N} L^{3/4})→C_τ>0. All tails dominated by integrable quartic envelope or exponentially small away from center. In particular F_N/N→log2−1/2>0, confirming the j=0 estimate.

Now on compact r_j sets with r_j→r>x/2, calculate beta means:
 m_2=1−k/(a+k+2)=1−2x_N L^−1/4+4x_N r_j L^−1/2+O(L^−3/4);
 m_3=1−k/(j+k+1)=1−2x_N L^−1/4+4x_N(x_N−r_j)L^−1/2+O(L^−3/4);
 y=exp(−b_N x_N L^−1/4)=1−2x_N L^−1/4+2x_N² L^−1/2+O(L^−3/4).
The beta variance in each case ≤C k/L²=O(L^−5/4) because both large shape parameters ≍L there. Hence
 m_2−y=2 x_N(2r_j−x_N)L^-1/2+O(L^-3/4)>0 eventually,
 m_3−y=−2 x_N(2r_j−x_N)L^-1/2+O(L^-3/4)<0 eventually.
Fixed r>x/2 yields nonzero leading coefficient; separation in units of standard deviation diverges L^{1/8}. Chebyshev gives P_2(j)→1 and P_3(j)→0, uniformly on every compact set R≥r_j≥x_N/2+η with η>0. No assumption at boundary r=x/2 required (zero-measure endpoint and vanishing d_0). Points with r<x/2 are excluded by admissibility.

## 5. Three terms, including signed third and thin endpoint

Term ψ2: Eq(1) gives ratio to W_j exactly (1−x_N/(2r_j)) P_2(j) on admissible r and zero otherwise. Bounded in [0,1]. Against critical Schur probability W_j/Z⇒R_τ, this ratio converges in expectation to E[(1−x/(2R_τ))_+]. A direct proof splits a compact r region above x/2+η, where convergence uniform, lower excluded region and a strip of width O(η) around boundary: there the ratio is ≤Cη by 1−k/d_1; tails bounded by Schur tightness. Thus
 (1/Z)∑_{j>0} ψ2→E[(1−x/(2R_τ))_+].                            (4)

Term ψ1: compare to full-integral ψ2 before P_2 multiplication, rather than to the possibly tiny truncated integral. Exact ratio
 ψ1/[d_0 d_1 B_N(a+k+1,j)]
   = (d_0/d_1) × y^{a+2}(1−y)^{k−1}/[k B(a+2,k)]
   ≤ (1/k) max density of Beta(a+2,k)
   ≤ C N/k^{3/2}=O(N^-1/8).
For this bound all admissible j have a≥(N−k)/2, so a≥N/3 for large N. Beta density maximum at (a+1)/(a+k). For positive integer shapes A=a+2,K=k, the maximum equals (A+K−1) times Binomial(A+K−2,p=(A−1)/(A+K−2)) probability at mean; Stirling upper ≤C/√(K−1) as A≥N/3 and k=o(N), k→∞. Therefore total ψ1/Z≤O(N^-1/8)∑W_j/Z=o(1), uniformly for x_N bounded away from zero and infinity. No special treatment thin boundary needed.

Term ψ3 absolute: Eq(2) yields d_0 d_3 potentially negative, but the absolute normalized base bound (3) controls it without dividing by d_3. Its shifted spectral coordinate at l'=(a+1,j+k) is v=r_j−x_N, and
 |d_0 d_3| B_N(a+1,j+k) / e^{F_N}
  ≤ C |(2r_j−x_N)(r_j−x_N)| exp[T(r_j−x_N)²−4(r_j−x_N)⁴/3]
in central region. This is uniformly dominated on r_j≥0 by an integrable polynomial-quartic function when x_N stays compact; one may bound by C(1+r_j)^2 exp(−c r_j^4) with C,c>0. Outside central region, polynomial bound times exp(−cL) suffices and there are at most N terms. Multiplying by P_3≤1 does not worsen domination. On any compact r>x/2, P_3→0 uniformly away from endpoint; boundary strip of width η has uniformly bounded summands (even d_0 factor goes to zero, not needed), so its Riemann-normalized contribution O(η). Large r tail can be made arbitrarily small. Divide by Z/e^{F_N}≍L^{3/4} and use mesh L^-3/4. It follows
 (1/Z)∑_{j>0} |ψ3(j,k)|→0.                                      (5)
This handles d_3=0 (r_j=x_N) automatically, and all sign/cancellation possibilities. The folded coordinate l' may be unsorted; B_N symmetric so no dependence on choosing its row order. The argument is absolute, not formal cancellation.

Combining (4), (5), ψ1 and b=0 negligible gives
 (k/2) E_weighted α_k=∑ ψ/Z→E[(1−x/(2R_τ))_+],
which is (I). Source has exact overall 2/k factor (Thm17, lines545–558), not inferred from magnetization ratio alone. As it holds along any k_N/N^{3/4}→x>0 and right side continuous by dominated convergence, compact uniformity follows via a convergent subsequence of any sequence of violating lattice points.

## 6. Measure and moment consequences

For any continuous f compactly supported in (0,∞), write expected point sum as ∑_k f(k/N^{3/4}) E α_k and apply compact-uniform (I) with mesh N^-3/4 to get (II). The difference between N and L is asymptotically zero and cancels in mesh consistently. The formula gives positive density everywhere x>0 since R_τ has support (0,∞).

From the parent critical theorem, Q_N=∑ a_i² has uniformly integrable all positive moments, ℓ² largest tight with all moments, and E Q_N→(4/3) E R_τ². The integral of x² against μ equals exactly that:
 ∫ x² μ(dx)=2 E∫_0^{2R} x(1−x/(2R))dx=(4/3) E R².
Hence vague convergence plus total weighted mass equality gives weak convergence of finite measures x² μ_N to x² μ on (0,∞), with no mass lost at endpoints. One can justify with compact cutoffs: for any δ, pick compact support cutoff making limiting weighted mass within δ of total; use total convergence then bound complement. For p>2, lower-tail contribution ≤ε^{p−2} E Q_N; upper tail bound ∑_{a_i>A} a_i^p ≤Q_N a_1^{p−2} 1_{a_1>A}, uniformly vanishes by all moments of Q_N and a_1. Thus (III) by integration of limiting density: for m=2R, ∫_0^m 2 x^{p−1}(1−x/m)dx=2 m^p/[p(p+1)].

For every subsequential ℓ² limit a from parent, the map a→∑ f(a_i) is continuous on nonnegative sorted ℓ² for continuous compactly supported f on (0,∞): for a sequence a^n→a in ℓ², the norms bounded; all but finitely many indices uniformly below support minimum by monotone coordinate bound a_i≤||a||/√i. Finite coordinates converge. Furthermore expectation uniform integrability follows |∑ f(a_i)|≤||f||_∞ Q_N/(support minimum)^2 and Q_N higher moments. Therefore every limit has expected point measure μ, not only one selected subsequence. Apply monotone convergence via increasing compact cutoffs to function x>0 (or standard integration against expected measure). Then E ∑ a_i=∫ x μ(dx)=2 E∫_0^{2R} (1−x/(2R))dx=2 E R<∞. So every limit is ℓ¹ a.s., despite finite-N total normalized mass divergence, and expected total mesoscopic mass is exact. Similarly expected counts above fixed x>0 are given by the μ tail, finite, and every limit has no atom at any prescribed positive x because μ is continuous density. Not claiming convergence of finite-N total ℓ¹ norm or a unique law for ∑a_i.

For interpretation only, the PD(2) expected intensity at fixed total mass m is 2(1−x/m)/x for 0<x<m; this follows from standard size-biased GEM(2) first stick fraction Beta(1,2) (size-biased sampling multiplies intensity by x/m). Hence random m=2R_τ matches (II). This does not identify higher factorial measures or joint law; first intensity can be shared by many point processes. The strongest rigor here is exact individual expected count throughout mesoscopic critical window, universal expected power sums and expected intensity of every previously established ranked ℓ² subsequential limit.

No claim for k_N/N^{3/4}→0 or ∞ at relative accuracy (only moment/tail results as above), no noninteger cycle weight, no full PD, no arbitrary graph finite-size window. Two independent cold audits passed and direct current priority screening was completed; no historical priority guarantee.
