# Typical simple-pattern occurrences in substitution-closed permutations: exact positive half-stable law with logarithmic normalization

Internally independently audited proof, 28 December 2026. The two cold mathematical and source audits are linked in README. Primary source Bassino, Bouvel, Féray, Gerin, Maazoun, Pierrot, *Universal limits of substitution-closed permutation classes*, arXiv:1706.08333v3 (10 Aug 2018), https://arxiv.org/pdf/1706.08333, JEMS publication https://ems.press/journals/jems/articles/17074 (2020). Section 1.6 physical p13 explicitly asks for a limiting distribution with appropriate normalization for nonseparable pattern densities in the standard regime (H1); Proposition 5.13 p46 and Corollary 5.15 p48 show all positive integer moments and rare macroscopic-density probability dominated by the same n^{-db(π)/2} order. Proposition 5.12 p45 gives exact first-moment asymptotic. These are prior, not claims here. This manuscript answers that distribution question for **every simple pattern of length k≥4 occurring in the class**, in every source standard substitution-closed class (including infinite simple label sets). It does not answer for arbitrary nonsimple nonseparable patterns; their multi-node occurrence count is a different object.

Direct prior gate: live math repo code search 1706.08333 returned empty on 27 Dec 2026, with no relevant exact source match; direct current searches source title, nonseparable occurrences limiting distribution, rare simple pattern and WRS / AIProofWatch / Hexagon terms surfaced original paper and its copies but no matching limit theorem. Known adjacent Cai–Devroye 2017 *A study of large fringe and non-fringe subtrees in conditional Galton–Watson trees*, arXiv:1602.03850, and recent Berzunza Ojeda et al. arXiv:2604.06012 *Large fringe trees for random trees with given vertex degrees*, give Poisson approximation for large fringe families; recent rare marked/declumping tree work also directly surfaced. We do not claim novelty for general fringe Poisson methods, product regular variation, or source generating series. The proof below is exact canonical-tree leaf surgery, not invocation of a growing-fringe theorem requiring vertex-size conditioning. Priority provisional, no external acceptance or public edits.

## 1. Model and result

Use the source's S-canonical tree encoding: arbitrary leaves; internal ± nodes have at least two children and cannot have a child with the same ± label; simple nodes are labeled by α∈S, a given set of simple permutations of length ≥4, and have |α| unconstrained child trees in their prescribed order. Size is number of leaves. T(z)=Σ_{j≥1} t_j z^j counts these trees, bijectively all permutations in the substitution closure <S>. Source Prop4.1 and Prop5.8 give
 U=z+Λ(U), T=U/(1−U),
 Λ(u)=u²/(1−u)+S(u/(1−u)), S(w)=Σ_{α∈S} w^{|α|}.
 Under source (H1), R_S>0 and lim_(r↑R_S) S'(r)>2/(1+R_S)²−1, there is a unique τ∈(0,R_S/(1+R_S)) with Λ'(τ)=1. Put
  ρ=τ−Λ(τ)>0, θ=T(ρ)=τ/(1−τ)<R_S,
  c= sqrt(2ρ/Λ''(τ))/(2√π(1−τ)²).
Then the source square-root expansion (25) and transfer theorem yield
  p_j:=t_jρ^j ∼ c j^{-3/2},  Σ_j p_j=θ,
and hence constants 0<c_0≤C_0<∞ with c_0 j^{-3/2}≤p_j≤C_0 j^{-3/2} for all j≥1. Positivity for every j follows from the increasing permutation. These weights p_j are not probabilities, and θ factors will be retained.

Fix a simple permutation π of size k≥4 with at least one occurrence in a label α∈S (equivalently π occurs in <S>, proved below). Let
  A_π=Σ_{α∈S} occ(π,α) θ^{|α|−k} ∈(0,∞),
  v_k=Leb_{k−1}{(u_1,…,u_{k−1})∈[0,1]^{k−1}: 0≤2−Σu_i≤1}.
This measure is in coordinates u_1,…,u_{k−1}, not surface measure on the hyperplane. It equals the density of the sum of k independent Uniform[0,1] variables at 2, explicitly
  v_k=(2^{k−1}−k)/(k−1)! >0.
Indeed the sum density is (k−1)!^{-1}Σ_{j=0}^{floor x} (−1)^j binom(k,j)(x−j)^{k−1}, by inclusion-exclusion of the simplex in the unit cube, and here x=2. For example v_4=2/3.

For σ_n uniform in <S>_n, define
  b_n=n²(log n)^{2(k−1)},   D_π=2 c^k v_k A_π/ρ.
Then
  occ(π,σ_n)/b_n ⇒ L_π,
  E exp(−sL_π)= exp(−D_π √π √s), s≥0.               (1)
In particular L_π is a strictly positive, nondegenerate positive 1/2-stable law. Its Lévy measure is (D_π/2)x^{-3/2}dx and density
 (D_π/2) x^{-3/2} exp(−π D_π²/(4x)), x>0.
For source normalized density occ/binom(n,k), the equivalent scaling is n^{k−2}(log n)^{-2(k−1)} times density ⇒ k! L_π. This is a typical-scale weak limit; the limit has infinite mean. Since db(π)=k−2, source Prop5.12 gives E occ of order n^{(k+2)/2}, strictly greater than b_n by polynomial factor for k≥4. There is no contradiction with its rare macroscopic moment results, and no normalized first-moment convergence. All integer moments of the limiting stable variable are infinite.

If π does not occur in any α∈S, it never occurs in <S>, so the count is identically zero. No separable or nonsimple pattern theorem is asserted.

## 2. Exact root occurrence count and replacement enumeration

In the tree, each occurrence of a simple π uses leaves in exactly k distinct children of its unique lowest common ancestor (LCA). Proof: there are at least two occupied children; within each occupied child the selected elements form a contiguous block in position among the selected leaves and a contiguous block of their ranks. If one child held between 2 and k−1 selected leaves, it would be a nontrivial proper interval of π, contradicting simplicity. Thus exactly one leaf per child. A ± parent cannot induce simple π since its occupied children form monotone order; the LCA must have a simple label α. Its k chosen child indices J induce π in α. Conversely all choices of one leaf from each such J produce π and have this LCA. Therefore exactly
  occ(π,σ)=Σ_{v simple node} W(v),
  W(v)=Σ_{J⊂[r], |J|=k, pat_J(α)=π} ∏_{i∈J} l_i,      (2)
where α labels v, r=|α|, and l_i are sizes of child trees. This also proves the stated criterion that π appears in the class iff it appears in some simple label.

For a family A of full fringe trees whose root is a simple label, write a_q=# members with q leaves, and w_q=a_qρ^q. Such a family may depend on n and other fixed cutoffs. Compress a marked full fringe to a leaf. This preserves all canonical rules, irrespective of parent label. Conversely inserting any simple-rooted tree into any leaf preserves the rules, even if the leaf is the whole skeleton. Hence the exact expected number of vertices whose fringe is in A, in uniform canonical tree of size m, is
  E X_A(T_m)=Σ_{q≤m}(m−q+1) t_{m−q+1} a_q/t_m
            = ρ^{-1} Σ_{q≤m} (m−q+1) p_{m−q+1} w_q/p_m.        (3)
For r ordered disjoint marked fringes (no marked vertex ancestral to another), collapse each to a distinct ordered leaf, skeleton size m'=m−Σ_i q_i+r. The exact expected ordered count for prescribed mark families A_1,…,A_r is
  Σ_{q_1,…,q_r;m'≥r} (m')_r t_{m'}∏_i a_{i,q_i}/t_m
   =ρ^{-r}Σ (m')_r p_{m'}/p_m ∏_i w_{i,q_i}.         (4)
This is a bijection (order the marked leaves, then attach the prescribed ordered fringe trees). No conditioned GW approximation or independence of nearby nodes is assumed. When each q_i=o(m) uniformly and r fixed, (m')_r p_{m'}/p_m=m^r(1+o(1)) uniformly by coefficient asymptotic. Thus (4) factorizes to leading order. Overlaps will be removed below rather than ignored.

## 3. Uniform root-tail bounds, including macroscopic fringes and unbounded labels

Put L(y)=1+log(2+y), y≥0. For any fixed j≥1, the unnormalized product-tail sum for j child leaf sizes satisfies
  Σ_{l_1…l_j>y} ∏_{i=1}^j p_{l_i}
     ≤ C_j y^{-1/2} L(y)^{j−1}, y≥1.                 (5)
Also for 0<y<1 the same bound holds after enlarging C_j since the full mass is θ^j. Elementary proof for y≥1: p_l≤C l^{-3/2}; integrate each over [l,l+1] with comparable density, where product of continuous x_i≥product l_i. Then change x_i=e^{z_i}, z_i≥0. The integral over Σz_i>log y equals 1/(j−1)!∫_{log y}∞ e^{-u/2}u^{j−1}du, giving (5). The same proof covers ≥ rather than > up to constants.

Mark A(y) of simple-rooted trees with W>y, where W given by (2). Let w_q(y) be its Boltzmann coefficient. For a label α of size r≥k, there are ≤r^k possible J. W>y implies some product_J>y/r^k. Union bound (5), all other children summed freely, yields
 Σ_q w_q(y) ≤ C y^-1/2 L(y)^{k−1}.                 (6)
Indeed factor θ^{r−k}, multiplied by polynomial r^{3k/2}, then summed over α. Since θ<R_S, all polynomial moments of the label-count series at θ converge. Constants depend on S,k. Same bound for only labels of arity r>M, with constant C_M→0, by restricting this convergent sum. The same conclusion below for size-specific bounds.

We need stronger bound near q=m in (3). For each fixed α,J and child sizes summing to q, choose an index h attaining maximal size, so l_h≥q/r; overcount up to r choices. Once the other r−1 sizes are specified, l_h is uniquely determined and p_{l_h}≤C r^{3/2} q^-3/2. If h∈J, then product of other k−1 selected children > y/(r^k q), since l_h≤q. Sum them via (5) with j=k−1, and sum all remaining children freely. This gives ≤C r^{(k+3)/2} θ^{r−k} y^-1/2 q^-1 L(y)^{k−2}, up to the choice of h,J (enlarge polynomial in r); for y/(r^k q)<1 use the same all-mass extension of (5). If h∉J, sum all k selected sizes using (5) at y/r^k, leaving θ^{r−k−1}, giving ≤C r^{(k+3)/2} θ^{r−k−1} y^-1/2 q^-3/2 L(y)^{k−1}, again up to polynomial prefactor. If r=k the unselected case absent. Summation over h,J,α gives the uniform bound
 w_q(y)≤ C y^-1/2 [q^-1 L(y)^{k−2}+q^-3/2 L(y)^{k−1}], y>0.     (7)
This computation is an upper bound because the constraint on the maximal child's size and the exact sum is dropped in summing others, not because of any independence in the conditioned tree.

Apply (3) and c_0,C_0 coefficient bounds. Terms q≤m/2 have multiplicative factor (m−q+1)p_{m−q+1}/p_m≤Cm, hence total ≤Cm y^-1/2 L(y)^{k−1}. Terms q>m/2 have factor ≤C m^{3/2}(m−q+1)^-1/2 and q^-1≤2/m, q^-3/2≤C/m^{3/2}. Summing (m−q+1)^-1/2 over q yields ≤C√m, hence contribution at most
 C y^-1/2 [m L(y)^{k−2}+√m L(y)^{k−1}].           (8)
These bounds apply uniformly m≥1 (small m harmless). Therefore
  E X_{A(y)}(T_m) ≤ C m y^-1/2 L(y)^{k−1}.          (9)
Restricting to arity>M gives same with C_M→0. Moreover with m=n,y=t b_n for fixed t>0, (8)→0 because the first term is O_t(1/log n), second O_t(n^-1/2). Thus root marks of macroscopic fringe size q>n/2 at the typical scale are negligible despite the large coefficient ratio near q=n.

For 0<t≤1, y=t b_n, L(y)≤C log n for n≥3, so (9) yields uniform
 E #{v:W(v)/b_n>t}≤C t^-1/2.                        (10)
For fixed t≥1, limsup_n same ≤C t^-1/2 since L(t b_n)/log n→2. Consequently the sum of small contributions W/b_n≤a has expectation ≤∫_0^a C t^-1/2 dt=2C√a (layer cake upper bound); the probability of any contribution >R has limsup ≤C R^-1/2. These justify ignoring the two ends of positive scales. No finite moment of the final stable law is required.

## 4. Exact root product intensity on logarithmic simplex

Fix small δ>0, e.g. δ<1/k. Define good selector J at simple node α with fixed arity r≤M if
  n^δ≤l_i≤ n^{1−δ} for i∈J, and l_h≤n^{δ/2} for h∉J.
For n large, at most one J can satisfy these conditions at a node (any differing J selects a child required simultaneously small). On good nodes let P=∏_{i∈J}l_i. Given fixed M, every other selected product in W shares at most k−1 of these children; each replaced child decreases product by ≥n^{δ/2}, so
  P≤W≤P(1+M^k n^{-δ/2}).                            (11)
Also the full fringe size q≤M n^{1−δ}=o(n).

Write
  v_{k,δ}=Leb_{k−1}{u_i∈[δ,1−δ], 2−Σ_{i<k}u_i∈[δ,1−δ]}.
It increases to v_k as δ↓0; finite boundary hyperplanes have measure zero. For fixed x>0,
 n Σ_{n^δ≤l_i≤n^{1−δ}, ∏ l_i>x b_n} ∏_{i=1}^k p_{l_i}
       → 2 c^k v_{k,δ} x^-1/2.                      (12)
Proof with exact constant: for l≥n^δ, p_l/(c l^-3/2)→1 uniformly. Integrate l^-3/2 over [l,l+1) with uniform error 1+o(1). Boundaries of box and product move by additive O(n^-δ) on logarithmic coordinates, affecting only vanishing margins (or squeeze between fixed δ±η then η→0 and product thresholds 1±η). With x_i=e^{z_i}, set L_n=log n and h_n=log(x b_n)=2L_n+2(k−1)log L_n+log x. The continuous integral is
 c^k∫_{h_n}∞ e^{-u/2} L_n^{k−1} v_δ(u/L_n) du,
 where v_δ(t)=Leb_{k−1}{z_i∈[δ,1−δ], t−Σz_i∈[δ,1−δ]}.
This is exactly Fubini changing z_k to sum u, Jacobian1. v_δ continuous and bounded for k≥2 by dominated convergence. Set u=h_n+w, w≥0. Then n e^{-h_n/2} L_n^{k−1}=x^-1/2, h_n/L_n→2, and dominated convergence gives ∫_0∞e^{-w/2} v_δ(2)dw=2v_{k,δ}. This proves (12); no Euclidean surface-area factor. Sum unselected child weights ≤n^{δ/2} tends to θ each. Add labels r≤M and their selectors, disjoint by goodness. Hence summed Boltzmann mass w^g_n(x) of good-root marks with P/b_n>x satisfies
 n w^g_n(x)→2 c^k v_{k,δ} x^-1/2 A_{π,M},
 A_{π,M}=Σ_{α∈S, |α|≤M} occ(π,α)θ^{|α|−k}.        (13)
Similarly masses for disjoint intervals (x_1,x_2] by subtracting tails; endpoints harmless since limiting tail continuous.

We also need upper bound on root products with excluded logarithmic exponents. Fix M and fixed y=x b_n. For q≤n/2, each l_i ≤n. Total Boltzmann product mass of selected size tuples with product>y and some selected l_i outside [n^δ,n^{1−δ}] is at most
 C y^-1/2 (log n)^{k−1} ε_k(δ)+o(n^-1),            (14)
where ε_k(δ)→0 as δ↓0. To prove, use density domination p_l≤C l^-3/2 and integration over [l,l+1) as in (5), without approximation near small l. All log coordinates in [0, log(n+1)]; an excluded coordinate is ≤δ log n+log 2 or ≥(1−δ)log n (up to endpoints). Product condition implies sum of continuous logs>log y. The same u-integral and dominated convergence upper bound its normalized value by a constant times the slice volume at total 2 within [0,1]^k having some coordinate ≤δ or ≥1−δ. This volume tends zero by hyperplanes measure zero, giving (14) (or limsup version with same bound). Sum nonselected children freely and finitely many labels. If selected child sizes are good but an unselected size exceeds n^{δ/2}, drop sum constraint and use (5) times its tail mass O(n^{-δ/4}); this gives o(n^-1) for fixed δ,M. Applying (3) to these q≤n/2 marks multiplies by at most Cn. Terms q>n/2 with any W>y negligible by (8). Therefore for fixed x>0, M,
 lim_(δ↓0) limsup_n P(there is a root selector with |α|≤M, product > x b_n, not good)=0.     (15)
A large selector implies W≥product for applying (8); q cutoff only for the upper bound on ignored roots, not on good intensity. In particular, for W>x b_n in arity≤M, some selected product>x b_n/M^k; outside (15) this selector is good and the total W has relative error (11). Arity tail >M instead bounded by (9) with C_M→0.

## 5. Poisson limit: remove nested marks exactly

Fix δ,M, a>0. Mark good-root subtrees with P/b_n>a; all sizes ≤s_n=M n^{1−δ}. Their Boltzmann total mass O(1/n) by (13). Retain only those marks with no proper descendant in this same mark family. The retained fringe family B_n depends on n,a,δ,M, still simple-rooted, and distinct retained marks can never be nested. Color them according to finitely many disjoint intervals in (a,∞). Claim the total mass removed from any color is o(1/n).

Condition on the root's label and all child leaf sizes l_i under Boltzmann weight restricted to the good event. Within each child the tree is exactly uniform with that many leaves, since the restriction concerns only label and sizes and children are unconstrained at a simple root. A proper descendant mark implies W>b_n a there. Formula (9) bounds expected number in child of size l_i by C_a l_i/n (using b_n and logs, n is ambient scale). Sum over children gives ≤C_a s_n/n=o(1) uniformly. Thus probability of any removed descendant is o(1) under conditional weights, and since original mass O(1/n) the removed mass o(1/n). Parent's own mark at root not counted among proper descendants. In the ambient n-tree, expected number of unretained marks is O(n) times their removed mass by (3) because all q≤s_n=o(n); hence probability there is any removal is o(1).

Now for retained color counts, any list of distinct retained marks is disjoint, hence its mixed factorial moment is exactly (4), no overlap contribution. Inserting the prescribed fringes cannot invalidate the retained property of a different inserted fringe because disjoint marks' entire descendant structures stay fixed. There may exist other nonretained ancestors, but the factorial-moment count does not impose their absence. For each fixed total order r, all q_i≤s_n, so uniform coefficient ratio asymptotic in (4) gives mixed factorial moments→products of the limiting per-color intensity (n/ρ times corresponding mass). This proves convergence of retained multicolor counts to independent Poisson variables by the standard factorial moments criterion (tightness from first moments, uniform integrability of lower factorial moments from next, uniqueness of Poisson vector via exponential factorial generating series); original counts agree whp. Applying (13) yields limiting point process on (a,∞) with tail measure
 D_{π,M,δ} x^-1/2,    D_{π,M,δ}=2 c^k v_{k,δ} A_{π,M}/ρ.        (16)
For clarity, convergence on bounded intervals away from zero plus first moment tail bound (9) at large R implies convergence of sums of mark sizes on (a,R], by discretization into finitely many intervals and tight count. It also permits the usual vague Poisson point-process formulation. This proof does not need an abstract marked-GW theorem and explicitly handles nesting by thinning.

## 6. Full stable law

For fixed a>0,R>a consider the sums of W/b_n over root nodes with W/b_n in (a,R]. Marked good products of arity≤M approximate their contributions by (11). More explicitly, for fixed M choose δ small; except an event with limsup probability tending to zero as δ↓0, every such contribution has a good selector by (15) at x=a/M^k, unless arity>M. Large-arity contributions have probability ≤C_M a^-1/2 in limsup by (9). Differences in threshold membership due to (11) are confined to shrinking neighborhoods of a and R; Poisson convergence of good product counts on fixed small neighborhoods followed by their width→0 eliminates these boundary events. On the other nodes the relative error (11) times a tight number of bounded terms gives o_P(1) error. Therefore, first n→∞, then δ↓0 for fixed M, then M→∞, the compact-scale sum converges in distribution to the compound-Poisson sum on (a,R] with intensity tail D_π x^-1/2. This approximation argument can be stated for bounded Lipschitz test functions, with limsup error controlled by the exceptional probabilities just given. Since A_{π,M}↑A_π and v_{k,δ}↑v_k, the compound-Poisson laws converge (e.g. Laplace transforms of finite measures). By (10), the total contribution from W≤a b_n is negligible uniformly in n as a↓0 by Markov, while any W>R b_n occurs with limsup probability ≤C R^-1/2, tending zero as R→∞. The same holds for the Poisson limit: ∫_0^a xν(dx)= D_π√a and ν((R,∞))=D_π/√R. Thus (2) summed over all roots converges to the almost surely finite total of Poisson jumps with ν(dx)=(D_π/2)x^-3/2dx. Its Laplace exponent is
 ∫_0∞(1−e^{-s x})(D_π/2)x^-3/2dx = D_π√π√s
by integration by parts and Gaussian gamma integral. This proves (1), including exact coefficient and logarithmic scale. The stated density is the standard Lévy density, verified by Laplace transform ∫_0∞ x^-3/2 e^{-a/x−sx}dx=√(π/a)e^{-2√(as)} for a>0.

Entire proof is for simple π≥4 only and standard (H1). The moment statement in the source uses nonseparable arbitrary π; our occurrence tree LCA argument does not apply to them. Degenerate or stable-tree regimes (H2/H3) not covered. Two independent cold mathematical and source audits passed; priority remains provisional and no external peer review is asserted.