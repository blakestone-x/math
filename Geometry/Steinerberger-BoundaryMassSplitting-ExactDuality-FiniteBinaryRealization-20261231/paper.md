# Exact duality and finite binary realization for the boundary mass-splitting problem

## Source and model

Stefan Steinerberger, *Some Open Problems*, March 31, 2026 revision, §47 pp47–48, https://faculty.washington.edu/steinerb/openproblems.pdf#page=47 and #page=48, *Transporting Mass from Ω to ∂Ω*: starting with Lebesgue/Hausdorff volume in a convex domain, the game permits a point mass at x to be transported into fractions t and 1−t at y,z satisfying x=ty+(1−t)z. The source explicitly permits repeated splits, including interior destinations, until all the mass is on the boundary. It asks for the smallest L∞ density of the resulting boundary law.

The original *The Hermite-Hadamard inequality in higher dimensions*, arXiv:1808.07794v3, actual §2.1 Lemma1, https://arxiv.org/pdf/1808.07794, uses the more restrictive construction of a continuous direction map x↦φ(x), splitting x onto the two boundary endpoints of that particular chord. It proves the one-way implication from a bounded boundary density to a convex Hermite–Hadamard inequality, and mentions connections to Choquet theory and convex ordering. We credit these antecedents. Our theorem is for the later repeated fractional-splitting game, and is an exact duality and attainment statement. We permit a mass at x to be subdivided into labelled portions and different portions to follow different binary splitting trees, i.e. measurable fractional/randomized mixtures of binary operations. This is the natural fractional-mass interpretation of the repeated-split description. We do NOT claim every target can be obtained using a single continuous deterministic boundary chord at each x, or even a deterministic one-tree-per-x restriction.

Let K⊂R^n be any compact convex body with nonempty interior, n≥2. Let Ω=int K, μ=Lebesgue measure restricted to Ω, M=μ(K)=|K|, and σ=H^{n−1} restricted to ∂K, of finite positive mass. Define the domain-specific best constant
  C(K)=sup{∫_K F dμ / ∫_{∂K} F dσ :
          F continuous convex nonnegative on K, ∫_{∂K}F dσ>0}.            (1)
Constant F=1 gives C(K)≥M/σ(∂K)>0. It is finite by the original Hermite–Hadamard theorem (or the recent sharper volume-normalized estimate of the accompanying manuscript). In particular no regularity of K beyond convex body is needed.

For finite measures of equal mass on K, write μ≼_cx ν if ∫g dμ≤∫g dν for all real-valued continuous convex g on R^n (or, equivalently in our construction, all continuous convex g on K; affine functions are included with both signs, giving equal barycenters). A terminal law of the splitting game is a finite nonnegative measure ν on ∂K, with mass M. We interpret mixtures of trees literally as subdividing the source mass into labelled fractions and running a binary tree on each fraction; labels do not alter physical location, total mass, or barycenter. All choices must be measurable. 

**Theorem A.** Among absolutely continuous boundary measures ν≪σ, the terminal laws obtainable by the repeated fractional splitting game are exactly those with μ≼_cx ν. Each is realizable by a measurable mixture of binary trees of depth at most n, with each tree having at most n+1 terminal atoms; all nonterminal splits are strictly interior, so parcels reaching the boundary may immediately be frozen. More generally, if boundary-face-local splits are allowed as well, the same attainable-law characterization includes singular boundary measures. The infimum of the terminal L∞ density with respect to σ is a minimum, and
  min_{terminal ν} ||dν/dσ||_∞ = C(K).                         (2)
A non-absolutely-continuous ν is assigned infinite density cap. More precisely, for each c≥0 a terminal law satisfying ν≤cσ exists if and only if
  ∫ F dμ≤ c∫ F dσ  for every continuous nonnegative convex F on K.       (3)
This characterizes the minimal achievable cap exactly for every K by the dual convex test. It also describes all minimizing measures: they are precisely the convex-order dominators supported on ∂K with ν≤C(K)σ. It does not evaluate C(K) numerically in arbitrary shapes.

**Corollaries.** 
- The perfectly flat measure Mσ/σ(∂K) is attainable if and only if K is a Jensen domain (normalized volume dominated by normalized surface measure in convex order). In that case it is the unique minimum-cap boundary law. If centroids differ the perfectly flat law is impossible, and by attainment the minimizing cap is strictly larger than M/σ(∂K). This recovers the source's necessary centroid obstruction with an exact iff criterion in terms of the full Hermite–Hadamard property.
- From the independently proved volume-scaled HH result of the preceding paper, in every n≥2 the universally normalized optimal cap satisfies
  1/(nω_n^{1/n}) ≤ sup_K C(K)/|K|^{1/n} ≤ 2^{1/n}/(nω_n^{1/n}).
Thus its sharp leading asymptotic is 1/sqrt(2π e n). The lower bound is the ball. The present theorem transfers that result directly to actual terminal measures rather than merely a necessary convex inequality.
- If a nonnegative continuous convex F attains the supremum in (1), every optimal ν saturates dν/dσ=C(K) almost everywhere where F>0, and every splitting tree in a realization has zero Jensen gap for F almost surely (F affine along each used nondegenerate binary segment). This is an optional supporting-face condition if the dual supremum is attained; we do not assume its attainment.

## 1. Capacity cap and convex-order feasibility

Necessity of (3) is immediate from any terminal game: Jensen at each binary split gives ∫F dμ≤∫F dν. For continuous F on compact K this also holds after any countable sequence of operations whose terminal law is a weak limit; for finite-depth mixtures it is just integration and iteration. The cap ν≤cσ and F≥0 then give (3). More generally Jensen for any signed continuous convex g shows μ≼_cx ν. 

We prove the converse. Assume (3). In particular M≤cσ(∂K), hence c>0. Let
  Q_c={ν: ν supported on ∂K, ν(∂K)=M, 0≤ν≤cσ}.
It is nonempty (constant density M/σ(∂K) is admissible), convex and weakly compact by compactness of the boundary and fixed mass. Domination is weakly closed because it is equivalent to tests against continuous nonnegative functions. 

For any continuous real function g on ∂K, the elementary capped-measure maximum is
  max_{ν∈Q_c} ∫g dν = inf_{t∈R} [tM+c∫_{∂K}(g−t)_+dσ].             (4)
Indeed for every ν∈Q_c, subtract t times its mass and discard negative part to obtain the "≤" bound for each t. If cσ(∂K)=M, Q_c consists of cσ and t≤min g gives equality. Otherwise choose t so cσ({g>t})≤M≤cσ({g≥t}); such quantile level exists by monotone continuity of the distribution under cσ. Saturate cσ on {g>t}, vanish on {g<t}, and fill the remaining mass by a constant fraction of cσ restricted to {g=t} (if the level has zero mass both bounds coincide). This ν∈Q_c makes the bound equality at that t. No atomlessness is necessary.

Now take g continuous convex on K, not required nonnegative. For each t∈R, F=(g−t)_+ is continuous nonnegative convex. By (3),
  ∫g dμ−tM ≤∫(g−t)_+ dμ ≤ c∫(g−t)_+ dσ.
Taking infimum over t and using (4),
  ∫g dμ ≤ max_{ν∈Q_c} ∫g dν.                               (5)
This separately maximizes over ν for each g. To obtain one ν for all convex g, consider the closed subsets Q_c(g)={ν∈Q_c: ∫g dν≥∫g dμ}. They have the finite-intersection property. Indeed for any finite convex list g_1,...,g_m the set
  R={(∫g_i dν−∫g_i dμ)_{i=1}^m: ν∈Q_c}
is compact convex in R^m. If it misses the nonnegative orthant, strict separation of compact convex and disjoint closed convex sets yields a nonzero separating vector a=(a_i) with all a_i≥0 and
  sup_{r∈R} a·r<0.
The signs follow because the orthant is unbounded along every positive coordinate and its minimum against the separating vector is zero (orient the vector from R toward the orthant). But g=∑ a_i g_i is continuous convex, contradicting (5). Thus every finite intersection is nonempty and compactness yields a single ν∈Q_c satisfying all convex comparisons on K.

By classical Strassen's theorem (V. Strassen, *The existence of probability measures with given marginals*, Ann. Math. Stat. 36 (1965), 423–439, Theorem 8), equal-mass measures in convex order admit a martingale coupling. Normalize μ and ν by M to probabilities; they have compact support and hence finite moments. The comparisons on K in particular include the restrictions of every finite continuous convex function on R^n, exactly the Strassen hypothesis. Therefore there is a Borel probability kernel η_x on ∂K with barycenter x for μ-a.e. x and ∫η_x dμ(x)=ν. We next show it is achievable by the actual binary game with fractional mixtures, with all nonterminal splits in Ω for absolutely continuous terminal laws (in particular our cap-constrained ν).

## 2. Every boundary martingale kernel is a finite binary-mixture game

Fix x∈K and write B=∂K, a compact metrizable set. Let P_x denote the compact convex subset of probabilities η on B whose barycenter is x. Every extreme point of P_x has at most n+1 support points: if an η has at least n+2 distinct support points, choose n+2 pairwise disjoint Borel neighborhoods E_i with η(E_i)>0. The n+2 vectors
  (η(E_i), ∫_{E_i} y dη(y)) ∈ R^{n+1}
are linearly dependent. Choose nonzero real coefficients a_i with zero summed vector; the signed measure ζ=∑ a_i 1_{E_i}η has zero mass and first moment and is nonzero. For small enough ε>0 both η±εζ are nonnegative probabilities of barycenter x, distinct, so η is not extreme.

To obtain a measurable representation without assuming any uniqueness of extreme decompositions, define the fixed compact metric tuple space
  T=Δ_n × B^{n+1},  tuple t=(w_1,...,w_{n+1};y_1,...,y_{n+1}),
where Δ_n={w_i≥0, Σ_i w_i=1}, and continuous maps
  b(t)=∑ w_i y_i,     e(t)=∑ w_i δ_{y_i}∈P(B).
For each x, T_x={t:b(t)=x} is compact, and e(T_x) contains every extreme point of P_x, including fewer atoms padded by zero weights. By Krein–Milman (weak topology of finite measures on compact B), P_x is the closed convex hull of e(T_x). The image of the compact space of probabilities on T_x under the barycenter map
  λ ↦ ∫ e(t) dλ(t)
is compact and convex (continuity is tested by continuous functions on B), and contains every e(t). Hence this image is exactly P_x. In particular every η∈P_x has a mixing measure λ over at most-(n+1)-atomic laws of barycenter x.

We give the measurable choice explicitly. Let the parameter domain
  D={(x,η)∈K×P(B): ∫ y dη=x}
be compact. For each (x,η) define its set of candidate mixing laws λ∈P(T) by
  ∫|b(t)−x|²dλ(t)=0,     ∫e(t)dλ(t)=η.                    (6)
The first identity means λ is supported on T_x, the second is tested by all continuous scalar functions on B. These equations define a closed graph in the compact product D×P(T), by continuity of b,e and of the weak-integral tests. Fibers are nonempty compact by the preceding paragraph.

For completeness a Borel selector can be obtained without any special Choquet-selection theorem. Fix a compatible metric on the compact metrizable P(T). For each integer j≥1 choose a finite closed-ball cover with radii 2^−j and fixed ordering. At stage 1 select the first ball whose intersection with the fiber is nonempty. At stage j select the first ball of that cover meeting the intersection of the fiber with all previously selected balls. This is always possible because the previous intersection is nonempty compact. For any fixed finite history the event that the fiber intersects the indicated fixed closed balls is the projection of a compact subset of the closed graph, hence closed in D. The first-ball choices are consequently Borel by induction (finitely many previous histories at each stage). The intersections of the fiber with the chosen balls are nested, nonempty and compact, and have diameters ≤2^{1−j}. Their unique limiting member is the Borel limit of the selected centers (distance ≤2^−j). This is the desired Borel selector (x,η)↦λ_{x,η}.

The disintegration η_x of the Strassen coupling is Borel on a conull Borel subset of x. Outside it, choose any harmless default probability kernel and ignore its mass zero. Composition with the above selector makes λ_x measurable μ-a.e. It splits the initial mass at x into labelled fractional portions indexed by t with distribution λ_x, all still located at x. For each tuple t in its support, the law e(t) can be produced by a finite sequential binary tree:
- If only one weight is positive, the initial point already equals that boundary atom.
- Otherwise split x into y_1 with fraction w_1 and z_1=Σ_{i≥2} w_i y_i/(1−w_1) with fraction 1−w_1 (skip zero weights; if w_1=1 stop). This satisfies x=w_1 y_1+(1−w_1)z_1 and z_1∈K by convexity.
- Repeat on the residual barycenter with the remaining normalized weights, until the last boundary atom.
All operations lie in K and preserve barycenter, and at most n nondegenerate binary splits are needed for n+1 terminal atoms. Formulae are Borel on each positive-denominator domain, with the zero/one cases handled separately.

**Keeping nonterminal splits strictly interior.** This last construction for an arbitrary singular terminal ν can require operations starting on a boundary face. For the absolutely continuous case relevant to every finite density cap, there is a simple ordering that avoids this entirely, even if the game freezes every parcel at its first boundary hit.

Let B_reg⊂∂K consist of points with a unique supporting hyperplane, equivalently one supporting unit outer normal. This is Borel: the unit-normal correspondence has closed graph on the compact boundary times the unit sphere, and the property of containing two normals separated by ≥1/l is a compact projection for every l≥1. The complement is surface-null since a convex body has Lipschitz local boundary graphs, differentiable surface-almost-everywhere, and differentiability at such a point means a unique tangent supporting plane. Thus ν≪σ implies ν(B\B_reg)=0.

Because ν=∫η_x dμ, the nonnegative conditional irregular mass η_x(B\B_reg) vanishes for μ-a.e. x. For λ_x-almost every tuple t, every atom of positive weight lies in B_reg, since the measure barycenter identity in (6) gives ∫e(t)(B\B_reg)dλ_x(t)=η_x(B\B_reg)=0. For each such tuple with barycenter x∈Ω there must be two positive-weight atoms y_i,y_j with distinct supporting planes. Otherwise every positive atom lies in the same support plane, hence its barycenter x also lies in that plane, contradicting x∈Ω. The open segment between this pair lies strictly inside Ω: a boundary point at a proper convex combination of them would admit a supporting hyperplane containing both endpoints, impossible since their unique supporting planes differ.

Consequently there is a pair of positive atoms whose midpoint lies in Ω. Select the lexicographically first such pair, a Borel rule because the weights and midpoints are continuous in t and Ω is open. Reorder the tuple to leave that pair until the final binary split, discarding all zero weights. Every residual barycenter before the last split contains this pair with positive weights and therefore lies in Ω: form their interior convex combination first, then combine it with any remaining points of K; a positive-weight mixture of an interior point and a point of K is interior. The final split sends that last interior barycenter to the two boundary atoms. All earlier terminal parcels have been deposited singly at their boundary atoms and never moved again. The total depth stays ≤n. On the null set of exceptional tuples any default implementation may be ignored. This proves an interior-only realization for every absolutely continuous convex-order dominating boundary law.

At the end all mass is on B, the resulting conditional law is e(t), averaging over λ_x gives η_x, and averaging over μ gives ν by its original disintegration. Together with necessity by Jensen this establishes the claimed attainable-law equivalence for absolutely continuous measures even under interior-only operations, and for all boundary measures if face-local operations are permitted. The mixture is not asserted to be a single deterministic choice of chord or a single tree per x.

## 3. Exact optimality and consequences

At c=C(K), (3) holds by definition of the supremum, including f with zero boundary integral: a nonnegative continuous convex f whose boundary integral is zero vanishes everywhere on ∂K (surface measure has full support there), and then vanishes in K by convexity. Thus the preceding construction gives a terminal law ν≤C(K)σ. Conversely any terminal density cap c must satisfy (3), hence c≥C(K). This proves (2), including attainment, and the stated description of minimizing laws.

The flat law has cap M/σ(∂K). Any measure under that same cap and of total mass M is exactly the flat law (since the nonnegative difference from the cap has total mass zero). Since the flat law is absolutely continuous, the equivalence of attainable laws proves its exact feasibility iff Jensen-domain convex order, and if impossible the achieved minimum is strictly greater. Opposite affine tests give equality of centroids as a necessary condition, not a sufficient condition in dimensions ≥3 (known Pasteczka counterexamples).

The normalized cap upper/lower asymptotic follows directly from the preceding independently proved volume-normalized convex HH theorem; or as a standalone proof of the upper bound, apply the classical Choe–Ghomi–Ritoré exterior iso to the convex sublevel sets of F, as established in that paper. The ball’s constant F and normalized volume/surface convex order give exactly the lower coefficient. This is an exact universal leading asymptotic for the optimal game cap, not merely an estimate over a restricted transport family.

If dual F attains the supremum in (1), the inequalities ∫F dμ≤∫F dν≤C(K)∫F dσ hold with equal endpoints for any optimal law. The right equality and F≥0 give C(K)−dν/dσ=0 almost everywhere on {F>0}. For finite binary-tree representation the sum over all its nonnegative weighted Jensen gaps is the total cost difference in F. Equality of total integrals forces each contributing split to have equality almost surely, so F is affine on each such line segment by ordinary convexity at a strict interpolation point. No assertion of existence of a maximizing F is needed elsewhere.

## 4. Scope and prior

The convex-order and Strassen mechanism is classical; the proof of cap feasibility via compact separation and capped quantile formula is an explicit elementary dual reduction. The finite moment-set extreme support fact, compact mixture and measurable selection are likewise standard principles, reconstructed here for the repeated game. Steinerberger's 2018 Lemma1 already proves one-way transport bounds and proposes the Choquet/convex-order connection; we credit it. The present answer explicitly identifies the exact optimal cap in terms of the domain's best convex HH constant and shows attainment within a finite-depth fractional game, not only an abstract bound. It does not assert explicit numerical values of C(K) for arbitrary shapes, nor solve the restrictive one-continuous-direction construction of the original paper. The source list permits repeated splitting; our mixture interpretation is stated expressly. All finite-cap optimizers use interior-only splits; the extension to arbitrary singular terminal laws is stated only when boundary-face-local splits are permitted. Direct current/historical searches initially found the source, general martingale transport duality and special Jensen domains but no identical exact cap dual plus repeated binary representation. Independent priority and cold audit needed.
