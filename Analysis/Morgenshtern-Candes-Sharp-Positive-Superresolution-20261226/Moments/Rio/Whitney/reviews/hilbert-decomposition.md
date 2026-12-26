# Independent audit of the unconditional decomposition criterion

Review of Theorem 9, decomposition.tex at SHA-256 5f84fbcea8bc7794424293b3962c89c6403f1bb8e15583861f28f0a2aa967cb4, 26 December 2026. I checked this proof against the weighted iteration, the endpoint and analytic approximation arguments, Johanis Proposition 16, and Wang Theorem 1.3.

**Verdict.** The three equivalent properties follow under the countable unconditional finite-dimensional Schauder decomposition hypothesis. The analytic consequence is justified. The necessity argument needs no decomposition. I find no mathematical gap.

## Necessity, lines 3–40

The first implication is immediate. The closed data set is the complement of the open union of the punctured balls. Adjacent centers \(2^{-n}e,2^{-n-1}e\) have distance \(2^{-n-1}\), exceeding the sum of the two radii. Other pairs are farther relative to the larger radius. For a center \(a_n\) and another site at distance \(d\), \(2^{-3n}\le512d^3\). This controls each nonzero term in the value difference, even for two centers. In fact the assigned field satisfies a global cubic difference estimate with both positive-order differences vanishing. Continuity of the first and second derivatives at zero bounds them on one neighborhood, which contains the entire chosen ball for large \(n\). At each boundary point the extension vanishes by its prescribed values. A fixed smooth threshold for this one \(n\), with bounded first and second derivatives, yields a function identically zero on some neighborhood of each boundary point. Pasting by zero is therefore \(C^2\) and has bounded Hessian on all of \(X\). No uniform neighborhood of the whole boundary is needed.

For the zero space the constant one is a nonzero bump of bounded support. The finite-dimensional cases reduce by equivalent norms to Euclidean ones, including the analytic construction.

## Preparation, lines 42–89

Unconditional convergence gives uniform bounds on finite signed sums by uniform boundedness and hence on all scalar multipliers of modulus at most one, by convexity and convergence of tails. The displayed supremum is an equivalent norm. In this norm composition of two block multipliers proves the claimed contractivity. All second-order hypotheses persist under equivalent renorming, since derivatives of positive orders use the bounded comparison constants and the little-oh conditions are unchanged.

The original bump has bounded first derivative by integration from a fixed point over a bounded support ball, and vanishing gradient off its closed support. Composing with a smooth clipped threshold preserves boundedness of the two derivatives. For \(\Phi\), the terms with \(2^j\) sufficiently small are \(4^j\), and all sufficiently large indices are zero. On the transition range there are at most \(C(a,b)\) indices, with \(2^j\) comparable to \(\|x\|\). These observations prove both growth bounds and the two derivative bounds. At zero the quadratic upper bound gives differentiability with derivative zero. The gradient bound gives continuity there. Line integration, splitting any segment at a crossing of zero, gives the global derivative Lipschitz bound. For \(\Psi\) the lower cutoff \(j\ge0\) gives smoothness through order two at zero and the extra one supplies the lower bound on bounded radii.

Failure of dual norm convergence for \(\ell\ne0\) gives arbitrarily late tails with \(\|Q_j^*\ell\|\) bounded below. A partial sum of each such tail captures its value up to a smaller fixed tolerance while remaining in the unit ball by block contractivity. Repeat beyond the retained blocks. Switching block signs is an isometry of the renormed space, so every signed sum has the asserted linear lower bound. The one-step centered-difference bound gives \(\mathbb E\Phi(S_k)\le\mathbb E\Phi(S_{k-1})+C\) for the signed partial sums. The quadratic lower estimate instead forces growth of order at least \(k^2\). This proves the requisite strong convergence on the dual directly. In particular no shrinking hypothesis is tacitly assumed.

## Delayed truncation, lines 90–132

Finite-dimensional heads have compact closed bounded balls. The strongly convergent dual tails are uniformly bounded, thus converge uniformly on the compact image of \(DF\) there. Strictly increasing \(N_j\ge j\) can be chosen. Since \(\|Q_j\|\le1\), once \(\|Q_jx\|\) is strictly below the inner plateau radius times \(r\), all sufficiently late cutoffs are identically one on a common neighborhood. The map \(T\) genuinely takes values locally in a finite head and is \(C^2\).

Writing \(m_i(x)\) for the multiplier of block \(i\), and \(D_i\) for the block projection, the differentiated truncation has terms
\[
 DT(x)h=\sum_i m_iD_i h+\sum_i Dm_i[h]D_i x,
\]
\[
 D^2T(x)[h,k]=\sum_i D^2m_i[h,k]D_i x+
      \sum_i Dm_i[h]D_i k+\sum_i Dm_i[k]D_i h .
\]
The earliest index \(j_0\) of closed support exists because the cutoff is eventually one. Before it the cutoffs vanish locally. Hence \(m_i-1\) and all multiplier derivatives vanish for \(i\le N_{j_0}\). Every multiplier-derivative term containing \(x\) sees only \(Q_{N_{j_0}}x\), of norm bounded by \(\|Q_{j_0}x\|\le br\). Apply contractivity to the coefficients scaled by their common supremum, using \(\|Dm_i\|\le C/r\) and \(\|D^2m_i\|\le C/r^2\). The remaining unit-vector terms are bounded directly. This proves the full operator estimates with no dependence on how many cutoffs are active. The delay ensures
\[
 \|Q_{N_{j_0}}^*DF(x)\|
 \le \|Q_{N_{j_0}}^*DF(\Pi_{j_0}x)\|+
       L\|Q_{j_0}x\|\le (1+b)Lr.
\]
The codomain support of \(DT-I\) and \(D^2T\), rather than the support of their input directions, is what is used here.

## Convolution and composition, lines 134–161

Choose, for example, even smooth probability densities supported compactly in each open unit ball. The random series is absolutely convergent by the prescribed summable amplitudes and has zero expectation. Each evaluation on the smaller ball stays inside the original domain, and \(F,DF\) are bounded there by integration of the Lipschitz-derivative estimate from zero. The uniform Taylor remainder gives the stated estimates for \(F_0\), including differentiability under the expectation. Equivalently, integrate the scalar expression \(DF(x+Y)[h]\) and bound the remainder uniformly by \(L\|h\|^2/2\).

On each finite head, extend the bounded Borel input by zero and average over the independent tail. The finite-head distribution has a smooth compactly supported product density with positive scale factors, so convolution is smooth. The restriction Hessian norm is at most the derivative Lipschitz constant \(L\) in the given norm. No uniform bound on derivatives of the densities is required. This is a single consistent convolution for all finite heads, so there is no ambiguity where the locally chosen head changes.

For \(G=F_0\circ T\), the derivative difference is
\[
 DF_0(Tx)-DF(x)+DF_0(Tx)(DT-I).
\]
The first term is bounded by \((1+b)Lr\), the second by the tail estimate \(2(1+b)Lr\) times a bounded operator norm. The Hessian term with \(D^2T\) uses the same tail estimate and costs \(O(L)\). The other term is bounded by \(L\|DT\|^2\) by the finite-head estimate. Taylor at \(x\) gives the value bound using the small dual tail on \(T(x)-x\). The one-scale regularization is consequently valid with a constant independent of the radius, tolerance and input function.

## Cutoffs, gluing and analyticity, lines 163–214

For the obstacles the comparison follows from \(\Phi\ge c\|\cdot\|^2\) and \(\|x-a\|^2+\|x-b\|^2\ge1/2\). The centered-difference inequality is in the correct direction for each supremum and infimum. Iterating the upper obstacle down toward a twice-sided centered-difference estimate preserves both barriers, giving the \(C^{1,1}\) separator by the finite-dimensional slice proof. Its global derivative bound follows also from bounded values and a global derivative Lipschitz bound. The ball approximation with small enough tolerance followed by clipping restores the plateaus. Smoothing on a larger ball before pasting by zero leaves a genuine collar. In particular no fixed small ratio between outer and inner radii for the original bump was needed.

The bounds on \(\Psi\) give both derivative-to-weight inequalities for \(\Psi^{3/2}\) and the cubic growth used to compare polynomials in the weighted lemma. The countable decomposition implies separability, so countable partitions suffice. The assumptions on \(D^2F\) off the closed set in the local argument only require the residual approximants and cutoffs to be \(C^2\). Their derivative constants are independent of site and scale. The \(C^2\) conclusion imposes no uniform continuity of Hessians on bounded sets.

A separating polynomial is taken with zero constant term as usual. On the unit sphere at least one homogeneous component has absolute value at least \((\inf|P|)/n\). Each \(2N/i\) is even, so \(U\) is nonnegative, homogeneous of degree \(2N\), and bounded below on the sphere. The same remains true after equivalent renorming. A smooth scalar cutoff of \(U\) has bounded derivatives on its bounded support. Each finite truncation of \(T\) is then described by finitely many translated polynomial coordinates and smooth scalar operations. The convolution is smooth on that head. Local smooth polynomial representation of \(G\) follows. The analytic approximation construction only requires a finite chosen radius ratio depending on the upper and lower coercivity constants and the transition of the cutoff. Use the translated coercive polynomials in the covering and the original coercive polynomial first in the list. The real growth estimate and the excluded complex slab argument remain valid. This proves both additional conclusions.

## Scope and antecedents

Johanis [arXiv:2507.09384, Proposition 16](https://arxiv.org/abs/2507.09384) gives an earlier necessity argument toward power-type-two smooth renormability assuming local \(C^{1,1}\) extension of values with stronger Whitney regularity. The concentrated disjoint-ball test here directly extracts a \(C^2\) bump with bounded Hessian, retaining the higher differentiability. Wang [arXiv:2611.12181, Theorem 1.3](https://arxiv.org/abs/2611.12181) treats first-order fine analytic approximation on complemented subspaces in the separating-polynomial setting. The present proof uses the order-two controlled smoothing of \(C^{1,1}\) scalar data. I did not identify a prior second-order criterion of this form.

One immediate extension of the positive implications is to complemented subspaces of a space satisfying them. Given a bounded projection \(P:Y\to X\), use the same closed data set \(E\subset X\subset Y\) and polynomials \(P_a\circ P\) on \(Y\), apply the result on \(Y\), and restrict back to \(X\). The operator-norm comparisons cost the fixed powers of \(\|P\|\). For fine analytic approximation use the open set \(P^{-1}(\Omega)\), the composed function and tolerance, then restrict. This observation concerns sufficiency inherited from the ambient space.
