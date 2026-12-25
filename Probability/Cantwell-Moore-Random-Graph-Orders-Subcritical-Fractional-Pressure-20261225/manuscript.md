# Exact subcritical fractional-moment pressure and entropy fluctuations for sparse random graph orders, with a critical cavity limit and a correction to the Gaussian annealing formula

**Independently internally reviewed mathematical manuscript, December 25, 2026.** The exact original 32,124-byte draft passed two independent mathematical audits. This revision updates status only; the theorem and proof are unchanged. Scope: the full subcritical regime 0<λ<1 of the planted Erdős–Rényi comparison model, and the quenched mean/cavity limit at λ=1. This is not a solution of the supercritical cavity conjecture for λ>1. The normal-law implication for annealed entropy in the source is examined separately.

## 1. Source and results

George T. Cantwell and Cristopher Moore, *Belief propagation for permutations, rankings, and partial orders*, Phys. Rev. E 105 (2022), L052303, DOI 10.1103/PhysRevE.105.L052303, [arXiv:2110.00513v2](https://arxiv.org/html/2110.00513v2), Eqs. (3)–(10) and discussion following (10), conjecture that their Bethe cavity entropy gives the limiting quenched entropy of sparse planted comparison graphs for every fixed mean degree λ. They also use a normal approximation to log Z to connect annealed entropy to its mean and half its variance. We establish the exact pressure and fluctuations throughout the subcritical regime, identify the cavity limit in the regime of almost surely finite limiting trees (including the critical endpoint), and show that a central limit theorem, even with convergence of every moment, does not justify the proposed annealed-density identity. The discrepancy is of order λ already for small positive λ.

For each n, take an undirected simple graph G_n from G(n,λ/n) and orient each edge according to an independently uniform planted permutation (or equivalently the identity after relabeling). Let
Z_n=(number of permutations consistent with all edge directions)/n!.
It is the source's continuous-spin partition function and lies in [1/n!,1]. Let X_n=log Z_n. For a finite undirected graph H on s vertices, let O(H) be its acyclic orientations (equivalently those arising from total orders). For o∈O(H), let p_H(o) be the fraction of all total orders inducing orientation o, so p_H(o)>0. Define
Q_t(H)=Σ_{o∈O(H)} p_H(o)^{1+t}.
We use the real logarithm for the positive numbers p_H(o) to define this entire finite function even when t is complex.

For s≥1 let
a_s(t)=(1/s!) Σ_{T labeled tree on [s]} Q_t(T),
b_s(t)=(1/s!) Σ_{H labeled connected unicyclic graph on [s]} Q_t(H).
Set a_1(t)=1, and b_1=b_2=0. Define the power series
A_t(z)=Σ_{s≥1}a_s(t)z^s,  B_t(z)=Σ_{s≥1}b_s(t)z^s.
All coefficients are nonnegative for real t. A prime on A_t means z-derivative; a dot means t-derivative, to distinguish the two variables.

For 0<λ<1 define the open interval
I_λ={t∈R: t>−1 and λ max(1,2^{−t})<1}.
It contains zero and all nonnegative t. For t∈I_λ there is a unique positive x=x(t,λ) strictly inside the convergence radius of A_t, satisfying
x A'_t(x)=λ.
The existence in the interior at every t, not merely near 0, is part of the result.

**Theorem 1 (all admissible fractional moments, including exact prefactor).** For every compact real subinterval of I_λ, uniformly there,
E[Z_n^t]=exp(n f_λ(t)+g_λ(t)+o(1)),
where
f_λ(t)=−λ/2−1+log λ−log x + A_t(x)/λ,
g_λ(t)=3λ/2−λ²/4−A_t(x)+B_t(x)+½ log[λ/(x A'_t(x)+x² A''_t(x))].
The functions f_λ,g_λ are real analytic on I_λ, and f_λ(0)=g_λ(0)=0. The leading pressure limit also holds for t=−1 whenever λ<1/2, without a claim of an open analytic extension across that endpoint.

**Theorem 2 (exact entropy and fluctuation constants, all moments).** For 0<λ<1 let x_0=λe^{−λ}. Then
μ_λ=f'_λ(0)=dot A_0(x_0)/λ,
v_λ=f''_λ(0)=[ddot A_0(x_0)−(x_0 dot A'_0(x_0))²/(x_0 A'_0(x_0)+x_0² A''_0(x_0))]/λ>0.
The normalized random variable
(X_n−n μ_λ)/√n
converges in distribution and in every positive integer moment to N(0,v_λ). In particular E X_n/n→μ_λ and Var(X_n)/n→v_λ.

More generally, under the exponential tilt dP_{n,t}=Z_n^t dP/E[Z_n^t], for any t∈I_λ, the same CLT holds with μ_λ and v_λ replaced by f'_λ(t), f''_λ(t)>0. This yields the exact local large-deviation rate at every exposed value y=f'_λ(t), namely t y−f_λ(t); no global rate beyond the proved moment interval is asserted.

**Theorem 3 (critical endpoint and Bethe interpretation).** For 0<λ≤1 define x_0=λe^{−λ} and μ_λ by the convergent series dot A_0(x_0)/λ, including λ=1. Then X_n/n→μ_λ in probability and L¹. It equals the normalized exact tree Bethe entropy supplied by the almost surely finite Poisson(λ) Galton–Watson limiting rooted tree, with edges oriented by iid continuous ranks, so the population-tree cavity formula is exact throughout this regime. We do not assert arbitrary finite-loopy-graph BP fixed point convergence or the original supercritical conjecture.

**Theorem 4 (small-degree annealing obstruction).** As λ↓0,
f_λ(1)=−λ/4+O(λ²),
μ_λ=−(log 2)λ/2+O(λ²),
v_λ=(log 2)²λ/2+O(λ²).
Consequently
f_λ(1)−μ_λ−v_λ/2=−(1−log 2)²λ/4+O(λ²)<0
for all sufficiently small positive λ. The source's annealed-density formula cannot be an asymptotically exact consequence of a Gaussian central limit theorem for log Z_n, even with all moments. This does not contradict its empirically approximate use or the exact first-moment formula credited below.

Mandatory prior: Noga Alon, Béla Bollobás, Graham Brightwell and Svante Janson, *Linear extensions of a random partial order*, Ann. Appl. Probab. 4(1) (1994), 108–123, DOI 10.1214/aoap/1177005202, study fixed p, including log-normal CLT and an exact annealed product. The source explicitly credits them. Their fixed-p CLT is not a sparse p=λ/n variance formula, and we claim no novelty for the annealed product. Bollobás–Brightwell, *The structure of random graph orders*, SIAM J. Discrete Math. 10(2) (1997), DOI 10.1137/S0895480194281215, also prove Gaussian behavior via posts in a different range. The present statements give the complete subcritical pressure, explicit sparse CLT constants and critical quenched/cavity mean. Standard Cayley enumeration, labeled-component exponential formula, and elementary random-graph exploration are credited classical ingredients, not new discoveries.

## 2. The orientation tilt and stochastic domination

Condition on the undirected graph H. The random planted orientation o has probability p_H(o), and the conditional value of Z_n is p_H(o). Hence E[Z_n^t|G_n=H]=Q_t(H). This remains true in law if the original planted order is fixed to the identity, because the undirected random graph is exchangeable under vertex relabelings.

For disconnected H, the random relative orders within its components are independent and uniform: one can generate the total order by independent continuous labels on the vertices. Thus p_H(o) is the product of component orientation probabilities, Q_t(H) is multiplicative over components, and X_n is additive over components. In particular, the tree and unicyclic weighted species depend only on internal label order, so the exponential formula below applies.

Adding a single new edge refines the partition of total orders into orientations. Each old probability p is split into probabilities p q and p(1−q), with q∈[0,1]. For real t≥0,
2^{−t}≤q^{1+t}+(1−q)^{1+t}≤1.
For −1<t≤0 the inequalities reverse, and for t=−1 the refinement of nonzero atoms multiplies the contribution by either 1 or 2. Thus for every t≥−1 and all graphs H and edge e not already present,
min(1,2^{−t}) Q_t(H) ≤ Q_t(H+e) ≤ max(1,2^{−t}) Q_t(H).
At t=−1, only realizable orientations are counted; an empty atom is never inserted as 0^0.

Write p_n=λ/n and w_n=p_n/(1−p_n)=λ/(n−λ). Under the full orientation tilt by Z_n^t, the undirected graph has density proportional to the original independent-edge probability times Q_t(H). Conditional on all other edges, the odds of the remaining edge being present are
w_n Q_t(H+e)/Q_t(H) ≤ w_n max(1,2^{−t}).
Hence the conditional inclusion probability is at most
p_n^* = w_n max(1,2^{−t})/[1+w_n max(1,2^{−t})].
For an arbitrary deterministic ordering of the possible edges, condition instead on the previously exposed edges: the same upper bound follows by conditional expectation of the full conditional probability. A sequential coupling using an independent uniform variable per edge therefore couples this tilted graph as a subgraph of independent G(n,p_n^*). This is a law comparison, not an assumption of independent edges in the tilted model.

If t is in I_λ, or t=−1 with λ<1/2, there exists c<1 such that p_n^*≤c/n for all sufficiently large n. The same constant c can be chosen uniformly for a compact interval of allowed t. We record three consequences of subcritical domination, including elementary proofs to avoid relying on finer random-graph asymptotics.

1. For a fixed vertex, its component size in G(n,c/n) has a uniform exponential tail. Breadth-first exploration is dominated by a branching process with iid Bin(n,c/n) offspring: each exploration step reveals at most n fresh candidate neighbors. If total progeny is at least s, the sum of the first s−1 offspring counts must be at least s−1. Chernoff's inequality with parameter log(1/c)>0 gives an upper bound exp(−κ(s−1)), κ=−log c−1+c>0. The finite graph component inherits this bound.

2. The forest probability in G(n,c/n) is bounded below by a positive constant. For each simple cycle, its absence is a decreasing indicator in the independent edges; Harris's product correlation inequality gives a lower bound by the product of their individual absence probabilities. Each cycle of length j has probability (c/n)^j, and their summed expected number is at most Σ_{j≥3}c^j/(2j)<∞. For large n each individual probability is at most 1/2, and log(1−u)≥−2u for u≤1/2, proving a uniform positive lower bound. The tilted graph is a subgraph of such a graph, so its forest probability is at least this positive constant.

3. The probability of a component having at least two independent cycles is O(n^{-1}) in G(n,c/n). Every such component contains a connected bicyclic subgraph of excess one and minimum degree at least two: take a spanning tree plus two non-tree edges, then prune all leaves. In that subgraph, Σ_v(d_v−2)=2, so its degree≥3 kernel after suppressing degree-two paths is either one vertex of degree 4 (two loops), or two vertices of degree 3 (three links, or one link and a loop each). These finite kernel types have at most three path lengths; for s vertices the number of length patterns is O((s+1)^3). Each resulting unlabeled graph shape with s vertices and s+1 edges has at most n^s embeddings. The union bound Σ_{s≥1}O((s+1)^3) n^s(c/n)^{s+1}=O(n^{-1}) proves the claim. The event is increasing under adding edges, so the tilted law inherits this bound. Hence asymptotically all its components are trees or unicyclic, with probability 1−O(n^{-1}).

All constants may depend on compact t ranges and λ but not on n. In particular, restricting moment expectation to forests changes its log by O(1), and restricting to tree/unicyclic components changes its multiplicative value by 1+O(n^{-1}), uniformly over those t ranges.

## 3. Exact labeled-component generating functions

By multiplicativity established above and the elementary exponential formula for labeled disjoint unions,
E[Z_n^t; G_n is a forest]
=(1−p_n)^{binom(n,2)} n! w_n^n [z^n] exp(A_t(z)/w_n).
Indeed, each component tree of order s contributes s−1 edges, whose w_n-power is w_n^{s−1}; summing labeled connected objects in an exponential generating function gives Σ_s a_s(t)w_n^{s−1}u^s=A_t(w_n u)/w_n, then extract [u^n]. Similarly,
E[Z_n^t; every component is tree or unicyclic]
=(1−p_n)^{binom(n,2)} n! w_n^n [z^n] exp(A_t(z)/w_n+B_t(z)),
since a connected unicyclic component on s vertices has s edges.

The coefficient estimates needed below are useful independently. A tree on s vertices has at most 2^{s−1} acyclic orientations. For t≥0, Jensen's inequality gives
2^{−t(s−1)}≤Q_t(T)≤1,
while for −1≤t≤0 it gives
1≤Q_t(T)≤2^{−t(s−1)}.
By Cayley's formula, a_s(t) lies between s^{s−2}/s! times the two corresponding exponential factors. In particular a_s(t)>0, and on each fixed real compact t interval in [−1,∞) the absolute value of log(a_s(t)/λ) is O(s+1), uniformly in s. This follows also at s=1 by convention a_1=1 and for s≥2 by Stirling's formula. The radius of A_t is positive.

Each connected unicyclic graph can be obtained from a labeled tree on the same vertices by adding one edge, so the refinement inequality also gives, for real t≥−1,
0≤b_s(t)≤binom(s,2) max(1,2^{−t})a_s(t).
There is no concern over overcounting because only an upper bound is needed. This will imply convergence of B_t at any interior point of A_t.

## 4. Existence and uniqueness of the interior saddle via tilted component counts

We establish the interior saddle for any fixed admissible real t, including t=−1 when λ<1/2. This is needed because the coefficient radius bound based just on 2^{|t|s} would be insufficient to locate the saddle for arbitrary large t.

In the forest coefficient
F_n=[z^n]exp(A_t(z)/w_n)
the weight of a component-count profile m=(m_1,m_2,…) with Σ s m_s=n is
W_n(m)=∏_s (a_s(t)/w_n)^{m_s}/m_s!.
Dividing these weights by F_n gives exactly the component-count distribution under the tilted law conditioned on being a forest. By the domination results of Section 2 and the positive lower bound on its forest probability, there exist constants C,κ>0 such that for every s≥1, uniformly in n large,
E_{n,t}[n^{-1}Σ_{j≥s} j m_j | forest] ≤ C e^{−κ s}.
This is the expected fraction of vertices in components of size at least s, estimated by the exploration tail for each vertex and divided by the probability of the forest event.

Choose constants D,η>0 such that the event
Σ_{j≥s} j m_j/n ≤D e^{−η s} for every s≥1
has conditional probability at least 1/2 for all such n. Indeed take η=κ/2, apply Markov for each s, sum the resulting C D^{-1} e^{−κ s/2} bound over positive s, and choose D sufficiently large.

The number of profiles is at most exp(O(√n)); these profiles are integer partitions of n, and the elementary generating bound follows from
p(n)≤e^{h n}∏_{j≥1}(1−e^{−h j})^{-1}, h=n^{-1/2},
with log of the product at most Σ_{r≥1}1/(h r²)=π²/(6h). Therefore among the well-tailed profiles there is one, call it m^{(n)}, with
log W_n(m^{(n)})≥log F_n−O(√n).
The reverse inequality is trivial.

Put c_s^{(n)}=m_s^{(n)}/n. In every profile there are at most √(2n) nonzero m_s, since distinct positive component sizes have sum at least 1+⋯+r. Uniform Stirling error across all profiles gives
(1/n) log W_n(m)=Σ_s c_s[log(a_s(t)/λ)−log c_s+1]+o(1),
where c_s=m_s/n, 0log0=0. In fact log(n w_n)→logλ, Σ c_s≤1, and the total Stirling remainder is O(√n log(n+1))=o(n).

Along any subsequence, extract a further subsequence for which each c_s^{(n)} converges to c_s≥0. The uniform exponential tail gives Σ s c_s=1 and convergence of the functional
Φ(c)=Σ_s c_s[log(a_s(t)/λ)−log c_s+1].
For the first and last linear terms use |log(a_s/λ)|=O(s+1). For the entropy term, the individual c_s^{(n)} ≤ D e^{−η s}/s, so for large s, c_s^{(n)} log(1/c_s^{(n)}) is uniformly summable by monotonicity of u log(1/u) for small u. Thus along this subsequence (1/n)log F_n→Φ(c).

The limit c maximizes Φ among all nonnegative exponentially tailed vectors satisfying Σ s c_s=1. To see this, for any finitely supported alternative vector d, take m_s=floor(n d_s) for s≥2 and put all remaining vertices in singleton components; the corresponding c vector tends to d and the above Stirling formula has limit Φ(d). Since F_n is at least that individual profile weight, Φ(c)≥Φ(d). Every exponentially tailed alternative d is the limit of finite support truncations with all discarded vertex mass moved to singleton components. The same entropy-tail estimate gives convergence of Φ along these truncations, proving the maximization assertion.

Every c_s must be strictly positive. If some c_s=0, take any component size h with c_h>0, add a small u>0 at s and remove (s/h)u at h, preserving total vertex mass and nonnegativity for sufficiently small u. The gain at the empty coordinate is u log(1/u)+O(u), whereas the change at h is O(u), contradicting maximality. In particular c_1>0. Varying c_s and c_1 with a local mass-preserving perturbation in both directions now yields
log(a_s(t)/(λ c_s)) = s log(a_1(t)/(λ c_1)).
Thus, with x=λ c_1>0 (since a_1=1),
c_s=(a_s(t)/λ) x^s.
The exponential tail of c ensures Σ_s a_s(t)(x e^{η/2})^s<∞, so x lies strictly inside the radius of A_t, and Σ s c_s=1 is exactly x A'_t(x)=λ. The function x A'_t(x) is strictly increasing on its positive real convergence interval because a_1=1 and all other coefficients are positive, proving uniqueness. Consequently all subsequential limits of (1/n)log F_n agree, and
lim (1/n)log F_n=Φ(c)=−log x+A_t(x)/λ.
Using Stirling on the global factor from Section 3 gives leading pressure f_λ(t) in Theorem 1. The forest truncation changes its logarithm by only O(1), as established in Section 2.

This derivation uses actual subcritical tilted-profile tightness to rule out a boundary/condensation saddle. It does not assume that a saddle inside the radius exists from a formal generating function.

## 5. Uniform analytic saddle and exact prefactor

Fix real t₀∈I_λ. The interior saddle x(t₀,λ) from Section 4 remains an interior analytic saddle for t near t₀. We provide the coefficient analyticity detail, since t may be far from zero.

For each fixed tree T, the function log Q_t(T) is convex in real t (log of a sum of exponentials with slopes log p_H(o)). On any closed real interval strictly inside (−1,∞), its absolute value is bounded by C(s−1) by the bounds in Section 3. On a smaller concentric interval, the slopes of a differentiable convex function are bounded in absolute value by C' s, comparing to secant slopes to the ends of the larger interval. Consequently for real t sufficiently close to t₀,
Q_t(T) ≤ e^{C's|t−t₀|} Q_{t₀}(T).
For complex t, |Q_t(T)|≤Q_Re(t)(T). Thus the same uniform bound with |Re(t)−t₀| proves that A_t(z) is jointly analytic near t₀ on some complex z-disk strictly larger than the real saddle x(t₀,λ). The coefficient inequality for B_t in Section 3, together with |b_s(t)|≤b_s(Re(t)), proves the same for B_t. Since the derivative in z of z A'_t(z) is strictly positive at the real saddle, the implicit function theorem gives an analytic local solution x(t,λ') for t near t₀ and λ' near λ. For real parameters it is the same unique positive solution.

Let λ_n=n w_n=λ/(1−λ/n), and z_n=x(t,λ_n), so z_n A'_t(z_n)=n w_n. Choose t in a sufficiently small real compact neighborhood of t₀. Put
D_n=z_n A'_t(z_n)+z_n² A''_t(z_n)>0.
Its lower and upper bounds and those for z_n are uniform. Cauchy's coefficient formula gives
[z^n] exp(A_t(z)/w_n+B_t(z))
= z_n^{-n} exp(A_t(z_n)/w_n+B_t(z_n)) (1/(2π)) ∫_{−π}^{π} exp((A_t(z_n e^{iθ})−A_t(z_n))/w_n−i n θ + B_t(z_n e^{iθ})−B_t(z_n)) dθ.
The linear term in A_t cancels i n θ by the saddle equation. Its quadratic term is −D_n θ²/(2w_n), and uniformly for sufficiently small θ the remainder is O(|θ|³/w_n). The B_t difference is O(|θ|). On |θ|≤n^{-2/5} these errors are o(1) uniformly. The leading integral on this range is the Gaussian integral √(2π w_n/D_n)(1+o(1)). On the complement, positivity of the A_t coefficients and a_1=1 give
Re(A_t(z_n e^{iθ})−A_t(z_n))≤−z_n(1−cos θ),
uniformly. B_t is bounded on this circle, so the remaining integral is O(exp(−c n^{1/5})) for a suitable c>0. Hence
[z^n] exp(A_t(z)/w_n+B_t(z)) ∼ z_n^{-n} exp(A_t(z_n)/w_n+B_t(z_n)) √(w_n/(2π D_n)).
Uniformity holds on the chosen neighborhood, and a finite collection covers each compact real subinterval of I_λ. By Section 2, the tree/unicyclic truncated expectation differs from the full moment expectation by relative 1+O(1/n), uniformly on such compact subintervals.

We compute the leading exponent and constant. With x=x(t,λ), D=x A'_t(x)+x² A''_t(x), applying Stirling to the factor n!w_n^n and the saddle estimate gives
log E[Z_n^t]
=binom(n,2)log(1−λ/n) +n(log λ_n−1−log z_n+A_t(z_n)/λ_n)+B_t(z_n)+½ log(λ_n/D_n)+o(1).
Here binom(n,2)log(1−λ/n)=−λ n/2+λ/2−λ²/4+o(1), and λ_n=λ+λ²/n+O(n^{-2}). For the analytic function
h(t,λ')=log λ'−log x(t,λ')+A_t(x(t,λ'))/λ'
its derivative in λ' at λ is
1/λ−A_t(x)/λ²;
the derivative through x cancels by x A'_t(x)=λ. Consequently
n[h(t,λ_n)−h(t,λ)]→λ−A_t(x)
uniformly on the stated compact set. Collecting terms proves precisely f_λ and g_λ as stated. Since E[Z_n^0]=1, the expansion implies f_λ(0)=g_λ(0)=0. This also checks the normalization without needing a separate formula for the ordinary unicyclic generating function.

## 6. Exact fluctuation constants and exposed large deviations

Differentiate the analytic pressure function. With x=x(t,λ), D=xA'_t(x)+x²A''_t(x)>0, the first-order derivative through x again cancels, giving
f'_λ(t)=dot A_t(x)/λ.
Differentiating x A'_t(x)=λ yields
dx/dt=−x² dot A'_t(x)/D.
Substitution into the previous derivative gives
f''_λ(t)= [ddot A_t(x)−(x dot A'_t(x))²/D]/λ.
To prove positivity, expand the terms as sums over labeled tree T and orientation o, with positive weights W=p_T(o)^{1+t} x^s/s!, where s=|T|. Then ddot A_t=Σ W(log p)^2, x dot A'_t=Σ W s log p, and D=Σ W s². Cauchy–Schwarz gives the nonnegative difference; equality would require log p to be proportional to s for every positive-weight pair. Singletons have s=1 and log p=0, whereas two-vertex trees have orientations of probability 1/2 and log p=−log 2. Both have positive weight, so the difference is strictly positive.

Under the tilt at t, for any fixed real u, the moment generating function of Y_{n,t}=(X_n−n f'_λ(t))/√n equals
exp(−u√n f'_λ(t)) E[Z_n^{t+u/√n}]/E[Z_n^t].
The uniform moment expansion in Section 5 and ordinary Taylor expansion of f_λ imply convergence to exp(u² f''_λ(t)/2), because the g_λ difference tends to zero. The real moment generating function convergence in a neighborhood of zero implies weak Gaussian convergence. Uniform exponential moment bounds for Y_{n,t} and −Y_{n,t} at any small positive fixed u give uniform integrability of every fixed power, establishing all positive integer moments. For t=0 this gives Theorem 2. One need not differentiate a possibly nonuniform error term.

At t=0, Cayley's rooted tree series T(z)=Σ_{s≥1}s^{s−1}z^s/s! satisfies T(z)=z exp(T(z)) (classical rooted-tree decomposition or Lagrange inversion). Since x A'_0(x)=T(x), the unique saddle for λ<1 is x_0=λe^{−λ}. In particular D=λ/(1−λ) here. This yields the explicit constants in Theorem 2.

For completeness, if y=f'_λ(t) with t∈I_λ, the local exponential rate at y is the claimed t y−f_λ(t). For each ε>0 the moment identity and Markov give
P(|X_n/n−y|<ε)≤exp[n(f_λ(t)−t y+|t|ε+o(1))].
For the lower bound, under the tilted law at t, X_n/n→y in probability by its established CLT. Changing back to the original measure on that event gives
P(|X_n/n−y|<ε)≥exp[n(f_λ(t)−t y−|t|ε+o(1))] P_{n,t}(|X_n/n−y|<ε).
Take n→∞, then ε↓0. This proves the local rate at all exposed slopes in the moment domain without claiming a full large-deviation principle outside it.

## 7. Critical quenched limit and cavity interpretation

The identity for the tree entropy per vertex persists at λ=1, although the fractional-pressure proof above requires strict subcriticality. We give a separate direct argument valid for 0<λ≤1.

For a finite graph component C and its planted orientation o, let Z(C,o)=p_C(o). The negative conditional mean of log Z(C,o) is the Shannon entropy of the random orientation, so
0≤E_o[−log Z(C,o)]≤|E(C)|log 2.
This uses only that the orientation has at most 2^{|E(C)|} outcomes. Consequently for components of size greater than R in G_n, the expected magnitude of their normalized total log-partition contribution is bounded by
(log 2)/(2n) E Σ_v d(v) 1{|C(v)|>R}
= (log 2)/2 E[d(V_n) 1{|C(V_n)|>R}],
where V_n is a uniform vertex. Its degree has uniformly bounded second moment. For each fixed R, the probability that the uniform vertex has component size more than R converges to the corresponding probability for a Poisson(λ) Galton–Watson rooted tree. This follows from breadth-first exploration stopped after R+1 discovered vertices: the finite collection of binomial offspring counts converges to independent Poisson(λ), and the probability of an internal collision tends to zero. At 0<λ≤1 the limiting tree is finite almost surely, so by Cauchy–Schwarz the preceding bound tends to zero as R→∞ uniformly in the n→∞ limit.

For components of size at most R, each vertex's contribution log Z(C,o)/|C| is bounded in absolute value by log(R!)/1, and determined by the finite exploration stopped after R+1 vertices together with the independently sampled order marks of those vertices. The average of these bounded truncated contributions converges in mean square to the expectation on the limiting rooted tree. For clarity, its first moment follows from the same finite exploration limit. For its second moment, choose two independent uniform vertices and jointly explore both components up to R+1 vertices. The two investigations intersect or have an exposed connecting edge with probability O_R(1/n), and the joint binomial offspring laws then converge to independent Poisson(λ); the independent continuous vertex marks also converge jointly. Thus the two limiting truncated scores are independent, so the variance of the average tends to zero. This argument covers cyclic components of bounded size as well, whose occurrence at a uniform root tends to zero. The uniform L¹ tail bound then proves X_n/n convergence in probability and L¹ to the expectation E[log Z(T,o)/|T|] on the finite limiting rooted tree. 

The size S of that tree has Borel probabilities
P(S=s)=s^{s−1} λ^{s−1}e^{−λ s}/s!, s≥1,
and conditional on size s its unrooted topology after uniform labeling (with a uniform root) is a uniform labeled tree. This is the standard Poisson branching-process tree law, following by the rooted-tree generating function or direct product-offspring probabilities. The continuous planted labels orient edges exactly as before. Hence the expectation is
Σ_{s≥1} (s^{s−1} λ^{s−1}e^{−λ s}/s!) (1/s) [uniform labeled-tree mean of Σ_o p_T(o) log p_T(o)]
=dot A_0(λ e^{−λ})/λ.
At the critical endpoint λ=1 the series converges absolutely: the conditional entropy is at most (s−1)log 2 and the Borel probabilities sum to one. This proves the asserted critical formula.

On each finite tree, the source's cavity distribution is exact, and its normalized Bethe entropy (Eqs. (4)–(9)) equals log Z/size by the tree marginal factorization. Since the locally limiting rooted tree is finite almost surely for λ≤1, the exact tree cavity population has precisely this root-component-normalized entropy, proving the stated Bethe population interpretation in the entire regime. Equivalently, summing the local Bethe vertex shares on a finite component gives log Z, and a uniform root on that component gives log Z/size in expectation. These shares are integrable under the critical tree law: a marginal density on a component of size s is a mixture of order-statistic densities bounded by s, and a two-coordinate marginal is bounded by s(s−1) (each fixed rank-pair density has that bound by the probability mass polynomial formula). Their differential entropies therefore lie between −log s and 0, or −2log s and 0, respectively, for Lebesgue unit-cube reference. The root Bethe share is bounded in magnitude by a constant times (1+d_root)log s. The Borel tail O(s^{-3/2}) at λ=1 gives finite E[(log S)^2], while root offspring degree has finite second moment; Cauchy–Schwarz proves integrability. This justifies identifying the population Bethe entropy as the expected root share rather than assuming an interchange of unbounded entropies.

The original paper's numerical finite-graph BP may depend on how a loopy component's fixed point and polynomial approximation are chosen; no general assertion about those algorithms is needed for our exact finite-tree population limit. At λ>1 the limiting tree has a positive probability of being infinite, and the giant graph component cannot be discarded from the entropy. The present method does not establish the supercritical conjecture.

## 8. Small-degree expansion and the Gaussian annealing issue

For the labeled-tree coefficients a_1(t)=1 and a_2(t)=2^{-t}/2, since the two-vertex tree has two equiprobable orientations. Analyticity and a common positive radius for t on a fixed neighborhood of [0,1] give
A_t(x)=x+2^{-t}x²/2+O(x³)
and the saddle equation x A'_t(x)=λ implies
x=λ−2^{-t} λ²+O(λ³)
uniformly on a complex t neighborhood of [0,1] and small λ (the analytic implicit function theorem at x=λ=0). Substituting in the pressure expression gives
f_λ(t)=λ(2^{-t}−1)/2+O(λ²).
The remainder is analytic uniformly on a complex neighborhood of t=0, so its first and second derivatives at zero are O(λ²), by Cauchy estimates. Evaluating at t=1 and differentiating at 0 gives all three expansions of Theorem 4. In particular,
f_λ(1)−f'_λ(0)−f''_λ(0)/2
=λ[-1/4+(log2)/2−(log2)^2/4]+O(λ²)
=−λ(1−log2)^2/4+O(λ²).
Since 0<log2<1, the leading coefficient is strictly negative.

For reference, the source's annealed density is already exactly known. In the identity-planted order, a candidate permutation π is consistent precisely when none of its inversions is an edge. Hence
E Z_n=(1/n!) Σ_π (1−p_n)^{inv(π)}
=(1/n!)∏_{j=1}^n [1−(1−p_n)^j]/p_n,
by the classical inversion generating product (credited to Alon–Bollobás–Brightwell–Janson in this model). Taking p_n=λ/n and logarithms gives the source Eq. (10),
lim n^{-1}log E Z_n=1−logλ+∫_0^1 log(1−e^{−λ u})du,
also equal to f_λ(1) by Theorem 1 for λ<1. No new priority for this first moment is asserted. The point is that the source's proposed Gaussian approximation to the first exponential moment is not an asymptotically exact formula for this density despite the actual Gaussian fluctuation theorem. Central-limit convergence controls O(n^{-1/2}) tilt scales, whereas E exp(X_n) involves a tilt of size one and the complete nonlinear pressure.

## 9. Priority and scope

The primary current source arXiv2110.00513v2 Eqs. (3)–(10), especially the explicit cavity conjecture and normal approximation immediately following (10), were checked directly. Its Ref.17 ABJJ1994 primary abstract and theorem discussion explicitly concern fixed p for the log-normal result; its exact first-moment inversion product is prior. Its sparse normality remark is acknowledged; the result here supplies the full subcritical regime with explicit constants, all moment convergence, and exact fractional-moment pressure and prefactor. We do not claim first observation of a sparse Gaussian central-limit phenomenon already described as straightforward for sufficiently small λ in the source, nor do we claim the projected Bethe identity for λ>1. Conventional exact-title and alternate-term searches, internal GitHub source-ID check, and direct World Research State searches of exact2110.00513, random graph orders quenched entropy and Cantwell Moore partial orders yielded no matching distinct result. This is a provisional novelty screen, not a priority certificate. Classical tree enumeration, Harris inequality, moment-generating convergence and analytic saddle methods are not claimed as new. No Lean or human peer review is claimed.

**End of independently internally reviewed manuscript.**
