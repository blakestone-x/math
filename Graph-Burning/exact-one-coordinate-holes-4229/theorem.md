# Exact succinct allocation with one shared coordinate for moving holes and target masses

Fix a live index universe \(A=[1,n]\setminus \{z_1,\ldots,z_h\}\), a fixed shift \(t\), and \(c\ge2\) bins. Hole positions and required exact bin masses \(g_i\) are affine integer forms in one shared integer coordinate \(x\); the bin counts \(q_i\) are independently variable integers. The mass of assigning a live index \(a\) is \(2t+2a-1\). Further affine side constraints in the variables are allowed, with their additional dimension treated as a parameter. Under the explicit large-quota guard in [4216](../full-criterion-large-quotas-4216/theorem.md), feasibility and creation of a succinct exact allocation are possible in parameterized polynomial bit time. The parameter includes \(c,h\) and additional dimension. No assumption of positive slack is needed. When requirements are lower bounds instead, the result applies with a parameter bound \(B\) on the total excess live capacity beyond their sum, including the exactly saturated case.

## Locate all potentially nonlinear corner equations

Use integer target index sums \(s_i\) with \(g_i=(2t-1)q_i+2s_i\), and enforce count and sum totals. Sort holes by branching or impose their strict ordering; constrain all holes to lie in \([1,n]\). On a strict affine rank branch, the \(K\)-th live value is \(K+j\) when \(j\) holes precede it, so
\[
 L(K)=\tfrac12(K+j)(K+j+1)-\sum_{b\le j}z_b(x).
\]
For a nonempty proper group \(U\) with \(K=q_U\) use \(\delta_U=s_U-L(K)\), and let \(M=2048\max(h,2)^2\) as in 4216. Nonnegative deficiency is a convex quadratic inequality. To apply 4216 at \(\delta_U<M\), an attainable subset can be verified solely using ranks \([K-M+1,K+M]\), by its cutoff-locality proof. All these ranks have physical values in the danger corridor \([K-M,K+M+h]\). The guard ensures there are enough live ranks on both sides.

If a nonzero-slope hole \(z_a(x)\) lies in that corridor at a feasible solution for a low-defect group, then \(K=z_a(x)+u\) for some integer \(-M-h\le u\le M\). Enumerate all groups, such holes, these offsets, prefix count \(j\) and integer candidate attained defect \(\Delta\in[0,M)\). Substitute \(K=z_a(x)+u\) into
\[
 g_U(x)=(2t-1)K+(K+j)(K+j+1)-2\sum_{b\le j}z_b(x)+2\Delta .
\]
This is a genuine univariate quadratic equation in \(x\) with nonzero square coefficient (the slope of \(z_a\) squared); every other displayed term is affine except the indicated product. Compute its at most two integer roots exactly by the discriminant. These guesses need not themselves prove feasibility. Rather, for each candidate \(x\) solve the full problem with fixed holes by the [4216 independently-variable-count corollary](../full-criterion-large-quotas-4216/independent-counts.md), retaining every original side condition. This soundly covers any solution with a low-defect group near a moving hole.

## All remaining branches are convex

For a group not handled by that root enumeration, one of the following branches suffices:
1. \(\delta_U\ge M\), a convex quadratic inequality;
2. no hole in its danger corridor, expressed by choosing the affine side on which each hole lies, and \(\delta_U\ge0\). The local \(2M\)-rank window is consecutive in physical values, so it admits all the candidate low offsets by the rank walk;
3. a static hole in the corridor, which allows enumeration of the finitely many possible integer \(K\) around that numeric position. Fix such \(K\). To verify a low offset, enumerate the two lists of changed ranks in the bounded window and the strict preceding-hole count at each affected rank. These determine all moved physical values on the branch. Impose that their signed change equals \(\delta_U\) via an affine equality, with \(0\le\delta_U<M\). The prefix sum is affine on the branch because this \(K\) is fixed. Larger offsets are already covered by the first branch.

The finite branches depend only on the parameters. They exhaust each group if every low-defect group near a moving hole was handled by the root step. Each feasible branch gives actual corner witnesses or certified large margins, so there are no spurious solutions by 4216. Fixed-dimensional convex integer feasibility (e.g. [Heinz](https://doi.org/10.1016/j.jco.2005.04.004)), followed by [4223](../succinct-large-quotas-4223/theorem.md), yields the decision and exact \(O_c(h+1)\)-interval output without expanding the live pool. For lower demands near saturation, impose total excess between zero and \(B\) and enumerate the vector of nonnegative assigned excesses of total at most \(B\); each produces exact affine targets, and every feasible lower-demand allocation has such a vector.

This covers arbitrary independent counts under common affine motion of the holes and exact targets, or bounded aggregate slack. It does not cover independently varying hole coordinates and targets or arbitrary lower-demand slack. [Hoory–Kotlar](https://arxiv.org/html/2605.06071v2) give the fractional characterization and proportional strong-slack results, and [Tan–Teh](https://arxiv.org/abs/2312.10914) give the odd-partition path-burning reformulation. The exact branching step builds on 4216 and differs from the additive moving-hole [4226](../moving-hole-additive-4226/theorem.md). An independent reconstruction checked exhaustiveness of the split and positivity of the quadratic leading coefficient. The companion exact arithmetic replays 188,100 signed-coefficient identities, not an end-to-end implementation. No external peer review.
