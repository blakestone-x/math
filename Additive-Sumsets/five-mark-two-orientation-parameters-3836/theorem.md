# Two orientation parameters suffice for the five-mark diameter decision

December 19, 2026 UTC. Independently cold-audited. For the five-mark critical determinant constant \(C_5\), [3827](../five-mark-diameter-bounds-3827/theorem.md) reduces the problem to a family \(K_s\) with \(0\le s\le1/2\). [3833](../five-mark-cone-bound-and-local-optimum-3833/theorem.md) gives \(6239/24300\le C_5\le 7/25\). Here we reduce the exact decision \(C_5<T\), for a fixed algebraic threshold \(T\), to finitely many semialgebraic tests in two orientation parameters. This does **not** execute the \(7/25\) infeasibility test or establish optimality.

## The contact branches

In the sheared coordinates let \(B\) be a basis matrix with rows \(x,y,z\). The Minkowski gauge of \(Bv\), with \(u=|y\cdot v|\), is the maximum of these nine forms:
\[
u,\qquad
\pm x\cdot v+(1+s)u/2,\qquad
\pm z\cdot v+(2-s)u/2,\qquad
\pm x\cdot v\pm z\cdot v+u/2.
\]
The last two signs are independent. This is the expansion of \(u/2+\max(|x\cdot v|,(1-s)u/2)+\max(|z\cdot v|,su/2)\).

For every fixed \(s\), [Betke and Henk, Lemma 2.2](https://arxiv.org/pdf/math/9909172) gives a critical basis in one of the following contact templates, counting their sum test with the last contact at equality as a special case:
 
- **Difference template:** all \(Be_i\) and \(B(e_i-e_j)\) (\(i<j\)) have gauge 1. Require \(B(-e_i+e_j+e_k)\) to have gauge at least 1 for the three distinct choices of \(i\).
- **Sum template:** all \(Be_i\) and \(B(e_i+e_j)\) (\(i<j\)) have gauge 1. Require \(B(e_1+e_2+e_3)\) to have gauge at least 1.

Conversely, Lemma 2.3 of the same source makes every nonsingular basis fitting one of the templates admissible: the guards are outside the **interior**, so equality is allowed. Thus the minimum over the two templates equals the critical determinant. This uses only their Minkowski contact/admissibility lemmas, not the stationary phases of their packing algorithm.

For each template split the signs of \(y\cdot v\) using closed half-spaces. For each contact choose one form equal to 1 and impose that all nine are at most 1; for each guard choose one form at least 1. All these finite sign and witness branches together are equivalent to the template.

## Eliminate the shape and radial scale

By Y reflection and column permutation, write \(y=t\eta\) with \(0<t\le1\), \(\eta=(1,\eta_2,\eta_3)\in\{1\}\times[-1,1]^2\), \(t=\max_j|y_j|\). Both symmetries preserve the gauge constraints (differences can reverse) and absolute determinant. Use \(b=st\), so \(0\le b\le t/2\), and extend by \(t=0\) for compactness. Fix an orientation \(\eta\) and a sign/witness branch. Then \(|y\cdot v|=t|\eta\cdot v|\) and \(s|y\cdot v|=b|\eta\cdot v|\). The branch is a closed bounded polytope in \((x,z,b,t)\): the contacts of the basis columns bound the rows, and \(0\le b\le t/2\le1/2\). Its coefficients are affine in \(\eta\) on the sign region.

The determinant is \(t q_\eta(x,z)\), where \(q_\eta\) is quadratic. Every nonsingular point is admissible for its shape \(s=b/t\), so its absolute determinant is at least the uniform positive bound \(6239/24300\). By continuity along straight lines in the polytope, it is either wholly singular, or wholly nonsingular of one fixed determinant sign. In the latter case it cannot meet \(t=0\). This avoids imposing a separate nonlinear determinant constraint on the polytope.

At each feasible \(t>0\), minimize the signed quadratic along the section in \((x,z,b)\), taking the sign making the determinant positive. At a section minimum, take all active rows of the section. The minimum is relatively interior in the resulting face, so the derivative vanishes along the tangent space, the common kernel of the active and original equality rows, in \((x,z,b)\) **not** including \(t\). Enumerate all possible active rows. The face equalities and tangent stationarity constitute a linear system in \((x,z,b)\), with coefficients rational in \(\eta\) on sign-split Gaussian pivot branches and right-hand sides affine in \(t\). Rank defects lead only to an affine consistency condition on \(t\) and additional free variables.

The signed quadratic is constant on the affine space satisfying the stationarity and face equations: on any joining line the derivative is affine in its line parameter and vanishes at both endpoints. Evaluate its value at any particular solution affine in \(t\). Check feasibility by imposing all original inequalities and projecting out the linear free variables, for example via sign-split Fourier--Motzkin. At fixed \(\eta\) the feasible \(t\) values form a compact interval, singleton or empty set, by projecting the original bounded closed polytope intersected with the closed stationarity conditions. Nonzero determinant branches are bounded away from \(t=0\).

Over each resulting interval the signed determinant is a cubic or lower polynomial. Evaluate its endpoints and the roots of its at-most-quadratic derivative in the interval (a constant polynomial needs only one endpoint). Only positive values are accepted as witnesses. Every strictly smaller feasible determinant gives a section minimum in one of these branches, and every retained value comes from a feasible basis. Endpoint comparisons and the in-interval root tests against an algebraic \(T\) can be written as polynomial sign tests in \(\eta_2,\eta_3\) after sign splitting before clearing denominators or squaring. This proves the claimed dimension reduction, including singular branches and rank changes. No runtime bound is asserted.

## Reproducible checks

Run **node check-contact-branches.cjs**. The \({7}/{25}\) witness in 3833, using signed columns \((-W_0e_3,W_0e_1,W_0e_2)/5\) before the determinant-one shear, belongs to the difference template at \(\eta=(1,2/3,-2/3)\), \(t=3/5\), \(b=0\). The guards have gauge \(8/5,1,8/5\). Independent exact replay checks 511,758 integer gauge comparisons and 44,928 vertex triples in sampled rational sections. These finite tests verify regression fixtures, not the remaining feasibility decision or the published lower bound. The cold referee also reconstructed the witness in the sum template.
