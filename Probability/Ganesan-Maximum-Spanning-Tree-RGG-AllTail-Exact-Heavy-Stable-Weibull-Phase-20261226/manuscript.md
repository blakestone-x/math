# Exact weighted maximum-spanning-tree asymptotics in Bernoulli random geometric graphs

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical and source checks, [independent-audit.md](independent-audit.md) and [formal-audit.md](formal-audit.md). Frozen pre-status source SHA-256 936af354115ee72973a3bbc883d25e1a4113986a0c3c403f9b1f82d93df9a2b7. Internal audit completed, historical candidate wording below refers to pre-audit status. No external peer review or first-priority claim. See [priority screen](priority-screen.md).

Candidate December 26 2026. Primary source Ghurumuruhan Ganesan, *Maximum Spanning Trees of Random Geometric Graphs With Independent Edge Weights*, arXiv:2608.08529 (Aug 2026), §2 Eq(2.1)–(2.3), Theorem1 and examples Eq(2.7),(2.8), Theorem2. Source gives upper and lower order bounds, and L² ratios under additional restrictive parameters, for maximum-weight spanning tree of largest connected component of the Bernoulli random geometric graph in the unit square. Here we obtain exact limiting constants for regularly varying positive weights of index α>1, and exact second-order centered laws for genuine Weibull tails (including exponential), in the full source connectivity-scale regime of growing mean potential degree with sufficiently large logarithmic coefficient. We also prove exact maximum spanning forest laws whenever d_n→∞, without connectivity. General dimension, bounded measurable density and any fixed norm ball allowed; radius may shrink or converge to a positive constant, with different explicit branching constants. Source does not literally pose a named conjecture here, so this is a sharp substantial extension, not count of a newly resolved named problem.

Prior: Kruskal and its component-count layer cake, Cayley/Borel tree enumeration and sparse ER branching component law classical (Frieze 1985 minimum spanning tree, Cooper–Frieze–Ince–Janson–Spencer 2016 finite corrections). BJR inhomogeneous branching and Bollobás–Borgs–Chayes–Riordan *Percolation on dense graph sequences*, arXiv:math/0701346, credit finite-radius graphon mechanism; directly related primary Hladký–Viswanathan *Random minimum spanning tree and dense graph limits*, arXiv:2310.11705, Random Struct. Alg. DOI10.1002/rsa.70053 (2026), expresses **minimum** spanning-tree limit via multitype branching component integral. We use this classical mechanism for maxima and different tail scalings, not claiming novelty for kernel branching or layer cake. Our direct proof treats shrinking geometric radii (no fixed nonzero dense graphon), all source moment and edge-density regimes as stated, and supplies explicit heavy-tail series and Weibull second-order entropy/density correction. Conventional primary/title/source search found no equivalent exact maximal weighted RGG law; source ID2608.08529 search in live repo and LeftToSolve zero at selection and prior to freezing. Priority provisional. No external acceptance, engineering or empirical claim.

## 1. Model and results

Let dimension d≥1, S=[0,1]^d, iid X_i with bounded measurable probability density f, 0<ε1≤f≤ε2 almost everywhere. Fix centrally symmetric convex body K containing zero in interior, unit ball of a norm, volume v=|K|. For deterministic 0<r_n≤1, r_n→r∈[0,1], join i,j if X_j−X_i∈r_n int K and an independent Bernoulli(p_n) variable equals1 (0<p_n≤1); attach independent iid positive weights W_ij, independent also of positions and states. This is exactly the natural independent model of source in d=2 Euclidean K, with r_n<1; boundary distinction irrelevant by absolute-continuity. Put
  d_n=n r_n^d p_n→∞.
Let F_n be total weight of maximum spanning **forest** (one spanning tree of each component, isolated vertices contribute0), and τ_n maximum spanning tree weight of largest component (any predefined tie selection). Then 0≤τ_n≤F_n, equal on connectivity. The distribution of weights need not be continuous for regular tails, any tie maximum has same weight.

Define threshold graph H_n(t) with geometry r_n and independent edge retention q_n(t) such that n r_n^d q_n→t>0. Let C_n(t) count all its components. Let h_r(t) be the following deterministic limit of C_n(t)/n, whose proof is in §2. For r=0:
  h_0(t)=∫_S f(x) h(v f(x)t)dx,
where h(t)=E[1/T_t], with T_t total progeny of Poisson(t) Galton–Watson tree, 1/∞=0. Classical explicit
  h(t)=Σ_{k≥1} (k^{k−2}/k!) t^{k−1}e^{-kt}
      =q−t q²/2 where q=e^{-t(1−q)} is minimal root in [0,1].  (1)
Term k1 interpreted as e^-t. For r>0, h_r(t)=E[1/T_{r,t}], where root type distributed f(x)dx and type x has independent Poisson offspring process on S of intensity (t/r^d) 1_{y−x∈rK} f(y)dy. An explicit finite-tree integral for each progeny probability is given below, so no ambiguity about kernel normalization. All kernels considered symmetric in positions, total progeny may infinite. h_r between0 and1, 1−h_r(t)≤Ct, h_r(t)≤C/t with constants depending only f,K,d and r≤1; these also follow directly from graph component/degree bounds.

**Heavy-tail theorem.** Suppose P(W>x)=x^-α ℓ(x) regularly varying, α>1, ℓ slowly varying, and take b_n satisfying d_n P(W>b_n)→1. Then
  F_n/(n b_n) → C_r(α):=∫₀∞ [1−h_r(s^-α)]ds               (2)
in L^p for each fixed 1≤p<α. Under the source-style connectivity condition d_n≥M log n for sufficiently large M, the same holds with τ_n instead of F_n. Consequently exact order constant and expectation, and L² ratio for every α>2 throughout source growing-degree regime. When r=0,
  C_0(α)=v^{1/α} [∫_S f(x)^{1+1/α}dx] C_α,
  C_α=Γ(1−p0)−p0 Σ_{k=2}∞ k^{p0−1} Γ(k−1−p0)/k!,
  p0=1/α.                                                   (3)
In particular C_α positive finite and computable, absolutely convergent series (O(k^-3) terms). Uniform planar f=1 gives v=π. For r>0 the exact kernel integral (2) applies, no formula asserting f-power only in that regime.

**Weibull theorem.** Suppose exact tail P(W>w)=exp(−c w^α), w≥0, c,α>0. Set L_n=log d_n, b_n=(L_n/c)^{1/α}, a_n=b_n/(α L_n). Then
  (F_n/n−b_n)/a_n →
  C_r^*=∫_0∞[1−h_r(e^-x)]dx−∫_{−∞}^0 h_r(e^-x)dx          (4)
in L^p for every finite p≥1; same for τ_n under d_n≥M log n (large fixed M). In particular exact leading coefficient 1 on this scale and exact nontrivial second order; at r=0,
  C_0^*=γ_E+ζ(2)−2+log v+∫_S f(x) log f(x)dx.             (5)
For exponential rate c (α=1), this is c τ_n/n−log d_n→constant when connected. Here γ_E Euler's constant, not a model parameter. Exact Weibull shape assumed, not merely two-sided exponential comparability of source. General bounded-away-zero shifted Weibull immediately adds that shift to b_n, with O(1/n) forest-component correction not automatically negligible for disconnected forest at the a_n scale; we make no shifted disconnected claim.

## 2. Exact component-density law: tree integral proof

Fix t∈(0,∞) and sequence q=q_n satisfying n r_n^d q→t. Then n r_n^d→∞ since d_n→∞, so q→0. Write m_r(x)=∫_{x+rK} f(y)dy with f extended by zero outside S. Uniform bounds m_r≤ε2 v r^d, and m_r(x)≥c0 r^d for x∈S, 0<r≤1: inscribe a small axis-aligned cube in K and use the boundary intersection of that cube with S, whose volume bounded below by fixed multiple r^d. Constants depend only K,d,ε1,ε2. Strict-open K versus closure measure equality.

Let root1 have component size k fixed. For each chosen set of k−1 other labels, conditional on their positions x_1,...,x_k, independent edge probabilities within set are q 1_{x_j−x_i∈r_n K}. Component must be connected internally and have no edges to outside vertices. Tree case: sum over all labeled spanning trees A on [k] of product q^{k−1} times geometry indicators for tree edges times non-tree absence product, which is 1+O_k(q) uniformly. Different tree components are disjoint events. Connected cyclic remainder upper bounded by sum over tree plus an additional edge, probability ≤C_k q^k times corresponding tree geometry indicators (if k=1,2 remainder zero). This follows since any connected cyclic graph contains a spanning tree and at least one separate edge. The integral of a tree's geometry indicators against ∏ f(x_i)dx is ≤(ε2 v r_n^d)^{k−1} by integrating leaf types successively. Therefore the cyclic contribution after multiplying by binom(n−1,k−1) is O_k(q)(n r_n^d q)^{k−1}=o(1). For k1 tree empty and same formulas with one label.

For a fresh external vertex location y, absence of all edges to the k selected vertices has probability after integrating y
 1−q Σ_i m_{r_n}(x_i)+O_k(q² r_n^d),
uniformly in their positions. Indeed expand ∏(1−q 1_{y∈ball_i}), pair and higher intersection masses at most ε2 v r_n^d. The conditional external vertices and their edges are independent, so raise to power n−k. Since n q² r_n^d=O(q)→0 and n(q r_n^d)²→0, this equals
 exp[−n q Σ_i m_{r_n}(x_i)+o(1)]
with uniform o(1) over positions. Combining, up to o(1) probability the root-component law of fixed size k is
  (n r_n^d q)^{k−1}/(k−1)! Σ_{labeled trees A} r_n^{-d(k−1)}
  ∫_{S^k} ∏ f(x_i) ∏_{ij∈A}1_{x_j−x_i∈r_nK}
         exp[−n q Σ_i m_{r_n}(x_i)] dx_1...dx_k.              (6)
Replacing binomial asymptotic justified by bounded normalized tree integrals.

### Shrinking r_n→0

Root the tree at label1, put x_1=x, set x_i=x+r_n u_i where u_i is sum along root-to-i path of independent integration vectors v_e∈K for edges. This triangular coordinate change has Jacobian r_n^{d(k−1)}, and all u_i bounded uniformly in the fixed finite tree since K bounded. Extend f by zero outside S. Translation continuity in L¹(R^d) gives f(x+r_nu_i)→f(x) in L¹(dx), uniformly in these bounded u_i (continuity at0 means uniform on sufficiently small shifts); hence products converge in L¹ over x and edge increment variables, since f bounded. Likewise
 m_{r_n}(x+r_nu_i)/r_n^d = ∫_K f(x+r_n(u_i+y))dy
 → v f(x)
in integrated L¹ uniformly in u_i, by translation continuity and Fubini. Therefore exponential factors converge in integrated L¹ (bounded continuous exponential, even Lipschitz on nonnegative values) to exp(−k t v f(x)). Entire normalized integrals tend v^{k−1} ∫_S f(x)^k exp(−k t v f(x))dx. With Cayley's k^{k−2} spanning trees, limit of root-size-k probability is
 p_k(t)=∫_S f(x) [e^{-kλ_x}(kλ_x)^{k−1}/k!] dx,
 λ_x=t v f(x),
the Poisson GW total-progeny Borel law, including mass at ∞ represented by missing finite sum (Borel formula standard or rooted tree enumeration). No continuity of f beyond bounded measurable used.

### Fixed r_n→r>0

In (6), n q→t/r^d, r_n^{-d(k−1)}→r^{-d(k−1)}, and indicators converge except null boundary sets (K convex full-dimensional has Lebesgue-null boundary). Marginal ball masses converge by dominated convergence for every x. Thus
 p_k(t)= (t/r^d)^{k−1}/(k−1)! Σ_{trees A}
  ∫_{S^k} ∏ f(x_i) ∏_{ij∈A}1_{x_j−x_i∈rK}
            exp[−(t/r^d)Σ_i m_r(x_i)] dx_1...dx_k.            (7)
This is the total-progeny probability of the described Poisson multitype branching process. To see combinatorial factor, expand offspring independent Poisson configurations per parent with 1/l! for l children and exponential of negative total mean, enumerate finite rooted trees with labels root1, remaining k−1 labels; each unlabeled ordered description reduces to the labeled-tree sum divided by (k−1)! (equivalently use independent uniform ordering of offspring and sum over labelings and their factorial cancellations). Each edge contributes intensity t/r^d times its child density and distance indicator; each vertex contributes no additional offspring exponential. Even without this interpretation, (7) is exact positive integral defining p_k and sum≤1 by finite-n law.

### Two-root concentration and component density

For roots1,2 and fixed k,l, same component case has probability≤(k−1)/(n−1) when size k by exchangeability, and zero unless k=l. For disjoint components, combinatorial choice of remaining labels is (n−2)!/[(n−k−l)!(k−1)!(l−1)!]. Internal tree/cyclic expansion as above; cross absence between components contributes product of at most kl factors (1−q indicator)=1+O(q) uniformly. External absence now uses k+l selected vertices, exponential of sum of their ball masses with uniform o(1); leading exponential factor splits across two chosen components. Hence normalized joint integral factors into product of the two tree integrals just evaluated, and cyclic remainders again o(1). No need spatial disjointness of near-root neighborhoods; only the actual label sets disjoint. Thus P(|C(root1)|=k, |C(root2)|=l)→p_k(t)p_l(t). This proves empirical fraction of vertices in size-k components tends p_k(t) in L² by exchangeability and boundedness.

Total component count divided by n equals n^-1 Σ_i 1/|C(i)|. Truncating to sizes≤B makes deterministic error≤1/(B+1); finite fractions converge in L², then B→∞. Therefore C_n/n→Σ p_k/k=h_r(t) in L² and all finite L^p by boundedness. This is the required exact finite-component law, without any giant-component connectivity assertion at threshold. It applies for every q_n with that fixed t limit, including all thresholds below.

For (1), Poisson GW total progeny generating function F(z)=z exp(t(F(z)−1)), z∈[0,1), minimal root, with F(1)=q. The Borel formula gives series. Also h(t)=∫₀¹ F(z) dz/z. Substitution z=F exp(t(1−F)) starts at0 and ends q, derivative dz/z=(1/F−t)dF nonnegative on branch (t q≤1). Thus h=q−t q²/2. In particular h=1−t/2 for t≤1. This is standard prior.

Uniform graph bounds used later: if threshold q, expected (n−C)/n≤min(1, E#edges/n)≤min(1,C n r_n^d q), since a forest size≤edges. Also 1/|C(i)|≤1/(1+deg i), and conditional on root x, degree Bin(n−1,q m_{r_n}(x)). Elementary binomial integral E[1/(1+Bin(n−1,z))]=(1−(1−z)^n)/(nz)≤1/(nz). Hence E(C/n)≤min(1,C/(n r_n^d q)). Valid also when q large, no branching approximation needed. Taking pointwise limits gives announced bounds for h_r(t).

## 3. Layer cake and heavy-tail result

For any weighted finite graph, choose descending greedy Kruskal forest (ties arbitrary): the number of selected edges with weight>w equals n−C(G_{>w}), since selected edges above threshold form a spanning forest of that threshold graph, by maximality/acyclicity. Summing weight integral gives exact
  F_n=∫₀∞ (n−C(G_{>w}))dw.                                  (8)
This holds even disconnected, and for positive continuous or discrete weights, threshold > ignores endpoints of no Lebesgue consequence. Threshold edge retention q_n(w)=p_n P(W>w), independent over edges and positions as model.

Choose b_n with d_n P(W>b_n)→1, exists for regularly varying tail by generalized inverse. At w=b_n s for s>0 fixed, n r_n^d q_n(w)→s^-α, so §2 gives
 (n−C(G_{>b_ns}))/n→1−h_r(s^-α)
in every finite L^p. The integral limit follows from Minkowski and dominated L^p convergence: integrand norm ≤1 near0, and since integrand in [0,1], its L^p norm≤(its expectation)^{1/p}≤[C d_n P(W>b_n s)]^{1/p}. Potter regular-variation bound for s≥1 uniformly large n gives ≤C s^{-(α−ε)/p}; choose ε>0 with α−ε>p. Deterministic limiting integrand also bounded by this envelope (or the inherited edge bound). Thus ||F_n/(n b_n)−C_r(α)||_p≤∫ ||random integrand−limit||_p→0. Constant finite positive (positive limiting probability of a two-node component or degree≥1 on an event of positive measure). All α>1 allowed for p≥1, all p<α.

For r0, Tonelli positive integrand and scaling s=(v f(x))^{1/α}u gives (3)'s first equality. To compute universal constant put p0=1/α∈(0,1), t=s^-α:
 C_α=p0∫₀∞ (1−h(t)) t^{-1−p0}dt.
Using (1) series, h(t)=e^-t+Σ_{k≥2} k^{k−2}/k! t^{k−1}e^{-kt}. The first integral of 1−e^-t equals Γ(1−p0)/p0 by integration by parts. The remaining nonnegative series integrates termwise by Tonelli, integrals Γ(k−1−p0)/k^{k−1−p0}; they are finite because sum≤1−e^-t. Thus explicit series (3), asymptotic k^-3 terms by Gamma ratio.

## 4. Weibull exact second-order constant

For tail exp(−c w^α), transform w=((L_n+x)/c)^{1/α}, x≥−L_n with L_n=log d_n. Then d_n P(W>w)=e^-x exactly. Let φ_n(x)=(1+x/L_n)^{1/α−1}; derivative dw/dx=a_n φ_n. Use (8) and subtract b_n/a_n=α L_n=∫_{−L_n}^0 φ_n(x)dx:
 (F_n/n−b_n)/a_n
 =∫_0∞ [1−C(G_{>w(x)})/n] φ_n(x)dx
  −∫_{−L_n}^0 [C(G_{>w(x)})/n] φ_n(x)dx.                    (9)
For each fixed x, component-density §2 gives convergence of integrands in L^p to corresponding h_r(e^-x), φ_n→1. On x≥0, uniform edge bound L^p norm≤C e^-x/p and φ_n≤(1+x)^{max(1/α−1,0)} eventually L_n≥1, integrable. On [−L_n/2,0], φ_n uniformly bounded depending α, and uniform inverse-degree bound gives L^p norm of component fraction≤C e^{x/p}, integrable. On [−L_n,−L_n/2], L^p contribution ≤C e^{-L_n/(2p)} ∫_{−L_n}^0 φ_n(x)dx=C e^{-L_n/(2p)} α L_n→0; handles integrable derivative singularity when α>1 near lower endpoint. Minkowski and dominated convergence give (4) in every fixed finite L^p. No uniform approximation of branching law at diverging x used.

For r0 and fixed λ=v f(x)>0, the integrand difference for shifted argument h(λ e^-y) is the universal constant C* plus log λ: substitution u=y−log λ and compare step offsets in the centered integral (equivalently integrate from −L to∞ then subtract L, finite tails as above). Integrate against f to obtain log v+∫ f log f. The universal constant
 C*=∫_0∞(1−h(e^-x))dx−∫_{−∞}^0 h(e^-x)dx
    =lim_{ε↓0}[−log ε−∫_ε∞ h(t)dt/t].
For k1 term e^-t, ∫_ε∞ e^-t dt/t=−γ_E−log ε+o(1). For k≥2 use Tonelli positive series: total integral from0 equals Σ_{k≥2} (k^{k−2}/k!) Γ(k−1)/k^{k−1}=Σ_{k≥2}1/[k²(k−1)]=2−ζ(2) (partial fractions). This gives C*=γ_E+ζ(2)−2, proving (5).

## 5. Transfer from forest to exact source largest component

The complete graph on n vertices restricted to geography and independent state edges is connected with failure probability O(n^-A) for any prescribed fixed A>0 if M in d_n≥M log n sufficiently large depending only f,K,d,A. We give elementary argument (source uses analogous cell connectivity). Tile S by grid cubes side l=1/ceil(C_K/r_n), with C_K fixed so large that any two vertices in equal or face-adjacent cubes have distance strictly <r_n in given norm. Then l∼r_n uniformly and #cells≤C r_n^-d≤C n for d_n≥M log n and p≤1. Each cell occupancy mean ≥c n r_n^d, so simultaneous all occupancies ≥c' n r_n^d whp with failure ≤C n exp(−c n r_n^d) by binomial Chernoff (upper occupancy not needed). Conditional on positions, inside each cell graph ER(m,p_n), and disconnected probability bounded by sum over smaller separating cuts,
 Σ_{j=1}^{floor(m/2)} binom(m,j)(1−p_n)^{j(m−j)}
 ≤Σ_{j≥1} (n exp(−p_n m/2))^j
 ≤2 n exp(−c d_n)
for M large and all m lower bound. Union cells gives C n² exp(−c d_n). For every adjacent cube pair each potential cross edge geometric, probability none ≤exp(−p_n m m')≤exp(−c d_n n r_n^d)≤exp(−c' d_n); union adjacent pairs O(n). If all cell graphs connected and each adjacent pair joined, global connectedness. Hence polynomial failure exponent arbitrary by choosing fixed M sufficiently large.

On connected event τ_n=F_n. Heavy case F_n/(n b_n) converges L^p to constant, hence its pth powers uniformly integrable. Difference 0≤F−τ≤F1_disconnected, normalized L^p→0 by uniform integrability and failure probability→0. Weibull centered normalization: difference bounded by [(|F/n−b_n|/a_n)+(b_n/a_n)]1_disconnected; first term pth powers UI from L^p convergence (9); second deterministic α log d_n ≤α log n times failure exp, hence negligible in L^p for every fixed p and any fixed M ensuring some polynomial exponent A>0. Thus exact source τ_n laws. There is no assertion about τ_n at d_n→∞ below connectivity condition; only forest theorem unconditional.

## 6. Scope

All exact constants use source independent positive weights, Bernoulli state and locations. No unproved fixed-radius analog of homogeneous local degree: (7) gives correct multitype when r>0. Shrinking-r density formula valid for bounded measurable, no smoothness. For Weibull tail we do not claim arbitrary two-sided tail comparability yields same second order; exact exp(−c w^α) assumed. For regularly varying general α>1 L^p only p<α; no L² assertion if α≤2. No almost sure limit, fluctuations beyond exact LLN/centered L^p, no weights depending on geometry, no sparse graph below d_n→∞, no claim earlier Frieze/graphon mechanism new. This is substantial sharp extension of Ganesan order/variance bounds, not literal full named conjecture. Priority provisional pending independent audit.