# Exact worst-case relaxation time of geometric-resolvent Metropolis chains on regular graphs

Internally reviewed manuscript, December 25, 2026. Two independent mathematical cold audits passed on the exact original candidate (17,850 bytes; SHA-256 054d830776b55c4bef4b993a3bb26b1683ae597b90ae17d42a6d95b038b9e215). Review receipts: Aldous-Metropolis-Cayley-Exact-Worst-Case-Director-Independent-Cold-Audit-20261225.md and Aldous-Metropolis-Cayley-Exact-Worst-Case-Taranenko2-Independent-Cold-Audit-20261225.md. This revision changes only status and prior-screen wording, no mathematics. No human referee acceptance or established external priority claimed.

## 1. Source and precise improvement over prior

David Aldous, *Metropolis on Cayley graphs*, March 2009, https://www.stat.berkeley.edu/~aldous/Research/OP/cayley.html , asks about the Metropolis chain based on simple random walk on a finite Cayley graph with invariant law μ_p of the original walk at an independent geometric time T_p−1. In particular the third listed clause asks for a decreasing bound for the relaxation time in terms of p and familiar graph parameters. The source's symbol τ(∞) is undefined; our bound does not require any interpretation of that symbol.

Alper Ferudun [2], October 9, 2026, already supplies negative answers to the first two clauses (both interpretations of the undefined symbol), explicit complete-graph formulas, and other estimates. His manuscript explicitly leaves the third decreasing upper-bound clause unanswered. Zixuan He [3], December 7, subsequently supplies a decreasing general upper bound for this third clause, \((d+1-p)/(1-\sqrt{1-p})^2\), as identified by direct priority review. The present result does **not** claim novelty for the original upper-bound answer or the negative answers. We determine the exact universal optimal function of degree and p, even among all finite connected simple regular graphs rather than only Cayley graphs.

Fix integer d≥2 and p∈(0,1), write q=1−p. Let G be a finite connected simple d-regular undirected graph, o any root, P its simple random walk kernel, and
\[
 \mu_G=p\sum_{t\ge0}q^t\delta_o P^t.
\]
This is the precise geometric convention of the source. The Metropolis kernel M_G has off-diagonal transition \(M_G(x,y)=d^{-1}\min(1,\mu_G(y)/\mu_G(x))\) for adjacent x,y, zero off adjacency, and diagonal making each row sum one. All μ_G(x)>0 by connectedness. Write its relaxation time as the inverse of the ordinary upper spectral gap \(1-\lambda_2(M_G)\), equivalently the supremum of variance divided by the reversible Dirichlet form. This is not the absolute spectral gap convention nor an assertion about total variation mixing time.

Define
\[
 \beta_d(q)=\frac{2q(d-1)}{d+\sqrt{d^2-4(d-1)q^2}},
 \tag{1}
\]
the unique number β∈(0,1) satisfying \(d\beta=q(d-1+\beta^2)\). Then the following holds.

**Theorem.** For every p∈(0,1), d≥2,
\[
 \sup_{\substack{G\ \mathrm{finite,connected,}\\
                    \mathrm{simple},\ d\text{-regular},\ o\in V(G)}}\tau_G(p)
 =\sup_{\substack{G\ \mathrm{finite,connected,}\\
                    \mathrm{simple}\ d\text{-regular Cayley}}}\tau_G(p)
 =\frac{d}{(1-\sqrt{\beta_d(1-p)})^2}. \tag{2}
\]
This is a supremum across arbitrary finite sizes, approximated by Cayley graphs of girth tending to infinity. The function on the right is strictly decreasing in p, tends to d as p↑1, and obeys
\[
 \frac{d}{(1-\sqrt{\beta_d(1-p)})^2}\sim
 \begin{cases}
 4/p,&d=2,\\[2mm]
 4(d-2)^2/(dp^2),&d\ge3,\quad d\ \mathrm{fixed},
 \end{cases}
 \qquad p\downarrow0. \tag{3}
\]
In addition, the universal optimal function is asymptotically \(d/(1-\sqrt{1-p})^2\) as d→∞ uniformly over p∈(0,1). For d=1 the only finite connected simple d-regular graph is K_2, whose ordinary relaxation time is \(1/(1+q)\). That degenerate case has the trivial decreasing (constant) upper bound one; it is not part of (2).

The proof has three steps: determine the stationary Metropolis gap on the infinite d-regular tree, show every finite d-regular chain has at least that gap by pushing down conductances along its universal cover, and approximate the tree gap by finite Cayley chains. These steps use no group expansion hypothesis.

## 2. Resolvent law and Metropolis operator on the regular tree

Let \(\mathbb T_d\) denote the infinite d-regular tree (the doubly infinite line for d=2), with root o and simple walk P_T. It covers every finite connected simple d-regular graph with specified root. The resolvent law \(\mu_T=p\sum_{t\ge0}q^t\delta_oP_T^t\) is a probability, radial by symmetry, and solves \(\mu_T=p\delta_o+q\mu_TP_T\).

Put \(\rho=\beta/(d-1)\). The quadratic \((d-1)q\rho^2-d\rho+q=0\) has a unique solution with \(0<\rho<1/(d-1)\): in β variables its polynomial \(q\beta^2-d\beta+q(d-1)\) is positive at zero, negative at one, and decreasing on [0,1] since 2q<d. Solving this equation gives (1). The per-vertex mass is
\[
 \mu_T(x)=C\rho^{|x|},\qquad C=\frac{p}{1-q\rho},\quad |x|=\operatorname{dist}(o,x). \tag{4}
\]
To verify, at each nonroot x the resolvent equation becomes \(C\rho^k=q(C\rho^{k-1}+(d-1)C\rho^{k+1})/d\), and at the root \(C=p+qC\rho\). Both hold by construction. The masses in (4) are summable because the size of shell k≥1 is \(d(d-1)^{k-1}\) and β<1; summing the resolvent equation shows total mass one. There is uniqueness of the finite signed solution, since the difference of two such solutions would satisfy ν=qνP_T, which contracts its ℓ^1 norm by at least the factor q<1. Thus (4) is indeed the resolvent law.

The tree Metropolis chain M_T has a transition 1/d from a nonroot vertex to its parent, transition ρ/d to each of its d−1 children, and remaining probability holding. At the root there are d children, each with transition ρ/d. Its reversible undirected edge conductance is \(\min(\mu_T(x),\mu_T(y))/d\); the stationary measure is (4).

Let \(\ell^2(\mu_T)\to\ell^2(V(\mathbb T_d))\) be the unitary map \(f\mapsto g=\sqrt{\mu_T}\,f\). The conjugate of \(I-M_T\) in counting measure is the bounded self-adjoint matrix
\[
 L=\frac{1+\beta}{d}I-\frac{\sqrt{\rho}}d A_T
      +\frac{\rho-1}{d}P_o, \tag{5}
\]
where A_T is tree adjacency and P_o is the rank-one orthogonal projection on the root coordinate. Check explicitly: every edge has off-diagonal \(-\sqrt{M_T(x,y)M_T(y,x)}=-\sqrt\rho/d\); nonroot diagonal \(1-M_T(x,x)=(1+(d-1)\rho)/d=(1+\beta)/d\); root diagonal equals ρ, so its increment over the baseline is \(\rho-(1+\beta)/d=(\rho-1)/d\). This calculation includes d=2.

The standard adjacency norm bound is \(\|A_T\|\le 2\sqrt{d-1}\); for completeness orient every tree edge toward a fixed infinite end, giving each vertex one parent and d−1 children. On finitely supported g, for each oriented edge from parent u of a child v (where parent means the neighbor toward that end), apply
\[
 2|g(u)g(v)|\le \frac{|g(u)|^2}{\sqrt{d-1}}+\sqrt{d-1}|g(v)|^2.
\]
Summing over all edges counts each vertex d−1 times as parent and once as child, proving the bound for the absolute adjacency quadratic form; extend by density. The self-adjoint operator norm bound follows. Hence the baseline (first two terms in (5)) has quadratic form at least
\[
 \lambda_* \|g\|_2^2,\qquad
 \lambda_*=\frac{1+\beta-2\sqrt{\rho(d-1)}}d
          =\frac{(1-\sqrt\beta)^2}d. \tag{6}
\]

The final term in (5) is negative rank one. It cannot create two independent directions below the baseline floor λ_*; the following elementary variational argument makes that precise. The stationary vector \(g_0=\sqrt{\mu_T}\) has norm one and satisfies Lg_0=0. Suppose some nonzero g orthogonal to g_0 has Rayleigh quotient <λ_*. Since the cross term \(\langle g_0,Lg\rangle\) is zero, every nonzero vector in the two-dimensional span of g_0,g has Rayleigh quotient <λ_*. But that span contains a nonzero vector whose root coordinate is zero, by one linear equation in two unknowns. On root-zero vectors the final term of (5) vanishes, and (6) is a contradiction. Thus
\[
 \langle f,(I-M_T)f\rangle_{\mu_T}\ge
    \lambda_*\operatorname{Var}_{\mu_T}f,\qquad f\in\ell^2(\mu_T). \tag{7}
\]

The constant is sharp. For k≥1, shell mass \(m_k=C d\rho\,\beta^{k-1}=B\beta^k\), with \(B=Cd/(d-1)>0\). The total undirected conductance between shells k and k+1 is \(m_{k+1}/d\), since every child in shell k+1 has one parent and moves there with probability 1/d. This formula also holds between shells 0 and 1. For any L≥1 take the finite support radial function \(f_L(x)=\beta^{-|x|/2}\) when \(1\le |x|\le L\), and zero otherwise. Then
\[
 E_{\mu_T} f_L^2=B L,\qquad
 0\le E_{\mu_T}f_L=B\sum_{k=1}^L\beta^{k/2}=O(1)
\]
as L→∞. The interior shell transitions k→k+1, k=1,...,L−1, contribute
\[
 \frac{B\beta^{k+1}}d(\beta^{-(k+1)/2}-\beta^{-k/2})^2
 =\frac Bd(1-\sqrt\beta)^2=B\lambda_*
\]
each to the Dirichlet form (once per undirected edge). The left and right boundary contributions are \(B/d\) and \(B\beta/d\) respectively. Thus the energy divided by variance tends to λ_*. Together with (7), the exact relaxation time on T_d is \(1/\lambda_*\).

## 3. Universal covering comparison, including all irregularity of the finite quotient

Let π:T_d→G be the usual graph covering map sending the tree root to o. One can construct it explicitly from nonbacktracking paths based at o; adjoining or removing the last path step gives the local d-neighbor bijections. Lifting then projecting simple random walk gives simple random walk on G. The same independent geometric clock therefore gives the identity
\[
 \pi_*\mu_T=\mu_G. \tag{8}
\]
If f is any real function on the finite graph and \(\tilde f=f\circ\pi\), then \(\tilde f\in\ell^2(\mu_T)\) and the variances agree by (8).

For each undirected finite-graph edge e={u,v}, its preimage edges form a bijective matching between the fibers π^{-1}(u) and π^{-1}(v): each tree vertex over u has exactly one neighbor over v, and conversely, by the covering's local neighbor bijection. Therefore
\[
 \begin{split}
 \sum_{\tilde e=\{x,y\}:\pi(\tilde e)=e}c_T(\tilde e)
 &=\frac1d\sum_{\tilde e:\pi(\tilde e)=e}\min(\mu_T(x),\mu_T(y))\\
 &\le\frac1d\min\!\left\{\sum_{\pi(x)=u}\mu_T(x),
                           \sum_{\pi(y)=v}\mu_T(y)\right\}
 =c_G(e).
 \end{split} \tag{9}
\]
All summands nonnegative; multiplicities are counted exactly by the bijection, even when the fibers are infinite. This is just the elementary inequality sum of minima ≤ minimum of sums, not an assumption that the Metropolis chains themselves project to each other. Generally they need not.

Write \(\mathcal E_T(g,g)=\frac12\sum_{x,y}\mu_T(x)M_T(x,y)(g(x)-g(y))^2\), equivalently sum over undirected edges with conductances defined above; same notation on G. Grouping the nonnegative sum by quotient edge in (9) gives
\[
 \mathcal E_T(\tilde f,\tilde f)\le\mathcal E_G(f,f).
\]
Combining with (7) and variance equality proves \(\tau_G(p)\le1/\lambda_*\), for every finite connected simple d-regular G and every root, hence all such Cayley graphs. The comparison applies despite any nonbipartiteness, bottlenecks or irregular cycles of G; the degree alone is fixed.

## 4. Sharpness within finite Cayley graphs

For each fixed d≥2 there exist finite simple d-regular Cayley graphs of arbitrarily large girth. Here an elementary explicit finite quotient argument suffices, avoiding any further residual-finiteness theorem.

Let \(\Gamma=\langle s_1,\ldots,s_d\mid s_i^2=e,\ 1\le i\le d\rangle\) be the free product of d copies of the group of order two, whose Cayley graph is T_d. Reduced words have no consecutive equal letters. Fix integer R≥2 and let B_R be the finite ball of reduced words of length at most R. For each generator, consider the involution on the infinite tree given by right multiplication by s_i; restrict its disjoint swaps to those with both endpoints in B_R and fix all unmatched vertices in B_R. This gives a permutation σ_i of B_R of order two. The assignments s_i↦σ_i define a homomorphism of the free product to the finite permutation group generated by the σ_i (using a right action convention, or equivalently reading the reversed word for a left action). Every nonempty reduced word of length at most R acts nontrivially on the empty word: following its successive letters always follows genuine tree edges, since every intermediate word has length at most R, and ends at the nonempty word. With the opposite action convention the reverse word has the same property. Thus there is no nontrivial reduced word in the kernel of length at most R. In particular the σ_i are nonidentity and distinct when R≥2. The finite image group's Cayley graph with these generators is simple, connected and d-regular, and has girth >R: a graph cycle would produce a nonempty reduced word of its length in the kernel, since a simple cycle cannot immediately traverse an edge back. The rooted balls of these graphs agree with T_d to any fixed radius once R is sufficiently large (e.g. R>2r+1 ensures ball radius r is faithfully embedded with its internal adjacencies).

For such a sequence G_R with root the identity, fix p and a finite-support tree function f_L from §2. For R sufficiently large, define it on the corresponding rooted ball of G_R and zero outside. For every fixed vertex in that ball or its adjacent shell, \(\mu_{G_R}(x)\to\mu_T(x)\): for each fixed t, the walks up to time t coincide in their rooted ball for sufficiently large R, matching these vertex probabilities; the geometric sum tail after t is at most \(q^{t+1}\) on each graph, uniformly in R. This proves pointwise convergence of the mass at each of the finitely many relevant vertices. By the finite support, all first and second moments of f_{L} converge, as do the finitely many conductance terms in its Dirichlet energy, since taking the minimum is continuous. Therefore the graph variance-to-energy quotient tends to that on T_d for this fixed trial. All variances are positive in the nontrivial trial case, so ratios converge.

First choose L large enough that the tree trial quotient is as close to \(1/\lambda_*\) as desired, then choose R sufficiently large to preserve that quotient to any further prescribed tolerance. Thus the supremum over finite Cayley graphs is at least \(1/\lambda_*\). Together with the universal bound, this proves equality (2). This is a supremum over finite sizes, not a claim that one finite graph attains the infinite-tree answer.

## 5. Parameter behavior

The relation q=dβ/(d−1+β²) is strictly increasing in β∈(0,1) for d≥2, because its derivative has the sign of d−1−β², positive for β<1. Hence β increases in q and decreases in p. The extremal relaxation time in (2) is strictly decreasing in p. As p↑1, q↓0 and β↓0 so it tends to d.

For small p and fixed d≥3, rearrange
\[
 q-\beta=q(1-\beta^2)/d,\qquad
 1-\beta=\frac{p}{1-q(1+\beta)/d}. \tag{10}
\]
As p↓0, β↑1, so \(1-\beta\sim dp/(d-2)\), giving (3) by \(1-\sqrt\beta=(1-\beta)/(1+\sqrt\beta)\). For d=2 the quadratic relation is \(q=2\beta/(1+\beta^2)\), equivalently \(p=(1-\beta)^2/(1+\beta^2)\). Then \(1-\beta\sim\sqrt{2p}\), giving \(d/(1-\sqrt\beta)^2\sim4/p\). This shows a genuinely different one-dimensional small-p order.

For large d, β≤q and β=q(d−1+β²)/d≥q(1−1/d). From (10),
\[
 1\le\frac{1-\beta}{1-q}\le(1-2/d)^{-1}\qquad(d\ge3).
\]
Also \(1+\sqrt q\le(1-1/d)^{-1/2}(1+\sqrt\beta)\), by β≥q(1−1/d). Therefore uniformly for p∈(0,1),
\[
 1\le\frac{1-\sqrt\beta}{1-\sqrt q}
 \le(1-2/d)^{-1}(1-1/d)^{-1/2}.
\]
This proves the claimed uniformly sharp large-degree asymptotic and quantifies the precision of the earlier upper bound from [3] at high degrees. The exact function (2) is itself no larger than \(d/(1-\sqrt q)^2\), already slightly sharper than the earlier upper bound, while attaining the exact universal optimum. For d=1 the elementary two-state resolvent masses are \(1/(1+q),q/(1+q)\); the off-diagonal Metropolis probabilities q and 1 give the stated ordinary gap 1+q.

## 6. Prior and methodological scope

[1] David Aldous, *Metropolis on Cayley graphs*, March 2009, https://www.stat.berkeley.edu/~aldous/Research/OP/cayley.html . Original geometric convention and third decreasing-bound question checked directly.

[2] Alper Ferudun, *On Aldous's Question about the Metropolis Chain on Cayley Graphs: Non-Monotonicity of the Relaxation Time*, EulerSolve Research Papers AMR-096-0008, October 9, 2026, DOI 10.5281/zenodo.23264844, https://eulersolve.org/papers/amr-096-0008/ . Prior negative answers to first and second clauses, p→1 endpoint d for Cayley graphs, explicit complete-graph formula (credited to earlier results), and lower estimates. Paper explicitly does not answer third clause. No priority claim here on these facts.

[3] Zixuan He, WRS-P004219-v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004219/v/1/ . Prior third-clause general decreasing upper bound \((d+q)/(1-\sqrt q)^2\), independently rediscovered by several workers. We explicitly credit this prior and claim only the stronger exact extremal formula, as distinct from the previously stated decreasing upper bound. An independent direct WRS comparison of the full visible text found no universal-cover comparison, exact tree gap, fixed-p supremum or sharp degree asymptotics in [3]. Priority remains provisional. The universal cover and regular-tree adjacency norm are classical, as are rank-one variational comparison and geometric Green functions. Our new candidate contribution is the projection comparison for the Metropolized conductances, exact resolvent spectral gap including its root perturbation, and proof of optimality among finite Cayley graphs for every degree and every p.

Indexed exact searches combining the source, universal cover, geometric stopped random walk and regular tree spectral gap did not find a matching exact formula. Independent direct WRS comparison of [3] including its visible full text found the ordinary decreasing envelope and endpoint, not the exact extremal theorem. This is a provisional priority screen, not a final certificate. No actual finite graph spectral numerical optimization is needed for proof; the finite quotient approximation is rigorous. The result does not propose a universal comparison to τ(0) or lim_{p→1}τ(p), which the prior negative examples already rule out, and makes no claim about monotonicity of relaxation time for each fixed graph. It identifies the optimal decreasing universal envelope, not a per-instance monotonicity property.
