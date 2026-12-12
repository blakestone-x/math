# The fixed-permuton hypothesis cannot be replaced by a common energy

Fix \(0<a<1\). There are two triangular arrays of i.i.d. planar samples with uniform coordinate marginals whose sample laws have densities between \(1-a\) and \(1+a\), converge weakly to uniform measure, and have squared \(L^2\) norm \(1+a^2\) at every size. Yet the expected normalized number of distinct classical subsequence patterns converges to \(e^{-2}\) in one array and \(e^{-2(1+a^2)}\) in the other. Both arrays can be chosen from the same checkerboard family. A third array, with uniform weak limit but without the common energy bound, can have normalized distinct-pattern count tending to zero.

## Checkerboards and a finite rank coupling

For an integer \(m\ge1\), let \(s_m\) be \(+1,-1\) on the respective halves of each coarse interval of length \(1/m\). Put
\[
f_m(x,y)=1+a s_m(x)s_m(y).
\]
Both marginals are uniform. Squaring and integrating gives \(1+a^2\). The coarse bin pair is uniform over the \(m^2\) pairs, and conditional on any coarse bin pair each coordinate marginal is uniform in its bin. Matching a sampled bin pair to that of a uniform square point gives a coupling with coordinate displacements at most \(1/m\), hence weak convergence as \(m\to\infty\).

For \(n\) labels, condition on all coarse bin pairs. Use the same bin arrays under density \(f_m\) and under the uniform law. A within-bin coordinate is needed for rank comparisons only if that label shares the corresponding bin with another label. If no label shares a bin in both directions, the rank comparison uses at most one within-bin coordinate per label. Conditional on the bin arrays, these needed coordinates are independent across labels and each is uniform in its bin under either model. Thus the entire conditional rank law agrees off the double-tie event. Since the vectors of bins for the two coordinates are independent, that event has probability at most
\[
\min\left\{1,n\left[1-(1-1/m)^{n-1}\right]^2\right\}
\le \min\{1,n(n-1)^2/m^2\}.
\]
This bounds the total variation distance of the full host permutation laws. It holds for any model with the same coarse bin masses and conditional uniform coordinate marginals.

Let \(D_n\) count distinct subsequence patterns of all lengths, including the empty pattern. Take \(m=n^2\); the total variation bound tends to zero. Because \(0\le D_n/2^n\le1\), the [uniform-host limit](../mean-variance-and-limit-law-1619/theorem.md) gives the expectation limit \(e^{-2}\), and also transfers its distributional conclusion.

In contrast, for each fixed \(m\), the [fixed-permuton energy theorem](../permuton-energy-dichotomy-1631/theorem.md) gives the expectation limit \(e^{-2(1+a^2)}\). Choose strictly increasing integers \(N_m\ge m^2\) such that for every \(n\ge N_m\) that expectation differs from the limit by at most \(1/m\). At size \(n\) use the largest \(m\) with \(N_m\le n\), taking \(m=1\) for the finitely many remaining sizes. This \(m\) tends to infinity and gives the stated slow-array result. The same diagonal choice can enforce convergence in distribution by including a metric for weak convergence, since the fixed-density limit law in that theorem depends only on \(1+a^2\). Alternating fast and slow choices along even and odd sizes yields nonconvergence of the expected normalized count with the same common energy and weak limit.

This is consistent with the [finite-grid theorem](../finite-grid-energy-1638/theorem.md). Its statistic \(Q_n\) is the squared norm of the step function of averages on the \(n\)-by-\(n\) grid, not the squared norm of \(f_m\) itself. In the fast case \(n\) divides \(m\) and all grid averages are one. In the slow case, along each coordinate at most \(2m\) grid intervals meet a boundary where \(s_m\) changes sign, so the average squared interval mean of \(s_m\) tends to one and \(Q_n\to1+a^2\). Thus the statistic sees a scale distinction that the original energy alone misses. The exact inter-bin limits in the intermediate regime are not asserted.

## Weak convergence alone can give negligible counts

Let \(t=\lfloor n^{1/4}\rfloor\), \(r=t^2\), and index the fine bins on each axis by \(0,\ldots,r-1\). For each \(0\le i,j<t\), place mass \(1/r\) uniformly along the positively sloped diagonal in fine square \((it+j,jt+i)\). The marginals are uniform. There is one such square in each coarse \(t\)-by-\(t\) square, hence weak convergence to the uniform law. In a sample, all points inside a fine block have increasing order in both coordinates, and distinct fine blocks are in different fine bins on both coordinates. Thus a pattern is determined by the numbers of points kept from the blocks. If \(N_i\) are the occupancies, the number of distinct patterns is at most
\[
\prod_{i=1}^r(1+N_i)\le (1+n/r)^r=\exp(o(n)).
\]
Consequently \(D_n/2^n\to0\), and for fixed \(0<p<1\) and \(k/n\to p\), distinct length-\(k\) patterns divided by \(\binom nk\) also tend to zero. For an absolutely continuous variant split each positive diagonal into \(n^3\) equal ordered sub-squares and put uniform density in those squares, with the same block masses. The chance that a sub-square receives two sampled points is at most \(\binom n2/(r n^3)\). Off that event the fine blocks are still monotone and the same count applies. The normalized counts are bounded by one, so convergence also holds in expectation.

The constructions address laws varying with sample size. They do not weaken any fixed-density theorem, resolve deterministic extremality, or assert literature priority.
