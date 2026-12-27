# Exact cubic correction to the weak contact-process threshold on regular trees

Candidate for independent mathematical and priority review, 28 December 2026. We determine the coefficient of the high-degree threshold correction explicitly, not by a moment closure.

## 1. Statement, source, priority and scope

On the infinite (q+1)-regular tree T_q, let η_t be the contact process with recovery rate 1, infection rate λ per ordered neighbor edge, started from one infected root. Define λ_1(q)=inf{λ : P(η_t nonempty for all t)>0}, the LOWER or global-survival critical value, not the local-survival threshold. Then as integer q→∞,
   λ_1(q) = 1/q + 1/(3 q³) + O(q^-4).                                (T)
All constants in the remainder are absolute; no unspecified convergence of moment closures. In particular q³(λ_1(q)−1/q)→1/3.

Direct primary source George Cantwell and Cristopher Moore, Threshold and quasi-stationary distribution for the SIS model on networks, arXiv2509.11706v2, 1 May 2026, https://arxiv.org/abs/2509.11706 and https://arxiv.org/pdf/2509.11706 ; published Physical Review E 113 (2026) 064305, direct Cambridge repository https://www.repository.cam.ac.uk/items/b4c92f7b-7a01-42a9-8de8-b1cc641dea90 . Source Eq.(4) explicitly uses q+1 neighbors, recovery rate1 stated Fig.1 text, and §II.B.2 Eq.(33)–(34) PDF page index5/printed6 states SIS² pair approximation β_c^(2)=1/q+1/(4q³)+O(q^-4). It explicitly conjectures the correction order O(q^-3), and doubts coefficient 1/4. Our theorem proves exact positive order and coefficient 1/3 for the actual stochastic global-survival threshold, not the approximate SIS² auxiliary dynamics. On uniform random (q+1)-regular finite graphs with q fixed first and n→∞, Mourrat–Valesin, Phase transition of the contact process on random regular graphs, arXiv1405.0865 https://arxiv.org/pdf/1405.0865 Thm1.2 (q≥3), already prove that the all-infected extinction time is logarithmic below λ_1(q) and exponential above. Thus (T) gives the expansion of precisely this established asymptotic epidemic threshold in the source network class. Their prior theorem is credited, not a new finite-graph result; no simultaneous n,q limit, finite-n nonextinction, quasistationary density, local-survival threshold, or equality case claim.

Important earlier primary Pemantle, The contact process on trees (Ann. Probab.1992), https://arxiv.org/pdf/math/0404046 Thm2.2(i,ii), direct PDF page index6, proves 1/q≤λ_1(q)≤[sqrt(9+16/(q−1))−1]/[2(q+1)]<1/(q−1), with the upper bound differing at order q^-2. Proof uses infected counts/components (p7); Liggett 1985 p166 credited for lower 1/q. Our weighted infected-vertex/edge count is the exact generator form of this classical type of argument, not new as a generic mechanism. Determining the correction requires the uniform integrated pair and triple bounds below. Jan Swart, A simple proof of exponential decay of subcritical contact processes, arXiv1603.09142v2 https://arxiv.org/pdf/1603.09142 Theorem1 and (1.7),(1.8), PTRF170 (2018) 1–9; earlier Aizenman–Jung [AJ07] transitive graph sharpness credited by Swart. We use this theorem as a prior dependence to establish finite susceptibility and its divergence at λ_1, not as a new sharpness argument. Related Lalley–Su arXiv1502.07421 random regular supercritical cutoff, Fernley–Jacob arXiv2609.09972 different stationary spatial percolation thresholds, and Wu 1995 near-critical mean-field exponents (fixed q) are distinct.

Priority provisional. Direct current literature searches for exact source ID, author title, contact process high-degree regular-tree third-order correction, coefficient 1/3, and exact source ID + domains Hexagon/MathDB/AIProofWatch/LeftToSolve/certXiv/aiXiv and trureturing returned only source, first-order/contact approximation and nearby distinct results. No matching exact expansion located. Live internal GitHub search exact ID 2509.11706 empty, author/keyword and critical-coefficient broader searches at indexed main8963b766403a284d19082fed2a84445bbf0d8971 returned unrelated Cantwell–Moore random graph orders and Blath fast switching etc. No duplicate identified. Negative search not exhaustive, no external priority claim.

## 2. Counts and susceptibility

Fix q and λ<λ_1(q). All counts below are functions of the finite current infected set I. Let X_x=1_{x∈I}; N=Σ_x X_x; k_z=Σ_{x∼z} X_x. Write P_j=Σ_{(x,y):dist(x,y)=j} X_x X_y, ordered pairs. E=P_1/2 counts infected-infected undirected edges. Define ordered wedge counts
 P_2=Σ_z k_z(k_z−1),   T=Σ_z X_z k_z(k_z−1),
 H=P_2−T=Σ_z (1−X_z)k_z(k_z−1),
 C_3=Σ_z k_z(k_z−1)(k_z−2).
Tree unique intermediates ensure P_2 identity. T is the fully infected length-two path count, H a susceptible center with two ordered infected neighbors, C_3 counts ordered triples of distinct infected neighbors around any center, without restriction on center. All N,P_j,T,H,C_3 finite for finite I. They are bounded by degree-dependent constants times N (e.g. P_j≤(q+1)q^{j−1}N, C_3≤q(q−1)Σ_z k_z=(q+1)q(q−1)N). For singleton initial infection, N(0)=1 and all other counts vanish.

Let n(t)=E_{λ}N_t, χ=∫_0^∞n(t)dt; overbar denotes any analogous time-integrated expectation. These quantities finite: Swart sharpness gives n(t) exponential decay for λ<λ_1. The regular tree is Cayley graph of free product of q+1 copies of C2, hence Swart countable group, finite symmetric translation-invariant rates applies. Use fixed edge rate1, recovery δ=1/λ and time change to recovery1. His exponential growth rate r(δ) is continuous and nonincreasing, and negative precisely for δ>δ_c=1/λ_1 (Eq1.8 and Thm1). Thus r(δ)↑0 as δ↓δ_c, continuity and negative iff. In recovery1 normalization exponential growth rate r_λ=λr(1/λ)→0^- as λ↑λ_1. Additivity/contact process union from initial sites and transitivity give n(s+t)≤n(s)n(t), so r_λ=inf_{t>0} log n(t)/t (continuous subadditivity; or fix any t and consider integer multiples using already existing limit). Hence n(t)≥exp(r_λ t), giving χ≥1/|r_λ|→∞. No assertion about actual process at critical is needed. All counts above vanish in expectation as t→∞ by subcriticality. Their generator integrals are legitimate: jump rates at most (1+λ(q+1))N, each fixed-q finite-neighborhood count variation per jump bounded by fixed-q constant, domination by elementary continuous-time linear birth process gives finite moments on compact intervals, and localization/Dynkin followed by finite susceptibility and dominated integrals permits integration to infinity.

Use old Pemantle bounds 1/q≤λ_1≤1/(q−1), or elementary proof: below 1/q drift (3) below implies finite ∫N and extinction; for λ>1/(q−1) suppress reinfection and upward infection, and at root choose q of q+1 outward branches. Offspring number prior to a site's first recovery has mean q λ/(1+λ)>1 with iid reproduction families (fresh oriented disjoint subtree clocks), so supercritical Galton–Watson yields survival; infinite transmission chain cannot accumulate finite time by bounded rate nonexplosion. Thus λ_1 within [1/q,1/(q−1)]. For all large q and subcritical λ we may use λ≤2/q; near λ_1 choose λ∈[1/(2q),λ_1).

## 3. Exact two-count drift

Write L for contact process generator. Infection event at susceptible z adds one to N and k_z to E; recovery of infected z removes one from N and k_z from E. Therefore
 LN=((q+1)λ−1)N−2λ E,
 LE=−2E+λΣ_{z susceptible} k_z²
   =−2(1+λ)E+λ(q+1)N+λ H.                           (1)
Define a=λ/(1+λ), F=N−aE. Exact cancellation gives
 LF=b N−aλ H,  b=(qλ−1)/(1+λ).                       (2)
For all finite configurations on a tree E≤N, so F≥(1−a)N≥0, F≤N. For λ<1/q this also proves lower bound by finite-time Dynkin. In subcritical regime integrated (2), with F(0)=1 and E F(∞)=0, yields
     qλ−1 = λ² (Hbar/χ) − (1+λ)/χ.                    (3)
This is an exact susceptibility equation. Integrating (1) for P_1=2E gives
     P_1bar/χ=λ(q+1)/(1+λ)+[λ/(1+λ)] Hbar/χ.          (4)
To get coefficient in (3) we need Hbar/χ near λ_1. No factorization assumption.

## 4. Uniform bounded integrated pairs at distances 1,2,3

For every q sufficiently large and every λ≤2/q below λ_1,
     P_jbar ≤ C_j χ,  j=1,2,3,                         (5)
where constants are independent of q,λ. (Higher fixed j is similar but unnecessary.)

Here is a direct positive linear hierarchy proof avoiding any independence or branching approximation. Put p_x(t)=E X_x(t), u_xy(t)=E X_x(t)X_y(t) for x≠y and u_xx(t)=0 by extension. For x≠y exact evolution of u_xy gives −2u_xy plus births at x or y. At birth at x, writing Σ_{z∼x} X_z as k_x:
   λ E[(1−X_x)X_y k_x] ≤ λ Σ_{z∼x,z≠y} u_zy + λ 1_{x∼y}p_y.
The analogous term at y yields the entrywise component inequality
   u' ≤ (λA⊗I+λI⊗A−2I)u + S,
   S_xy=λ1_{x∼y}(p_x+p_y), S_xx=0,
where A adjacency of T_q. On diagonal u'_xx=0 and RHS nonnegative, so extension is valid. Initially u=0. On ℓ¹ of ordered pairs this is a bounded linear positive semigroup inequality, since A bounded ℓ¹ norm q+1, and actual u ℓ¹ on compact times by second moment of dominating linear birth process. More explicitly derivative terms have absolute sum bounded by degree-dependent multiples of E N², from the generator/dominated event counts, giving locally absolutely continuous ℓ¹ equation. Duhamel comparison therefore yields for all entries
 u_xy(t) ≤ ∫_0^t Σ_{v,w} K_{xv}(t−s)K_{yw}(t−s) S_vw(s) ds,
 K(v)=exp(v(λ A−I)).
This semigroup has nonnegative entries and is symmetric. Tonelli sum against the distance-j adjacency matrix D_j yields
 E P_j(t) ≤ ∫_0^t Σ_{v∼w} S_vw(s) [K(t−s) D_j K(t−s)]_{vw} ds
          =2λ(q+1)∫_0^t n(s) e^{-2(t−s)} [D_j e^{2λ(t−s)A}]_{vw} ds,           (6)
where last adjacent v,w fixed arbitrarily. Indeed D_j is polynomial in A and the adjacent entry constant by tree automorphism symmetry. All entries of K,D_j nonnegative; all sums/integrals legitimate ℓ¹ or Tonelli. For j=1,2,3,
 D_1=A,  D_2=A²−(q+1)I,  D_3=A D_2−q A;
each identity follows unique tree geodesics and counting one-step neighbors. The norm ||A||_{ℓ²→ℓ²}≤2√q: orient toward a fixed end so each vertex has one parent and q children, the parent-sum operator and adjoint both norm√q by direct computation of parent-copy ℓ² norm, A sum of them. Consequently ||D_j||₂≤c_j q^{j/2} uniformly q≥2. For an adjacent pair v,w and l≥0, all q+1 adjacent entries of row v of D_j A^l equal, so
   0≤(D_j A^l)_{vw} ≤ ||D_j A^l||₂/√(q+1)
                    ≤ c_j 2^l q^{(j+l−1)/2}.
Matrix acts on ℓ², adjacency-entry inequality is simply row norm over these q+1 positions. Moreover this entry vanishes for l<j−1, since existence of a vertex at distance j from v followed by l-step path to w would violate triangle inequality. Thus for u≥0 and λ≤2/q,
 [D_j e^{2λuA}]_{vw}
   ≤ c_j q^{(j−1)/2} Σ_{l≥j−1} (4λ√q u)^l/l!
   ≤ c'_j u^{j−1} exp(8u/√q).
Last estimate uses Σ_{l≥m}x^l/l!≤x^m e^x/m!, and q^{(j−1)/2}(8u/√q)^{j−1} cancels. For q≥64 the kernel with e^-2u is bounded by c'_j u^{j−1}e^-u, integrable uniformly. Also 2λ(q+1) bounded by5 for q≥4. Integrate (6) over t and Tonelli yields (5). No use of two independent actual contact processes; the linear comparison semigroup only bounds joint correlations and its adjacency geometry controls the errors uniformly.

## 5. Triple-center moments and exact leading wedge proportion

First show C_3bar≤Cχ uniformly. Write falling factorial (k)_m. Increasing k_z by one changes (k_z)_3 by 3(k_z)_2; decreasing by one gives −3(k_z−1)_2. Recoveries of any one of its k_z infected neighbors therefore contribute −3(k_z)_3; summing all centers gives −3C_3. Infection of a susceptible neighbor x of z is triggered by an infected neighbor w of x. If w=z, then there are at most q+1 candidate x for the center z and contribution to birth term at most 3λ(q+1)P_2. If w≠z, expand (k_z)_2 as ordered distinct infected neighbors y_1,y_2 of z, neither can be x since x susceptible. The path w−x−z−y_1 is simple of length3, so a specified ordered pair (w,y_1) at distance3 uniquely determines x,z; there are at most q choices for y_2. Thus total contribution ≤3λ q P_3. We obtain
    L C_3 ≤ −3C_3 +3λ(q+1)P_2+3λ q P_3.
Integration with zero boundary counts and (5) gives
    C_3bar ≤ λ(q+1)P_2bar+λ q P_3bar ≤ Cχ.             (7)

Now exact/inequality pair and triple balance. For ordered infected endpoints x,y with dist2 and unique center z, each of the two possible recoveries removes that pair at rate1. Birth at endpoint x when susceptible, y infected: infection by source w=z requires z,y infected; for each ordered infected (z,y) at distance1, there are q neighbors x≠y of z, and the already-infected x excluded are exactly T. Infection by w≠z has w,y at distance3, with x,z the uniquely determined interior vertices, at most P_3 possibilities. Symmetric y birth. Therefore pointwise generator
    LP_2=−2P_2+2λ(q P_1−T)+R_2,
             0≤R_2≤2λ P_3.                            (8)
This uses ordered P_1 and T; no factor-of-two convention ambiguity: each (x,z,y) oriented triple is counted once for x birth, once for y birth, and contributes exactly 2 when both endpoints die at their rates. 
For T, ordered infected length2 path, three recoveries each remove it. Endpoint creation when x susceptible, z,y infected: source z again qP_1−T choices per endpoint; source w≠z at most P_3. Center creation when z susceptible, both x,y infected: source x or y contributes 2λ H; any other infected neighbor w contributes at most λ C_3 (ordered x,y,w distinct) since center susceptibility can be dropped. Thus
    LT=−3T+2λ(qP_1−T)+R_T,
             0≤R_T≤2λ P_3+2λ H+λ C_3.                 (9)
All rates count each ordered path exactly, any simultaneous removals/creations of different paths simply additive. For example a recovery of z affects all oriented paths through z plus endpoint roles in others, sum over path incidences gives exact −3T.

Integrating (8),(9), using (5),(7), and T,H≤P_2:
   P_2bar/χ = λq (P_1bar/χ)+O(λ),
   Tbar/χ   = (2λq/3)(P_1bar/χ)+O(λ).                 (10)
The remainders are bounded by absolute constants times λ by uniform integrated estimates. Subtract:
   Hbar/χ = (λq/3)(P_1bar/χ)+O(λ).                    (11)
From (4) and bounded Hbar/χ,
   P_1bar/χ = λ(q+1)/(1+λ)+O(λ)=λq+O(1/q)
uniformly for λ≤2/q. Hence a slightly stronger subcritical identity
   Hbar/χ = (λq)²/3 + O(1/q).                         (12)
in that entire range, absolute uniform error. This is an integrated identity with controlled errors, not a stationary closure. In particular, as λ approaches λ_1(q) from below, known bracket gives λq=1+O(1/q), so Hbar/χ=1/3+O(1/q), uniformly near the boundary. No need for existence of limit of the ratio itself.

## 6. Critical expansion

Multiply integrated exact (3) by nothing further: it is already qλ−1=λ² Hbar/χ−(1+λ)/χ. Let λ↑λ_1(q) for each q; χ→∞ by Section2. Equation (12) bounds the ratio uniformly, so
  qλ_1−1 = λ_1² [1/3+O(1/q)].
This is an equality with uniform deterministic error (even if ratio subsequence not specified); alternatively exact (3) forces its limit once λ_1>0. Elementary bracket gives λ_1=1/q+O(q^-2), thus λ_1²=q^-2+O(q^-3). Consequently
  qλ_1−1 = 1/(3q²)+O(q^-3),
which is exactly (T). The coefficient 1/3 is strictly positive and differs from 1/4 in SIS² approximation, as authors suspected. This proof does not assume mean-field independence, an infinite degree interchange with graph size, or a hypothetical invariant product law. It combines classical contact-process sharpness with a controlled local hierarchy and tree ℓ² spectral cancellation.

End. Independent cold mathematical/source/priority audits required. No public edits, no outside contact, no external acceptance.
