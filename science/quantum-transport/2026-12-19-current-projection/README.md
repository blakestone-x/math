# Current projection and a finite number of switching energies

**19 December 2026 · Proposed proof · Fixed reservoir states**

In a reciprocal Fermi network, every feasible vector of particle and energy currents can be implemented using only reflections and disjoint swaps. With four one-mode terminals there are ten patterns. Moreover, **510 switching energies suffice** on the whole real line. The [sharper argument](switches.md) uses the additive structure of swap scores. This is a worst-case upper bound. It is independent of bias, temperature separations and efficiency target.

[One-page brief](brief.pdf) · [Projection checks](check.py) · [Primal and dual calculations](lp/README.md) · [Application to the power conjecture](../2026-12-19-two-probes/README.md)

## Three claims with different scopes

Fix $n\ge2$ terminals with positive integer mode counts $b_i$. At one energy take real occupations $f_i$ and symmetric transmissions $t_{ij}\ge0$ with $\sum_{j\ne i}t_{ij}\le b_i$. Define $j_i=\sum_{j\ne i}t_{ij}(f_i-f_j)$. These constraints relax those of a reciprocal unitary scatterer.

1. At that energy the vector $j$ is a convex combination of current vectors of mode permutations consisting of disjoint transpositions and reflections. The projection can only decrease the mean number of transmitted modes at each terminal.
2. For finite positive-temperature Fermi states $x_i=\beta_i(E-\mu_i)$, $f_i=(1+\exp x_i)^{-1}$, and measurable transmissions on the full real line, one can choose a **single** such permutation at each energy preserving the entire vector $\int (j,E j)\,dE$. With $L$ distinct terminal swap-count patterns, there is a piecewise constant choice with at most $\binom{L}{2}\,2(2^n-2)$ switches.
3. Consequently at fixed states the relaxation, the reciprocal unitary model and the piecewise permutation model have identical attainable integrated current vectors, including all exact probe balances. A finite-dimensional dual gives the exact optimal power as an infimum.

The selection in claim 2 preserves the integrated moments. It can change the pointwise currents. No conclusion is implied about smoothness, causality, noise statistics, fixed topology, shared hardware across energies or the full transmission matrix.

## 1. Compressing current paths

Discard edges with equal occupations. Orient all others downhill in occupation and carry flow $t_{ij}(f_i-f_j)>0$ along an oriented edge. Net outflow equals $j_i$. Whenever $i\to k\to j$ has both flows positive, subtract the smaller flow $q$ from both and add $q$ directly on $i\to j$. This leaves every divergence unchanged. The additional transmission is

$$
\frac{q}{f_i-f_j}<\min\left(\frac{q}{f_i-f_k},\frac{q}{f_k-f_j}\right).
$$

Thus the two endpoints free capacity and the middle terminal frees the entire subtracted capacity. Process terminals in order, removing all through flow at the selected terminal before moving on. Each such step deletes an incident edge there, and the shortcut is not incident there. At previously processed terminals it can only replace an outgoing edge by another outgoing edge or an incoming edge by another incoming edge. This proves finite termination and deals with zero currents. The resulting graph runs from positive to negative divergences, so it is bipartite.

Split the remaining transmissions among unit modes at each endpoint. For each edge greedily assign the minimum of its remainder and two available mode capacities until it is assigned. The degree constraints guarantee completion. This yields a rectangular substochastic matrix $X$ from source to sink modes. Complete it to

$$
\begin{pmatrix}
 X&\operatorname{diag}(\mathbf1-X\mathbf1)\\
 \operatorname{diag}(\mathbf1-X^{\mathsf T}\mathbf1)&X^{\mathsf T}
\end{pmatrix}.
$$

All row and column sums are one. The positive support has a perfect matching by Hall's condition, since the mass from any set of rows requires at least as many neighboring columns. Subtract the smallest matching entry along that permutation. Equal row and column sums persist and at least one positive entry vanishes. Repeat until the matrix is exhausted. Restrict each permutation to the original rectangle, swap the matched pairs and reflect every unused mode. The subtracted coefficients sum to one, proving claim 1. Deterministic ordering and lexicographic tie breaking use only finitely many tests and arithmetic operations. All mixture weights can therefore be chosen measurably.

**A matrix-level failure.** On three modes use the orthogonal reflector $I-2uu^{\mathsf T}/3$ for $u=(1,1,1)^{\mathsf T}$. Reflect a fourth mode. Each of the three internal edges has probability $4/9$. Their sum $4/3$ exceeds the maximum one in any mixture of reciprocal permutations. Yet at occupations $(3/4,1/2,1/4,1/8)$ the currents equal those of a first-to-third swap with weight $2/3$ and identity with weight $1/3$.

## 2. Finite purification

Write $F_a(E)=(j^a(E),E j^a(E))$ for the $L$ patterns, identifying equivalent mode assignments. Each entry is integrable because occupation differences decay exponentially at both tails. Let $K$ be the set of integrals of $\sum_a p_a(E)F_a(E)$ over measurable simplex-valued $p$. It is compact and convex. The simplex constraints define a weak-star closed subset of the finite product of unit balls of $L^\infty(\mathbb R)$, by testing against nonnegative $L^1$ functions. Banach–Alaoglu gives compactness and each integral is weak-star continuous. The same facts hold if some actions are forbidden on measurable sets, by requiring their weights to vanish there.

Fix a target $z\in K$. If it is on the relative boundary, take a supporting functional through it that is nonconstant on $K$. To attain that face, a mixture must use only actions maximizing the functional on $F_a(E)$ almost everywhere. Indeed the difference from the pointwise maximum is nonnegative with integral zero. Conversely any such mixture stays on the face. A measurable maximizer exists by finite tie breaking. Restrict the allowed actions accordingly. Repeat within the new affine hull until the target is in the relative interior. Dimension strictly decreases at each restriction.

Now assign distinct real numbers $c_a$ to the actions. With $\tau=\min_i\beta_i/2$ define the integrable tie-breaking payoff

$$
H_a(E)=c_a\exp(\tau E)\Big/\prod_i(1+\exp x_i).
$$

Maximize its integral over the remaining mixtures attaining $z$. Compactness gives an optimizer. The maximum as a function of the target is finite and concave on the last face. It has a supergradient at its relative interior point $z$ by finite-dimensional supporting hyperplane separation. Explicitly the hypograph has a supporting normal in the relative affine hull times the payoff axis. Its payoff component is nonnegative by downward closure and cannot vanish at relative interior. Rescale it to one. Therefore the optimizer maximizes a fixed integral of $H_a+\lambda\cdot F_a$ over all remaining mixtures for some $\lambda$. It uses only pointwise maximizing actions almost everywhere.

For each pair of patterns consider its first comparison in this lexicographic list that is not identically tied as a function on the real line. Such a comparison exists. Indeed multiply by the positive denominator $\prod_i(1+\exp x_i)$. A moment comparison is a sum of terms

$$
(a_S+b_S E)\exp\left(E\sum_{i\in S}\beta_i\right),
\qquad \varnothing\ne S\subsetneq\{1,\ldots,n\}.
$$

This follows by expanding each $f_i-f_j$ with the common denominator. The empty and full subsets are absent. Intercepts are absorbed in the coefficients and repeated exponents can be collected. The final comparison adds a nonzero constant times $\exp(\tau E)$, whose exponent is strictly smaller than every nonempty subset sum.

A nonzero exponential polynomial with distinct real exponents and coefficient polynomials of degrees $d_i$ has at most $\sum_i(d_i+1)-1$ distinct real zeros. Divide by one exponential and differentiate $d_i+1$ times to remove its polynomial. Each other polynomial keeps its degree since its exponent difference is nonzero. Induct with Rolle's theorem, starting with a single polynomial. The same argument proves linear independence. Thus each pair contributes at most $2(2^n-2)$ comparison zeros. On any component of the complement of the union, every first nontrivial comparison has fixed strict sign. The winning action is unique and constant there. Assign the finitely many endpoints to adjacent intervals. The optimizing mixture agrees almost everywhere with this pure choice. This proves claim 2, including targets on faces of lower dimension and coincident Fermi states.

This first argument gives a coarse count. For four single-mode terminals, $L=1+6+3=10$ from identity, single swaps and double swaps. There are at most $45\cdot28=1260$ changes, hence at most 1,261 intervals including the two tails. Particular targets can use far fewer. A [second proof](switches.md) improves this to 510 switches by counting alternating paths and cycles. The [counterexample](../2026-12-19-six-bands/fixed.md) uses just six transmitting intervals.

## 3. Continuum dual at fixed states

For each action let $p_a$ denote instantaneous power, $b_a$ the vector of probe particle and energy currents and $d_a=p_a-\eta E j_H^a$ the efficiency slack at a required efficiency $\eta>0$. All are linear in $F_a$. Include the all-reflecting zero solution and optimize with $\int b=0$, $\int d\ge0$. Then

$$
P_{\mathrm{opt}}=\inf_{u\in\mathbb R^{2(n-2)},\ \lambda\ge0}
\int_{\mathbb R}\max_a\{p_a(E)+u\cdot b_a(E)+\lambda d_a(E)\}\,dE,
$$

where $u$ is unrestricted. This describes positive engine optima for $\eta$ below Carnot. Indeed probe balance gives $\sum_{i<j}\int t_{ij}(x_j-x_i)(f_i-f_j)=(\beta_C-\beta_H)Q-\beta_C P\ge0$, so positive power implies positive heat.

To prove equality, weak duality gives one direction. Separate the compact convex set of attainable triples of integrals from the closed convex set $\{(p,0,d):p\ge P_{\mathrm{opt}}+\epsilon,\ d\ge0\}$ for any $\epsilon>0$. Take the separating functional larger on the second set. The coefficients on $p,d$ must be nonnegative by its unbounded directions. The power coefficient is strictly positive because the first set contains zero. Normalize it to one. The supremum on the attainable set is the integral of the pointwise maximum by finite measurable selection. This bounds the dual infimum by $P_{\mathrm{opt}}+\epsilon$. Let $\epsilon$ decrease to zero. No finite dual minimizer or strict feasibility assumption is needed.

## Replay and context

The current compression was proposed in Blake Stone's research handoff. Its proof here uses the classical bipartite matching decomposition. The purification step is related to A. Dvoretzky, A. Wald and J. Wolfowitz, [Elimination of Randomization in Certain Statistical Decision Procedures and Zero-Sum Two-Person Games](https://doi.org/10.1214/aoms/1177729689), *Annals of Mathematical Statistics* **22** (1951), 1–21. The proof above derives a finite switch count using the particular Fermi functions. This is an AI-assisted proposal, with no priority or formal verification claim.

Run with Python 3.11 or newer and assertions enabled. The first two commands use only the standard library. The third needs NumPy and SciPy.

~~~sh
python3 check.py
python3 count.py
OPENBLAS_NUM_THREADS=1 python3 lp/replay.py > /tmp/current-lp.csv
~~~

The [exact checker](check.py) includes a fixed witness, all occupations on a three-value grid for three selected matrices, 2,500 fresh randomized four-mode cases and 500 multimode cases. Seed 20261219. It checks capacity, divergence and matching reconstruction. No finite run establishes the purification argument. The [fixed-state LP comparison](lp/README.md) independently solves finite primal and dual programs and checks held-out inequalities against all patterns. A midpoint LP cannot by itself certify the continuum objective.

A useful next question is the smallest number of intervals actually required to attain an optimal power, as opposed to an arbitrary feasible point. The universal count is intentionally conservative.
