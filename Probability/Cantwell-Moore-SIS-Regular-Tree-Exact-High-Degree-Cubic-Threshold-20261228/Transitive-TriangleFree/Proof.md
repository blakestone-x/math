# Universal cubic contact-process threshold correction on spectrally sparse transitive graphs with few short cycles

Internally independently audited companion; both mathematical and source audits passed on the frozen proof. This extends the exact regular-tree coefficient and does not claim another named open-problem solve. No external publication, external acceptance, finite random-graph joint-degree limit or physical claims.

Dependency: exact16192B parent Cantwell-Moore-SIS-Regular-Tree-Equation34-Exact-HighDegree-Threshold-OneThird-Cubic-Correction-Susceptibility-Integrated-Wedge-Hierarchy-Review-20261228.md (same program). Cantwell–Moore arXiv2509.11706v2 Eq34 conjectures the cubic order but doubts coefficient1/4. Parent establishes exact 1/3 coefficient for actual weak critical on regular tree, with Mourrat–Valesin arXiv1405.0865 Thm1.2 giving finite uniform random-regular asymptotic extinction threshold q fixed, prior credited there. We now identify a general graph-class universality of coefficient under spectral and local-cycle constraints. Classical Aizenman–Jung, On the Critical Behavior at the Lower Phase Transition of the Contact Process, arXivmath/0603227 PDF https://arxiv.org/pdf/math/0603227, physical p6 Thm1.2 and Prop1.1 prove exact susceptibility/survival critical equivalence and subcritical exponential decay on *all transitive graphs*, no Cayley restriction; nearest-neighbor symmetric rates as here satisfy hypotheses. Swart arXiv1603.09142 for countable groups is earlier/later equivalent sharpness route for parent and Cayley special cases. Pemantle's tree first-order and infected-component drift prior credited. Direct prior searches high-degree transitive/nonamenable Cayley spectral radius/girth/contact process critical correction, specific cubic terms and source ID+registries gave first-order and local-survival results, no matching coefficient theorem. Internal exact ID empty indexed main8963b76 prior to parent, no independent prior packet identified. Priority provisional, not a new sharpness mechanism.

## Statement

Let G_q be a sequence indexed by unbounded integers q of infinite connected, simple, undirected vertex-transitive graphs of degree d=q+1, with no triangles. Let A=A_q act on ℓ²(V). Assume for a constant K independent of q
     ||A_q|| ≤ K sqrt(q).
For a vertex v let c_4(q),c_5(q) denote numbers of oriented simple cycles of length 4 and 5 starting at v (each undirected simple cycle through v counted twice), independent of v by transitivity. Let λ_c(q) be the global-survival critical infection rate of contact process with recovery1 starting from singleton. Then for all sufficiently large q,
     λ_c(q)=1/q+1/(3q³)+ O_K(q^-4 + c_4(q) q^-5 + c_5(q) q^-6).       (T)
In particular if c_4=o(q²), then λ_c=1/q+(1/3+o(1))q^-3, because c_5=O_K(q^{5/2}). If girth≥6 (no triangles, squares or pentagons), then sharp remainder O_K(q^-4); if girth≥5, O_K(q^-7/2); for triangle-free bipartite with c_4=O(q), sharp remainder O_K(q^-4). No restrictions on diameter, local global group presentation, edge-transitivity or local survival threshold. Spectral condition excludes amenable regular Cayley families of growing degree, and no finite graph adjacency norm analogue is claimed.

These conditions are nonvacuous beyond trees. For every fixed m≥4, take free product of r copies of finite cyclic group C_m with natural symmetric generating set consisting of each generator and inverse (degree d=2r, q=2r−1). Cayley graph is a tree-like assembly of m-cycles, with girth m, c_4=d if m=4 else0 and c_5=d if m=5 else0; for m≥4 bound ||A||≤2√d+2. Thus (T) gives exact O(q^-4) remainder for all such free-product families, including graphs with extensive four-cycles (but only O(q) per vertex). Mixed C2 factors may realize other degree parities if desired, not needed. More general graph classes can be certified by graph-local cycle counts and ℓ² spectral norms alone.

## 1. Sharpness, finite susceptibility, exact drift and threshold bracket

Use parent count notation N, k_z, E=P_1/2, T,H,C_3. Each function bounded by a degree-dependent constant times N (for path counts defined below likewise). P_2 now counts ordered length-two nonbacktracking paths with infected endpoints, counting each center separately even if endpoints have multiple common neighbors, so P_2=Σ_z(k_z)_2 exactly without unique geodesic assumption. T=Σ_z X_z(k_z)_2, H=P_2−T. Triangle-free ensures a two-edge nonbacktracking path is simple and endpoints distance2. Set P_3 to ordered length-three nonbacktracking paths whose endpoints infected, counting every path separately, not just distinct pairs of endpoints. Triangle-free ensures length-three nonbacktracking paths simple (any repeated vertex after three steps would be a triangle; repetitions at two steps forbidden). C_3=Σ_z(k_z)_3 as parent. Initially singleton all counts except N vanish.

On all graphs exact (parent Eq1,2) remains
     LN=(dλ−1)N−2λ E,
     LE=−2(1+λ)E+λd N+λ H,
     LF=b N−aλ H,
     F=N−aE, a=λ/(1+λ), b=(qλ−1)/(1+λ).
Indeed ∑sus k_z=dN−2E, and H count k_z(k_z−1) as before regardless common neighbors. E≤dN/2, so F≥(1−ad/2)N; in range λ≤2/q coefficient ≥1/(q+2)>0 (equality at λ=2/q in bound), and F≤N. For λ<1/q finite-time integration of LF≤bN with b<0 yields finite total ∫ EN and hence extinction, so λ_c≥1/q.

By direct Aizenman–Jung Thm1.2, λ_c equals supremum of finite susceptibility χ(λ)=∫EN, identifying upper invariant positive density via self-duality with global survival of singleton. Prop1.1 gives exponential mean decay strictly below, and their appendix A gives submultiplicativity n(s+t)≤n(s)n(t). Need χ↑∞ as λ↑λ_c when λ_c finite. This also follows elementary from finite-time continuity: in common Harris construction for rates λ in compact interval [0,L], dominate infection paths over fixed time by processes with all recovery ignored at rate L; reachable vertices and used arrow marks are almost surely finite on finite horizon, because total growth dominated by Yule rate dL per site. Include all arrows from reachable sites up to time horizon, finitely many a.s.; independent uniform thinning marks yield locally constant finite-time reachable infection configuration as λ_j→λ almost surely (no equality of threshold marks with fixed λ). Dominating finite-size random set integrable (all finite-horizon moments). Thus n(t;λ_j)→n(t;λ) at each fixed t and monotone. If χ(λ_c)<∞, choose some t_0 with n(t_0;λ_c)<1. Continuity gives same strict bound at some λ>λ_c, submultiplicativity and bounded finite-horizon n imply finite χ there, contradiction. Monotone convergence then χ(λ)↑∞ as λ↑λ_c. This argument uses no assumption of extinction at critical and no continuity of survival probability.

For λ<λ_c, all relevant counts vanish in mean as t→∞ and generator integrations legitimate as parent (for fixed q jump increments bounded for every local path/star count); overbar denotes integrated expectation, χ=Nbar finite. Exact identities same:
     qλ−1=λ² Hbar/χ−(1+λ)/χ,                                (1)
     P_1bar/χ=λd/(1+λ)+[λ/(1+λ)]Hbar/χ.                     (2)
We will get Hbar/χ≤C_K for λ≤2/q from spectral pair bound. Then λ_c≤2/q for large q: if λ=2/q strictly subcritical (also if λ_c=∞), (1) gives 1≤λ²C_K, contradiction. Equality λ_c=2/q is already acceptable upper bracket. Consequently λ_c finite and within [1/q,2/q] for large q. Once χ divergence and (1) applied λ↑λ_c, get λ_c=1/q+O_K(q^-3) already from uniform Hbar/χ. In particular λ_c q=1+O_K(q^-2).

## 2. Pair bounds without edge-transitivity; cycles quantified

Let D_j be nonbacktracking path adjacency counts for lengths j=1,2,3, endpoints given. On simple regular graph
  D_1=A, D_2=A²−d I, D_3=A³−(2d−1)A.
The last identity excludes walks with first two or last two edges reversed, each contributes dA, their intersection A. D_j symmetric, nonnegative entries, polynomials in A; on triangle-free graph diagonal zero for all three, and D2 support endpoints dist2. Norm bounds ||D_j||≤C_{K,j} q^{j/2} follow immediately from ||A|| K√q and d=q+1. For j3 graph girth≥6 ensures endpoint distance3 even if multiple paths, but we do not need this generally.

Use parent two-point u_xy=E X_x X_y for distinct pairs, u_xx=0, p_x=EX_x. Exact generator comparison u'≤(λA⊗I+λI⊗A−2I)u+S with S_vw=λ1_{v~w}(p_v+p_w), initial u=0. Same ℓ¹ finite-time Duhamel and Tonelli using D_j counts (including multiplicity) gives
 EP_j(t)≤2λ ∫_0^t n(s)e^{-2(t−s)} [D_j exp(2λ(t−s) A) A]_{oo} ds .                  (3)
Because graph vertex-transitive, row-sum over adjacent w of D_j exp(...)_{vw} independent of v, equal diagonal after right multiplication A. This needs vertex-transitivity only, not equality of individual adjacent entries. By Cauchy, for l≥0 the coefficient
   b_{j,l}=[D_j A^l A]_{oo}=Σ_{w~o}(D_j A^l)_{ow}
           ≤√d ||D_j A^l||₂≤C_{K,j} K^l q^{(j+l+1)/2}.
Nonnegative entry terms. For j=1,2, b_{j,l}=0 if l<j−1 by path endpoint distance. For λ≤2/q, for any m=j−1,
  2λ Σ_{l≥m} (2λu)^l/l! b_{j,l}
     ≤ C_K q^{(j−1)/2} Σ_{l≥m}(4K u/√q)^l/l!
     ≤ C'_K u^m exp(4K u/√q).
For q≥(4K)^2, multiplication e^-2u gives integrable C'_K u^m e^-u. Therefore integrated (3)
      P_1bar+P_2bar ≤ C_K χ.                                 (4)
This establishes earlier needed uniform H bound since 0≤H≤P2.

For j3, the same calculation for l≥2 gives uniform integrable C_K u² e^-u. Two exceptional low powers have exact cycle counts:
      b_{3,0}=[D_3 A]_{oo}=c_4(q),
      b_{3,1}=[D_3 A²]_{oo}=c_5(q).
For first identity use D3 nonbacktracking simple path and final edge to o; forms simple 4-cycle. For second ([D_3 A²]_{oo}=[A^5]_{oo}−(2d−1)[A³]_{oo}=[A^5]_{oo}), and on triangle-free simple graph every closed walk of length5 is a simple five-cycle: any repetition splits walk into shorter closed walks of lengths positive integers summing5, one odd of length1 or3; no loops/triangles, so impossible. This verifies exact oriented cycle conventions without endpoint uniqueness. Consequently integrate (3) including l0,l1 weights with e^-2u:
      P_3bar/χ ≤ C_K (1+c_4(q)/q+c_5(q)/q²).                 (5)
In particular by ([A^5]_{oo}=langle Aδ_o,A^3 Aδ_o\ranglele ||A||^3 ||Aδ_o||²=K³q^{3/2}d), c_5=O_K(q^{5/2}); similarly c4≤[A⁴]_{oo}≤||A||² d=O_K(q²). These bounds are unconditional under spectral hypothesis. No need for absolute return estimates or regular tree end orientation here.

## 3. Motif balances using path multiplicity

All parent identities/inequalities survive triangle-free graphs exactly with these path counts. Detail of potential differences:
- In LC_3, source w away from center z infects susceptible neighbor x, giving two distinct other infected neighbors y1,y2 of z. Path w−x−z−y1 nonbacktracking and simple since triangle-free (w=y1 would triangle). Now specified ordered path (w,x,z,y1), not just pair (w,y1), uniquely identifies x,z even if multiple paths between endpoints. Thus at most q choices y2, count ≤q P3 as in parent. Source center gives ≤d P2. Consequently
 C_3bar ≤ λ d P_2bar+λ q P_3bar ≤ C_K χ (1+c4/q+c5/q²).      (6)
- LP2 births from center: for each infected ordered adjacent (z,y) there are q choices x≠y, exclusions already infected x exactly T; external source w forms same simple path, counts ≤P3 without requiring graph distance3 or unique geodesic. Thus
 LP2=−2P2+2λ(qP1−T)+R2, 0≤R2≤2λP3.
- LT endpoint births same; center births from either infected endpoint are 2λH, from distinct third neighbor ≤λ C3. Thus
 LT=−3T+2λ(qP1−T)+RT, 0≤RT≤2λP3+2λH+λC3.
These are path-labeled counts of each orientation, recovery decrements exact additive over all motifs even when same edge/path endpoints shared. No hidden uniqueness of intermediate path assumption.

Define ε_q=1/q+c4/q²+c5/q³. Integrating and dividing by χ, (4)–(6) give
 P_2bar/χ=λq P_1bar/χ+O_K(ε_q),
 Tbar/χ=(2λq/3)P_1bar/χ+O_K(ε_q),
 Hbar/χ=(λq/3)P_1bar/χ+O_K(ε_q).
Equation(2) gives P_1bar/χ=λq+O_K(1/q), since Hbar/χ uniformly bounded and λ≤2/q. Therefore
     Hbar/χ=(λq)²/3+O_K(ε_q).
Let λ↑λ_c now within bracket; χ→∞. As noted from (1),(4), qλ_c=1+O_K(q^-2), and ε_q≥1/q. Thus (1) yields
     qλ_c−1=λ_c²[1/3+O_K(ε_q)].
Using λ_c²=q^-2+O_K(q^-4) establishes (T) with stated explicit error. If c4 not o(q²) formula gives only O(q^-3) uncertainty, no universal coefficient for dense squares claimed.

## 4. Explicit genuinely non-tree families

For fixed m≥4 and r≥2, group free product C_m^{*r}. Reduced syllable normal form is unique (standard elementary free-product fact); using natural symmetric generator pairs, no nonbacktracking relation of length<m: maximal consecutive same-factor steps cannot change sign without immediate backtracking, so every run of length<m nontrivial in factor; runs alternate factors and form nonempty reduced word. Every nonbacktracking relation of length exactly m must be single-run same-sign factor cycle, since otherwise every run shorter than m and nontrivial. This proves girth m and exactly r undirected m-cycles through each vertex, d=2r oriented, no other cycles of length≤m. For m=4 can there be 5-cycles? A length5 nonbacktracking relation would either all same signs in one factor (5 not multiple4) or some full 4-run plus at most1 other step (not identity), or all runs shorter4 (nonempty reduced). Thus c5=0 also for m4, or directly each C4 factor generator parity leads graph bipartite via group homomorphism factors→C2. For m>5 c4=c5=0.

Adjacency norm bound orient by syllable length. Each generator right multiplication increasing syllable length appends a new factor generator; each vertex has at most one neighbor of shorter syllable length, because only multiplying the unique inverse generator of its last syllable can remove that syllable (if last syllable itself non-generator, none). Number longer neighbors ≤d. Let U sum along length-increasing directed edges as a matrix, then U* reverse and ||U||≤√d: each longer vertex has unique shorter possible parent, and each parent has ≤d children, so parent-copy map norm≤√d by summing squares. Same-length edges only multiply by either generator in same last factor without deleting it, hence at most2 per vertex, symmetric S with ||S||≤2. Thus A=U+U*+S and ||A||≤2√d+2=O(√q). These infinite transitive examples have nonzero short cycle densities per vertex and genuinely aren't trees. For them c4 and c5 ≤d=O(q), so (T) has O(q^-4) remainder. This establishes structural universality beyond tree model without claiming arbitrary amenable lattices or locally convergent graphs.

End. Both cold mathematical/source audits passed; see Audit-A.md and Audit-B.md. No duplicate named count or external claim.