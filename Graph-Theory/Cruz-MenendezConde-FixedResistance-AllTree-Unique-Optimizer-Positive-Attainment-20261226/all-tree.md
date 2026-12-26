# Fixed-effective-resistance algebraic connectivity: exact all-tree scalar convex program, unique compact optimizer, complete finite-attainment classification

**Post-audit status (December 26, 2026):** Mathematical proof completed two independent cold checks, [independent-audit.md](independent-audit.md) and [geometry-audit.md](geometry-audit.md). Pre-status proof SHA-256 75675f4704174a88fdb8fd11b64373b3d879eaa8d05b3c5187609c26c700e82c. Candidate wording below describes prior audit status and is superseded for internal mathematical review only. External verification and first-priority status remain outstanding. [Priority review](priority-screen.md).

Companion to the frozen all-path/tree-SDP/double-star manuscript (11069B, path frozen manuscript Candidate, 26 December 2026. Source Cruz Ortega–Menéndez-Conde Lara Pesquimat26(2) DOI10.15381/pesquimat.v26i2.24218, arXiv2306.08187 §5 Eq3 (journal Eq4). Same priority scope: source P3,P4 and prior public TrueTuring refutation on K2,3 and further general K2m/tripartite results are explicitly credited. This strengthens the exact tree theorem into a complete classification of whether a finite positive maximizer exists. It is not a new original named count nor a new first refutation of the prior general conjecture. Proof below independent of any new numerical experiment.

## 1. Statement

For every tree G on n≥2 vertices, let K>0 be the sum of unordered pair effective resistances, T=K/n, and let r_e=1/c_e>0 be edge resistance (positive finite conductance). For each edge deletion cut of size a against n−a define
 g_e=√(a(n−a)/n)>0.
For an arbitrary length vector ℓ≥g define at each vertex
 d_v(ℓ)=max(0,max_{e∋v}[2ℓ_e−Σ_{f∋v}ℓ_f]),
 E(ℓ)=Σ_v d_v(ℓ)^2,
 E_* = min_{ℓ≥g} E(ℓ).
Then the minimum exists, E_*>0, and
  sup_{R=K} λ₂ = E_*/T,   sup λ₂R = n E_*.                     (1)
Moreover, in the compactified resistance simplex r_e≥0, Σ r_e g_e²=T, there is a UNIQUE optimizer. For any length minimizer ℓ*, it is
  r_e^*=(T/E_*) [∂_e E(ℓ*)/(2ℓ_e^*)].                         (2)
The derivatives exist at all positive lengths, are nonnegative at any minimizing ℓ*, vanish when ℓ_e^*>g_e. In particular (2) is independent of choice of minimizing ℓ*. When some r_e^*=0 the original supremum is not a maximum over finite positive conductances; zero resistance denotes an infinite-conductance limit, NOT deletion of an edge.

The exact value uses only a scalar convex quadratic program with one length per edge and one auxiliary nonnegative d per vertex:
 minimize Σ d_v², subject to ℓ_e≥g_e, d_v≥0, and
 d_v≥2ℓ_e−Σ_{f∋v}ℓ_f for every incident e.
In contrast to the parent matrix SDP, a rank≤2 dual optimizer always exists. No exact-bit polynomial complexity claim is made.

**Complete finite-attainment classification.** A positive finite maximizer exists if and only if G is one of:
- a path (including the single edge);
- a tree with exactly one vertex of degree≥3, with all its leaf arms of lengths L≤floor(n/2).
Here an arm length is the number of edges from this hub to a given leaf, equivalently the number of nonhub vertices on that arm. These are trees commonly called spiders. In these cases the unique optimizer has ℓ*=g in (2), and
 E_* = E(g)=Σ_{v degree1} g_{e(v)}² + Σ_{v degree2}(g_{e_1(v)}−g_{e_2(v)})².  (3)
For all others the unique compact optimizer has at least one zero resistance and there is no finite positive maximizer, even without imposing symmetry. This is a full exact existence classification for all trees; the general non-tree case is distinct and not claimed.

## 2. Planar edge-flux reduction of the parent SDP

Let b_e=1_{S_e}−|S_e|1/n for one side S_e of the cut. By the parent unique tree-current calculation, L^+=Σ r_e b_e b_e^T, Tr L^+=Σ r_e g_e²=T. With B_e=b_e b_e^T/g_e², parent minimax identity says
 t_G=min_{w≥0,Σw=1} λ_max(Σw_e B_e)
     =max_{X≥0,Tr X=1,X1=0} min_e Tr(XB_e).
The supremum λ₂ is 1/(T t_G). Write any such X as U U^T with rows vector U_v, Σ U_v=0, Σ||U_v||²=1. Then Tr(XB_e)=||Σ_{v∈S_e}U_v||²/g_e². Conversely every centered finite-dimensional family with squared norms summing to1 yields a feasible X. The compact dual max t_G>0 because X=projection_{1⊥}/(n−1) yields t≥1/(n−1). Scaling vector families gives exactly
 1/t_G = min {Σ||U_v||² : Σ U_v=0,  ||Σ_{v∈S_e}U_v||≥g_e for all e}.   (4)
Indeed any centered unit-energy family with min normalized squared flux t>0 can scale by1/√t to satisfy these constraints with energy1/t; conversely any feasible family with energy E scales to unit energy and min normalized squared flux at least1/E. Dual compact attainment and t_G>0 justify min in (4).

For each edge incident to a vertex v let F_{v,e}=Σ_{w on v's side after deleting e} U_w. Thus F_{w,e}=−F_{v,e} at the two endpoints. Summing these outward fluxes around v gives U_v: the side opposite each incident edge is a disjoint branch of G\{v}; replace F by minus its sum of U, and use Σ U=0. Hence length ℓ_e=||F_{v,e}||≥g_e and triangle inequality gives ||U_v||≥d_v(ℓ). Thus the right of (4) is at least inf E(ℓ).

For the converse, fix any ℓ≥g. At each vertex v a planar list of vectors with prescribed incident lengths ℓ_e can have sum norm exactly d_v(ℓ). This is the elementary vector polygon fact: attainable resultant radii form the interval [max(0,2 max length−sum lengths),sum lengths]. It follows by induction appending a vector of length b, at previous radius r obtaining whole interval [|r−b|,r+b] by varying angle, whose union over previous interval has upper endpoint previous maximum+b and lower endpoint distance of b to previous interval (equal to the formula for appended lengths). Base one vector immediate. In particular if d_v>0 the unique longest vector points in the resultant direction and all other vectors exactly opposite (equality triangle); at d_v=0 the resultant is zero.

Choose a root vertex, assign one such planar arrangement there. Recursively for each adjacent child, rotate a minimizing arrangement at the child so its incoming edge vector is the negative of the already assigned corresponding parent vector. This is possible since lengths equal and positive and rotations act transitively on a circle. Free choices on outgoing child edges then propagate. The tree has no cycles, so consistency holds. Let U_v be the sum of these actual outward vectors. Then Σ_v U_v=0 by edge cancellations; summing U over either side of deleting an edge cancels all internal vectors and leaves exactly the outward vector at its endpoint, so actual cut flux length is ℓ_e. Its total energy is Σ d_v²=E(ℓ). Thus (4) equals inf E, with optimal vector families realizable in R².

The min over ℓ exists without any unstated boundedness assumption. On any sublevel E≤M, the constructed centered vectors give ℓ_e=||Σ_{v∈S}U_v||≤√{|S|M}≤√{nM}. Hence closed sublevels in finite-dimensional length space are bounded, compact; ℓ=g feasible. Also E≥g_e²/n>0 for any edge by the same bound. Convexity: each d_v is max of finitely many affine forms and zero, hence convex nonnegative; squaring is convex increasing there; sum convex. This gives the exact scalar QP as stated. Equations (1) follow.

## 3. Unique optimal compact resistances and derivative recovery formula

E is continuously differentiable on the positive orthant. At a vertex with d_v>0, exactly one incident edge can satisfy 2ℓ_e−Σℓ>0, the unique dominant edge. Its local squared residual differentiates with +2d_v on that edge and −2d_v on every other edge. At d_v=0 the square of the Lipschitz nonnegative residual has gradient zero, even if several affine forms tie. Thus the total partial derivatives are well-defined and continuous.

At a minimizing ℓ*, first-order convex optimality says ∂_e E≥0 on ℓ_e=g_e and ∂_e E=0 on ℓ_e>g_e (indeed any variable can increase, and if interior both directions are feasible). Construct a planar U as above with total energy E_*. For any adjacent v,w joined by e, orientations give F_{w,e}=−F_{v,e}. At a vertex v with nonzero residual, U_v is exactly +(d_v/ℓ_e)F_{v,e} when e dominant and −(d_v/ℓ_e)F_{v,e} otherwise. For zero residual U_v=0. Therefore summing the local derivatives at the two endpoints yields the vector identity
  U_v−U_w = [∂_e E(ℓ*)/(2ℓ_e^*)] F_{v,e}.                     (5)
No approximate angle or choice of rotations enters this identity.

Let any primal compact-simplex optimizer w* be given (exists by parent). Put M=Σ r_e b_e b_e^T with r_e=T w_e/g_e². Its top eigenvalue is T t_G=T/E_*. The actual constructed X=UU^T/E_* is a dual optimizer: centered trace1 and min normalized squared flux at least1/E_*=t_G. For every such primal and dual pair their scalar product is squeezed to optimum:
 1/E_* ≤ Σ w_e Tr(XB_e) ≤ λ_max(Σ w_eB_e)=1/E_*.
Then equality of weighted spectral Rayleigh upper bound implies each column of U belongs to the top eigenspace of M (zero columns harmless): diagonalize M; equality of Σ column energies relative bound forces zero components in all strict lower eigenspaces. Consequently
 M U = (T/E_*) U.
For adjacent v,w removing e, choose S_e containing v. Every b_f with f≠e has identical v,w coordinates because their unique edge path is e; b_e difference exactly1. Hence (MU)_v−(MU)_w=r_e F_{v,e}. Combine with (5):
 r_e F_{v,e}=(T/E_*)(U_v−U_w)=(T/E_*)[∂_e E/(2ℓ_e)]F_{v,e}.
All flux lengths ℓ_e≥g_e>0, so division proves (2) for EVERY primal optimum. Existence already established, hence uniqueness. This also proves independence of ℓ* or planar construction in formula (2). Complementarity from the lower equality gives r_e=0 when ℓ_e>g_e, consistently with gradient condition (and trace constraint automatic).

In particular positive attainment equivalent to ∂_e E(g)>0 for all e. Necessity: if unique compact optimum all positive, then for any minimizing ℓ*, each lower inequality Tr(XB_e)≥1/E_* has equality (all w_e>0), forcing ℓ_e=g_e. Formula (2) now yields every gradient strictly positive. Sufficiency: if all ∂E(g)>0, convexity first-order inequality gives global minimum at g (indeed unique length minimum as well), and (2) makes every r positive. Even if ∂E(g) has negatives, original optimum cannot be positive by necessity; if all nonnegative including a zero, g minimizes but r_e^*=0 on every zero-gradient edge. This criterion is exact.

## 4. Evaluating the gradient at baseline g gives the graph-theoretic classification

At each branch vertex deg≥3, incident cut-branch sizes a_e (opposite v) are positive integers summing to n−1. Put g(a)=√(a(n−a)/n), symmetric and strictly concave on [0,n], g(0)=0. For a,b≥1 with a+b+1≤n−1,
 g(a)+g(b)>g(a+b+1).
To verify, multiply difference of squared sides by n. The diagonal squares give 2ab+2a+2b+1−n, and the cross term is 2n g(a)g(b)≥2(n−1) because every integer 1≤x≤n−1 has g(x)²≥(n−1)/n. Sum≥2ab+2a+2b+n−1>0. Also g is subadditive for a+b≤n by concavity and g(0)=0: g(a)≥a/(a+b)g(a+b) and analog for b. Fix any incident size a, aggregate the others into two nonempty groups of sizes b,c, preserving lower bound Σother g≥g(b)+g(c)>g(b+c+1)=g(n−a)=g(a). Thus every branch polygon inequality strict, d_v(g)=0, all its local gradient contributions zero.

A leaf v has d_v(g)=g_e and local squared residual g_e², gradient +2g_e. A degree2 vertex with edges e,f has d_v=|g_e−g_f| and local square (g_e−g_f)², gradient 2(g_e−g_f) on e. These are exact even at equality. Hence formula (3) for E(g), and half-gradient on an edge is:
 - sum of g_e from each leaf endpoint,
 - plus g_e−g_f from each degree2 endpoint (its other incident f),
 - plus zero from branch endpoints.
This is a purely combinatorial cut-size expression.

For a path, successive cut sizes 1,…,n−1, adjoining dummy zeros at endpoints, and g_i strictly concave. Thus half-gradient 2g_i−g_{i−1}−g_{i+1}>0, including single edge n2, giving positive optimizer as proved in parent.

If there are ≥2 branch vertices, choose any pair of nearest branch vertices in graph distance (so path interior all degree2). If joining path has one edge, both contributions zero. If length L≥2, enumerate its edges 1,…,L along path from first branch. Opposite cut sizes measured from first side are consecutive integers a,a+1,…,a+L−1 because every intermediate vertex has degree2. Therefore edge lengths g_i form strictly concave sequence when L>2 (for L2 no needed strictness). Positivity of half-gradient on first edge requires g_1−g_2>0; positivity on last edge requires g_L−g_{L−1}>0. Both impossible: discrete differences of concave sequence are nonincreasing, and for L2 they are the very same difference with opposite requested signs. Thus at least one gradient nonpositive, ruling out finite attainment. No assumption about rest of tree.

If exactly one branch hub, each arm is a path of length L to its leaf. Number cut vertices i from leaf increases 1,…,L; g_i=g(i). For L=1 half-gradient g_1>0 (leaf and hub). For L≥2 the leaf endpoint edge gradient is g_1+(g_1−g_2)=2g_1−g_2>0, and all intermediate edges (if present) strictly positive by concavity. At the last edge adjoining hub the only contribution is g_L−g_{L−1}, whose sign equals sign of g_L²−g_{L−1}²=(n−2L+1)/n. This is strictly positive iff L<(n+1)/2, equivalently integer L≤floor(n/2). Thus positivity on all edges iff all arms meet this bound. If n odd and L=(n+1)/2 then gradient zero and no finite attainment, not a strict boundary optimum. If longer, gradient negative, g not length-minimizer but necessity still rules out positive resistance optimizer. A tree with no branch vertices is a path. Exhaustion proves the claim.

## 5. Scope and source

Exact all-tree value via scalar convex QP and unique compact optimizer, equivalent complete finite-attainment classification; explicit formulas in every positive-attainment case from (2) with ℓ*=g and (3). General paths recover parent closed formula and logarithmic gain, double stars recover parent nonattainment. This is strictly stronger than an all-tree invariant supremum without existence. Stronger prior general conjecture already refuted by TrueTuring: retain attribution, no new general named solve count. This is a new candidate extension of the same program, no definitive first claim. No general weighted graph with cycles, no hardware conclusion.