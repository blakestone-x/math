# A high-dimensional near-ball counterexample to the circumscribed-vertex surface-layer conjecture, with all-intrinsic-volume endpoint consequences

26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen source SHA256 e45e1954548166f63a5537ccd6d03be744ea52b71f2b2f29ba691c58ded3ccba. No external acceptance or settled priority claim; older related Kochol result not fully accessible.

## 1. Source and exact scope

S. Hoehner, C. Schütt, E. M. Werner, *Approximation of the Euclidean ball by polytopes with a fixed number of k-faces*, arXiv:2510.22771v3 (23 August 2026), https://arxiv.org/pdf/2510.22771v3, Section 7, physical PDF p21, Eq. (29). Their Theorem 2.3(i) proves intrinsic-volume deficiency lower bounds of order j V_j(B_d) M^{-2/(d−1)} for inscribed polytopes with at most M k-faces in the range k≤floor(d/2); (ii) gives analogous excess for circumscribed polytopes in range k≥ceil(d/2)−1. All constants can be taken absolute after the explicit cap factor, uniformly in d,j for sufficiently large M as indicated there. The Discussion proposes extending those same orders to the missing half of the f-vector via a conjecture for a circumscribed polytope P_N with at most N vertices:
    t_{P_N}=c_1 [vol_{d−1}(∂P_N)/(4 ω_d N)]^{2/(d−1)},
    vol_{d−1}(∂P_N ∩ ((1+t_{P_N})B_d)^c)≥ c_2 ω_d,               (29)
for absolute c_1,c_2>0, with ω_d=surface area of the unit ball. The source explicitly says if (29) is true corresponding lower bounds for the missing k-values may follow. We refute (29) even for circumscribed vertex polytopes converging to the unit ball in Hausdorff distance for each fixed d and give counterexamples to the proposed dimension-uniform order at the two missing endpoints (circumscribed k=0, inscribed k=d−1). We do not dispute Theorem 2.3 on its actual proved ranges, nor the fixed-dimensional exponent N^{-2/(d−1)}.

Classical equal geodesic sphere covering with density O(d log d) is due to K. Böröczky Jr. and G. Wintsche, *Covering the sphere by equal spherical balls* (2003), Theorem1.1 (also expressly cited by Hoehner–Kur 1801.00167, proof §6, and the recent *Minimal Dispersion on the Sphere*, Proposition1.5). This covering ingredient is prior. For completeness we give a short independent elementary fixed-d small-cap covering argument via fractional set cover; the classical theorem is stronger uniformly in radius and no priority claim is made for such covering bounds. Standard intrinsic volume inequalities and support/radial polar formulae are prior. Related M. Kochol, *A note on approximation of a ball by polytopes*, Discrete Optimization 1 (2004), 229–231, concerns circumscribed vertex/facet approximation and comparative volume; its exact full theorem could not be directly retrieved, thus any novelty assertion about the standalone upper estimates below requires further prior review. C. Kur 2610.34651 (2026) gives sharper arbitrary-position estimates, a different containment model; its Discussion lists analogous inscribed/circumscribed questions open. Current direct 2510.22771 v3 and prior conventional searches found no exact published near-ball counterexample to Eq29. Repository exact source search found only unrelated Besau–Hoehner–Kur inscribed surface-area prior citation, no Eq29 match. Priority provisional. No external submission.

## 2. Quantitative result and limit order

Write κ_d=volume of B_d, ω_d=d κ_d, and σ normalized uniform measure on S^{d−1}. For each fixed d≥3 define
    p_d=(d−1)/2,
    b_d=(κ_{d−1} 2^{p_d}/ω_d)^{-1/p_d}
       = (1/2)(ω_d/κ_{d−1})^{2/(d−1)},
    K_d=20d log(2d),
    ε_d= b_d [K_d^{2/(d−1)}−(d−1)/(d+1)].
Here b_d→1/2 by Stirling and ε_d=O(log d/d)→0.

**Theorem.** For every d≥3, there is a family P_{d,N} of convex polytopes with at most N vertices for all sufficiently large N (depending on fixed d), satisfying B_d⊂P_{d,N}⊂(1+o_N(1))B_d, with the quantitative support estimate
    limsup_{N→∞} N^{2/(d−1)} ∫_{S^{d−1}}(h_{P_{d,N}}−1)dσ ≤ ε_d. (1)
For every fixed c_1>0, letting t_{P} have exactly the definition of the original conjecture,
    limsup_{N→∞} (1/ω_d) vol_{d−1}(∂P_{d,N}∩((1+t_{P_{d,N}})B_d)^c)
    ≤ (4^{2/(d−1)}/c_1) ε_d.                                    (2)
In particular the further limit in d→∞ is zero. Thus for every positive pair c_1,c_2 one can first choose d sufficiently large and then N arbitrarily large at that d to strictly violate (29). This holds in any prescribed Hausdorff neighbourhood of B_d, with relative surface area tending to one. No large-dilation loophole is needed.

For every 1≤j≤d these same circumscribed vertex polytopes and their inscribed polars P_{d,N}^∘, which have at most N facets, satisfy
    limsup_N N^{2/(d−1)} [V_j(P_{d,N})−V_j(B_d)]/V_j(B_d) ≤ j ε_d, (3)
    limsup_N N^{2/(d−1)} [V_j(B_d)−V_j(P_{d,N}^∘)]/V_j(B_d) ≤ j ε_d. (4)
In particular the coefficient for relative volume (j=d) is O(log d), rather than the order-d absolute-uniform lower bounds sought at the missing endpoints. For fixed j it is O(j log d/d). Equations (3)–(4) are upper bounds, not matching lower orders or exact optimal constants.

## 3. Small-cap covering at polynomial density

Define A_d(t)=σ{u:〈u,v〉≥1−t} for 0≤t≤1, independent of v∈S^{d−1}. Fixed d small t:
    A_d(t) = (κ_{d−1}/ω_d)(2t)^{(d−1)/2} (1+o(1)).              (5)
Indeed orthogonal projection of cap to tangent hyperplane is a (d−1)-ball of radius √(2t−t²); on that cap the graph surface element relative to projected area is (1−|x|²)^−1/2=1+O(t) uniformly. Equivalently the geodesic radius α with t=1−cos α has cap measure a_d(α)∼(κ_{d−1}/ω_d) α^{d−1} as α↓0.

The classical Böröczky–Wintsche theorem immediately yields a cover by ≤K_d/a_d(α) congruent closed radius-α caps for sufficiently small α if one chooses a slightly larger absolute K_d, but the stated K_d=20 d log(2d) is available by the following direct set-cover argument (the precise numerical constant is unimportant).

Fix d and a small geodesic radius α>0. Let δ=α/d and take a maximal δ-separated finite set M on the sphere (compactness and disjoint δ/2 caps give existence and finiteness). Its δ-neighbourhood covers the sphere. Consider on finite universe M all subsets hit by one cap of radius α−δ, a finite set of possible subsets though their centers vary continuously. A uniform random center covers each net point with probability a_d(α−δ). Dividing its distribution of subsets by this probability gives a feasible fractional set cover of total weight 1/a_d(α−δ). Every such cap contains at most
    B≤a_d(α−δ/2)/a_d(δ/2) ≤ 2(2d)^{d−1}                         (6)
net points for sufficiently small α at fixed d, because their disjoint open δ/2 caps lie in the radius-(α−δ/2) cap. The small-angle area ratio gives the last inequality (boundaries of caps carry zero measure).

Greedy finite set cover picks a cap subset containing the most as-yet uncovered points. Charge each newly covered point reciprocal of the size of its batch; total charge equals number of chosen caps. For any fixed subset of size ≤B, its charges sum ≤1+1/2+...+1/B: at every chosen batch the number of points still uncovered in that subset is ≤ the greedy number covered, so charge of its next point(s) is bounded by the corresponding harmonic reciprocal. More explicitly if subset has k uncovered points, all s members of it covered by that batch each cost ≤1/k≤1/(k−i), i=0,...,s−1, and sum over batches gives harmonic bound. Integrating this bound over the fractional cover (each point covered with total fractional weight one) bounds total greedy charge by (1+log B)/a_d(α−δ). Expanding chosen cap radius by δ covers the whole sphere since M is a δ-net. By (5),
    a_d(α)/a_d(α−δ)→(1−1/d)^{−(d−1)}≤e.
For small enough α at each fixed d the ratio is ≤2e. Thus total number times a_d(α) is at most 2e[1+log2+(d−1)log(2d)] ≤20d log(2d)=K_d. This proves the desired cover for all sufficiently small α depending on d. Only asymptotic fixed-d small radius is needed in everything below. No interchanging dimension and small-radius limits.

## 4. Circumscribed construction and support cancellation

For every fixed d and sufficiently large N, let τ_N,δ_N>0 be the unique cap heights determined by
    A_d(τ_N)=1/N,             A_d(δ_N)=K_d/N.
Both tend to zero and by (5)
    N^{2/(d−1)} τ_N→b_d,       δ_N/τ_N→K_d^{2/(d−1)}.            (7)
The previous section gives a cover by caps of height δ_N, using at most K_d/A_d(δ_N)=N caps. Take their centers v_1,...,v_M on the sphere, M≤N, let Q_N=conv{v_1,...,v_M}. Covering says h_{Q_N}(u)=max_i〈v_i,u〉≥1−δ_N for all u, so by the support-function characterization of convex inclusion
    (1−δ_N)B_d⊂Q_N⊂B_d.
Set P_N=Q_N/(1−δ_N); this is a circumscribed polytope with at most N vertices and
    B_d⊂P_N⊂(1−δ_N)^−1 B_d.                                    (8)

For every t∈[0,τ_N], the event h_{Q_N}(u)≥1−t lies in the union of M≤N caps of height t, and its probability is at most N A_d(t). Hence
    ∫(1−h_{Q_N})dσ ≥ ∫_0^{τ_N}(1−N A_d(t))dt.
Upon dividing by τ_N, substitution t=s τ_N gives integrand 1−A_d(s τ_N)/A_d(τ_N)→1−s^{p_d}, bounded between zero and one. Dominated convergence gives lower mean deficiency
    ∫(1−h_{Q_N})dσ ≥ τ_N [p_d/(p_d+1)+o_N(1)]
                   = τ_N [(d−1)/(d+1)+o_N(1)].                 (9)
This cap-area union bound holds for every arrangement, including the chosen cover. No optimality or independence assumed.

Since h_{P_N}=h_{Q_N}/(1−δ_N), (8) and (9) imply
    0≤∫(h_{P_N}−1)dσ
      = [δ_N−∫(1−h_{Q_N})dσ]/(1−δ_N)
      ≤ τ_N [K_d^{2/(d−1)}−(d−1)/(d+1)+o_N(1)].
Together with (7) this proves (1). As d→∞, log K_d=O(log d) so K_d^{2/(d−1)}=1+O(log d/d); (d−1)/(d+1)=1−2/(d+1), and b_d tends to 1/2. Thus ε_d→0 at stated rate. This is the key cancellation: circumscribed scaling height and obligatory inscribed support deficiency nearly agree in high dimension.

## 5. Surface layer

Let radial function ρ_N(u)=sup{s≥0:su∈P_N}. For all u, 1≤ρ_N(u)≤h_{P_N}(u)≤R_N=(1−δ_N)^−1, because the point ρ_N(u)u belongs to P_N and its inner product in direction u is ρ_N(u). The radial boundary parametrization is piecewise smooth on directions meeting the relative interiors of facets (exceptions on lower-dimensional faces have surface measure zero). Each facet lies in a supporting hyperplane at distance h_F≥1 from origin; outward unit normal n_F has 〈u,n_F〉=h_F/ρ_N(u)≥1/R_N. The surface-Jacobian formula
    dS(ρ_N(u)u) = ρ_N(u)^{d−1}/〈u,n_F〉 dS(u) ≤ R_N^d dS(u)
follows equivalently from radial projection Jacobian h_F/|x|^d. This holds a.e. and integrates over facets without multiplicity because each ray meets the boundary once. For d fixed R_N^d→1. Also S(P_N)≥ω_d by surface-area monotonicity (or Cauchy projection formula). Thus the exact source threshold t_{P_N} is at least c_1(4N)^−2/(d−1). Markov and radial≤support give
    S(∂P_N∩((1+t_{P_N})B_d)^c)/ω_d
     ≤ R_N^d σ{ρ_N−1>t_{P_N}}
     ≤ [R_N^d 4^{2/(d−1)}/c_1] N^{2/(d−1)}∫(h_{P_N}−1)dσ.
Taking limsup at fixed d proves (2), and dimensional limit then violates any proposed positive c2. Because R_N→1 in (8), these are near-ball counterexamples. No unbounded-dilation pathology (although the literal unrestricted equation also fails trivially under sufficiently large dilation of a fixed polytope).

## 6. All intrinsic volume upper bounds and polar missing endpoint

Standard Alexandrov–Fenchel generalized isoperimetric inequalities, quoted also as (5) in the source, state that for a full-dimensional body K,
    (V_j(K)/V_j(B_d))^{1/j} is nonincreasing in j=1,...,d.
Also V_1(K)/V_1(B_d)=∫h_K dσ by mean width. Put m_N=∫(h_{P_N}−1) dσ≥0. For all j,
    V_j(P_N)/V_j(B_d) ≤(1+m_N)^j.
For each fixed d,j, m_N→0 and the relative excess ≤j m_N+O_j(m_N²), proving (3).

By polarity P_N^∘⊂B_d and has at most as many facets as P_N has vertices, hence at most N. Its radial function is 1/h_{P_N}; using polar coordinates,
    vol(P_N^∘)/κ_d = ∫ h_{P_N}^{−d}dσ ≥ 1−d m_N
because (1+s)^{-d}≥1−ds for s≥0 by convexity. For fixed d and sufficiently large N the right side is positive. Apply the same normalized AF inequality in the opposite j direction:
    V_j(P_N^∘)/V_j(B_d) ≥ (vol(P_N^∘)/κ_d)^{j/d}
                       ≥(1−d m_N)^{j/d}
                       =1−j m_N+O_{d,j}(m_N²).
This proves (4). For fixed d,j,N→∞ followed by d→∞ the normalized coefficient per j vanishes in both missing endpoint cases. The factor (ω_d/(4κ_{d−1}))^{2/(d−1)} appearing in the source Theorem2.3 tends to one, by Stirling, so no positive absolute multiple of the order j can hold in these endpoints for all d and all sufficiently large N depending on d. This refutes the dimension-uniform proposed extension, not fixed-dimensional rates or actual theorem ranges.

The construction does not treat intermediate missing k-values because their counts on these polytopes may be much larger than their vertex/facet budgets. It disproves the common extension to all missing k via the endpoint failures. Exact optimal orders at missing endpoints remain open in this note. Prior covering/AF components credited; distinct claim is the high-dimensional cancellation and direct near-ball violation of the recently stated conjecture, supported by two internal cold mathematical and primary-source reviews; priority remains provisional.