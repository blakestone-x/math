# Bare marginal conductance speed monotonicity on Coxeter groups with amenable reflection centralizers

Internally audited broad affirmative subclass of Lyons–White Question 2.42. Complements [the all-Coxeter jointly invariant comparison](README.md) and [the explicit finite-factor electrical formula](Finite-Factor-Free-Products.md); here arbitrary marginal stochastic domination, and amenable reflection centralizers (not necessarily group amenability). An independent research lane also found an alternate per-wall-orbit variational/invariant-joining argument; we use the distinct finite-window Dirichlet proof, giving an explicit positive monotone class-current representation at every exponential horizon. No full arbitrary Coxeter or arbitrary finite graph fixed-time claim.

## Theorem
Let (W,S) be a finite-rank Coxeter system, with standard symmetric Cayley graph and word length d. Assume the centralizer C_W(s) is amenable for every s∈S, equivalently for one representative per conjugacy class meeting S. Give each edge a nonnegative finite random conductance, with left-invariant marginal law and finite mean total conductance at identity k=E Σ_s r(e,s)<∞. The variable-speed edge walk from e is conservative annealed almost surely and has expected speed v(r)=lim_{t→∞} E d(e,X_t)/t.

If r≤R edgewise almost surely under ANY coupling of two individually left-invariant marginal laws of these finite means, with no joint invariance assumption, then for every λ>0, independent exponential time T_λ of rate λ,
    E_r d(e,X_(T_λ)) ≤ E_R d(e,X_(T_λ)),
and v(r)≤v(R).
In addition the exponential average decomposes into one nonnegative monotone summand per generator conjugacy class (formula (5) below). In particular the comparison also holds for word metrics obtained by assigning fixed positive weights to wall conjugacy classes, via the same summands. Zero class weights give the analogous pseudometric and comparison. No regularity/independence/ergodicity/positive-lower-rate assumption.

Examples: every free product of finite Coxeter groups (reflection centralizer contained in conjugate finite factor; reduced-word normal form) and any Coxeter group faithfully realized by geometric reflections in the Euclidean or hyperbolic plane. In the latter, centralizer of a line reflection restricts to the isometry group of its fixed geodesic, with kernel at most two elements (identity and reflection); the isometry group of a line is abelian-by-finite, hence amenable, and subgroup/extensions of amenable groups remain amenable. Thus includes hyperbolic polygon reflection groups where W itself is nonamenable. Also covers finite reflection centralizers trivially. We do not classify all Coxeter systems having this condition, and do not claim comparison for nonamenable reflection centralizers under separate marginal laws.

## Source/priority

Russell Lyons and Graham White, Monotonicity for continuous-time random walks, Ann Probab51 (2023),1112–1138, DOI10.1214/22-AOP1615, published https://rdlyons.pages.iu.edu/pdf/major-pub.pdf p1128 Question2.42 asks whether expected speed increases for two ordered random fields with each law left-invariant. Source Theorem1.1 deterministic rates is prior. Precisely source Lemma2.1 and Corollary2.2 p1115–1116 identify reflection wall (edges swapped by left reflection), its halfspaces, proximity sign, and criterion x t x^-1=s for membership; Lemma2.5 describes finite orbits of wall stabilizer. These classical structural inputs are credited, not new. Brink (1996), Allcock arXiv1106.3822 reflection centralizer structure is prior; centralizer amenability is a sufficient hypothesis, not a claim all centralizers are amenable. Siyuan Li Hexagon2612.05099v1 Dec21 2026 answers adjacent deterministic concavity Question2.41, not the random-field comparison. Mester 2013 Invariant monotone coupling need not exist proves general obstruction to invariant joining under invariant marginals and stochastic order; this argument needs no such joining. Gantert–Müller–Popov–Vachkovskaia2012 arXiv1101.2769v2 Thm4.1 prior tree electrical speed formula in independent positive case, exact finite-factor note credits overlap. Classical finite Dirichlet/Rayleigh and Følner amenability averaging all prior; novel proposed application uses finite windows of one Coxeter wall and expected local currents to avoid any invariant coupling of the full fields.
Direct targeted current searches source2.42 + random rates/amenable reflection centralizers/wall conductance found original wall lemmas, Li deterministic and structural centralizer literature, no matching theorem. Live repo exact DOI22-AOP1615 and Coxeter random conductance zero before nearby freezes, broad source queries irrelevant. Direct Project Diderot current 325 papers exact Lyons White, random conductance, escape speed no match, Coxeter only unrelated friezes; indexed specialty queries no match. Priority provisional. Earlier exact finite-factor free product theorem uses block shunt formula and does not assert this centralizer condition. No duplicate new count for earlier tree subcase.

## 1. Single-law reversal and exponential distance

Work with one invariant marginal law μ first. Let gω be left-translated environment (gω)(x,y)=r_ω(g^-1x,g^-1y). For fixed ω the minimal symmetric kernel p_t^ω is substochastic and equivariant, using finite killed-domain approximations. For any nonnegative test F,
 E Σ_x p_t^ω(e,x)F(x^-1ω)=E F(ω) Σ_x p_t^ω(e,x)≤E F.
Change ω=xω' in each term, use p_t^{xω'}(e,x)=p_t^{ω'}(x^-1,e)=p_t^{ω'}(e,x^-1), and sum. Apply this to the total local rate along the alive process; stopped jump compensation and monotone convergence bound expected jump count up to t by kt. Explosion would mean infinitely many jumps by some finite t; hence conservative annealed a.s., and by countable invariant re-rootings from every vertex for almost every environment. Now row sums exactly one, environment seen from walker stationary, and (ω,X_t) and (X_t^-1ω,X_t^-1) have identical annealed joint law by the same change of variables for general test integrands.

Each nearest-neighbor step changes word distance by at most1. Compensation and endpoint reversal give
 M_r(t)=E|X_t|=∫_0^t B_r(u)du,
 B_r(u)=E Σ_{s∈S} r_ω(e,s) E_ω[d(s,X_u)−d(e,X_u)].
Indeed current x→xs increment d(e,xs)−d(e,x) equals d(x^-1,s)−d(x^-1,e) by left invariance. Rates current environment are r_{x^-1ω}(e,s); reverse endpoint identity yields B. |B|≤k, M≤kt; stationary increments and triangle inequality yield M(t+h)≤M(t)+M(h), so continuous Fekete lim M(t)/t exists. The almost-sure speed and L1 convergence can also be obtained by stationary subadditivity and integrable unit jump counts as in previous companion, but expected limit suffices.
Fubini:
   λ E|X_(T_λ)| = E Σ_s r_ω(e,s) E_ω[d(s,X_(T_λ))−d(e,X_(T_λ))].    (1)
Further λ E|X_(T_λ)|→v(r) as λ↓0 by dominated convergence of λ²∫_0∞e^-λt M(t)dt after t=x/λ.

## 2. Coxeter walls and current identity

By the source's Lemma2.1/Cor2.2, wall M_s of generator reflection s consists exactly of the unordered edges {x,xt} with t∈S and x t x^-1=s. Deleting wall edges separates the two halfspaces, with adjacent endpoints e,s on opposite sides. Choose wall indicator χ_s=1 on the side of s, 0 on side of e. Then for every vertex z, d(s,z)−d(e,z)=1−2χ_s(z): proximity side convention and adjacent distance difference ±1. Left multiplication by s swaps both halfspaces.

For a fixed environment from full-measure nonexplosive set, put
 f_s^ω(z)=P_z^ω(X_(T_λ) on χ_s=1 side).
It is bounded in [0,1] and solves λ(f−χ_s)+L_ω f=0 locally by first-step decomposition. For a crossing edge e'={x_-,x_+}, χ_s endpoints 0 and1 respectively, define signed wall current
 J_s^ω(e')=r_ω(e')[ f_s^ω(x_+)−f_s^ω(x_-) ].
It may have either sign for one sample edge; absolute value≤r(e'). In (1), the s summand equals E r(e,s)(1−2f_s^ω(e)). Marginal invariance under s means E r(e,s) f_s^ω(e)=E r(e,s)(1−f_s^ω(s)), since s swaps sides and fixes this unordered edge. Therefore this summand is exactly E J_s^ω({e,s}). Thus
   λ E|X_(T_λ)| = Σ_{s∈S} E J_s^ω({e,s}).                    (2)
For a wall class-weighted distance with weights constant under left translation, only this one wall changes crossing count under a generator step, and (1),(2) have an extra corresponding generator class weight. Classical word-length wall theorem (each geodesic crosses each wall at most once) also verifies proximity relation and weights identity.

## 3. Finite Følner wall windows

Fix a single conjugacy class T⊆S of generators and representative s∈T. For each t∈T choose g_t with g_t t g_t^-1=s. Write H=C_W(s). Every type-t edge in wall M_s is exactly
    e_{h,t} = { h g_t, h g_t t }, h∈H.
Equality of these unordered edges for the same t occurs iff h differs on the right by 1 or s, because g_t t=s g_t; for different t the edge labels differ. Since s is central of order2 in H, Q=H/<s> is a group, and the correspondence (h barred,t)↦e_{h,t} is a bijection between Q×T and all wall edges. H acts by left translation on these labels; s flips every wall edge but fixes it unordered. This also proves the required finite orbit count irrespective of source Lemma2.5.

H amenable implies Q amenable; choose a right Følner sequence of nonempty finite sets F_j⊆Q, i.e. |F_j k ΔF_j|/|F_j|→0 for each k∈Q. Q countable, no further hypothesis needed, finite Q may take its whole set. Window W_j consists of all e_{h,t} with h barred∈F_j, t∈T. Fix integer R≥1. There is a finite set K_R⊆Q with the following property: for any h∈Q and type t, every wall edge with an endpoint at graph distance≤R+1 from some endpoint of e_{h,t} has label (h k,t') for some k∈K_R. To see this take h=identity and union over finitely many rep edges; finite-rank Cayley graph is locally finite, so only finitely many such edges. General h by isometry; ambiguity h or hs only flips endpoints and leaves crossing labels unchanged. Consequently if h K_R⊆F_j then every such nearby crossing edge is included in W_j. Call h R-good. By a union bound the proportion of non-good h in F_j tends zero for each fixed R by right Følner (|{h∈F_j:hk∉F_j}|≤|F_j k ΔF_j|). This is the only use of amenable centralizer.

Marginal invariance under every h in H implies expected current on e_{h,t} equals expected current on e_{1,t}; h either preserves χ_s or swaps it, but simultaneously swaps the orientation so the scalar J is unchanged under corresponding environment translation. The same holds for expected rate-weighted exit-before-kill error from any fixed graph-radius neighborhood of endpoints. Also marginal invariance under g_t maps root wall M_t to M_s and root edge {e,t} to e_{1,t}; current orientation scalar unchanged even if chosen indicator flips. Thus
    I_T(μ):=Σ_{t∈T} E J_t^ω({e,t}) = Σ_{t∈T} E J_s^ω(e_{1,t}).     (3)
The original group need not be amenable; these transformations use one marginal only, never the joint coupling.

## 4. Finite Dirichlet experiment, exact energy identity

Fix j,R and ambient wall indicator χ=χ_s. Define truncated conductances \hat r by setting only crossing edges in M_s\W_j to zero, leaving all others unchanged. Let D_{j,R} be the union of graph-radius R+1 balls around endpoints of all included edges; finite. Optimize over real functions u on this finite domain with prescribed values u=χ on its complement. Cost
 E_{j,R}(r) = min_u {Σ_{edges having at least one endpoint in D} \hat r_e (u_x−u_y)^2
                         + λ Σ_{x∈D} (u_x−χ_x)^2}.              (4)
No infinite optimization or nonexplosion of truncated full network is needed, and finite domain fixed independently of rates. Trial u=χ gives finite cost; λ>0 gives strict coercivity and unique minimizer. Clamping to [0,1] reduces every squared edge difference and potential deviation, so minimizer lies there. Local first variation at every interior-domain vertex yields λ(u−χ)+L_{\hat r}u=0 (outside u=χ fixed).

Take variation u−χ, which vanishes outside D. Orthogonality gives
Σ_e \hat r Du·D(u−χ)+λΣ_D (u−χ)^2=0.
Subtract from the minimizing cost to obtain exactly
 E_{j,R}(r)=Σ_e \hat r Du·Dχ
           =Σ_{e∈W_j} r_e[u(x_+)−u(x_−)].
All retained crossing edges have endpoints in D, Dχ nonzero only there. Thus the cost is the sum of the truncated signed wall currents, even though each term can have either sign. This equality is finite and exact. Cost is nonnegative and ≤Σ_{e∈W_j}r_e by trial. Most importantly if r≤R_field edgewise, then for the same χ,W_j,D,λ every trial cost increases, hence minimized cost increases pointwise. This is elementary finite Dirichlet/Rayleigh monotonicity, independent of invariance. Measurability follows from finite strictly convex linear solve (or inf over rational trial coordinates).

## 5. Expected limit of window costs

For a crossing edge e=e_{h,t} with h R-good, both endpoints lie in the finite set of vertices at distance≤R from either of its endpoints (call this N_R(e)); N_R⊂D. Every edge incident with N_R has its conductance unchanged by truncation: if crossing, it belongs to W_j by good condition, otherwise unchanged by definition. Thus both minimizer u and full f_s^ω satisfy the SAME killed harmonic equation on N_R, with values in [0,1]. For x an endpoint, let τ_R be first exit of original variable-speed walk from N_R. First-step/finite-domain stopped Markov identity yields
 v(x)=E_x^ω[∫_0^{τ_R} λ e^-λt χ(X_t)dt + e^-λ τ_R v(X_(τ_R))]
for either v=u (outside D fixed) or v=f_s^ω, with discount term0 if τ_R=∞. One way to establish for u is apply discounted Dynkin formula up to τ_R∧n then n→∞, all functions and rates on finite N_R bounded for this fixed ω, and discount controls remainder. For f it follows directly from Exp memorylessness. Consequently |u(x)−f_s^ω(x)|≤E_x^ω e^-λτ_R=P_x^ω(τ_R<T_λ).
Hence the absolute error for each good edge between truncated current and full current is≤r(e)[P_{x_-}(τ_R<T_λ)+P_{x_+}(τ_R<T_λ)]. Under invariance of one marginal, for each fixed type t this has expectation equal to a number ε_{μ,t}(R) computed on representative e_{1,t}. As R→∞, original nonexplosion, finite T_λ and locally finite graph imply path visits finitely many vertices before killing, so exit probability tends zero a.s.; bounded by one and integrable r(e_{1,t}), DCT gives ε_{μ,t}(R)→0. For non-good edges, both currents in [-r_e,r_e], absolute error≤2r_e, with E rate fixed by type.
Divide expected sum in (4)'s current identity by |F_j| (NOT number |T||F_j| of edges). Using (3), marginal invariance and negligible fraction of non-good labels for fixed R gives the rigorous double-limit estimate
 limsup_{j→∞} | E_μ E_{j,R}(r)/|F_j| − I_T(μ) |
       ≤ Σ_{t∈T} ε_{μ,t}(R) →0 as R→∞.                     (5)
Here the finite domain may depend on both j,R; the estimate does not assume inner limit exists. In particular I_T(μ)≥0 by nonnegative finite costs and sending R→∞.

For any coupling of two separately invariant laws μ≤ν with edgewise ordered fields, pointwise finite cost monotonicity gives E_μ E_{j,R}(r)≤E_ν E_{j,R}(R_field). Apply (5) separately, use liminf/limsup as j→∞ and then R→∞; obtain I_T(μ)≤I_T(ν). This comparison never re-roots the coupling and does not demand a stationary joining. Sum over the finitely many conjugacy classes T partitioning S and use (2), proving exponential-time comparison and nonnegative class contributions. Abel limit proves speed inequality. Nonnegative class weights can be carried through the finite sum, proving the weighted distance extension as well (its M(t)≤constant×kt and stationary subadditivity same).
The proof treats only finitely many representative reflections at a time, each with countably many crossing edges exhausted via finite windows. It requires no simultaneous invariant joining across walls, no finite rank stabilizer presentation, and no uncountable intersection. The geometric Coxeter group and generator set are fixed, even with zero conductances. No assertion for reflection centralizers which are nonamenable. Independent cold mathematical/source review and separate reconstruction of the finite Dirichlet window and Følner limiting argument passed; a complementary reviewer independently developed an alternate per-orbit argument and disclosed that overlap. External review and priority remain provisional.