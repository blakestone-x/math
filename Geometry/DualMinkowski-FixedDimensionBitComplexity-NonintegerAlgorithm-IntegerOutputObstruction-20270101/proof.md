# A bit-complexity phase transition for the discrete even dual Minkowski problem

## 1. Statement

Fix a dimension \(n\ge2\) and a rational exponent \(0<q<n\). For an origin-symmetric convex body \(K\) with interior, put
\[
 J_q(K)=\int_K |z|^{q-n}\,dz=\frac1q\int_{S^{n-1}}\rho_K(v)^q\,dS(v).
\]
For distinct unoriented rational normal directions \(u_i\in\mathbb Q^n\setminus0\) spanning \(\mathbb R^n\), and positive supports \(h_i\), put \(K(h)=\{|u_i\cdot z|\le h_i\}\). Let \(p_i(K)\) be the fraction of \(J_q(K)\) in the pair of radial cones over the two facets with those normals, interpreted as zero for a redundant constraint or lower-dimensional contact. These are the combined normalized \(q\)-dual curvature masses, because the dual curvature measure is the radial pushforward of \(\rho^q dS/n\); its constant factor cancels in normalization.

We use the symmetric logarithmic Brunn–Minkowski inequality, reported in OpenAI family 091 (September 23, 2026), and the dual-volume layer-cake consequence for \(0<q<n\) in Xiong–Yang, arXiv:2608.01912v1, Lemma 3.3. Both are explicit dependencies. In dimensions where the symmetric log-BM inequality is not independently established, the following theorem is conditional. The layer-cake inequality is not a new claim.

**Theorem.** For fixed \(n\) and fixed noninteger rational \(q\in(0,n)\), there is a deterministic Turing polynomial-bit algorithm for the following strict discrete even problem. Input is the above rational directions, positive rational target masses \(p_i\) summing to one, and rational \(0<\epsilon<1\). Assume
\[
 p(U):=\sum_{u_i\in U}p_i <\min(\dim U/q,1)
 \tag{1}
\]
whenever \(U\) is a nonzero proper subspace spanned by input normals. It outputs positive rational \(h_i\) of polynomial bit length such that every direction is a genuine facet and \(\|p(K(h))-p\|_2<\epsilon\). Runtime is polynomial in the input binary length and \(\log(1/\epsilon)\), with constants depending on fixed \(n,q\). The proof supplies a self-contained strict-data existence argument and a log-support bound polynomial in the input size at an exact solution.

For every integer \(q=r\in\{1,\ldots,n-1\}\), in contrast, positive rational data satisfying the same strict criterion and tolerance of binary length \(O(B)\) exist for which every explicit rational facet-support solution meeting the tolerance needs at least \(c_n2^B\) output bits, for all sufficiently large \(B\). This rules out a polynomial-bit output scheme of this explicit kind for the integer exponents even at fixed dimension. It does not rule out compressed log-coordinate representations, or algorithms on data bounded away from the critical subspace mass. **The integer obstruction is unconditional in every dimension:** ordinary Prékopa log-concavity for coordinate boxes suffices, as proved in §6. The excluded endpoint \(q=n\) is ordinary log-Minkowski and the preceding even log-Minkowski algorithm applies there.

This is an algorithmic and representation-size result. We do not claim a new optimal general existence criterion for arbitrary dual curvature measures, a variable-dimensional FPRAS, or a solver for nonsymmetric data. Nor do we claim polynomial dependence on a variable rational exponent approaching an integer.

## 2. Convex objective and coercivity

Write \(h_i=e^{x_i}\), \(H=\{x:\sum x_i=0\}\), and
\[
 \Phi(x)=q p\cdot x-\log J_q(K(e^x)).
\]
Homogeneity gives invariance under addition of constants. The dual log-BM inequality and inclusion of the logarithmic Wulff combination in the geometric slab-width interpolation imply that \(\Phi\) is convex. Indeed the actual support in each listed direction is at most its stated width; the logarithmic combination consequently obeys the interpolated slab constraint. Monotonicity of the weighted integral completes the implication.

At almost every spherical direction the active constraint of
\(\rho_x(v)=\min_i e^{x_i}/|u_i\cdot v|\) is unique. A tie lies on one of the two great hyperplanes with normals \(e^{-x_i}u_i\pm e^{-x_j}u_j\), which are nonzero by distinctness. The radial formula, dominated convergence using the relative radial bound \(e^{-\|x-y\|_\infty}\le\rho_x/\rho_y\le e^{\|x-y\|_\infty}\), and almost-everywhere label stability give
\[
 \nabla\Phi(x)=q(p-p(K(e^x))),\quad
 \|\nabla\Phi(x)\|_2\le2q,\quad \nabla\Phi(x)\in H.\tag{2}
\]
This gradient is continuous across combinatorial changes.

Order \(x_1\le\cdots\le x_m\), set \(I_j=\{1,\ldots,j\}\), and accept independent normals greedily in that order to obtain a full basis with accepted indices \(b_1,\ldots,b_n\). Put \(a_k=e^{x_{b_k}}\), so \(a_1\le\cdots\le a_n\), and \(r_j=\dim\operatorname{span}\{u_i:i\in I_j\}\). For any proper nonempty \(I\), condition (1) and positivity of the missing masses imply
\(\min(r(I),q)-qp(I)>0\). This includes rank \(n\). If \(D\) is the product of the denominators of all target masses and \(q=q_0/q_1\) in lowest terms, all these positive differences are at least \(\delta=1/(q_1D)\). Its binary logarithm is polynomial in input length.

The greedy basis parallelepiped contains the body. In its linear normal coordinates \(z=M^{-1}y\), where \(|y_k|\le a_k\), the weighted integral is at most a constant depending on that basis times the weighted integral of the coordinate box: by the least singular value of \(M^{-1}\), the norm \(|M^{-1}y|\) is at least \(c|y|\); use \(q-n<0\) and the Jacobian. Uniform constants over finite bases are finite. Let \(l=\lfloor q\rfloor\), \(b=q-l\in(0,1)\). The coordinate box has
\[
 J_q(\text{box}(a))=(n-q)\int_0^\infty t^{q-n-1}
             |\text{box}(a)\cap B_t|\,dt
 \le C_n\int_0^\infty t^{q-n-1}\prod_{k=1}^n\min(a_k,t)\,dt .
\]
The equality is Tonelli applied to \(r^{q-n}=(n-q)\int_r^\infty t^{q-n-1}dt\). On \(a_j\le t\le a_{j+1}\), with \(a_0=0,a_{n+1}=\infty\), the integral is a constant times
\(\prod_{k\le j}a_k\int t^{q-j-1}dt\). For \(j\le l\) use its upper endpoint, and for \(j\ge l+1\) its lower endpoint. Equivalently the function \(t^{q-n}\prod\min(a_k,t)\) increases up to \(a_{l+1}\) and decreases after it, with respective powers at least \(b\) and at most \(-(1-b)\). In logarithmic \(t\) the total integral is bounded by \(C_{n,q}\prod_{k\le l} a_k\, a_{l+1}^{b}\), including repeated widths and \(l=0\).

Assign weight one to the first \(l\) accepted indices, weight \(b\) to the next, zero to the rest. Their cumulative weight in \(I_j\) is exactly \(\min(r_j,q)\). Summation by parts now gives
\[
 \Phi(x)\ge -C+\sum_{j<m}(\min(r_j,q)-qp(I_j))(x_{j+1}-x_j)
 \ge -C+\delta(x_m-x_1).\tag{3}
\]
Thus \(\Phi|_H\) is coercive and attains a minimum. By (2) this is an exact mass solution. In particular all listed facets are active. The simple coercivity estimate alone would allow log widths of exponentially large magnitude. Better conditioning follows from a separate geometric argument.

## 3. Large support gaps when q is not an integer

Let \(x\) be a minimizing vector. For a consecutive gap \(g\) of its sorted coordinates let \(I,J\) be the low and high sets, \(U\) the span of the low normals of dimension \(r\), and \(W=U^\perp\). Let \(P\subset U\) be the low slab body, \(Q\subset W\) the body cut by the high normals projected to \(W\). Denote the largest low support by \(h_-\) and smallest high support by \(h_+\). There is a uniform computable \(C\ge1\) with \(\log C\) polynomial in the rational input length such that
\[
 P\subset B_U(A),\quad A=C h_-,\qquad B_W(B)\subset Q,\quad B=h_+/U_0,\qquad |u_i|\le U_0.
\]
For example if the entry numerators and denominators have at most \(L\) bits, take \(U_0=n2^L\), \(C=2^{(n^2+n+2)L}(n+1)^{2n}\). To check the outer bound choose \(r\) independent low rows \(M\); a nonzero \(r\)-minor has size at least \(2^{-r^2L}\). By Cauchy–Binet the product of its \(r\) positive singular values has at least that size, while each is at most \(n2^L\). On its row space this bounds the inverse and hence \(|y|\) for \(|My|\le\sqrt r h_-\). The inradius follows from the norm bound on the high rows, and the projected high rows span \(W\).

Set \(\eta=A/B=CU_0e^{-g}\). Changing all low widths by \(e^s\) gives \(K_s\), and for \(|s|\le1\), \(e\eta<1/2\),
\[
e^sP\times(1-e^s\eta)Q\subset K_s\subset
e^sP\times(1+e^s\eta)Q .\tag{4}
\]
The low-coordinate contribution of any high normal is at most \(e^sU_0 A\le e^s\eta h_i\), giving both inclusions by the triangle inequality. This is the same orthogonal product sandwich used for ordinary log-Minkowski, now with a singular radial weight.

We need compare weighted integrals on such products. If \(r<q\), write \(P'\subset B_U(A')\), \(Q'\supset B_W(B')\), \(a=A'/B'\le1/4\). The weighted integral differs from
\[
 |P'|\,\int_{Q'} |w|^{q-n}\,dw
\]
by a nonnegative deficit. The latter integral in \(W\) is finite since \(q-r>0\). Split the deficit at \(|w|=\sqrt a\,B'\). Inside, discard the subtracted term. The resulting bound is \(C|P'|(\sqrt a B')^{q-r}\), whereas the comparison quantity is at least \(c|P'|(B')^{q-r}\) by the inner ball. Outside, \(|y|^2/|w|^2\le a\); the ratio of the two integrands is \((1+|y|^2/|w|^2)^{(q-n)/2}\), whose deficit is at most \(C_{n,q}a\). Thus
\[
 J_q(P'\times Q')=|P'|\int_{Q'}|w|^{q-n}dw\,[1+O_{n,q}(a^{\min((q-r)/2,1)})].\tag{5}
\]
If \(r>q\) and \(W\ne0\), first integrate over all \(W\). For \(y\ne0\),
\[
 \int_W(|y|^2+|w|^2)^{(q-n)/2}dw=c_{n,q,r}|y|^{q-r}.
\]
The error upon restricting to \(Q'\) is at most \(C(B')^{q-r}\) per \(y\), using the integral over \(|w|\ge B'\) and \(q-r<0\). The full comparison integral per \(y\) is at least \(c(A')^{q-r}\); its singularity at \(y=0\) is integrable since \(q>0\). Consequently
\[
 J_q(P'\times Q')=c_{n,q,r}\int_{P'}|y|^{q-r}dy\,[1+O_{n,q}(a^{r-q})].\tag{6}
\]
Both estimates are uniform regardless of the aspect ratios within either subspace.

Apply (5) or (6) to both products in (4). Their \(A'/B'\) is at most \(2e\eta\). In (5) the low scale yields \(e^{rs}\) and the high scale \(1\pm e^s\eta\) contributes power \(q-r\); in (6) the low scale yields \(e^{qs}\), independent of the high scale except for the controlled error. For \(\eta\) below a sufficiently small fixed constant there is a positive fixed number
\[
 \alpha=\min\{1,\ (q-r)/2\text{ for integer }1\le r<q,\
                      r-q\text{ for integer }q<r<n\}>0
\]
where absent terms are omitted, and
\[
 f(s):=\log J_q(K_s)=c_0+\min(r,q)s+E(s),\quad
       |E(s)|\le C_{n,q}\eta^\alpha,\quad |s|\le1.\tag{7}
\]
If \(r=n\), the high constraints are redundant whenever \(e\eta<1\), because the low body already obeys them; thus (7) holds with zero error and slope \(q\). Since \(q\) is not integer, the missing equality \(r=q\) cannot arise. All constants depending on fixed \(n,q\) can be chosen as computable rational upper bounds in these radial integral estimates, or simply fixed larger integers.

The function \(f\) is concave by the imported inequality, so its derivative at zero is bounded by the backward and forward unit secants. By minimizing stationarity \(f'(0)=q p(I)\), and (3)'s slack gives
\[
 \delta\le\min(r,q)-f'(0)\le 2C_{n,q}\eta^\alpha.
\]
Therefore every gap satisfies \(g\le\log(CU_0)+(1/\alpha)\log(C'_{n,q}/\delta)\), after enlarging the constant to cover the small-gap alternative when (7) was not needed. The total spread is at most \(m-1\) times this bound. As \(\sum x_i=0\), all exact minimizing log coordinates lie in an explicitly computable integer box \([-P_0,P_0]^m\) with \(P_0\) polynomial in the binary input length. This conditioning estimate is why the noninteger hypothesis matters.

## 4. Polynomial precision moments and gradients

We give the weighted integration oracle, as an exact ordinary-volume oracle no longer suffices.

First, the radial-label gradient bound extends to this density. On \(\|x\|_\infty,\|y\|_\infty\le P\),
\(e^{-P}/U_0\le\rho_x,\rho_y\le Ce^P\). If \(\zeta=\|x-y\|_\infty\le1\), all scores \(e^{-x_i}|u_i\cdot v|\) change by at most \(2e^P U_0\zeta\). A label switch \(i\to j\) is thus contained in a central band of width \(4e^PU_0\zeta\) for one of the signed vectors \(a=e^{-x_i}(\pm u_i)-e^{-x_j}(\pm u_j)\). A rational nonzero \(2\times2\) minor and projection onto \(u_j^\perp\) give \(|a|\ge e^{-P}2^{-4L}/U_0\). A central band of width \(t\) has sphere probability at most \(c_n t/|a|\); use the bounded central marginal density and the trivial larger-width estimate. Summing over \(4m^2\) bands bounds the measure of all possible switches by \(16m^2 c_ne^{2P}U_0^2 2^{4L}\zeta\). The normalized radial density \(\lambda_x=\rho_x^q/\int\rho_x^q\) is bounded by \((CU_0e^{2P})^q\) and satisfies \(\lambda_y/\lambda_x\in[e^{-2q\zeta},e^{2q\zeta}]\). Integrating these bounds on winning sets gives a Lipschitz constant \(L_0\ge2q\) for \(\nabla\Phi\) on the box, with \(\log L_0\) polynomial in \(P,L,m\). For \(\zeta>1\) use the trivial probability bound. One can choose \(L_0\) to be an integer by replacing exponentials by binary power upper bounds and \(q\) in large positive exponents by \(n\).

For rational positive supports, enumerate vertices by every \(n\)-fold independent plane intersection and exact rational feasibility tests. Enumerate face incidences and triangulate each facet by recursive pulling; fixed dimension \(n\) implies polynomially many simplices, whose rational vertices have polynomial bit length. Cone each facet simplex from zero. The weighted moment of the cone generated by its linearly independent vertices \(v_1,\ldots,v_n\) is
\[
 \frac{|\det(v_1,\ldots,v_n)|}{q}
 \int_{\Delta^{n-1}}\left|\sum_{i=1}^n t_i v_i\right|^{q-n}\,dt_1\cdots dt_{n-1},
 \qquad t_n=1-\sum_{i<n}t_i.\tag{8}
\]
Indeed the map \(z=s\sum t_i v_i\) for \(0\le s\le1\) has Jacobian \(s^{n-1}|\det|\) and the radial weight contributes \(s^{q-n}\), so integration in \(s\) gives \(1/q\). These cones partition the body up to null sets and can be grouped by opposite facet labels.

Here is a high-precision Turing evaluation of (8), avoiding dependence polynomial in the inverse absolute error. The norm of \(y(t)=\sum t_i v_i\) is bounded below by the distance of its facet plane from zero, at least \(2^{-M}\), and above by \(2^M\), with \(M\) polynomial in input bits by rational bounds and determinant estimates. Partition the parameter simplex by which signed coordinate of \(y\) realizes its maximum absolute coordinate, and by dyadic shells where that maximum lies in \([2^k,2^{k+1}]\). Each such region is a polytope cut by a fixed number of rational linear inequalities. Break ties by order or ignore boundaries of measure zero; if a tie is an identity on the whole affine parameter domain, keep only the first identical label. There are \(O_n(M+1)\) regions, computed and triangulated in polynomial bit complexity. Regions of smaller affine dimension contribute zero to (8). On a full-dimensional region,
\[
 a\le |y|^2\le4na,\quad a=2^{2k}.
\]
Put \(c=(4n+1)a/2\), \(z=|y|^2/c-1\), and \(\beta=(q-n)/2\). Then \(|z|\le t_0=(4n-1)/(4n+1)<1\), a fixed bound. The binomial series \((1+z)^\beta=\sum_{j\ge0}\binom{\beta}{j}z^j\) has a geometric remainder uniformly on this interval: choose fixed rational \(t_1\in(t_0,1)\), use Cauchy's coefficient bound on \(|z|=t_1\) (its modulus there is bounded by a fixed constant), and sum the geometric tail. Thus truncation at degree \(d=O_{n,q}(M+\log(1/\tau)+\log N)\) suffices for total error \(\tau\) after all factors and \(N\) regions/cones, since \(|c^\beta|\), determinants, and all total domain measures are at most \(2^{O_{n,q}(M)}\) times polynomial counts. Equivalently allocate \(\tau/N\) to each region. All truncated polynomial coefficients are rational, of polynomial bit length, because dimension fixed and the degree polynomial; the binomial recurrence and powers use polynomially many rational arithmetic operations. Integrate this polynomial exactly over each rational parameter-space simplex: affine substitution to the standard simplex reduces each monomial integral to the elementary factorial formula \(\int_{\Delta^d} t_1^{a_1}\cdots t_d^{a_d}dt=\prod a_i!/(d+\sum a_i)!\), with the dimension in this formula fixed and the exponents of polynomial size. Include the rational simplex Jacobian. The scalar \(c^\beta\) can be evaluated by range-reduced elementary \(\log,\exp\) to the necessary binary precision in polynomial time (or fixed rational-power root approximation); all interim exact rational polynomial integrals have polynomial bit length. Thus every cone moment and the total moment are computable to arbitrary absolute error in time polynomial in the input bit length and \(\log(1/\tau)\).

For clarity, dyadic shell overlaps at a maximum coordinate identically equal to a dyadic boundary are also removed by a fixed half-open convention; if its equality holds on a lower-dimensional set, it has zero parameter measure. Redundant facets require no integration at all. All computations can use positive lower bounds on the total moment from its inball: on the bounded log-support search cube, \(J_q(K)\ge |S^{n-1}|(e^{-P}/U_0)^q/q\ge 2^{-\mathrm{poly}}\), and the outer ball gives a corresponding \(2^{\mathrm{poly}}\) upper bound. This ensures normalized cone ratios and the logarithm of the moment are computable to requested binary precision by computing the absolute moment values with only polynomially many additional precision bits.

At rational log-support queries \(x\) approximate the exponentials by positive rational \(\widehat h_i\) with \(\|\log\widehat h-x\|_\infty\le\omega\), requiring polynomial bits in \(P,\log(1/\omega)\). The preceding integration oracle evaluates the perturbed objective and gradient; (2) and the Lipschitz bound \(L_0\) show the errors due to this perturbation are at most \(2q\sqrt m\,\omega\) and \(L_0\sqrt m\,\omega\), respectively. Thus choose polynomial binary precision to produce arbitrary requested absolute error \(\tau\) in the objective and gradient. This proves both deterministic oracles uniformly on the search cube.

## 5. Optimization and residual

Check (1) by enumerating all spans of independent proper subsets of at most \(n-1\) normals. Every subspace relevant to the criterion reduces to the span of the normals it contains, with unchanged mass and no larger dimension. Enumeration and exact rational ranks, membership and inequalities are polynomial for fixed \(n\). The theorem concerns strict input; no assertion about an algorithm deciding every nonstrict or infeasible dual case is needed.

Parametrize \(H\) by \(x=(z_1,\ldots,z_{m-1},-\sum z_i)\). Denote the resulting convex objective by \(F(z)\). Its Lipschitz constant is at most \(2q\sqrt m\); its known minimizer lies in \([-P_0,P_0]^{m-1}\), and take the larger box with one unit of slack on every side. Choose a rational enclosing radius \(R=m(P_0+2)\). All corresponding log coordinates and their unit neighborhoods lie in a cube with radius \(m(P_0+2)+2\) where the preceding oracles and \(L_0\) apply.

For target objective gap \(\gamma>0\), the ball of radius \(r_*=\min(1/2,\gamma/(8nm))\) about some minimizer lies in the box and has objective at most \(F^*+\gamma/4\). Run the standard polynomial-bit central-cut ellipsoid method on the outer ball. Outside box use a violated coordinate cut; inside take an approximate gradient with Euclidean error at most \(\gamma/(8R)\) and cut by it through the center. Retain centers' approximate objective values to accuracy \(\gamma/8\). If all evaluated in-box centers have true gap exceeding \(\gamma\), convexity ensures for every point of the small minimizer ball the exact-gradient cut has slack at least \(3\gamma/4\); replacing its normal by the approximate gradient changes its inner product by at most \(\gamma/4\). Hence all cuts retain that ball, and an approximate zero gradient would be impossible. The usual rounded ellipsoid polynomial-bit containment/volume decrease theorem gives a contradiction after \(O(m^2\log(R/r_*))\) cuts. Thus the least recorded approximate objective returns a point with true gap below \(2\gamma\). This uses the classical ellipsoid algorithm, not a novel ellipsoid claim.

Choose a positive rational \(\epsilon'\le\min(\epsilon/2,\min p_i/4)\), and \(\gamma=(q\epsilon')^2/(64 L_0)\). The residual follows by the gradient descent lemma along the full \(H\), not merely from objective closeness on the search box: at the selected \(x\), \(g=\nabla\Phi(x)\) has \(\|g\|\le2q\le L_0\), so \(x-g/L_0\) lies in the available unit neighborhood. Lipschitz gradient yields \(\Phi(x-g/L_0)\le\Phi(x)-\|g\|^2/(2L_0)\). The global unconstrained minimum on \(H\) bounds the left-hand side below, hence \(\|g\|<q\epsilon'/4\). Return rational supports approximating \(e^x\) so \(\|\log\widehat h-x\|_2\le q\epsilon'/(4L_0)\); this changes \(g\) by at most \(q\epsilon'/4\). Equation (2) gives mass error below \(\epsilon'/2<\epsilon\), and every target is at least \(4\epsilon'\), ensuring all facets have positive mass. All precision and size requirements are polynomial by the preceding bounds. This completes the noninteger algorithm.

## 6. Integer obstruction: logarithmic concentration bottleneck

Set \(q=r\in\{1,\ldots,n-1\}\) and \(d=n-r\). Use the \(n\) coordinate normals and target
\[
 p_i=(1-\delta)/r\ (i\le r),\qquad p_i=\delta/d\ (i>r),
 \qquad \delta=2^{-B}.
\]
For large \(B\), the first masses exceed the last. Every coordinate subset of fewer than \(r\) directions has total at most its size times \((1-\delta)/r\), strictly below its rank divided by \(q\). Every subset of rank at least \(r\) but not full misses strictly positive mass, hence has mass below one; noncoordinate subspaces cannot violate the condition because the contained coordinate directions are independent. This is strictly feasible data of \(O_n(B)\) binary length. Set tolerance \(\epsilon=\delta/(10n)\).

Every output using these normals is a rectangular box with halfwidths \(h_i=e^{x_i}\). For these boxes, log-concavity in \(x\) follows without the general dual log-BM premise. Indeed the change of variables \(z_i=e^{v_i}\) in the positive orthant gives
\[
 J_q(K(e^x))=2^n\int_{\mathbb R^n}
 \mathbf1_{\{v_i\le x_i\ \forall i\}}
 \exp\left(\sum_i v_i+\frac{q-n}{2}\log\sum_i e^{2v_i}\right)\,dv .
\]
The integrand is jointly log-concave in \((x,v)\): the indicator has convex support, the sum of \(v_i\) is linear and the log-sum-exponential is convex with a negative coefficient. Prékopa's marginal log-concavity theorem applies since the integral is finite and positive for each finite \(x\). Thus the concavity of \(\log J_r(K(e^x))\) and its coordinate permutation invariance imply
\[
 (x_i-x_j)(p_i(K)-p_j(K))\le0.\tag{9}
\]
Indeed compare the gradient in (2) for \(\log J_r\) at \(x\) and at its swapped vector: by concavity the scalar product of gradient difference and vector difference is nonpositive; symmetry identifies the swapped gradient. If the tolerance holds then for all \(i\le r<j\), the actual \(p_i(K)>p_j(K)\) for large \(B\). Thus all first \(r\) widths are at most all last \(d\) widths. Let \(P,Q\) be these low and high coordinate boxes, \(a=\min_i h_i>0\), \(A=\max_{i\le r}h_i\), \(b=\min_{i>r}h_i\), and \(R=\sqrt d \max_i h_i\), so \(a\le A\le b\).

The weighted moment now reads
\[
 J=\int_P\int_Q(|y|^2+|w|^2)^{-d/2}\,dw\,dy.
\]
Scale the high box \(Q\) by \(e^s\), fixing the low box. Polar integration in \(W=\mathbb R^d\) yields its derivative at \(s=0\):
\[
 J'=\int_P\int_{S^{d-1}}
 \frac{\rho_Q(v)^d}{(|y|^2+\rho_Q(v)^2)^{d/2}}\,dS(v)\,dy
 \ge c_n |P|.\tag{10}
\]
Indeed \(\rho_Q(v)\ge b\ge A\), while \(|y|\le\sqrt r A\), so the integrand is at least \((1+r)^{-d/2}\). The derivative is justified by the bounded endpoint integrand at positive high radius, including \(d=1\) with its two polar rays. By the first-variation formula the actual combined high mass is \(J'/(r J)\).

For \(y\ne0\), the inner integral over \(Q\subset B_R\) is at most a dimension constant times \(1+\log_+(R/|y|)\). Split the radial integral at \(|y|\), use the denominator bound \(|y|^d\) on the inner part and \(t^d\) on the outer part. Since \(R\ge a\),
\[
 \log_+(R/|y|)\le\log(R/a)+\log_+(a/|y|).
\]
Integrating the last term over \(P\) is at most its integral over \(B_a\) in \(\mathbb R^r\), a fixed constant times \(a^r\le C|P|\) because the box widths are at least \(a\). The possible singularity at \(y=0\) is integrable. Therefore
\[
 J\le C_n |P|(1+\log(R/a)),\qquad
 \sum_{i>r}p_i(K)\ge \frac{c_n}{1+\log(\max_i h_i/\min_i h_i)}.\tag{11}
\]
On the other hand the required residual implies \(\sum_{i>r}p_i(K)\le\delta+d\epsilon\le2\delta\). Hence \(\log(\max_i h_i/\min_i h_i)\ge c'_n/\delta\) for all large \(B\). This is independent of common scaling. If each positive rational halfwidth is encoded by binary numerator and denominator of total output length \(L_{\rm out}\), then each halfwidth lies between \(2^{-L_{\rm out}}\) and \(2^{L_{\rm out}}\), so the log aspect ratio is at most \(2L_{\rm out}\log2\). The output length is at least \(c''_n2^B\). Thus no explicit rational slab-width Turing scheme polynomial in input length and \(\log(1/\epsilon)\) can handle these integer inputs. This does not exclude an implicit description by log widths.

These targets actually admit solutions: in an axis box with first \(r\) halfwidths 1 and last \(d\) halfwidths \(T\), symmetry gives equal masses within each group. At \(T=1\) the high mass is \(d/n\). As \(T\to\infty\), its derivative \(J'\le |S^{d-1}||P|\) by (10), whereas \(J\to\infty\) by monotone integration over all \(W\): for any nonzero \(y\) the integral has a logarithmically divergent radial tail. Tonelli and monotone convergence give the divergence. Thus the high fraction tends to zero; its continuous dependence on \(T\) and the intermediate value theorem realize every sufficiently small \(\delta>0\). Rational support approximation by continuity realizes the requested tolerance as well. The obstruction is not infeasibility.

For \(n=2,r=1\) the bound is unconditional by direct computation. With widths \(a\le b\), put \(T=b/a\). The derivative of \(J_1\) under low or high log-width scaling is respectively \(4a\,\operatorname{arsinh} T\) or \(4b\,\operatorname{arsinh}(1/T)\). Their sum equals \(J_1\) by homogeneity, hence the high mass is
\[
 \frac{T\,\operatorname{arsinh}(1/T)}
 {\operatorname{arsinh}T+T\,\operatorname{arsinh}(1/T)}.
\]
The high mass is the smaller mass: for \(T\ge1\), \(\operatorname{arsinh}T\ge T\,\operatorname{arsinh}(1/T)\). This inequality follows because the derivative of their difference is \(2/\sqrt{1+T^2}-\operatorname{arsinh}(1/T)>0\) for \(T\ge1\), using \(\operatorname{arsinh}(1/T)\le1/T\le 2/\sqrt{1+T^2}\). Thus the targeted smaller mass must correspond to the larger width, without log-BM. As \(T\to\infty\) the fraction is asymptotic to \(1/\log T\). The same exponential bit obstruction follows directly.

## 7. Scope

The contrast comes from the radial product integral at the dimension-critical exponent: when the lower-width span has dimension exactly \(q\), the power-law decoupling estimates (5)–(6) fail and a logarithmic divergence replaces them. Consequently strict rational concentration alone does not yield polynomial explicit bit size at interior integer exponents. This is not a limitation of the ellipsoid algorithm alone, because the obstruction applies to every explicit rational approximate output for the constructed data. At noninteger fixed exponents all gaps have a uniform positive power-law exponent and the conditioning estimate becomes logarithmic in inverse mass slack.

References: symmetric log-BM: OpenAI family 091, *The logarithmic Brunn–Minkowski conjecture*, Theorem 1.1 (official reported result, September 23, 2026). Dual log-BM layer-cake: G. Xiong and K. Yang, arXiv:2608.01912v1, Lemma 3.3. Classical even dual Minkowski subspace concentration/existence is antecedent: K. J. Böröczky, E. Lutwak, D. Yang, G. Zhang and Y. Zhao, *The dual Minkowski problem for symmetric convex bodies*, arXiv:1703.06259 (the 1<q<n existence range), with the earlier Huang–Lutwak–Yang–Zhang and Böröczky–Henk–Pollehn contributions to the small exponent and necessary conditions; the strict existence proof above is included to make the computational argument standalone. The stronger earlier internal note *Strict dual logarithmic Brunn–Minkowski from the volume inequality alone: norm and radial-weight extensions*, immutable https://github.com/blakestone-x/math/blob/a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099/Geometry/XiongYang-DualLogBrunnMinkowski-NormAndRadialWeights-StrictnessFromVolumeInequalityAlone-20261231/paper.md , already establishes weighted strict inequalities and positive-power uniqueness from the volume inequality alone; those qualitative results are not claimed here. Ordinary log-Minkowski algorithm and its product-gap/active-label/ellipsoid framework: companion manuscript *A polynomial-bit algorithm for the discrete even logarithmic Minkowski problem in every fixed dimension*, immutable https://github.com/blakestone-x/math/blob/a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099/Geometry/EvenLogMinkowski-DeterministicFixedDimensionPolynomialBitReconstruction-LogBMToolbox-20270101/paper.pdf . The latter framework is adapted here with a singular radial density, a new fixed-dimensional weighted-moment integration algorithm, and the integer bit-size obstruction.

## Review and scope receipt

Independent mathematical reconstruction by the number theory/prior, combinatorics and discovery reviewers and root reviewer: HARD on the 28,367-byte mathematical body, with the unconditional all-dimensional Prékopa delta separately checked. Current prior screening found no fixed-dimensional polynomial-bit dual reconstruction or critical integer explicit output obstruction; the exact antecedent existence and weighted qualitative uniqueness results are explicitly credited above. The separate Euclidean dual uniqueness manuscript is withdrawn as redundant with the stronger earlier internal Xiong–Yang manuscript. This paper is not an external referee report or a claim that the reported all-dimensional log-BM input was independently kernel-checked here.

Own-repository prior receipt (22:33 UTC): pinned head 50ef4f118a9122bbc0c367f9ae5c86c073a0d3c1, individually untruncated recursive trees Analysis (4,209 paths), Applied-Mathematics (153), Combinatorics (3,555), Convex-Geometry (171), Discrete-Geometry (376), Geometry (7,326), Optimization (866), notes (3,236), questions (205), research-review (3). Broad dual-Minkowski, Xiong–Yang, dual curvature/algorithm/uniqueness, and logarithmic Minkowski/bit/algorithm aliases found only the earlier weighted qualitative result, Ai–Yang–Ye open-polar/finiteness models, group-invariant dual negative-power results, Gaussian weighted results, and our ordinary log-Minkowski solver; none is the present computational noninteger/integer theorem. The exact earlier qualitative overlap is explicitly cited and excluded from novelty. No exact chord computational aliases appeared in these same trees.
