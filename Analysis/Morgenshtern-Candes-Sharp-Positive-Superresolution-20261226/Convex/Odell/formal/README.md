# A counterexample on \([0,\omega^\omega]\) to Odell's Problem 4

**Predictor.odellOrdinal** in [OrdinalQuotient.lean](OrdinalQuotient.lean) gives an unconditional negative answer on the specified ordinal interval in E. Odell's [Problem 4, §3, preprint p. 11](https://arxiv.org/abs/math/9201219), *Illinois Journal of Mathematics* 36 (1992), 681–695.

For the specific ordinal interval \(K=[0,\omega^\omega]\) with its order topology, the theorem proves there is a closed real linear subspace \(N\subset C(K,\mathbb R)\) such that \(C(K,\mathbb R)/N\) contains a linear isometric copy of real \(\ell_2\) and fails \(c_0\)-saturation. The map is into the quotient of the entire function space. No assumption on existence of an auxiliary embedding, compact family of approximants or scalar pairing remains in the theorem.

The formal argument supplies its own direct ordinal construction. In particular, there is no appeal to the classification of countable compact metric spaces. The first five files also prove a separate version with an existentially specified countable compact metrizable space in place of this ordinal interval. The general Szlenk theorem, complex scalars, operator factorizations and convex approximation are outside the scope of this verification.

## Reading the statement

* Predictor.Stage is the subtype of Mathlib ordinals in universe 0 bounded above by \(\omega^\omega\). The initial segment starts at ordinal zero, includes its upper endpoint and inherits order topology. Predictor.compactStage and Predictor.stageCountable verify compactness and countability.
* Predictor.Square is Mathlib's real space of square-summable scalar sequences, expressed as lp with exponent 2.
* Predictor.NullSeq is ZeroAtInftyContinuousMap on discrete \(\mathbb N\) with values in \(\mathbb R\). This is \(c_0\) with the supremum norm, since the compact subsets of a discrete space are exactly the finite subsets.
* Predictor.Saturated states that each closed infinite-dimensional real subspace contains a closed linear subspace continuously linearly equivalent to NullSeq, with continuous inverse.
* Nonempty (Square →ₗᵢ[ℝ] (C(K,ℝ) ⧸ N)) asserts existence of a real linear norm-preserving map into the quotient by \(N\). Its closedness is proved.
* Predictor.ordinalHilbert supplies the representation of every separable real Hilbert space. Predictor.squareSeparable and Predictor.squareInfinite verify the properties of the concrete target.

## Construction

**1. Recording only changes.** Fix a sequence \(y_k\) dense in the open unit ball of \(H\). By Riesz representation a norm-one functional evaluates as \(\langle x,y_k\rangle\) for some unit \(x\). At accuracy \(\delta>0\) start with residual \(v=x\). Find the least remaining \(i\) with \(|\langle v,y_i\rangle|>\delta\). If there is none, stop. Record \(i\) and the sign \(\sigma\) of this inner product, replace \(v\) by \(v-\sigma\delta y_i\), and resume **at \(i\)**. Repetition is allowed. Squared residual norm drops strictly more than \(\delta^2\) since
\[
 \|v-\sigma\delta y_i\|^2
 =\|v\|^2-2\delta|\langle v,y_i\rangle|+\delta^2\|y_i\|^2
 <\|v\|^2-\delta^2.
\]
Each record contributes \(k\mapsto{\bf1}_{i\le k}\langle\sigma\delta y_i,y_k\rangle\). Later updates leave earlier predictions unchanged. Their sum approximates the target on **all** labels within \(\delta\).

For either sign, possible contributions tend pointwise to zero as \(i\to\infty\). Their union with zero is countable compact. A sum of a fixed finite number of such contributions, allowing zero padding, belongs to a countable compact family by continuity of addition. [Greedy.lean](Greedy.lean) proves the construction by induction on \(m\) with invariant \(\|v\|^2<m\delta^2\). Initially any \(m>\delta^{-2}\) suffices.

**2. Exact scalar recovery.** At level \(i\ge0\), use accuracy \(\delta_i=2^{-i}/(32\cdot 2^{i+1})\). For each norm-one \(b\) choose rows \(f_i\) with \(|b(y_k)-f_i(k)|\le\delta_i\) for every \(k\). Start with \(s_0=0\) and define coordinatewise
\[
 h_i=\operatorname{clip}_{[-1,1]}(2^{i+1} f_i-2s_i),\qquad
 s_{i+1}=2s_i+h_i .
\]
For fixed \(k\), set \(r_i=2^i b(y_k)-s_i(k)\). Then
\[
 h_i(k)=\operatorname{clip}_{[-1,1]}(2r_i+a_i),\quad
 r_{i+1}=2r_i-h_i(k),\quad |a_i|\le 2^{-i}/32.
\]
The initial bound \(|r_0|\le R=\|y_k\|<1\) gives \(h_i(k)\to0\) uniformly over all such choices for fixed \(k\). The estimate is \(|r_i|\le\max\{3/4,\ 1-(i+1)(1-R)\}\). Once \(|r_i|\le3/4\), the next two bounds are \(17/32\) and \(3/32\), after which the error controls the residual. Telescoping gives \(\sum_{i=0}^\infty 2^{-i-1}h_i(k)=b(y_k)\). [Odell.lean](Odell.lean) proves these estimates and summation of the corresponding operator series.

**3. Constructing the ordinal parameterization.** [Model.lean](Model.lean) defines a row as coherent at level \(i\) if it is an output \(h_i\) from one functional and a sequence of predictors tracking it through all levels. More general choices of predictor rows need not have the uniform decay used above.

[Registers.lean](Registers.lean) codes the general outputs at level \(i\) by a reader \(G\) of finite sets \(S\subset\mathbb N\). Each such output is \(G(S)\) for some \(|S|\le m_i<\infty\). For each fixed \(k\), \(G(S)(k)\) depends only on membership bits below some finite threshold. Indeed a single update is read from a singleton with cutoff at \(k\). Combining two records by tagging their elements with even and odd parity keeps their labels separate even in case of repeated predictor updates. This gives the visibility property for every pointwise binary operation, including the clipped recursion.

[OrdinalQuotient.lean](OrdinalQuotient.lean) replaces \(G(S)(k)\) by zero if its value is not attained at \(k\) by *any* coherent output at level \(i\). This operation depends solely on the one scalar and its coordinate. It preserves visibility and every coherent output. The modified reader takes only values of absolute value at most one, with uniform decay in \(i\) for each \(k\), even on codes that fail to represent coherent choices. There is no requirement that a modified row be coherent.

For any visible reader, readOrdinal in [Registers.lean](Registers.lean) constructs a continuous map on the ordinals whose values on \([0,\omega^m]\) include all readings of size at most \(m\). Other values are readings of arbitrary finite sets. At \(m=0\) take the constant empty reading. In the induction step split nonempty sets by their least element \(i\). The child reader takes \(T\) to the reading of
\[
 \{i\}\cup\{j\in T:j>i\}.
\]
The child readers are visible and their outputs eventually agree with the empty reading for each fixed coordinate, uniformly over \(T\).

[Blocks.lean](Blocks.lean) combines these child maps on the clopen intervals
\[
 (a_i,a_i+1+\omega^m],\qquad a_i=\omega^m(2i),
\]
below \(\omega^{m+1}\). At the outermost step the levels of varying depths \(m_i\) fit on disjoint blocks \((a_i,a_i+1+\omega^{m_i}]\) with \(a_i=\omega^{r_i}\), where \(r_i\) is strictly increasing and \(r_i\ge m_i\). Each such block lies below \(\omega^\omega\). In either step the child parameter on a block is the ordinal difference \(t-(a_i+1)\). Off the blocks use the limiting row, respectively the empty reading or zero. Continuity at a point outside every block follows by excluding finitely many early closed blocks and using uniform coordinatewise convergence on the rest.

The resulting continuous row map \(F:K\to\mathbb R^{\mathbb N}\) is bounded in absolute value by one in every coordinate and covers every coherent output at every scale.

**4. An actual quotient.** Let \(e_k\in C(K,\mathbb R)\) be the coordinate function \(t\mapsto F(t)(k)\), of norm at most one. For each norm-one \(b\), the weighted sum of evaluations at preimages of the corresponding rows \(h_i\) with coefficients \(2^{-i-1}\) has norm at most one and takes every \(e_k\) to \(b(y_k)\).

Pairing.subquotient in [Odell.lean](Odell.lean) takes the closed linear span of the pairs \((e_k,y_k)\) in the product with maximum norm. The scalar identities and Hahn–Banach give \(\|x\|\le\|e\|\) for every pair \((e,x)\) in this span. First projection is an isometry onto a closed subspace \(M\subset C(K,\mathbb R)\). Second projection induces a contraction \(Q:M\to H\). Approximating a direction to arbitrary accuracy and correcting the residual by a convergent series yields, for every \(x\) and \(\epsilon>0\), an exact lift of norm \(<\|x\|+\epsilon\). Hence \(M/\ker Q\) is linearly isometric to \(H\). Existence of norm-minimizing lifts is unnecessary.

[Representation.lean](Representation.lean) proves that \(N=\ker Q\), viewed in \(C(K,\mathbb R)\), is closed there and that the map \(M/\ker Q\to C(K,\mathbb R)/N\) is an isometry. It also supplies the dense directions and specializes to \(\ell_2\).

**5. Failure of saturation.** [Counterexample.lean](Counterexample.lean) proves that a bounded linear map from \(c_0\) to a real Hilbert space cannot satisfy \(\|T e_i\|\ge c>0\) for every unit coordinate vector. Choose signs of successive terms so squared image norm increases by at least \(c^2\) per term. The signed partial sums have norm at most one. This contradicts boundedness as soon as \(nc^2>\|T\|^2\). Such a coordinate bound would follow from a continuous linear isomorphism onto a subspace by the inverse norm. The isometric Hilbert image in the quotient is closed and infinite dimensional, so it witnesses failure of saturation.

## Replay

Use Lean 4.37.1 and Mathlib revision 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. All eight source files are included here. From that Mathlib checkout obtain the compiled imports if needed.

~~~sh
lake exe cache get Mathlib.Analysis.Normed.Module.HahnBanach Mathlib.Analysis.Normed.Group.Quotient Mathlib.Analysis.Normed.Operator.Banach Mathlib.Analysis.Normed.Operator.Prod Mathlib.Tactic.Linarith Mathlib.Tactic.Abel Mathlib.Analysis.InnerProductSpace.Dual Mathlib.Analysis.InnerProductSpace.l2Space Mathlib.Tactic.Positivity Mathlib.Tactic.Ring Mathlib.Topology.ContinuousMap.Compact Mathlib.Topology.Metrizable.Basic Mathlib.Topology.ContinuousMap.ZeroAtInfty Mathlib.SetTheory.Ordinal.Topology Mathlib.SetTheory.Ordinal.Exponential
~~~

Then, in this folder, run

~~~sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

[check.sh](check.sh) compiles the sources into a fresh directory with warnings treated as errors. It records toolchain and source hashes and checks all 83 theorem declarations against the [axiom audit](receipt.txt), including the unconditional final theorem. Both clean runs reproduced the same receipt. Every audited result depends only on propositional extensionality, classical choice and quotient soundness.
