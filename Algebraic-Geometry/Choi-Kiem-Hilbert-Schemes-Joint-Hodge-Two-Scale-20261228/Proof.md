# Hilbert schemes of points on every smooth projective surface: exact joint Hodge limit and two scales

Internally audited; priority provisional. Addresses the limiting-law question in Jinwon Choi and Young-Hoon Kiem, *Asymptotic distribution of the Betti numbers of overline M_{0,n}*, PNAS 123 (2026), DOI 10.1073/pnas.2601111123; direct arXiv:2601.08369v1 https://arxiv.org/pdf/2601.08369 and latest v2 https://arxiv.org/html/2601.08369v2 §5.2 Remark 5.3, pp12–13, asks for the precise limiting Betti distribution of Hilb^n(P²) and Hilb^n(P¹×P¹). **These particular distributions were already implicit, and P² explicitly identified, in Bringmann–Dousse 2014 Theorem 1.4 and its following Remark 1** (see §1). No novel named-resolution claim for these two surfaces. We give the much broader exact joint Hodge theorem for ALL smooth connected complex projective surfaces, including arbitrary odd cohomology, a non-Gaussian/Gaussian two-scale diagram and convergence of every mixed moment. The original source's distinct symmetric quotient normality Conjecture 5.2 is already addressed by aiXiv:2611.03201 (27 Nov 2026) and is not part of this work.

## 1. Exact definitions, prior and statements

Let S be a smooth connected complex projective surface. Write h=h^{1,1}(S)≥1, g=h^{2,0}(S)≥0 (geometric genus), and q=h^{1,0}(S)≥0 (irregularity). Hodge and Serre symmetries give h^{0,0}=h^{2,2}=1, h^{0,2}=g, h^{1,0}=h^{0,1}=h^{2,1}=h^{1,2}=q. The numbers of even and odd basis colors are

    B=2+2g+h,  F=4q,
    A=π²(B+F/2)/6,  β_n=√(A/n).                           (1)

The existence of at least one h^{1,1} class follows from the Kähler class. For the Hilbert scheme S^{[n]} of n points define random bidegree (P_n,Q_n) by weight h^{p,l}(S^{[n]}) divided by the total Hodge number sum. All cohomology is rationally interpreted over C; the total degree K_n=P_n+Q_n has probability proportional to the ordinary Betti number b_{k}(S^{[n]}), INCLUDING odd degrees if nonzero. Poincaré/Hodge duality centers both marginal degrees exactly at n; E K_n=2n and E(P_n−Q_n)=0.

**Theorem.** In joint distribution and in every mixed polynomial moment,

    ( β_n(K_n−2n)/2, β_n(P_n−Q_n)/2 )
                      ⇒ ( L_0, Σ_{i=1}^g L_i ),            (2)

where the L_i are independent standard logistic variables with CDF 1/(1+e^−x), and the empty sum is zero. Their characteristic function is πt/sinh(πt), equal to 1 at t=0. Thus the joint limiting characteristic function in (2) is (πs/sinh πs)(πt/sinh πt)^g. In particular the total-degree law is logistic for EVERY such surface, including nonzero odd degree Betti numbers of any size, and

    Var(K_n)/n → 8/(B+F/2),
    Var(P_n−Q_n)/n → 8g/(B+F/2).                           (3)

For g=0 the latter limit degenerates, but if q>0 there is a smaller nontrivial scale:

    ( β_n(K_n−2n)/2, √β_n(P_n−Q_n) )
                         ⇒ (L_0, Z),                      (4)

independent standard logistic and Z∼N(0,2q), again in all mixed polynomial moments. Hence Var(P_n−Q_n)∼2q/β_n in this phase. If g=q=0 the Hodge difference is identically zero at every n, not merely asymptotically. More generally, in the exact colored basis model below the two fermionic signed occupancy contributions, on their own scale √β_n, converge jointly with ALL bosonic signed differences (on scale β_n) to mutually independent centered Gaussians of variances 2q and logistic variables; this is a decomposition of a convenient auxiliary law, not a claim that individual Hodge classes have a canonical decomposition.

In particular for the source's S=P², B=3,F=0, and S=P¹×P¹, B=4,F=0. The half-degree J_n=K_n/2 in these even-cohomology examples satisfies β_n(J_n−n)⇒standard logistic, with Var(J_n)/n→2/3 or 1/2 respectively. These two exact logistic limits are prior-derived: Bringmann–Dousse, *On Dyson's crank conjecture and the uniform asymptotic behavior of certain inverse theta functions*, arXiv:1311.6089 https://arxiv.org/pdf/1311.6089 Theorem 1.4, proves the stronger local profile for the colored crank generating function
    C_k(z;x)=∏_{m≥1}(1−x^m)^{2−k}/[(1−z x^m)(1−z^−1 x^m)],
with β=π√(k/(6n)), and the remarks immediately following explicitly note the Betti profile of Hilbert schemes of blowups of P² at k−3 points. Göttsche's formula gives EXACTLY C_B for the centered half-degree whenever all odd cohomology vanishes, regardless of geometric genus; this covers both requested surfaces and every even-cohomology total-degree case. No first solution claim for that limit, nor stronger local limit than their result. The distinct retained theorem is positive-odd-cohomology universality and full joint Hodge law including the q-dependent secondary Gaussian scale, proved below by elementary conditional partition probabilities. Related direct prior Gillman–Gonzalez–Schoenbauer–et al., *From partitions to Hodge numbers of Hilbert schemes of surfaces*, https://pmc.ncbi.nlm.nih.gov/articles/PMC6939224/ and author PDF https://nategillman.com/pubs/partitions_to_hodge.pdf, studies Hodge counts organized by congruence classes, not the joint centered distribution at growing scales proved here. Hausel–Rodriguez-Villegas' Gumbel law for noncompact Hilb(C²), and 2112.05279 follow-up for quasihomogeneous fixed loci, are credited; compact Poincaré-dual surfaces differ.

## 2. Göttsche–Soergel/Cheah product and conditional colored partitions

The classical product for Hodge numbers (Göttsche–Soergel and independently Cheah; see Göttsche, LNM1572, Theorem 2.3.14, https://math.nyu.edu/~tschinke/books/hilbert_schemes.pdf, and direct positive-variable specialization of Eq.(1.6) in the above Gillman et al. paper) is

    Σ_{n,p,l} h^{p,l}(S^{[n]}) x^p y^l z^n
       = ∏_{m≥1} ∏_{a,b=0}^2
          (1−(−1)^{a+b} x^{m−1+a} y^{m−1+b} z^m)
                                      ^{−(−1)^{a+b}h^{a,b}(S)}.    (5)

It is an exact nonnegative generating function: each of the B even cohomological colors gives an unrestricted geometric-multiplicity factor (bosonic), each of the F odd colors an at-most-one occupation factor (fermionic). Treat multiplicity h^{a,b} as that many distinguishable colors. For all m≥1 and each color independently, define occupations under a Boltzmann law at β>0 by

    P(G_{m,c}=j)=(1−e^−βm)e^{−βmj}, j≥0, for even color,
    P(U_{m,c}=1)=1/(e^{βm}+1), P(U=0)=1−P(U=1), for odd color.

All occupation arrays are finitely supported a.s. for fixed β because Σ_m P(occupation>0)<∞. Their energy N=Σ_{m,c} m occupation is finite. Conditional on N=n every allowed colored configuration of size n has the same probability, since the product likelihood is a constant times e^−βn. The product expansion (5) counts exactly the Hodge multiplicities of its degrees. Thus on that event its centered bidegree is

    (P_n−n,Q_n−n) law = Σ_{m,c} (a(c)−1,b(c)−1) occupation.   (6)

No approximate cohomological or parity assumption is used.

Fix β=β_n throughout. For the even colors define signed differences
    D_0=Σ_m (G_{m,22}−G_{m,00}),
    D_i=Σ_m (G_{m,20,i}−G_{m,02,i}), i=1,...,g.
The h colors of type (1,1) do not enter (6). For each odd color family sum occupations over m and over all q copies and define
    T_1=Σ_m,i (−U_{10,i}−U_{01,i}+U_{21,i}+U_{12,i}),
    T_2=Σ_m,i ( U_{10,i}−U_{01,i}+U_{21,i}−U_{12,i}).
Then exactly conditional on N=n,
    K_n−2n = 2D_0+T_1,   P_n−Q_n = 2Σ_i D_i+T_2.          (7)

The law of these signed variables is invariant under appropriate color swaps; conditional means of each are zero. We must account for the fixed-energy conditioning, not merely compute Boltzmann fluctuations.

## 3. One neutral color supplies an exact conditioning bound

We give the needed standard lattice local limit estimate directly. For a model energy N_β consisting of b≥1 bosonic and f≥0 fermionic colors, let A_{b,f}=π²(b+f/2)/6. Elementary independent sums and monotone/Riemann integral estimates yield

    E N_β=A_{b,f} β^−2+O(β^−1),
    β³ Var N_β→2 A_{b,f}.                                 (8)

Indeed the means per color are Σ m/(e^{βm}−1) or Σ m/(e^{βm}+1). Multiplying by β² produces Riemann sums of x/(e^x−1), x/(e^x+1), with integrals π²/6, π²/12. The first function is bounded monotone, the second bounded of finite total variation, giving error O(β). The variances are sums m²e^{βm}/(e^{βm}∓1)², integral after β³ scaling equals twice the mean integral by integration by parts (boundary terms vanish). All these Riemann sums converge by boundedness near zero and exponential tails. The summed third centered absolute moments of the energy summands are O(β^−4): for βm≤1, the geometric third moment after multiplying by m³ is O(β^−3) from the explicit geometric moments, and there are O(β^−1) such indices; for βm>1 the geometric and Bernoulli third absolute moments are bounded by C m³e^−βm and summed by integral. Bernoulli low modes have smaller or equal bound. Thus Lyapunov gives the CLT for β^{3/2}(N_β−E N_β) with variance 2A_{b,f}. The countably many terms can be handled directly by characteristic function Taylor estimates or truncation with negligible variance beyond βm→∞.

For the LLT, one bosonic color alone supplies a uniform characteristic modulus. Since G_m is geometric with e^−βm parameter, for m in [1/β,2/β] its energy characteristic factor has modulus

    |E e^{it mG_m}| = (1+4e^−βm sin²(mt/2)/(1−e^−βm)²)^−1/2
                     ≤exp[−c sin²(mt/2)]

for −π≤t≤π. For these consecutive m, of number Θ(β^−1),
    Σ sin²(mt/2) ≥ c' min(t²β^−3,β^−1).                   (9)
To see this, for |t|≤β/4 each mt/2≤1 and sin² lower bounded by a fixed multiple of m²t². For |t|≥Cβ, write the sum as half the count minus half the real part of the geometric sum of e^{imt}, which is bounded in magnitude by 1/|sin(t/2)|≤π/|t|. Take C sufficiently large to leave a fixed fraction of the count. In the intermediate region t/β in a fixed compact set bounded away from zero, normalized sums converge uniformly to ∫_1^2 sin²(ax/2)dx with strictly positive minimum. This proves (9) for all small β. The other independent factors have modulus at most one. After changing variable t=β^{3/2}v, the modulus is bounded by exp(−c v²) in |t|≤β (adjust constants in intermediate region), and by exp(−c/β) for remaining t. The centered characteristic function converges by the CLT at each fixed v. Fourier inversion with dominated convergence on the small region and exponentially negligible remaining integral proves uniformly over all integers k,

    β^−3/2 P(N_β=k)
      = φ_{2A_{b,f}}(β^{3/2}(k−E N_β))+o(1),             (10)

where φ_v is the centered normal density of variance v. In particular the supremum mass is O(β^{3/2}), and with β=√(A/n) for our total energy, β^{3/2}(n−EN)→0 by (8), hence P(N=n)∼β^{3/2} φ_{2A}(0)>0.

Select a SINGLE neutral bosonic color of type (1,1), possible for every projective surface. Its independent total energy N_0 satisfies (8)–(10) with b=1,f=0; let v_0=π²/3. Every D_i,T_j depends only on other colors, not on N_0. For ANY nonnegative measurable functional Z of the nonneutral-color occupations (and even all remaining colors other than this selected one),
    E[Z|N=n]
       = E[Z P(N_0=n−(N−N_0)|N−N_0)] /P(N=n)
       ≤ C E Z                                             (11)
for all sufficiently large n, where C depends on S but not Z or n. Here independence of N_0 and the rest gives the conditional probability as the ordinary mass function of N_0. This is the fixed-energy domination that avoids false independence in colored partitions and avoids dividing a tail estimate by a vanishing conditioning probability. We next prove asymptotic conditional independence for the retained statistics; (11) supplies all uniform integrability.

## 4. Conditional finite-low-mode and fermionic joint limit

Let J fixed. Write D_i^{≤J} for the sum of the geometric pair differences restricted to m≤J. Under the original independent law, βG_m⇒Exp(1)/m for each fixed m, since P(βG_m>x)=e^−βm(⌊x/β⌋+1)→e^−mx. Hence jointly
    β D_i^{≤J}⇒ Σ_{m=1}^J (E^+_{i,m}−E^-_{i,m})/m=:L_{i,J},   (12)
with all E independent unit-rate exponential variables. The energy N_L of these finitely many marked geometric paired coordinates has EN_L=O_J(β^−1) and variance O_J(β^−2), so β^{3/2}(N_L−EN_L)→0 in L². This small-energy statement holds only for fixed J, which is all we use before the tail limit.

For the fermions put W=(√β T_1,√β T_2). Their means zero since signs balance within each m. Writing v_m=e^{βm}/(e^{βm}+1)^2,
    Var W_j=4q β Σ_m v_m → 4q∫_0^∞ e^x/(1+e^x)^2 dx=2q;
    Cov(W_1,W_2)=0.
Indeed for the ordered types (10,01,21,12), the coefficient vectors are (−1,−1,+1,+1) and (+1,−1,+1,−1); each sums to zero and their dot product is zero. The covariance of either W_j with EVERY energy sum including all these types equally is also exactly zero, since energy coefficient m is shared at each m and all types have same Bernoulli means/variances.

Set N_R=N−N_0−N_L. Jointly under the original law,
    (W, β^{3/2}(N_R−EN_R))⇒(Z_1,Z_2,Y),                  (13)
where centered normals Z_1,Z_2,Y independent, Var Z_i=2q, Var Y=2A−v_0. If q=0 use identically zero W. The variance of the energy removed by N_L is negligible on this scaling, and N_0 contributes v_0. The covariance computations above yield a diagonal asymptotic covariance. Cramer–Wold/Lyapunov applies independently over modes/colors: the energy third moments scaled β^{9/2} sum O(β^{1/2}) by §3; any fixed linear combination of W has third absolute summand moments bounded by Cβ^{3/2}Σ_m p_m=O(β^{1/2}), p_m=(e^{βm}+1)^−1 and color count fixed. The mixed combination follows by |a+b|³≤4(|a|³+|b|³). No higher moments of a conditioned partition have been assumed. The finite low occupations in (12) are independent of (13) because N_R includes no such occupation; they are also independent of N_0.

For bounded continuous f of the finite vector (βD_i^{≤J})_i and W, the actual conditional expectation is the exact numerator
    E[ f P(N_0=n−N_R−N_L)] /P(N=n).
Use the uniform neutral LLT (10) pointwise in the randomly determined remaining needed energy. In the numerator divide by β^{3/2}; error o(1) by bounded f. Its normal-density argument is
    β^{3/2}(n−N_R−N_L−EN_0)
       = β^{3/2}(n−EN) − β^{3/2}(N_R−EN_R)
                          − β^{3/2}(N_L−EN_L)
       ⇒ −Y.
The first deterministic term tends zero and the last tends zero in probability. By joint convergence (12)–(13) and bounded continuous normal density, the scaled numerator tends E f((L_{i,J}),Z_1,Z_2) × E φ_{v_0}(Y). Normal convolution gives E φ_{v_0}(Y)=φ_{2A}(0), the scaled denominator limit. Thus **under actual size conditioning** the finite-low-mode logistic approximants and the two Gaussian fermionic fluctuations converge jointly to the same independent limits as in the original law. This is a direct proof, not an assertion that conditioning on the mean always preserves statistics.

## 5. Infinite signed sums, exact limiting laws and all moments

In the independent law, by cancellation within each geometric pair,
    E|β(D_i−D_i^{≤J})|²
       = 2β² Σ_{m>J} e^{βm}/(e^{βm}−1)^2
       ≤2 Σ_{m>J} m^−2,                                  (14)
since e^x/(e^x−1)^2=(2sinh(x/2))^−2≤x^−2. The exact conditioning bound (11) applies to this squared nonnegative functional, uniformly n. Hence we may let J→∞ after the n limit in §4. The approximants L_{i,J} converge in L² to
    L_i=Σ_{m≥1}(E^+_{i,m}−E^-_{i,m})/m.
The series converges a.s. and in L² by independent centered summands and summable variances. Its characteristic function is the convergent product ∏_{m≥1}(1+t²/m²)^−1=πt/sinh(πt), Euler's sinh product. This is the standard logistic characteristic function: the difference of two independent standard Gumbels has logistic CDF by elementary integration, and its characteristic function Γ(1−it)Γ(1+it)=πt/sinh(πt); or Fourier transform its density 1/(4 cosh²(x/2)). It has mean zero, variance π²/3. Independent color pairs produce independent L_i. The convergence together with W established above is joint with all these independent limits. Multiplying √β T_i by √β gives βT_i→0 in probability; in (7) this proves (2) and (4), including the exact degeneracy when g=q=0.

For moment convergence, uniform exponential moments near zero suffice. We give them explicitly to exclude an uncontrolled conditional tail. For any |s|≤s_0<1 under independent law,
    log E exp(sβD_i)
        = Σ_m [F(β(m−s))+F(β(m+s))−2F(βm)],
    F(x)=−log(1−e^−x).
The central second difference is bounded by (sβ)² sup_{|u|≤|s|}F''(β(m+u)). Since F''(x)=e^x/(e^x−1)^2≤x^−2, its sum is ≤ s² Σ_m(m−s_0)^−2, independent of small β. Thus both signs and absolute exponential moments of βD_i are uniformly bounded. For W_j, use elementary Bernoulli centered mgf: if U Bernoulli(p), log E exp(a(U−p))≤ p(e^a−1−a)≤C p a² for bounded a of either sign, since log(1+x)≤x. With coefficients ±√β s and p_m as above, log E exp(s W_j)≤C_s β Σ p_m=O_s(1). Independent signs and color pairs cancel the uncentered sums exactly. The two W coordinates are not necessarily independent finitely, but Hölder (or the same bound for any linear combination) yields bounded joint absolute exponential moments near origin for the finite-dimensional vector of all βD_i and W_j. By (11) these bounds persist under N=n. Uniform integrability of every fixed mixed polynomial moment follows. The resulting convergence of moments proves (3): Var L_0=π²/3, Var Σ_i L_i=gπ²/3, and β²=A/n, so 4π²/(3A)=8/(B+F/2). The variance in (4) is 2q/β. This completes the theorem.

## 6. Exact source comparison and provisional priority

The source arXiv:2601.08369v1 §5.2 Eq.(5.1), p12, uses even-degree variable u and exponent m−1,m,m+1, precisely the half-degree specialization of (5). Replacing z by z/u to center the half-degree gives C_B(u;z) exactly when odd cohomology vanishes. Bringmann–Dousse Theorem 1.4 already provides the relevant uniform local coefficient formula (β_B/4)sech²(β_B m/2) p_B(n)(1+error) for |m|≤(6β_B)^−1 log n, and its remark explicitly states the Hilbert-scheme implication for plane blowups. This gives a prior-derived answer to the two examples of Choi–Kiem Remark5.3, not a new discovery for P² or P¹×P¹ and not a stronger local theorem in those examples. Our conditional proof independently reconstructs their global logistic limit as part of the complete all-projective-surface extension, and proves moment convergence from nonasymptotic domination.

The source remarks about nonnormality were correct. The novel scope, if independent priority confirms, is the positive-odd-cohomology extension and full joint Hodge theorem, including the two-scale non-Gaussian/Gaussian transition and explicit variance constants. Earlier Hodge equidistribution papers address arithmetic residues rather than this full limiting shape. The odd-degree issue is explicitly treated by positive Hodge product factors, not signed Euler characteristics or χ_y genus. Direct notation source Götsche LNM1572 Thm2.3.14 and Cheah/Göttsche–Soergel credited; product itself classical. No claim for noncompact surfaces or arbitrary higher-dimensional Hilbert schemes. No claim of a new Gumbel/logistic identity, colored crank theorem, or Choi–Kiem Conj5.2 solution.

Priority screen: direct conventional searches for compact-surface Betti logistic and Hodge joint shape found exact all-even Bringmann–Dousse prior above, Hodge residue equidistribution (2019), χ_y genera profile/inverse theta studies, and noncompact C² Gumbel references, but no matching all-odd-cohomology and joint Hodge secondary scale theorem. Indexed searches restricted to aiXiv, WRS, Left to Solve, certXiv, AI Proof Watch likewise no exact broad result; direct aiXiv:2611.03201 existing Conj5.2 solution explicitly excluded. Live current main repo searches exact source arXiv2601.08369, Hilbert scheme logistic, Göttsche Betti logistic found no overlapping theorem (one unrelated weak keyword hit). Provisional only. Two independent cold mathematical and source audits passed; novelty remains provisional. 
