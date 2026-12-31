# Verification

Two independent mathematical reviewers passed the all-rank analytic theorem, and the improved higher-dimensional weighted-age Gram argument was also independently reviewed. The latter was developed during the review process. No numerical eigenvalue computation is used in the proof.

The independent finite recurrence check covered 120 stage/cutoff cases in dimensions 2–5 with overlapping active seed cliques, including 2,434 degree comparisons, 224,028 pair comparisons and 1,709 birth checks. These diagnostics test the combinatorial recurrences, not the analytic convergence theorem.

To verify the argument directly:
1. Each active clique containing one old vertex has $d$ children containing it. Each containing two old vertices has $d-1$ children containing both. Each new vertex has $d+1$ parents and is incident to $d+1$ new active cliques.
2. The old-to-late Gram diagonal is exactly $(d^m-d^k)D_k$; the off-diagonal is supported only on old edges. The planar estimate uses entrywise domination by $O(m)A_k$.
3. In dimensions at least three, weight each old edge by $(d-1)^{-\max(j(u),j(v))}$. The weighted oriented adjacency norm is uniformly bounded because the number of younger neighbors born at time $t$ is $O(d^t)$ and $d/(d-1)^2<1$.
4. Use rectangular dilation, Weyl eigenvalue perturbation, the square-root inequality and positive/negative clipping, padding by zeros. This works irrespective of rectangular dimensions and rank.
5. With $k=\lfloor m/2\rfloor$, the explicit bounds in the manuscript imply the stated uniform rates.
6. The original MathOverflow second-eigenvalue question has an earlier accepted ordinary proof and recorded formalization; this paper explicitly credits it. See the [prior dossier](https://www.trureturing.org/research/radsarar-anando-2026-apollonian-second-eigenvalue/), whose scope excludes the adjacent quantitative and additional rank questions.

The proof uses standard spectral perturbation inequalities and nonnegative-matrix norm bounds. Priority checks are bounded rather than exhaustive, and the mathematical reviews are independent internal reviews, not formal publication or external peer review.

A separate reproducible exact check is included as `verify_recurrences.py` (Python 3, standard library). Running it returned `{'birth': 2236, 'degree': 1683, 'pair_common_late': 37465, 'vertex_incidence': 3361}`. This check uses distinct seed active-family sizes in dimensions 2–5, including one isolated inactive seed vertex. It does not test numerical eigenvalues.
