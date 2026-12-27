# Lam–Sen open question 3, second clause: linear disorder-variance lower bound for the averaged dimer count under every nondegenerate edge law

Candidate companion requiring independent mathematical and priority audits. No moment condition is needed for this variance theorem, and the proof includes discrete/atomic laws, not just continuous laws with an analytic support accumulation.

## 1. Exact source and theorem

Lam–Sen, *Central limit theorem in disordered Monomer-Dimer model*, Random Structures & Algorithms 66(1) (2025), e21256, DOI https://doi.org/10.1002/rsa.21256, actual final source https://onlinelibrary.wiley.com/doi/full/10.1002/rsa.21256 and latest arXiv https://arxiv.org/html/2208.02151v3 . Proposition1.5 proves linear disorder variance lower bound for Gibbs expected dimer number with iid standard Gaussian edge logweights and arbitrary iid vertex logweights. Section4 third bullet, second sentence asks extension to non-Gaussian edge weights. Prior Dey–Krishnan (arXiv2109.12716, Cor5.10 as credited in source) has such lower bound under a restricted bounded-weight small-fugacity condition b−2c<−log D; source Gaussian proof uses aggregate derivative and Gaussian variance inequality. We credit these ingredients, not a novel thermal variance bound or core model. Source direct and recent prior gates are recorded in the parent; no exact general variance theorem found, priority provisional.

Let G be any finite simple graph with maximum degree at most D and m=|E(G)|≥1. Edge logweights w_e iid from any fixed nondegenerate probability law μ on R; vertex logweights ν_v iid from any fixed real-valued law, independent of edges. For each matching M, its Gibbs weight is exp[Σ_{e∈M}w_e+Σ_{v unmatched}ν_v]; denote its Gibbs mean cardinality by A_G. Then:

**Theorem.** Var_disorder(A_G)≥c m with c>0 depending only on D and the two fixed laws. No finite moments required. In particular all finite-variance nondegenerate edge laws (including any nontrivial two-point law) and finite-second-moment vertex laws satisfy the previously conditional averaged-dimer CLT of the parent:
 Lam-Sen-Disordered-MonomerDimer-OpenQuestions1-3-AllBoundedDegree-Exact-FiniteSecondMoment-FreeEnergy-and-AveragedDimerCLT-ComplexFugacity-Localization-Review-20261228.md
 16872 UTF-8 bytes SHA256 aeeed0653e330871fde1890dbb50ec09cdc89f03c9568534fc7d5522cf27043c.
Thus the combination answers both clauses of source question3 and the source's separate question1 within its bounded-degree positive edge-density assumptions. This variance companion itself has no edge density or growth restriction.

## 2. Two uniform facts, including localized increments after conditioned bounded modifications

We summarize the parent analytic argument in the forms used here. Let F_G(h) be log partition function with common activity shift h to every edge logweight, so A_G=F'_G(0). For original real weights the complex monomer/edge probabilities at z=e^h are uniformly bounded for |Im h|≤θ0<π/2, by the exact vertex deletion recursion
R_v(H,z)=1/[1+Σ_{u∼v} z a_vu R_u(H−v,z)],  a_uv=e^{w_uv−ν_u−ν_v}.
For arg z=θ≥0, induction gives arg R in [−θ,0], |R|≤1; each denominator term z a R lies in [0,θ], so its ratio to the denominator is at most sec θ. Thus the edge occupancy ratio and monomer ratio are bounded uniformly, independent of all real weights. Cauchy's formula in h gives uniform bounds on their first and second derivatives at real h. In particular
|∂_{w_e} A_G|≤C                                     (U1)
for every finite G, every edge, and all real edge and vertex weights, with universal C. This yields a global real coordinatewise Lipschitz bound for changing edge weights, even if the disorder distributions have no moments.

For a fixed central edge e=uv, let B_e(R) denote the edge indices of the induced radius-R graph H around either endpoint, so e∈B_e(R) and |B_e(R)|≤M_R with M_R finite depending only on D,R. Take any deterministic values of all edge weights in B_e(R), all in one fixed bounded interval J. Take central replacement x,y∈J. Outside B_e(R) let the edge weights be independent with arbitrary laws dominated by a common vanishing tail envelope (this includes original μ and every mixture of restrictions to J). All vertex weights have their original iid law. Let Δ_e^{x,y} A denote A with central edge weight x minus A with central weight y, using otherwise identical weights. Then
E_outside,ν |Δ_e^{x,y} A_G − Δ_e^{x,y} A_H| ≤ C_J e^(−c_J R) |x−y|.     (U2)
The constants are independent of the chosen bounded assignments, graph and outside law in the specified envelope. Here the local A_H uses only the vertex weights internal to H.

Justification of (U2) is important for the change-of-measure proof. The exact source Lam–Sen Proposition2.1/Lemma2.3 assumes independent weights with shared vanishing tail envelope, not identically distributed weights: https://arxiv.org/html/2208.02151v3 §2. Its expected sup-central-value occupancy comparison (L) is therefore applicable under any such fixed bounded local assignment for the *other* edge coordinates, treating them as independent deterministic random variables. All vertex variables stay random, and all outside edge variables independent. A common tail envelope includes these deterministic bounded values by assigning envelope 1 below the bound; it may also include any uniform bounded real activity shift h. Lemma2.3 constants depend only on D and the envelope, not the number of assigned variables. At real h, integrate the central occupancy comparison between x,y to get
E |Δ_e^{x,y} F_G(h)−Δ_e^{x,y} F_H(h)|≤C e^(−cR)|x−y|,
uniformly for fixed small |h|. As in parent §3, analytic uniform second h-derivatives of the central occupancy yield deterministic finite-difference error
|Δ_e^{x,y} A_G−(Δ_e^{x,y} F_G(s)−Δ_e^{x,y} F_G(0))/s|≤C s|x−y|,
and same for H. Choose s proportional to e^(−cR/2). This proves (U2) uniformly. We do not condition the original law on a rare block and then multiply the unconditioned exponential error by reciprocal block probability; that would not work for exponential growth. Instead apply the actual independent tail-envelope lemma afresh to each bounded fixed configuration.

## 3. Deterministic global activity response averaged over vertex weights

Choose any two distinct finite support points a<b of μ. For every t∈[a,b], let Ā_G(t)=E_ν A_G when all edge logweights equal t (only vertices random). Then
Ā_G(b)−Ā_G(a)≥c_*(b−a)m,                    (3.1)
where c_*>0 depends on D, a,b and the vertex law. We supply an elementary proof of the same thermal positivity ingredient used by the source's Gaussian argument, now uniform over this fixed interval of deterministic edge weights.

The derivative in the common shift t is Gibbs Var(|M|). By bounded cardinality, finite graph differentiation passes inside vertex expectation without moment assumptions. For any chosen realization of effective edge weights ~w_e=t−ν_u−ν_v and any fixed K define E_K={e:|~w_e|≤K}. Partition E_K into at most 2D−1 matchings F_i using greedy edge coloring (or source's Vizing D+1). Conditional on matching M outside one such F, the admissible remaining F edges independently included with probabilities p_e=e^{~w_e}/(1+e^{~w_e}), since mutually disjoint. Total variance yields
Var_Gibbs(|M|) ≥ (1+e^K)^(−1) E_Gibbs|M∩F|
for each F. Taking maximum then average over the colors,
Var_Gibbs(|M|) ≥ C_{D,K} Σ_e 1_{|~w_e|≤K} Q_e.    (3.2)
For every e let Y_e be e and all edges incident to either endpoint. Take the event that all vertex logweights at endpoints of these edges lie in some fixed bounded interval [−K0,K0] of positive probability. Because there are uniformly boundedly many such vertices, iid marks give event probability ≥p0^{2D+2}>0. On this event, since t∈[a,b], all effective weights of Y_e lie in a bounded interval [−K,K], choosing K uniformly large. Conditional on a matching outside Y_e, both endpoints of e are free, so the single-edge choice e alone is always available with weight ≥e^(−K). The denominator over possible internal matchings is at most 2^{|Y_e|} exp(K |Y_e|), with |Y_e|≤2D−1. Thus Q_e≥c_{D,K}>0 on this event for arbitrary outside weights. Insert into (3.2) and average over vertex weights:
E_ν Var_Gibbs(|M|)≥c_* m, uniformly t∈[a,b]. Integrating proves (3.1). This proof is also valid for m=1, and if D=1 the colors reduction trivial. It does not depend on any sign of an individual edge derivative ∂_{w_e}A, which can be negative in general.

By (U1), if every edge logweight lies within η of a, then for every vertex environment A differs from the all-a value by at most Cηm; similarly for b. Choose sufficiently small η>0 so the disjoint intervals J_lo=[a−η,a+η], J_hi=[b−η,b+η] have positive μ mass (a,b are support points) and 2 Cη≤c_*(b−a)/2. Let μ_lo and μ_hi be the original μ conditioned on the respective intervals. Their support lies in a common fixed bounded interval J and they are absolutely continuous with respect to μ with bounded likelihood ratios. Define
g_G(w)=E_ν A_G(w,ν),   μ_t=(1−t)μ_lo+t μ_hi, 0≤t≤1,
B_G(t)=E_{μ_t^⊗m} g_G.
The preceding global shift and narrow interval comparison yield
B_G(1)−B_G(0)≥c_0 m,   c_0=c_*(b−a)/2>0.             (3.3)
There is no assertion that increasing individual edge weights always increases A. The comparison uses only the monotone common shift and uniform Lipschitz to two narrow intervals.

## 4. Local conditional projection and ANOVA energy bound

Under original product law μ^⊗m for edge vector W and independent copy W', write Δ_e g=g(W)−g(W^(e)), replacing one coordinate. For fixed R, define
d_e^R = E[Δ_e g | W_{B_e(R)}, W'_e].
This quantity is explicitly the difference of two conditional mean functions, integrating all other edge variables of g over original independent μ; vertex variables already integrated out. Use this explicit integral version for all relevant local assigned values, not an arbitrary version of conditional expectation. The function g is bounded between 0 and |V|/2 (indeed ≤m), so lies in L² on every finite graph.

The Hoeffding/ANOVA orthogonal expansion under independent coordinates writes
g=⁠Σ_{S⊂E} g_S(W_S),
with g_S centered in each coordinate of S, and sum of variance contributions of nonempty S equal to Var_μ(g). The conditional projection giving d_e^R retains precisely the difference components for e∈S⊂B_e(R): components with e∉S cancel; those with an unconditioned coordinate vanish by centering. For such S the difference g_S(W_S)−g_S(W_S with W_e replaced) has squared L2 norm 2||g_S||₂², because conditioning on the other S coordinates gives zero means for the two independent e copies. Different S contributions are orthogonal in the enlarged independent (W,W'_e) space, since an index in the symmetric difference is centered in just one factor. Hence
||d_e^R||₂² = 2 Σ_{S:e∈S⊂B_e(R)} ||g_S||₂².
Summing over e, each nonempty component S is counted at most |S|≤M_R when counted at all. Thus the exact bound
Σ_{e∈E} ||d_e^R||₂² ≤ 2 M_R Var_μ(g) ≤ 2 M_R Var_disorder(A_G).        (4.1)
The last inequality is variance decomposition under edge conditioning. This is a finite-product ANOVA argument, not the reverse Efron–Stein inequality (which would be false in general).

## 5. Change of measure on the local block and contradiction

For each finite graph, B_G(t) is a polynomial function of t (expanding the finite product of mixtures); differentiation yields the exact telescoping product-measure derivative
B_G'(t)=Σ_e E_{W_{−e}∼μ_t,,x∼μ_hi,,y∼μ_lo}
               [g_G(W_{−e},x)−g_G(W_{−e},y)].        (5.1)
All variables in this expectation independent; notation uses product μ_t across all other e indices. We compare each term to the corresponding evaluation of d_e^R on the local W_{B_e(R)\{e}}, central x and replacement y.

Given deterministic values of these local variables in J (including x,y), define the local increment mean
L_e(local,x,y)=E_ν[Δ_e^{x,y} A_H].
The expectation over vertices here does not require any outside-edge law, since H local. The explicit d_e^R is its counterpart using G and original μ on outside edges. By (U2),
|d_e^R(local,x,y)−L_e(local,x,y)|≤C e^(−cR)
uniformly in all these assignments, where |x−y| absorbed into bounded J. The conditional expected increment in (5.1) using G and μ_t on outside edges instead has the same bound relative to L_e, uniformly in t. This is exact because all other local edges are bounded deterministic, outside and vertex distributions have uniform tail envelope; conditional error is averaged over those random variables, not amplified by rare events. Therefore
|B_G'(t)| ≤ Σ_e E_modified |d_e^R| + C m e^(−cR),    (5.2)
where the modified law in the local expectations is μ_t on other B_e edges, μ_hi on central x, μ_lo on replacement y. Only these finitely many local variables have changed measure in the d_e^R expectation. Their product likelihood relative to original μ on W_{B_e(R)} and independent μ on W'_e is at most
K_R=[max(μ(J_lo)^−1,μ(J_hi)^−1)]^{M_R+1}
for fixed R, independent of m, t, G. By Cauchy–Schwarz (or a cruder L1 likelihood bound),
Σ_e E_modified |d_e^R| ≤ K_R Σ_e ||d_e^R||₂
 ≤ K_R sqrt(m · 2 M_R Var_disorder(A_G)),            (5.3)
using (4.1). Constants may grow very fast in R, but R is fixed before taking a sequence limit. Critically there is NO factor K_R in the exponential error term of (5.2), because that error was obtained under fixed bounded assignments using (U2) separately for each outside law.

Suppose the claimed linear variance bound were false. There would be a sequence of finite graphs (all same maximum degree bound D and same two fixed disorder laws) with m_j=|E(G_j)|≥1 and Var(A_Gj)/m_j→0. No assumption m_j→∞ needed. Divide (5.2)–(5.3) by m_j and take limsup j→∞ for a fixed R; the ANOVA term tends to zero and the other is ≤C e^(−cR), uniformly over t∈[0,1]. Hence
limsup_j |B_Gj(1)−B_Gj(0)|/m_j ≤ C e^(−cR)
by integrating the derivative (5.1). Then let R→∞, obtaining zero, contrary to (3.3) whose constant c0 is uniform across graphs. This proves existence of c>0 depending only on D and the fixed laws, with variance ≥c m for every graph as claimed.

The argument gives a nonexplicit but strictly positive c. If desired, a quantitative positive lower bound can be extracted: choose R once so C e^(−cR)≤c0/2 in (5.2), integrate and rearrange (5.3), giving Var(A_G)/m ≥ c0²/(8 K_R² M_R). Constants from source tail decay and chosen support intervals are law-dependent. No Gaussian integration by parts, density, derivative of the disorder law, or atomlessness is used.

## 6. Consequences and exact scope

With finite second moments, this variance lower bound removes the hypothesis of parent Theorem B for every nondegenerate edge law. Hence for every bounded-degree graph sequence with m≥δn, both disorder-standardized free energy and averaged dimer count converge to standard Gaussian with only finite second moments; fourth moments give a polynomial Kolmogorov rate for the averaged count. The variance theorem itself assumes independent iid edge and independent iid vertex laws as in source; degenerate edge law is excluded (deterministic all weights can give zero disorder variance). It is not an exact variance limit, and not a claim about the actual random matching cardinality or maximum-weight matching at zero temperature. No unbounded-degree, inhomogeneous adversarial edge-law, or nonproduct disorder theorem is asserted. Its ingredients are source real occupancy locality and thermal positivity, a bounded complex derivative transfer, standard ANOVA projection and the new local change-of-measure comparison. All prior credited and no external acceptance claimed.