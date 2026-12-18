# A polynomial-pencil criterion for shared disk reference endpoints

December 18, 2026. Independently cold audited. Start with the disk area parameters and midpoint coordinates of [3801](../simultaneous-inverse-fences-and-pressures-3801/theorem.md). At each fixed smaller area a mark is the directed shorter disk normal interval from its left endpoint to its right endpoint, with half length x_e. Different marks may now share disk endpoint vertices. Assume the only ordered pairs of vertices at each specified positive angular separation 2x_e are the intended pairs at that share. The matrix S sums the two vertex values on each marked edge, D takes their oriented right-minus-left difference, and C is diagonal with entries cot(x_e).

If the real rational-function matrix L(z)=zS−CD has full row rank, the shared-reference inverse theorem holds with independently prescribed pure even well orders and positive leading coefficients. The condition is necessary and sufficient for unrestricted linearized finite pure-jet interpolation at the disk on mean-zero support velocities. It does not assert shared **actual** endpoints in the perturbed body, nor a nonlinear impossibility when the condition fails.

## 1. Linearized jet rank

Allow any finite collection of pure midpoint jets, padding coefficients by zeros to get a vector polynomial \(\alpha(z)=\sum_{j=0}^J\alpha_j z^j\) on edges, where \(\alpha_j\) collects coefficients of \(j\)-th midpoint derivatives. If the corresponding functional annihilates all mean-zero trigonometric polynomials, its distribution on smooth supports is constant. Equivalently it vanishes on derivatives of *all* smooth periodic supports. On such a derivative \(f'\), the flux integrals telescope at their endpoints, so the \(j\)-th jet has distributions \(S^\mathsf T\) on \(f^{(j+1)}\) and \(-D^\mathsf T C\) on \(f^{(j)}\). Since test functions may give arbitrary finite jets at the distinct vertices, the condition is exactly
\[
 (zS^\mathsf T-D^\mathsf T C)\alpha(z)=0 .
\]
Full row rank rules out any polynomial relation. Failure produces a nonzero polynomial kernel vector by clearing denominators of a rational one, giving a finite linear obstruction. The density of trigonometric polynomials in smooth test functions justifies the same statements on the finite polynomial control space.

## 2. Solving the polynomial profile equation

Choose any rational right inverse \(R(z)\) of \(zS-CD\). For a polynomial \(P(t)\) on edges with \(P_e(t)=b_e t^{2r_e}\), form \(p(z)=\sum_{j\ge0}(P')^{(j)}(0)z^{-j-1}\). For a vector Laurent series at zero let \([\cdot]_-\) mean its finite principal part. The correspondence \(\mathcal T\) sending \(z^{-j}\mapsto t^{j-1}/(j-1)!\), \(j\ge1\), sends \([zV]_-\) to the derivative of \(\mathcal T(V)\). Hence
\[
 F^p=\mathcal T([R(z)p(z)]_-)
 \quad\text{satisfies}\quad S(F^p)'-CD F^p=P'.
\]
Indeed multiplication by \(zS-CD\) preserves regular germs and its product with \(R(z)p(z)\) is \(p(z)\). For any constant vector \(v\) on edges, the same argument on \(R(z)v\) gives homogeneous polynomial \(F^v=\mathcal T([R(z)v]_-)\).

Let \(I(g)\) be the vector of arc integrals, for smooth auxiliary bumps supported away from **all** vertices. Let \(U\) be the annihilator of the span of possible \(C I(g)\). For \(u\in U\) the weighted arc indicator vanishes off the vertices; differentiating gives \(u^\mathsf T CD=0\). Therefore \(z u^\mathsf T S R(z)=u^\mathsf T\), and extraction of the \(z^{-1}\) coefficient yields
\[
 u^\mathsf T S F^v(0)=u^\mathsf T v .
\]
Consequently the edge vectors \(S F^v(0)\) together with the weighted auxiliary integrals span the whole edge space. Fix finitely many homogeneous polynomial profiles and auxiliary bumps giving a right inverse to these height controls.

## 3. Global wells and exact repair

Use total uncut vertex profiles \(-A\mathbf1+F^p+\sum_v \xi_v F^v\) with a common large \(A>0\), and cut off at width \(\sigma\) with the earlier even radially decreasing cutoff. The constant baseline solves the homogeneous equation. Auxiliary bump coefficients are denoted \(\eta\). At the marked midpoints the vertex-bump wall integrals contribute \(O(\sigma)\) as affine maps of \(\xi\), and the baseline contributes \(O(A\sigma)\). The linear height corrections from \(\xi,\eta\) at \(\sigma=0\) span all edges by the preceding argument. On the fixed right-inverse control space exact height \(-2A\) therefore has coefficients bounded by \(O(1+A\sigma)\) for small \(\sigma\); their constants depend on the fixed profiles and controls, not on \(A\). Take \(A\) sufficiently large and then \(\sigma\) sufficiently small so all non-baseline local profile terms and auxiliary-bump contributions are small relative to \(A\). The auxiliary bumps have distance from every endpoint and do not contribute to the variation of any cap integral within the mark neighborhoods.

The exact uncut identity \(SF(t)=SF(0)+P(t)+C\int_0^t DF\) gives the same cutoff computation as the earlier theorem. There is positive pure well \(P_e(t)\) in the core; in the shell the error is \(O(\sigma)(1-\rho)\) times a bound on \(DF\), absorbed by \((-SF(0))_e(1-\rho)\), since \((-SF(0))_e=2A+O(1+A\sigma)>A\). Outside the intended mark neighborhoods at most one vertex bump is seen, of depth at most \(A+O(1+A\sigma)\); the flux and auxiliary-bump contributions are small relative to \(A\). Thus the linearized marked heights are equal and strictly minimal. Center the support velocity (common shift in each share), approximate by trigonometric polynomials and reinterpolate finite pure jets as in the earlier proof. Area normalization, exact nonlinear jet IFT and disk compactness then produce the geometric claim.

## 4. Graph interpretation

Tree components give full row rank (leaf elimination over \(\mathbb R(z)\)). For a connected unicyclic component strip tree leaves, multiplying determinant by nonzero leaf factors. With traversal of a length-\(m\) cycle, let \(\tilde c_e\) be \(c_e=\cot x_e\) with sign \(+\) for orientation agreeing with traversal and sign \(−\) otherwise. The cycle determinant up to overall sign is
\[
 \prod_e(z+\tilde c_e)+(-1)^{m-1}\prod_e(z-\tilde c_e).
\]
For odd \(m\) it never vanishes identically; for even \(m\) it vanishes identically exactly when the multiset of signed cotangents is invariant under negation. A component with more edges than vertices cannot have full row rank. So this exactly characterizes the criterion in graph terms. No impossibility of a specific positive well pattern is claimed where the unrestricted interpolator lacks rank.


## 5. Explicit balanced rectangular obstruction at two shares

Take \(a,b>0\) distinct with \(a+b<\pi\), \(a\ne2b\), \(b\ne2a\), and four angles \(0,a,b,a+b\). At disk separation \(a\) take both edges \(0\to a\), \(b\to a+b\); at separation \(b\) take \(0\to b\), \(a\to a+b\). These are all ordered pairs at the two separations under the displayed restrictions. The cycle has signed cotangent multiset symmetric, so the pencil is singular. There is a particularly simple required compatibility. Write the four linear length responses at shifted midpoint \(t\) as \(T_a^0(t),T_a^b(t),T_b^0(t),T_b^a(t)\) with upper index the starting angle and \(c_a=\cot(a/2)\), \(c_b=\cot(b/2)\). Each derivative \( (T_a^0)' \) is obtained from \(f(t)\) by the operator \(\partial+c_a+\mathrm{shift}_a(\partial-c_a)\), with \(T_a^b\) shifted by \(b\); similarly with \(a,b\) interchanged. By commutation,
\[
 (\partial+c_b)(T_a^0)' +(\partial-c_b)(T_a^b)'
 =(\partial+c_a)(T_b^0)' +(\partial-c_a)(T_b^a)'.
\]
In particular, at stationary marks the sum of the two a-share second derivatives must equal the corresponding b-share sum. Thus it is impossible to have two quadratic wells with positive linear coefficients at one share and two quartic wells at the other at a common first-order scale about the disk. This is an obstruction for the linear response (equivalently for differentiable paths of support functions with those scaled jet limits), not a claim that arbitrary nonlinear wall paths with differently scaled jets cannot exist.
