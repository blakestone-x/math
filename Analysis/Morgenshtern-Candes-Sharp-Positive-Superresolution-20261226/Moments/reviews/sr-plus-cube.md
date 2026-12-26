# Positive moment fitting on a cube in polynomial bit complexity

26 December 2026

## Result

Fix the dimension \(k\). Let \(Q=[-1,1]^k\) and \(a=(a_1,\ldots,a_n):Q\to\mathbb R^n\), \(n\ge1\). The rows can be monomials and continuous functions with rational polynomial quotients on regions cut out by rational affine hyperplanes. Use an explicit description, counting the numbers of defining hyperplanes and pieces and the sums of polynomial degrees in the complexity bound. The polynomials have rational coefficients. On a full-dimensional region each denominator is a nonzero polynomial, and its quotient agrees with the function wherever regular. The functions are assumed continuous on the whole cube with supplied Lipschitz upper bounds of polynomial bit length. One common bound \(\Lambda\) for the maximum norm suffices.

For rational \(c\in\mathbb Q^n\) and tolerance \(0<\varepsilon\le1\), minimize
\[
        E(\nu)=\left\|c-\int_Q a(x)\,d\nu(x)\right\|_\infty
\]
over positive measures of mass at most a rational \(R\ge0\), or exactly \(R\). There is a deterministic algorithm giving a positive measure with **at most \(n\) atoms, rational locations and rational weights**, satisfying the same mass restriction and
\[
                         E(\nu)\le \min_\mu E(\mu)+\varepsilon .
\]
The bit cost is polynomial in the stated description size, rational input length and \(\log(1/\varepsilon)\) at fixed \(k\). The tolerance can be supplied as a number of binary digits. A rational weight on a row can be absorbed into that row and its target. If the constant monomial \(1\) is present, a separate mass cap is unnecessary for unrestricted minimization. Comparison with the zero measure lets one take \(R=|c_{\rm const}|+\|c\|_\infty\). For a probability fit one may directly prescribe \(R=1\).

## Rational evaluation and maximization

Refine all the regions simultaneously. For \(m\) distinct hyperplanes the number of open chambers meeting the cube interior is at most \(\sum_{j=0}^k\binom mj\), by inserting planes one at a time and counting the split chambers on the inserted plane. Incremental insertion enumerates these sign patterns in polynomial time. For each trial sign pattern test strict feasibility in the open cube by a rational LP maximizing the common slack. The original pieces can have different partitions.

Take the product of all nontrivial defining affine polynomials and all denominators used on open chambers. It is a nonzero polynomial of polynomial degree \(D\). A tensor grid of \(D+1\) distinct interior rational points per coordinate contains a point \(x_*\) where the product is nonzero, by iterated univariate interpolation. Test the factors separately. This search takes polynomial time at fixed \(k\). At any rational \(x\in Q\), even a boundary or removable singular point, evaluate by approaching along \(x+t(x_*-x)\), \(t\downarrow0\). The signs of the affine functions for small positive \(t\) select a single chamber. Each relevant denominator on this line is nonzero at \(t=1\) as a polynomial, and hence nonzero for all sufficiently small positive \(t\). Take the quotient of the first nonzero coefficients when the two vanishing orders agree, and return zero if the numerator has higher order or vanishes identically. Continuity excludes divergence. Thus exact evaluation at rational points produces rational numbers, with polynomial bit complexity by expansion of the univariate polynomials. Put
\[
                    M=1+\|a(x_*)\|_\infty+2\Lambda.
\]
This bounds the absolute value of every entry on \(Q\).

For a rational \(u\in[-1,1]^n\) and \(0<\eta\le1\) we need a rational \(x\) attaining \(\max_Q u\cdot a\) up to \(\eta\). Decide whether the strict level \(u\cdot a>b\) occurs in a rational box of positive side lengths. By continuity, one may ask for such a point in the box interior, inside a full-dimensional chamber and away from the zero sets of all its denominators. Indeed those points are dense in the box. For each chamber clear the denominators by their positive product of squares and require nonvanishing. The degree and integer coefficient sizes after rational clearing are polynomial, since \(k\) is fixed and the total degree is polynomial. This existential test has polynomial bit cost by real quantifier elimination [1,2]. Strict levels avoid assuming a regular point at the exact maximum.

Bisect the supremum in \([-nM-1,nM]\) to retain a strictly feasible lower level within \(\eta/2\). Bisect the domain one coordinate at a time, keeping a half-box on which that same strict level occurs. A feasible open set cannot be lost on a cut plane. Once every side length is at most \(\eta/(2(1+n\Lambda))\), its rational midpoint is \(\eta\)-optimal by the Lipschitz bound. The midpoint may be singular in one description, which is why the preceding evaluation rule is useful. The bit lengths of the chosen points and their values are bounded independently of the bit length of \(u\), and the decision time is polynomial also in that length.

## Recovering a finite primal measure

For \(R=0\) take zero. Otherwise put \(K=R\operatorname{conv}a(Q)\) for prescribed mass and \(K=R\operatorname{conv}(\{0\}\cup a(Q))\) for capped mass. These compact sets are exactly the attainable vectors, by integration and Carathéodory's theorem. Write \(h_K\) for the support function. Put \(\delta=\varepsilon/4\). At a trial \(t\ge0\) test the enlarged body \(K_t=K+t[-1,1]^n\). A rational oracle in direction \(u\in[-1,1]^n\) returns
\[
                v=R a(x)+t\,s,\qquad s_i=\operatorname{sign}(u_i),
\]
with the optional zero-mass choice replacing \(R a(x)\) by zero if better in the capped case. Use \(\eta=\delta/(8(1+R))\). This actual column of \(K_t\) has \(u\cdot v\ge h_K(u)+t\|u\|_1-\delta/8\). Retain the atom choice and \(s\) with the column.

Run central ellipsoid cuts searching for a separator in \([-1,1]^n\). Start at zero in a ball of radius \(\sqrt n\). At centers \(u\) outside the cube cut through the center toward a violated cube constraint. At other centers query and store the column above.

* If \(u\cdot(c-v)\ge\delta/4\), then \(c\notin K_t\), so \(t<\min_\mu E(\mu)\).
* If \(c=v\), return success with this column.
* Otherwise keep the halfspace \((c-v)\cdot(y-u)\ge0\).

Stop when the ellipsoid volume is below that of a ball of radius
\[
           \rho=\frac{\delta}{4(1+\|c\|_1+nRM+nt)}.
\]
At this point \(c\) lies within \(\delta\) in maximum norm of the convex hull of the stored columns. Otherwise separation gives \(\|y_*\|_1=1\) with \(y_*\cdot(c-v)>\delta\) for every stored column. The ball of radius \(\rho\) about \(y_*/2\) lies in the cube and has \(y\cdot(c-v)>\delta/4\) for all those columns. It would survive every cut, a contradiction. No interior margin of \(K\) is required.

A rational LP now finds a convex combination of the stored columns within that error. Use the same coefficients on their atoms of mass \(R\), skipping any zero-mass choices. Removing the \(t s\) terms increases the error by at most \(t\). Success therefore yields \(E\le t+\delta\). Start with a known upper witness at \(U=\|c\|_\infty+RM\) by using \(R\delta_{x_*}\). Bisect \([0,U]\), increasing the lower endpoint on rejection and decreasing the upper endpoint on success while keeping the witness. The lower endpoint never exceeds the true optimum, regardless of decisions within the tolerance. At width at most \(\delta\), the witness has \(E\le\min E+2\delta\). Trial bit lengths and the number of trials are polynomial.

### Rational ellipsoid details

In dimension one halve the interval inward. For \(n\ge2\) let \(N=8n^2(1+\lceil\log_2(n/\rho)\rceil)\), \(\theta=1/(128n^2)\). Start with center zero and shape \(B=nI\), using ellipsoids \(u+B^{1/2}B_2^n\). For a nonzero inward normal \(d\), write \(p=Bd\), \(\sigma^2=d^{\mathsf T}Bd\). The central update [3] is
\[
    u'=u+\frac p{(n+1)\sigma},\qquad
    B'=\frac{n^2}{n^2-1}
       \left(B-\frac{2pp^{\mathsf T}}{(n+1)\sigma^2}\right).
\]
In unit ball coordinates with inward coordinate \(x\in[0,1]\), containment follows from \(((n+1)x-1)^2+(n^2-1)(1-x^2)\le n^2\). We have \(B/4\preceq B'\preceq4B/3\), and the log volume ratio is at most \(-1/(2(n+1))\) by the determinant formula.

Round center and symmetric matrix entries to a fixed dyadic mesh \(\Delta\) chosen by rounding \(\theta 4^{-N}/(4n)\) down to a power of two. Use rounded center and shape \((1+\theta)^2(\bar B+n\Delta I)\), with \(\bar B\) the rounded \(B'\). Through step \(N\), the least eigenvalue of \(B'\) is at least \(4^{-N}\) inductively. Thus
\[
           B'\preceq\bar B+n\Delta I\preceq(1+\theta)B',
\]
and the center shift has inverse-shape norm at most \(\sqrt n\Delta\,2^N\le\theta\). Rounding preserves containment and adds at most \(3n\theta/2\) to the log volume ratio, leaving at most \(-1/(4n)\). The stated stopping threshold follows within \(N\) cuts. The largest eigenvalue at most doubles at each step. Center increments are bounded by its square root plus rounding. The fixed mesh and rational inflation therefore give polynomial-bit iterates. The ideal shape is rational, and rounding the ideal center needs only comparisons of rationals with \(p_i/((n+1)\sigma)\), implemented by signs and exact squaring. Oracle column heights have a uniform polynomial bound from the domain bisection above.

## Pruning to the number of rows

Let \(m\) be the rational vector of integrals just achieved. If mass is capped, minimize the mass over nonnegative weights on the retained rational nodes with integrals fixed at \(m\). A basic optimum uses at most \(n\) nodes and no more mass. For prescribed mass also impose the mass equality. If one row is constant one, that constraint is redundant and the same support bound holds. These polynomial-size rational LPs have polynomial-bit basic solutions [4]. For example after fixing the optimum one may minimize the coordinates successively. Each step selects a face of the same original polytope, so its optimum is a vertex coordinate of polynomial bit length by minors.

Even without a constant row, prescribed mass needs only \(n\) nodes at the stated accuracy. The initial basic solution then has at most \(n+1\) positive weights. Suppose there are exactly \(n+1\), with nodes \(x_0,\ldots,x_n\). Move \(x_0\) on the segment to \(x_1\) by a parameter \(s\in[0,1]\), leaving the other nodes fixed. Form the matrix \(B_s\) of columns \((1,a(x_i(s)))\). The predicate that \(B_s\) is invertible and \(B_s^{-1}(R,m)\) is strictly positive holds at zero and fails at one. It is decidable at every rational parameter by the evaluation rule and rational linear algebra. Bisect while retaining a true left endpoint \(s\) and a false right endpoint \(t\), until \(2R\Lambda(t-s)\le\delta\). Monotonicity is unnecessary.

At the right nodes, the left weights give exact mass and vector error at most \(\delta\) from \(m\). If \(B_t\) is singular, move the weights along a nonzero rational null vector until a weight first vanishes. The first row ensures that the null vector has both signs. Otherwise move the left weights toward the affine solution \(B_t^{-1}(R,m)\) until a weight first vanishes. Such an endpoint exists by falsity of the predicate. This preserves mass, and the vector error cannot increase along the segment. All these operations have polynomial bit cost. The total error is at most \(\min E+3\delta\). This is a quantitative rational version of the connected-set refinement of Carathéodory's theorem for this domain.


## References

1. J. Renegar, [On the computational complexity and geometry of the first-order theory of the reals. Part I](https://doi.org/10.1016/S0747-7171(10)80003-3), *Journal of Symbolic Computation* **13** (1992), 255–299. For the fixed-variable consequence see J. Ouaknine and J. Worrell, [On the Positivity Problem for Simple Linear Recurrence Sequences](https://arxiv.org/abs/1309.1550v3), Appendix A, Theorem 4, pp. 14–15.
2. S. Basu, [Algorithms in Real Algebraic Geometry: A Survey](https://arxiv.org/abs/1409.1534v1), §2.5.2, Theorem 2.27, p. 16, gives quantifier elimination with explicit operation counts and intermediate integer bit bounds. See also S. Basu, R. Pollack and M.-F. Roy, [Existential Theory of the Reals](https://doi.org/10.1007/3-540-33099-2_14), in *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006, pp. 505–532. Only sentences with \(k\) real variables are needed here.
3. M. Grötschel, L. Lovász and A. Schrijver, [The Ellipsoid Method](https://doi.org/10.1007/978-3-642-78240-4_4), in *Geometric Algorithms and Combinatorial Optimization*, 2nd ed., Springer, 1993, pp. 64–101. The rounding and retained-column argument above is given directly so no equivalence theorem for weak separation and optimization on full-dimensional convex bodies is needed.
4. A. Schrijver, *Theory of Linear and Integer Programming*, Wiley, 1986, Chapter 13, for polynomial-time rational LP. The final programs use only explicitly stored rational columns and box constraints.



## A direct transfer from smooth discrepancies to transport

Let \(Q=[-1,1]^k\). For integer \(s\ge1\) set
\[
 D_s(\mu,\nu)=\sup_{\substack{g\in C^s(Q)\\
             \|\partial^\alpha g\|_\infty\le s^{|\alpha|}\ (|\alpha|\le s)}}
                  |(\mu-\nu)g|.
\]
For finite positive measures of equal mass, write \(W_s^s\) for the infimum of the integral of Euclidean displacement to power \(s\) over couplings. If \(\nu\) has at most \(r\) support points, with \(r\ge1\), then
\[
                            W_s^s(\mu,\nu)\le C_k^s(1+\log r)\,D_s(\mu,\nu).                 \tag{1}
\]
The same inequality holds with \(D_s\) defined using restrictions of smooth tests on the whole Euclidean space. The proof below is direct. In particular the dimensions of large spaces of projected moments do not enter its constants.

Write \(Y=\{y_1,\ldots,y_l\}\) for the support of \(\nu\). The zero-mass case is immediate. At each dyadic scale \(h=2^{-j}\) for \(0\le j\le J\) partition \(\mathbb R^k\) by assigning a point \(x\) to the first index \(i\) with \(\|x-y_i\|_\infty\le h\), and to index \(0\) if no such index exists. Convolve every indicator with the same nonnegative smooth probability density supported on the cube of radius \(h/4\). Take that density to be the convolution of \(s\) copies of a fixed smooth compactly supported probability density rescaled to radius \(h/(4s)\). The resulting functions \(\phi_{h,i}\) have sum one and are nonnegative. For every multi-index with \(1\le|\alpha|\le s\),
\[
          \sum_{i=0}^l|\partial^\alpha\phi_{h,i}(x)|
                        \le (C_k s/h)^{|\alpha|}.
\]
Indeed assign one derivative to each of \(|\alpha|\) distinct density factors, use their first derivative \(L^1\) bounds and the partition property of the original indicators. For \(i\ne0\), \(\phi_{h,i}\) has support in the cube about \(y_i\) of radius \(5h/4\). Also \(\phi_{h,0}\) vanishes on \(Y\). At a given point \(x\), a derivative of positive order can be nonzero only if
\[
                3h/4\le \|x-y_i\|_\infty \le 5h/4
\]
for some \(i\ne0\). Outside these annuli the original assignment is constant in a neighborhood of the support of the translated smoothing kernel. Thus at most \(2r\) scales can contribute a differentiated factor at any point.

Use the tree whose nodes at depth \(j\) are paths \(v=(i_0,\ldots,i_j)\), with smooth partition functions
\[
             \psi_v(x)=\prod_{b=0}^j\phi_{2^{-b},i_b}(x),\qquad
             d_v=(\mu-\nu)\psi_v.
\]
Each node function is the sum of its children's functions. At the leaves pair the maximal common amount of the measures \(\psi_v\mu,\psi_v\nu\), retaining unmatched mass at its original location. Work upward, matching as much as possible at each node from the remaining child masses. The mass left at node \(v\) is \(|d_v|\) and has a single sign. The common mass at the leaves costs at most \((C_k2^{-J})^s\mu(Q)\). At a node at depth \(j\), any new match costs at most \((C_k2^{-j})^s\) per unit, since matching requires positive \(\nu\)-mass below that node, which excludes index zero. The support is then contained in the cube for the last index. At the extra root of all paths use the diameter of \(Q\). The root leaves no remainder by equality of total masses. This constructs a coupling and gives
\[
 W_s^s\le C_k^s\left[2^{-Js}\mu(Q)+
                      \sum_{j=0}^J 2^{-js}\sum_{|v|=j+1}|d_v|\right].
\]

To test the entire sum, take
\[
              g_J=\sum_{j=0}^J 2^{-js}
                       \sum_{|v|=j+1}\operatorname{sign}(d_v)\psi_v .
\]
Its supremum norm is at most two. Fix \(x\) and differentiate \(b\) times with \(1\le b\le s\). Group product-rule terms by the finest differentiated level \(i\le j\). For each such \(i\), summing the absolute values over paths and over derivative assignments with this finest differentiated level costs at most
\[
               \left(\sum_{u=0}^i C_k s\,2^u\right)^b
                            \le (2 C_k s\,2^i)^b.
\]
Here each derivative assignment fixes a multi-index at each level, the partition sum contributes one at undifferentiated levels, and one can overcount by assigning the \(b\) ordered derivatives freely among levels \(0,\ldots,i\). Only the \(2r\) possible active levels \(i\) enter. Summing in \(j\ge i\) multiplies each bound by at most \(2\cdot 2^{-is}\). Since \(b\le s\), every derivative of order \(b\) is bounded by \(r C_k^s s^b\) uniformly in \(J\). This already proves the version of (1) with \(r\) replacing \(1+\log r\).

For the stated improvement, apply a uniform random permutation to the priorities of the sites, using the same order at every scale. Fix \(x\) and sort \(Y\) by increasing distance from \(x\) in the maximum norm, breaking ties deterministically. A scale can have a nonzero derivative only if the earliest priority among the sites within \(5h/4\) has distance at least \(3h/4\). Indeed, if that first site is closer, the assignment is constant throughout a neighborhood of the translated kernel support. Its priority is thus a record among the sites in order of increasing distance. Each such record can account for at most one scale since \(5/3<2\). In a uniform ordering the probability of a record at position \(i\) equals \(1/i\). Hence at this fixed \(x\) the expected number of active levels is at most \(\sum_{i=1}^l1/i\le1+\log r\). Average the entire test \(g_J\), including its signs, over the finite set of permutations. Its derivative estimates hold uniformly with \(1+\log r\) in place of \(r\) after enlarging \(C_k\). For every permutation the transport bound holds with the path sum equal to \((\mu-\nu)g_J\). Averaging this inequality and then sending \(J\) to infinity gives (1).

In particular, for \(s=2r-1\), any positive probability fit with the simultaneous smooth-test guarantee \(C_k^r(e+\varepsilon)\) at derivative scale \(r\) yields \(W_s^s\le C_k^r(e+\varepsilon)\), after enlarging the base. Indeed \((s/r)^s\le2^s\) and \(r\le2^r\). If the fitted positive measure has slightly wrong mass, it can first be normalized to mass one, using an arbitrary rational unit atom when its mass is zero. The supremum bound on the tests shows the added error is at most the original mass error. Rational normalization preserves the support bound and polynomial bit size.

For context, on the line the comparison of transport with ideal smooth metrics has a long history. K. Bołbotowski and G. Bouchitté, [Sharp inequalities between Zolotarev and Wasserstein distances in \(\mathcal P_2(\mathbb R^d)\)](https://doi.org/10.1007/s00440-026-01527-4), [preprint](https://arxiv.org/abs/2511.00232v1), prove a sharp multidimensional order-two Rio inequality for centered probabilities and a Hessian seminorm. The compact-domain norm here includes all lower derivatives and needs no moment matching besides total mass. I make no priority claim for (1).


## Literature comparison and limits on claims

The following comparisons use the versions linked, including preprints. The search covered denoised moment estimation, atomic inversion, Gaussian mixtures, positive quadrature, projected transport and negative smooth norms as of 26 December 2026. I have not established priority.

### Moment denoising and positive reconstruction

* Y. Wu and P. Yang, [Optimal estimation of Gaussian mixtures via denoised method of moments](https://doi.org/10.1214/19-AOS1873), [arXiv v2](https://arxiv.org/abs/1807.07237v2), §7.2 pp. 30–31, identify two multidimensional difficulties. One is extending the univariate moment comparisons of Propositions 1 and 2. The other is efficient multivariate moment denoising and quadrature. The respective univariate \(W_1\) comparisons use degree \(2r-1\) for two \(r\)-atomic laws and degree \(2r\) when the second law is arbitrary. Proposition 10 refines the first according to the size of the union of supports. The oracle above gives weak optimization with rational approximate realization at fixed dimension. Exact description of the moment cone and exact Gaussian quadrature with only \(r\) nodes are separate questions. Merely fitting the first \(2r-1\) moments by an arbitrary positive measure cannot force recovery of the \(r\)-atomic truth. For example at \(r=1\), the centered unit atom and symmetric two-point law share their first moments.
* N. Doss, Y. Wu, P. Yang and H. H. Zhou, [Optimal estimation of high-dimensional Gaussian location mixtures](https://doi.org/10.1214/22-AOS2207), [arXiv v2](https://arxiv.org/abs/2002.05818v2), Theorem 1.1, §3, Lemma 3.1 and (3.5), already achieve the \(W_1\) statistical rate at fixed \(r\) via dimension reduction, univariate DMM on many directions, and discrete reassembly. Their time is \(O(nd^2)+O_r(n^{5/4})\) for \(n\ge d\). Their sliced metric is the maximum over directions. For two \(r\)-atomic laws their comparison factor is \(r^2\sqrt d\). Theorem 4.2 concerns the Gaussian statistical distances and moment tensors. The display (4.49) in this version uses \(W_1\).
* Z. Fan and J. Li, [Efficient Algorithms for Sparse Moment Problems without Separation](https://arxiv.org/abs/2207.13008v2), Theorem 5.2, reconstruct an \(r\)-atomic law on the simplex in arbitrary dimension from noisy projected moments on chosen lines and two-planes through degree \(2r-1\). They give \(O(dr^3)\) arithmetic operations, success probability at least .99, and \(O(\eta)\) transportation error at precision \((\eta/(dr))^{O(r)}\). Theorem B.16 gives a direct two-\(r\)-atomic comparison for the \(\ell^1\) transportation metric with exponent \(1/(2r-1)\) and coefficient \(O(r^3 d)\). Distinguish an arithmetic-operation count and a bit bound polynomial in the logarithm of the additive precision. Their result already addresses unknown locations without separation.
* Y. Wei, S. Mukherjee and X. Nguyen, [Minimum \(\Phi\)-distance estimators for finite mixing measures](https://arxiv.org/abs/2304.10052v2), Lemma 3.16 and (30)–(31), give
  \(W_{2r-1}^{2r-1}\le C\|\Delta m_{\le2r-1}\|_\infty\)
  for two \(r\)-atomic probabilities on a compact multivariate domain, with a stronger local exponent about an \(r_0\)-atomic limit. Their Remark 3.17 credits work by Wu–Yang and Doss et al. For the displayed higher transport order cite (31) directly. Algorithm 4 and Remark 3.18 specify a closest moment fit in the restricted atomic model. That optimization is different from the unrestricted positive fit here. In particular, the exponent alone for two atomic inputs is established literature.
* Y. Zhang and S. Volgushev, [Adaptivity of the NPMLE to finitely discrete mixing distributions in Gaussian/Poisson mixtures](https://arxiv.org/abs/2604.12087v2), Lemma 6.4 and Proposition 6.4, handle a finite atomic truth versus unrestricted compactly supported laws. Their higher moments are controlled by the differences through degree \(2r\). The \(W_2^2\) inequality there has a truth-dependent constant, and the discussion after Corollary 2.3 explicitly allows deterioration under collisions. H. Nguyen, D. Le, A. Rinaldo and N. Ho, [On the Geometry of Separation in Finite Gaussian Mixtures](https://arxiv.org/abs/2606.16179v1), §4 and Appendix A.5, also analyze \(W_2^2\) using geometric decompositions and separation-dependent bounds. Q. D. Bui, [Sharp Dimension-Dependent Rates for Gaussian Mixtures with an Unknown Common Covariance](https://arxiv.org/abs/2611.36146v1), uses projection and joint estimation over the parameter class, with an explicitly computationally unrestricted estimator. D. N. Tuan and D. Q. Hiep, [Optimal recovery from moments and polynomial-time density estimation for Gaussian location mixtures](https://arxiv.org/abs/2611.36890v1), Theorems 4.5, 9.1 and 10.2, address approximation of the convolved density and improper learning in total variation.
* F. Piazzon, A. Sommariva and M. Vianello, [Carathéodory–Tchakaloff Subsampling](https://arxiv.org/abs/1611.02065v2), Theorem 1 and (6), cover compression of already discrete measures by LP. F. Bělík, A. Narayan and J. Turnage, [Constructive Tchakaloff results and well-conditioned quadrature through randomized least squares](https://arxiv.org/abs/2609.09506v1), give randomized constructions and conditioning guarantees. The finite-column LP pruning here is classical. The oracle supplies columns by optimizing over a continuous cube with rational data and explicit bit bounds.

The potentially distinctive combination is deterministic positive reconstruction at fixed dimension with \(r\) growing, precision cost polynomial in \(\log(1/\varepsilon)\), and uniform smooth and \(W_{2r-1}^{2r-1}\) accuracy from degree \(2r-1\) alone via additional computable features. In this statement the new features must be deduced from the data, with proof of their accuracy. The oracle by itself only controls rows it is supplied.

### Sliced transport

Use \(SW_p=(\mathbb E_\theta W_p^p(\mu_\theta,\nu_\theta))^{1/p}\) for uniform directions and \(MSW_p\) for the supremum, where the subscript denotes pushforward under \(x\mapsto\theta\cdot x\).

* S. Park and D. Slepčev, [Geometry and analytic properties of the sliced Wasserstein space](https://arxiv.org/abs/2311.05134v4), Theorem 5.5, give a nearly isometric comparison for \(p=2\) in a \(W_\infty\) neighborhood of a finite discrete law depending on the separation and number of sites. E. Tanguy, R. Flamary and J. Delon, [Reconstructing discrete measures from projections](https://arxiv.org/abs/2304.12029v2), Theorem 2, give almost-sure exact uniqueness of a fixed discrete law for generic projection matrices with independent rows charging no hyperplane and total projected dimension greater than the ambient dimension. Generic noiseless uniqueness carries no uniform quantitative inverse by itself.
* J. Niles-Weed and J. Shkrob, [Nearly sharp comparison results for sliced and max-sliced Wasserstein distances](https://arxiv.org/abs/2608.13374v2), Condition 1.2 and Theorem 1.3, prove \(W_p\le C\sqrt d\,K SW_p\) with \(K\le r\) for \(r\) sites, assuming a coupling sends every source point almost surely to a nearest site of the target. This permits splitting ties. Formula (1.11) defines \(K\) for countable closed supports as well. Their Theorem 1.4 gives near-linear dependence on \(K\) up to logarithms for \(p=1\). This is a lower bound in \(K\), which can be much smaller than the number of sites. Theorem 1.5 treats higher-dimensional slices. Their Theorem 1.1 proves sharpness of the unrestricted max-sliced exponent \(2/(d+2)\) for \(p=1\).
* G. Carlier, A. Figalli, Q. Mérigot and Y. Wang, [Sharp comparisons between sliced and standard 1-Wasserstein distances](https://arxiv.org/abs/2510.16465v1), Theorem 2.1, establish the sharp \(1/d\) exponent for average slicing of unrestricted probabilities on a bounded ball. A. Zighem, [Sharp comparisons of Wasserstein distances with their sliced variants](https://arxiv.org/abs/2612.02888v1), Theorem 1.1, gives the full bounded-domain exponent suprema for \(d\ge2\). For average slicing these are \(p/(d+2p-2)\) for \(p<2\) and \(\min(2/(d+2),1/p)\) otherwise. For max slicing the latter formula holds throughout. The estimates have a logarithmic loss at \(p=(d+2)/2\), so avoid asserting endpoint attainment there. His Theorem 1.3 bounds \(W_p^p\) by a summable multiscale negative Besov quantity. The support-adapted estimate (1) above uses one smooth dual norm at the endpoint. G. Barrera and M. A. Högele, [Sliced and classical Wasserstein distances](https://arxiv.org/abs/2612.28384v1), study moment assumptions for unbounded supports.

### An independent elementary comparison for a single discrete marginal

Without a nearest-site coupling hypothesis one still has, for \(|\operatorname{supp}\nu|\le r\), arbitrary \(\mu\) on \(\mathbb R^d\) of finite \(p\)-moment and \(p\ge1\),
\[
             W_p(\mu,\nu)\le C d\, r^3 SW_p(\mu,\nu).
\]
Here and below the constants in \(r\) are upper estimates only. The sphere estimate
\(\Pr(|\theta\cdot v|\le a|v|/\sqrt d)\le C a\)
holds for nonzero vectors and small \(a>0\) by the density of a spherical coordinate, or by normalizing a standard Gaussian. For \(Y=\operatorname{supp}\nu\) send each \(x\) to a fixed nearest site \(y_0(x)\), breaking ties by site order, giving \(\nu_0\). For each fixed \(x\), a union bound over \(r\) sites shows with probability at least half that
\(\operatorname{dist}(\theta\cdot x,\theta\cdot Y)\ge c\,\operatorname{dist}(x,Y)/(r\sqrt d)\).
Integrate its \(p\)-th power and use that the projected transport cost dominates the projected distance-to-support integral. This gives \(W_p(\mu,\nu_0)\le C r\sqrt d\, SW_p(\mu,\nu)\). For \(\nu_0,\nu\), a union bound over the \(r^2\) site pairs preserves every distance after projection to within a factor \(C r^2\sqrt d\) with probability at least half. Lift the projected optimal coupling on that event to get \(W_p(\nu_0,\nu)\le C r^2\sqrt d\, SW_p(\nu_0,\nu)\). The two triangle inequalities and \(SW_p\le W_p\) give the displayed claim. One can save a factor of order \(\sqrt{d/p}\) when \(p<d\) by applying the spherical moment bound \(SW_p(\mu,\nu_0)\le C\sqrt{p/d}\,W_p(\mu,\nu_0)\) to a single coupling.

For \(p=1\) the bound improves to
\[
                    W_1(\mu,\nu)\le C\sqrt d\,r^2 SW_1(\mu,\nu)
\]
without the nearest-site coupling assumption. Restrict to directions that preserve the pairwise distances among the sites up to \(C r^2\sqrt d\), an event of probability at least half. Lift the projected optimal coupling on any such direction to one between \(\mu,\nu\), by disintegrating \(\mu\) along projection fibers. Write \(u=x-y_0(x)\). For pairs with \(|\theta\cdot(x-y)|>|\theta\cdot u|\), pairwise preservation gives
\[
           |x-y|\le |u|+2Cr^2\sqrt d\,|\theta\cdot(x-y)|.
\]
The other pairs cost no more in aggregate than
\[
      \int\sum_{y\in Y}|x-y|\,{\bf1}_{|\theta\cdot(x-y)|\le|\theta\cdot u|}\,d\mu(x).
\]
For any \(v\ne0\) the probability of \(|\theta\cdot v|\le|\theta\cdot u|\) is at most \(C|u|/|v|\). This is trivial for \(|v|\le2|u|\). Otherwise write an unnormalized Gaussian as \(g v/|v|+G_\perp\), where \(g\) is standard normal independent of \(G_\perp\). The event implies \(|g||v|/2\le|G_\perp\cdot u|\), giving the bound by conditioning. After averaging, the last integral is bounded by \(Cr\int|u|\,d\mu\) even with conditioning on the good directions at cost a factor two. The nearest-site estimate then gives the result. This argument uses only pointwise bounds on the lifted costs, so it needs no measurable choice of optimal couplings across directions.

These estimates provide an elementary way to lift one-dimensional moment inequalities. They have a polynomial price in \(r\) for the rooted distance, which becomes significant on raising to \(2r-1\). The direct argument (1) avoids that price for the smooth-test problem. The unconditional comparison above is included as an independently derived cross-check, without asserting novelty.


## Two corollaries for ordinary moments

Let \(\nu\) be an \(r\)-atomic probability on \(Q\) (at most \(r\) sites) and \(\mu\) another probability there. Write \(\Delta_s=\max_{|\alpha|\le s}|(\mu-\nu)x^\alpha|\). With \(s=2r\) for arbitrary \(\mu\), or \(s=2r-1\) if \(\mu\) has at most \(r\) sites, one has
\[
                          W_s^s(\mu,\nu)\le C_k^r\Delta_s.                    \tag{2}
\]
The following proof records the dependence on \(r\). In the two-atomic-law setting the fixed-parameter estimate is already in Wei–Mukherjee–Nguyen (31).

Take \(g\) in the definition of \(D_s\). For a list \(z_0,\ldots,z_{j}\in Q\) denote by \([z_0,\ldots,z_j]g\) integration on their affine simplex in barycentric coordinates with mass \(1/j!\). Repetitions are allowed. The Kergin expansion about any \(s\) nodes is
\[
 g(x)=\sum_{j=0}^{s-1}[z_0,\ldots,z_j]\,
            D_{x-z_0}\cdots D_{x-z_{j-1}}g
       + [z_0,\ldots,z_{s-1},x]\,D_{x-z_0}\cdots D_{x-z_{s-1}}g .
\]
Here \(D_v\) is a directional derivative acting only on \(g\). To check the identity, use \([A,x]u-[A,z]u=[A,z,x]D_{x-z}u\) with a common list \(A\). This follows by integrating along the segment that varies the last two barycentric coordinates at fixed sum. Start with \([x]g\) and telescope. The coefficient sum in absolute value for the polynomial part is at most \(\sum_j(2ks)^j/j!\le e^{2ks}\).

In the unrestricted case use every site of \(\nu\) twice and pad by repeated pairs to length \(s=2r\). The remainder has modulus at most
\[
        \frac{(ks)^s}{s!}\,\prod_{i=1}^r\|x-y_i\|_2^2,
\]
where \(y_1,\ldots,y_r\) include the padding. The product is nonnegative, vanishes on \(\nu\) and has coefficient sum at most \((4k)^r\). Its integral against \(\mu\) is at most \((4k)^r\Delta_s\). This proves \(D_s\le C_k^r\Delta_s\). For two atomic laws take the union of their supports padded to \(s+1\) sites. If there are at most \(s\) distinct sites use the expansion with all distinct sites among the first \(s\), so its remainder vanishes on both laws. If there are \(s+1\), use the first \(s\) and replace the last simplex bracket \([z_0,\ldots,z_{s-1},x]\) by \([z_0,\ldots,z_{s-1},z_s]\). The resulting degree-\(s\) polynomial agrees at \(z_s\) by the formula and at every earlier point since a directional factor vanishes. It has coefficient sum bounded by the same exponential. Apply (1) in both cases.

The corresponding exponents in \(W_1\) are sharp already on a line. Place signed weights \(2^{1-s}(-1)^j\binom{s}{j}\) at \(jh\), \(0\le j\le s\), \(0<h\le1/s\), taking opposite parity classes as the two probabilities. For even \(s\) the odd parity class has \(r\) sites. For odd \(s\) both have \(r\) sites. Finite differences give \(\Delta_s=2^{1-s}s!h^s\) and \(W_1\ge h\) by separation of opposite parities. This also shows why arbitrary positive realization of data only through degree \(2r-1\) cannot give (2) with \(s=2r-1\) for unrestricted \(\mu\).
