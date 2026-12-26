# What small response tests determine

**26 December 2026 · Proposed theorems, internal adversarial review, partial Lean verification.** No external peer review or claim of priority.

[Read the 14-page manuscript](paper.pdf) · [Editable TeX](paper.tex) with [decoder](decoding.tex) and [robustness](robustness.tex) · [Prior art](prior-art.md) · [Checks and corrections](verification.md) · [Lean](formal/) · [Further results and questions](extensions.md)

## The question

An instrument lets you switch on a few sensors at a time. It reports a single number, the variance left after predicting a target. Can you infer what all the sensors together would achieve? When you cannot, how far apart can the answers be?

Consider five independent unit-variance Gaussian signals. The three sensors report $A+B$, $B+C$ and $C+D$. Imagine that the target is either $A+D+E$ or $A-D+E$. Every individual and pair test gives identical prediction errors, even with known independent noise added to the sensors. The endpoint sensors are independent and the middle sensor alone has no target information.

Switch all three on. Adding the outer readings and subtracting the middle one gives $A+D$ exactly. In the first world only $E$ remains unpredictable. In the other, the best estimate is half the difference of the outer readings. **The residual variances are 1 and 2.** What survives only in the combined experiment is the sign around a loop.

## The proposed tool

Form the support graph of the joint covariance, with the target as root. On every allowed sensor set retain the connected component of the root. The family must contain all singletons and all subsets of each allowed set. Pool the edges seen there and form the binary span $B$ of the cycles seen there. A sum of cycles keeps exactly the edges used an odd number of times. This matters because the corresponding sign products multiply.

Write $d$ for minimum distance from the root to a vertex of the indicated edge or cycle. The **first undetermined return length** is

$$
L=\min\left\{\min_{e\ \mathrm{unseen}}(2d(e)+2),\quad \min_{C\notin B}(2d(C)+|C|)\right\}.
$$

An empty minimum is infinite. The quantity is computable from the support and allowed groups before taking any readings. A path to a loop is paid for once in the size of a test, twice when measuring how soon its effect can return to the target.

## What the proofs give

Let $H$ be the positive definite sensor block with spectrum in $[a,b]$, $0<a<b$, and $g$ the nonzero vector of target covariances. The measured variance reduction on $S$ at scalar noise variance $t$ is $g_S^\top(H_{SS}+tI)^{-1}g_S$.

* **Two exact settings.** All readings at $t=0,1$ determine every reached local component up to changes of coordinate signs. Theorem 3.1 allows arbitrary strictly ordered profiles. Proposition 3.2 proves the universal ordering criterion. One setting can fail even with all entry magnitudes known.
* **Exact uncertainty on a prescribed connected graph.** Write $E_j(\phi)$ for the best uniform polynomial error of degree at most $j$ on $[a,b]$. The largest possible difference in $g^\top\phi(H)g/\|g\|^2$ between models agreeing on all tests, as a supremum over transcripts, is **$2E_{L-3}(\phi)$** for every continuous real $\phi$. It is zero if $L=\infty$. The first moment that can disagree has order $L-2$. Theorem 2.1 proves sharpness by folding a tridiagonal matrix into one missed part of the prescribed graph.
* **Applications.** For full prediction gain use $\phi(x)=1/x$. The worst-case gap for finite $L$ is $(1/a-1/b)((\sqrt b-\sqrt a)/(\sqrt b+\sqrt a))^{L-3}$. Half the gap is the optimal worst-case error. For a symmetric dissipative system use $\phi(x)=e^{-tx}$ to predict the impulse response from equilibrium measurements. Section 5 also gives a weighted budget algorithm and a quadratic number of adaptively chosen groups for exact decoding.
* **Fragility.** With vanishing positive tolerance, a different length $L_*$ counts missed simple paths and missed cycles with an access path, even when shortcuts exist. In the unit-coupling-norm model the exact limiting gap is $2E_{L_*-3}(\phi)$. Detecting a positive limit for the inverse is NP-complete even on graphs where two-sensor tests already suffice in exact arithmetic. This decision result concerns positivity, without a fixed tolerance gap.
* **Growing systems.** Section 7 uses a richer sweep of scalar loads and unrestricted support. If $q=k/n\to0$, $k\ge r$, and absolute discrepancies are asymptotically larger than $q^{r+1}$ but smaller than $q^r$, the diameter tends to $2E_{r-1}(\phi)$. Relative error shifts both powers down by one. The proof groups sensors, recovers low moments by inclusion-exclusion and constructs systems where the remaining information is spread over many weak couplings.

The ingredients overlap with known work on principal minors, tunable network loads, matrix decay and moment duality. The proposed advance is the exact connection between limited scalar measurements, attainable error on each graph, and stability as the measurements become imperfect. [The comparison](prior-art.md) identifies a simpler method when independent continuous loads are available.

## Try the graph calculation

The same square with a three-edge tail, rooted at the attachment or one step along the tail, gives different answers despite equal eccentricity, identical unrooted graph and visibility of every edge with three sensors. The following graph uses the second root.

```python
from cutoff import Graph, inverse_diameter

G = Graph(6, [(4, 1), (1, 2), (2, 3), (3, 4), (4, 0), (0, 5), (5, 6)])
print(G.sweep())                        # [(1, 4), (2, 6), (4, inf)]
print(inverse_diameter(6, 1, 4))       # 1/36, to floating point accuracy
print(G.vanishing(lambda S: len(S) <= 3))
```

* [cutoff.py](cutoff.py) computes exact $L$ from explicit maximal tests or nonnegative integer sensor prices. The separate $L_*$ enumeration is exponential.
* [decoder.py](decoder.py) implements exact rational reconstruction. `Decoder(n, k, read)` calls `read(frozenset_of_sensors, t)` only at loads 0 and 1. Its `predict(panel, load)` evaluates any allowed group at another nonnegative rational load without further readings. The rational implementation assumes rational weights. It is unsuitable for noisy input.
* [check.py](check.py), [independent.py](independent.py) and [experiments.py](experiments.py) provide exact and numerical checks. See [replay instructions](verification.md) for tested versions, counts and scope.

**Next question.** Do two fixed load settings retain the accuracy thresholds as dimension grows? The exact finite decoder can become ill-conditioned. The proof for growing systems uses load values that can depend on the desired accuracy.
