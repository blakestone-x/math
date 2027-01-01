# Exact prescribed-size and unbalanced no-dimensional Tverberg radii in Hilbert space

Blake Stone — January 1, 2027

## Abstract

We establish an exact radius formula for dimension-free Hilbert-space Tverberg partitions of arbitrary prescribed cardinalities, as well as the complete criterion for distinct radius budgets on each part. This gives the exact ordinary radius in Polyanskii's Open Problem 3 for all finite parameters, including nonintegral average size, where the larger parts may cease to constrain the extremal enclosing ball. A regular simplex simultaneously attains every stated obstruction. The proof uses a two-point exchange at a minimum of the sum of squared centroid norms, and a polynomial number of thresholded exchanges approaches the exact bounds to arbitrary relative accuracy. The previously solved colorful and equal-size cases are credited explicitly.

## 1. Exact statements

For \(n\ge k\ge2\), let \(R(k,n/k)\) be the least constant such that every set \(P\) of \(n\) distinct points in a Hilbert space admits a partition into \(k\) nonempty parts and a common closed ball of radius \(R(k,n/k)\operatorname{diam}P\) meeting the convex hull of each part. The constant is taken over all finite-dimensional Hilbert configurations, equivalently the space \(\ell_2\). Throughout, \(\Delta_k=\{a\in[0,1]^k:\sum_i a_i=1\}\).

**Theorem 1 (prescribed-size common radius and ordinary free partition).** Given any positive integer sizes \(m_i\) summing to \(n\), the exact worst-case common radius for partitions with those sizes is the diameter times
\[
R(m_1,\dots,m_k)=
\left[\frac12\max_{a\in\Delta_k}
\sum_{i=1}^k\frac{a_i(1-a_i)}{m_i}\right]^{1/2}. \tag{1}
\]
For the ordinary problem with no prescribed sizes, this formula is minimized by a balanced size vector. Write \(n=kq+s\), \(q=\lfloor n/k\rfloor\), \(0\le s<k\); take \(h=k-s\) sizes equal to \(q\) and the other \(s\) equal to \(q+1\). Then (1) gives \(R(k,n/k)\). Explicitly, for \(s=0\),
\[
R(k,q)^2=\frac{k-1}{2kq}, \tag{2}
\]
and if \(s>0\),
\[
R(k,n/k)^2=
\begin{cases}
\displaystyle \frac18\left(\frac hq+\frac{s}{q+1}
-\frac{(k-2)^2}{n}\right),& (k-2)(q+1)\le n,\\[6pt]
\displaystyle \frac{h-1}{2hq},& (k-2)(q+1)>n.
\end{cases} \tag{3}
\]
At the transition the two expressions coincide, and the larger parts have weight zero in the extremal-radius dual. The upper bound is achieved using the centroids of the parts. The regular simplex of \(n\) vertices is a worst-case input, even when arbitrary unbalanced partitions and arbitrary representatives in the convex hulls are allowed.

**Theorem 2 (complete individual-radius criterion).** With prescribed sizes \(m_i\) as above and arbitrary numbers \(b_i\ge0\), the following are equivalent:

(a) For every \(n\)-point set \(P\) of diameter \(D\), one can partition into parts \(P_i\), \(|P_i|=m_i\), and choose a single point \(z\) such that
\[
\operatorname{dist}(z,\operatorname{conv} P_i)\le b_i D\quad(1\le i\le k).
\]

(b) The same assertion holds with \(\operatorname{conv}P_i\) replaced by the centroid of \(P_i\).

(c) For all \(a\in\Delta_k\),
\[
\sum_i a_i b_i^2\ge\frac12\sum_i\frac{a_i(1-a_i)}{m_i}. \tag{4}
\]

Equivalently, the \(k\) model balls centered at \(e_i/\sqrt{2m_i}\) and of respective radii \(b_i\) have a nonempty intersection in \(\mathbb R^k\). The vectors \((e_i)\) here form an orthonormal basis. The criterion is one-dimensional to evaluate by a scalar monotone multiplier equation.

**Theorem 3 (algorithmic approximation).** For every \(\varepsilon>0\) and any prescribed sizes, the common-radius bound in Theorem 1 can be achieved up to factor \(\sqrt{1+\varepsilon}\) by \(O(n^2/\varepsilon)\) elementary pair exchanges followed by an enclosing-ball computation on the \(k\) output centroids. The same partition guarantees individual radius budgets satisfying (4) up to the additive squared error \(\varepsilon D^2/(2n)\). For rational coordinates, all required exchange comparisons are exact with polynomial bit complexity in the input and \(1/\varepsilon\). The finite-dimensional convex center computation can be approximated to arbitrary additional tolerance. This is not an assertion of polynomial exact global minimization of the partition potential.

## 2. The enclosing-ball dual identity

For any \(k\) points \(c_i\) in a Hilbert space, their minimum enclosing radius satisfies
\[
\rho(c_1,\dots,c_k)^2
=\max_{a\in\Delta_k}\left(\sum_i a_i\|c_i\|^2-
 \left\|\sum_i a_i c_i\right\|^2\right)
=\max_{a\in\Delta_k}\sum_{i<j}a_i a_j\|c_i-c_j\|^2. \tag{5}
\]
For completeness, for every center \(z\) and every \(a\in\Delta_k\),
\[
\max_i\|c_i-z\|^2\ge
\sum_i a_i\|c_i-z\|^2=
\sum_i a_i\|c_i-\bar c_a\|^2+\|z-\bar c_a\|^2,
\]
where \(\bar c_a=\sum_i a_i c_i\). This proves the lower bound in (5). A minimizing center \(z_*\) exists in the finite-dimensional affine span of the points. It belongs to the convex hull of the points realizing the maximum distance at \(z_*\): otherwise strictly separating \(z_*\) from this finite convex hull yields a direction reducing the squared distances of all active points, while the inactive points have a positive slack. Therefore \(z_*=\sum_i a_i c_i\) for some \(a\in\Delta_k\) supported on the active points. Their weighted mean of squared distances from \(z_*\) equals the squared radius, proving equality. The last equality in (5) follows by expanding the squares.

In particular, if all pair distances are bounded by \(d\), then
\[
\rho^2\le\frac{d^2}2\max_{a\in\Delta_k}(1-\sum_i a_i^2)
=\frac{k-1}{2k}d^2.
\]
This is the finite-cardinality Hilbert-space Jung bound. We shall use the stronger heterogeneous comparison in (5).

## 3. Ordinary upper bound: an elementary exchange

Fix any positive integer sizes \(m_i\) summing to \(n\). The argument initially does not assume these sizes are balanced. Let \(D=\operatorname{diam}P\). Over the finite family of labeled partitions \(P_1,\dots,P_k\) with \(|P_i|=m_i\), choose one minimizing
\[
\Phi=\sum_i m_i\|c_i\|^2,
\qquad c_i=\frac1{m_i}\sum_{x\in P_i}x. \tag{6}
\]
The choice of the ambient coordinate origin does not affect the minimizers, since translating adds a constant independent of the partition.

For distinct labels \(i,j\) and \(x\in P_i,\ y\in P_j\), put \(v=x-y\). Exchanging these points changes \(c_i\) to \(c_i-v/m_i\) and \(c_j\) to \(c_j+v/m_j\). Its exact potential difference is
\[
\Delta\Phi=-2\langle c_i-c_j,v\rangle+
\left(\frac1{m_i}+\frac1{m_j}\right)\|v\|^2. \tag{7}
\]
By minimality this is nonnegative. Averaging (7) over all \(m_i m_j\) choices of the two points, and using \(\mathbb E v=c_i-c_j\), gives
\[
\|c_i-c_j\|^2
\le\frac12\left(\frac1{m_i}+\frac1{m_j}\right)
 \mathbb E\|x-y\|^2
\le\frac{D^2}{2}\left(\frac1{m_i}+\frac1{m_j}\right). \tag{8}
\]
By (5) the \(k\) centroids lie in a ball of squared radius at most
\[
\frac{D^2}2\max_{a\in\Delta_k}
 \sum_{i<j}a_i a_j\left(\frac1{m_i}+\frac1{m_j}\right)
=\frac{D^2}2\max_{a\in\Delta_k}\sum_i\frac{a_i(1-a_i)}{m_i}. \tag{9}
\]
They belong to their respective convex hulls. Taking balanced sizes proves the required upper bound in (1). The same bound holds for every prescribed size vector, without balancing.

## 4. Ordinary lower bound: arbitrary convex representatives and optimal sizes

Let \(P=\{D e_\ell/\sqrt2:1\le\ell\le n\}\), in \(\mathbb R^n\), where the \(e_\ell\) are the orthonormal coordinate vectors. This is a regular simplex of diameter \(D\). Given an arbitrary partition with positive sizes \(m_i\), take arbitrary \(y_i\in\operatorname{conv}P_i\). Write
\[
y_i=\frac D{\sqrt2}\sum_{\ell\in P_i}\beta_\ell e_\ell,
\quad\beta_\ell\ge0,\quad\sum_{\ell\in P_i}\beta_\ell=1.
\]
The index sets in this notation denote the vertex labels in each part. Distinct representatives have disjoint coordinate supports and are orthogonal. Cauchy–Schwarz gives
\[
\|y_i\|^2\ge \frac{D^2}{2m_i},\qquad
\|y_i-y_j\|^2\ge\frac{D^2}2(1/m_i+1/m_j). \tag{10}
\]
Any common ball meeting all convex hulls contains some such representatives \(y_i\). By (5) its squared radius is no smaller than (9) for the actual sizes \(m_i\). Taking uniform coefficients in every part shows that (9) is also attained for these sizes.

It remains to minimize the right hand side over all positive integer size vectors of sum \(n\). The function
\[
F(m_1,\dots,m_k)=\max_{a\in\Delta_k}\sum_i\frac{a_i(1-a_i)}{m_i}
\]
is convex on \((0,\infty)^k\), since the weights \(a_i(1-a_i)\) are nonnegative and the reciprocal function is convex. It is also invariant under permutations. If two entries satisfy \(m_i\ge m_j+2\), replace them by \(m_i-1,m_j+1\). This new vector is a convex combination of the old vector and the vector with just those two coordinates interchanged (with interchanged fraction \(1/(m_i-m_j)\)). Symmetry and convexity show that \(F\) does not increase. Each replacement strictly decreases the integer sum of squared sizes, so repeated replacements reach a balanced vector. This proves the balanced minimum without any further extremal-set assumption. Combining this lower bound with (9) proves (1).

For the explicit formula, the strictly concave function of \(a\) in (1) has a unique maximizer with
\[
a_i=\frac12(1-\lambda m_i)_+,\qquad
\sum_i(1-\lambda m_i)_+=2. \tag{11}
\]
Indeed, each derivative is \((1-2a_i)/m_i\), so the multiplier rule for the simplex yields (11), including the zero-coordinate inequality. For \(k=2\) one has \(\lambda=0\), and for \(k>2\) the root is positive and unique. If all entries are positive, or at their transition through zero, \(\lambda=(k-2)/n\). Evaluating
\[
\frac{a_i(1-a_i)}{m_i}=\frac14(1/m_i-\lambda^2m_i)
\]
gives the first expression in (3). The balanced larger entries remain nonnegative exactly when \((k-2)(q+1)\le n\). When this inequality fails and \(s>0\), those larger entries vanish, and the \(h=k-s\) smaller entries each have weight \(1/h\). The failed inequality implies \(h>2q+2\), so in this case \(h\ge2\). This gives the second expression and finishes the formula. If \(s=0\), the unique maximizer is uniform and (2) follows directly.

## 5. Complete heterogeneous radius budgets

For a finite tuple of points \(c_i\) and arbitrary nonnegative squared budgets \(R_i^2\), the more general identity behind (5) is
\[
\min_z\max_i(\|c_i-z\|^2-R_i^2)
=\max_{a\in\Delta_k}\left[
\sum_{i<j}a_i a_j\|c_i-c_j\|^2-\sum_i a_iR_i^2
\right]. \tag{15}
\]
The proof is exactly the active-point proof of (5): subtracting \(R_i^2\) does not change the gradient of the individual quadratic functions, and the maximum is coercive in the finite-dimensional span. At a minimum the center belongs to the convex hull of the active centers, since if not, a strict separating direction decreases every active quadratic while maintaining the slack of all inactive ones. The weighted expansion at this convex combination gives (15). In particular, all balls intersect exactly when the value is nonpositive.

Apply the ordinary construction (6) with the given sizes. Its centroid distances obey (8) simultaneously, regardless of the chosen budgets. If (4) holds, then for every \(a\in\Delta_k\) the expression on the right hand side of (15) with \(R_i=Db_i\) is no larger than
\[
D^2\left[\frac12\sum_i a_i(1-a_i)/m_i-\sum_i a_i b_i^2\right]\le0.
\]
Hence the budget balls about the centroids intersect, proving (c) implies (b); (b) implies (a) immediately. Conversely, apply (a) to the regular simplex and choose a representative \(y_i\) in each convex hull within the stated budget of \(z\). The compactness of the finite convex hull ensures such a representative exists. Irrespective of the partition and representatives, (10) holds. Thus (15), or direct averaging of the squared inequalities at \(z\), gives (4) for every \(a\). This proves the equivalence. The model centers have exactly the distances on the right of (8) divided by \(D^2\); the ball-intersection interpretation follows from (15).

For a computational test, set \(u_i=1/(2m_i)-b_i^2\). It suffices to compute the maximum of the strictly concave quadratic
\[
F(a)=\sum_i\left(u_i a_i-\frac{a_i^2}{2m_i}\right).
\]
Its unique maximizer is
\[
a_i=m_i(u_i-\lambda)_+,\qquad
\sum_i m_i(u_i-\lambda)_+=1.
\]
The right-hand equation has a unique solution, as its left side is continuous and strictly decreasing wherever positive, from infinity to zero. The criterion is
\[
\frac12\sum_{i:u_i>\lambda}m_i(u_i^2-\lambda^2)\le0.
\]
This follows by substitution in the objective on the active coordinates. The solution needs only sorting the thresholds \(u_i\) and solving one scalar piecewise-linear equation, or bisection. The full uniform feasible budget region is an upward-closed convex region in the squared budgets, defined by (4). Its extremal test configurations are realized by the regular simplex, not merely by the model center geometry in an abstract relaxation.

## 6. Polynomial approximate exchange procedure

Use the given prescribed sizes, initially arbitrary parts of those sizes and translate any input point to the origin. Assume \(D>0\), as is automatic for the stated distinct-point input. Then \(0\le\Phi\le nD^2\). Repeatedly choose any admissible pair exchange with
\[
\Delta\Phi<-2\varepsilon D^2/n.
\]
Each exchange reduces a nonnegative potential by the stated threshold, so fewer than \(n^2/(2\varepsilon)\) exchanges occur. To find an exchange, inspect at most \(n(n-1)/2\) unordered pairs. At the terminal partition, (7) implies
\[
\|c_i-c_j\|^2\le \frac{D^2}2(1/m_i+1/m_j)+\varepsilon D^2/n.
\]
Because \(m_i+m_j\le n\), one has \((1/m_i+1/m_j)/2\ge 2/n\). In particular the additional summand is at most \(\varepsilon\) times the heterogeneous bound (8). Applying (5) establishes the radius guarantee in Theorem 3. For individual budgets satisfying (4), note that a pairwise squared-distance error at most \(\varepsilon D^2/n\) increases the right side of (15) by at most \(\varepsilon D^2/(2n)\), since \(\sum_{i<j}a_i a_j\le1/2\). Thus (15) gives a single center with all squared distances satisfying the additive error asserted in Theorem 3. For rational input, centroids and potential differences have polynomial encoding size, since each is computed from a subset of the original rational coordinates, not by repeated approximate updates.


## 7. Prior work and exact scope

The literal ordinary question is Open Problem 3 in §3.1 of A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1 (June 2025), [primary text](https://arxiv.org/html/2506.13451v1). That survey defines \(r=n/k\) as a real number, records the Jung equality when \(r=1\), credits the regular-simplex lower bound and preceding dimension-free upper bounds, and discusses the algorithmic problem in §3.2.

The subsequent paper by P. Barabanshchikova, G. Ivanov and A. Polyanskii, *Tight colorful no-dimensional Tverberg theorem*, arXiv:2408.05814v3 (September 25, 2025), [primary text](https://arxiv.org/html/2408.05814v3), Theorems 1.3–1.4, already establishes the exact colorful upper bound including the stronger harmonic-diameter expression
\[
\sqrt{\frac{k-1}{2k}}\left(\sum_c(\operatorname{diam}Q_c)^{-2}\right)^{-1/2},
\]
with the natural zero-diameter convention. In particular the equal-size ordinary bound (2) follows directly by partitioning the input first into \(q\) color classes of \(k\) points. It is **not** a new claim here. Their paper also gives a polynomial algorithm for the colorful bound. The existence and algorithmic history for *prescribed sizes* includes A. Choudhary and W. Mulzer, *No-Dimensional Tverberg Theorems and Algorithms*, Discrete & Computational Geometry 68 (2022), 964–996, [DOI 10.1007/s00454-022-00380-1](https://doi.org/10.1007/s00454-022-00380-1), Theorem 1.1(i), which gives an upper bound of order \(\sqrt{n\log k}/\min_i m_i\) times the diameter and an efficient deterministic algorithm.

The present exact refinement is the full arbitrary prescribed-size expression (1), the optimization of this expression for all noninteger ordinary parameters (3), and the simultaneous heterogeneous feasibility criterion (4). The thresholded-exchange guarantee applies to arbitrary prescribed sizes; it does not improve the separate known exact colorful algorithms or the running time of earlier coarse-factor approximation algorithms. No claim about the colored or higher-dimensional matching variants of the survey is made.

