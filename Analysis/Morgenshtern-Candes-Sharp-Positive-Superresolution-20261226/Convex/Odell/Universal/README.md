# A common quotient and a common subspace

**26 December 2026 · research draft for independent evaluation**

[18-page paper](paper.pdf) · [Editable source](paper.tex) · [Further work and proof checks](HANDOFF.md) · [Earlier individual theorem](../README.md) · [Lean counterexample to Odell](../formal/README.md)

## The results

Fix a nonzero countable ordinal ξ, put λ = ω^ξ and take K = [0,ω^λ]. Work over the reals. For all separable spaces of Szlenk index at most λ, the paper gives

* **One quotient of C(K)** containing every such space linearly isometrically. Its dual has the Schur property.
* **One subspace of C(K)** admitting every such space as a quotient with the actual quotient norm.
* Both universal spaces have index ω^(ξ+1), the least possible. For every bounded operator A of index at most λ with separable range there are factorizations through a subspace of the first and through a quotient of the second, in each case with product of norms exactly ‖A‖. The domain can be nonseparable.

The two fixed spaces need not coincide. A quotient of C(K) cannot map onto Hilbert space in infinite dimension, since its dual embeds in ℓ₁. Likewise the fixed subspace could not contain Hilbert space. The paper does not assert complemented universality.

**At the compact-operator endpoint the least ordinal for a single quotient with the first factorization property is ω².** An entropy obstruction rules out every smaller interval, even just for positive compact diagonal operators on ℓ₂. For compact contractions with an added finite-dimensional identity head, Theorem 5 characterizes exactly which families work through one quotient of c₀. It covers all finite ranks at once. Allow any positive excess in the norm bound and even c₀ itself suffices for all compact operators. For the reverse order of operations we prove the upper bound ω² and leave optimality open.

**How many limit points matter?** For a family of norm-one compact maps between real Hilbert spaces, let \(m(A)\) be the multiplicity of the largest singular value. When K is infinite countable compact metric with \(d\) nonisolated points, one quotient of C(K) works precisely when the subfamily \(m(A)>d\) has countably many covering bounds for its adjoint images. This means its profiles of minimum net sizes are eventually bounded by one sequence, with precision \(2^{-n}\) at position \(n\). The other maps need no entropy restriction. Every extra limit point increases the admitted families. See [Theorem 9](multiple.tex).

**Which arbitrary compact spaces work?** For infinite compact Hausdorff K, one quotient of C(K) serves every compact operator precisely when the set of nonisolated points is infinite or \(|K|\ge\mathfrak d\), the dominating number. The least infinite \(\kappa\) for one quotient of \(c_0(\kappa)\) is \(\mathfrak d\). Already for countable K with finitely many nonisolated points, the least size of a family defeating every single quotient is the bounding number \(\mathfrak b\). The [cardinal proof](cardinals.tex) uses the definitions of these numbers. We make no assertion that either equals the continuum.

## In plain language

A quotient identifies two continuous functions when their difference belongs to a designated collection. The earlier paper chose this collection separately for each space to be represented. The new one can choose it once. For example one fixed quotient of the continuous functions on [0,ω^ω] contains every real ℓp for 1 < p < ∞ with its exact geometry.

The challenge is interference. We encode a space by a sequence of finite lists of measurements. The same tests must work even if we read a function with the instructions for a different space. At the first mismatch the reading is required to give exactly a scaled version of the last shared measurement. The scaling makes it possible to finish immediately with bounded values. Reversing the two operations requires a second idea. Finite lists of rounded readings include both possible rounding directions, so the true measurements can be recovered as averages. The resulting linear maps have norm at most one.

## Comparison and evidence

[Causey](https://arxiv.org/abs/1501.06885v1) already obtained the optimal exponent for abstract isomorphic universality. [Kurka](https://arxiv.org/abs/1507.03899v1) obtained abstract isometric universality with separable dual. [Causey and Navoyan](https://arxiv.org/abs/1805.02746v1) supply abstract operator factorizations through subspaces and quotients. The proposed strengthening combines the specific ordinal source, exact norms, the optimal index and one choice for each entire class. See [comparisons and references](cost.tex). The optimal exponent by itself is known. The complex statement gives arbitrarily small excess in the first factorization. Exact complex universality is impossible even for a particular two-dimensional target.

No external review or claim of priority. The [formalization](../formal/README.md) proves the earlier specific counterexample. These new common constructions are paper proofs. See the [reviews](reviews) and [finite checks](checks.txt).
