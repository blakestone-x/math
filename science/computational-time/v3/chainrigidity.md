# Recognizing a Lorentz cone from the probability of maximal depth

**Research draft.** Suppose independent points are drawn uniformly inside a single order interval. Only one bit from each trial is needed for the theoretical test. Did all sampled points form a single chain? The probabilities of this event as the sample size varies determine the dimension and give an extremal test characterizing Lorentz cones. The assumptions include a finite-dimensional linear space, a translation-invariant order from a proper convex cone and affine-uniform sampling. No metric, differentiable boundary, preferred group of symmetries or transitivity assumption is required.

## 1. Statement

Let $K$ be a closed, pointed convex cone with nonempty interior in $\mathbb R^D$, $D\ge2$. Use the strict comparison $y\prec z$ when $z-y\in\operatorname{int}K$. Fix any $x\in\operatorname{int}K$. Draw $k$ independent uniform points in $(0,x)$. Write $P_k(x)$ for the probability that the longest chain contains all $k$ points, in any order. Put
$$
B_k(x)=\frac{P_{2k}(x)}{P_k(x)^2},\qquad d=D-1,
\qquad \omega_d=\frac{\pi^{d/2}}{\Gamma(1+d/2)} .
$$

**Theorem 1.** The probabilities in this single window determine the dimension by
$$
D=1-\lim_{k\to\infty}\frac{\log B_k(x)}{k\log4}.
$$
They obey the sharp inequality
$$
\lim_{k\to\infty}\frac{4^{dk}}{(\pi k)^{d/2}}\,B_k(x)
\ \ge\ \frac{D^{D/2}}{(D-1)!\,\omega_d}. \tag{1}
$$
The limit exists. Equality in one window holds if and only if $K$ is linearly equivalent to $\{(t,z):t\ge\|z\|_2\}$. In that case equality holds in every window. In dimension four the lower endpoint is $2/\pi$, whereas the orthant gives one.

The quantity in (1) concerns probabilities from repeated experiments, not a single realized chain. The required events can be extraordinarily rare. No physical law is given here that forces a system to minimize the statistic.

## 2. The interval and its associated section

Write $f=\mathbf 1_K$, $V(x)=|(0,x)|=(f*f)(x)$. This volume is finite since an unbounded interval would give, by rescaling, a nonzero vector in $K\cap(-K)$. For $n=k+1$, changing variables from ordered points to their successive positive increments gives
$$
P_k(x)= k!\,\frac{f^{*n}(x)}{V(x)^k},\qquad
f^{*n}(tx)=t^{D(n-1)}f^{*n}(x),\quad t>0. \tag{2}
$$
Indeed a fixed ordering gives the convolution integral, the boundary is null, and the $k!$ possible strict orders are disjoint. All probabilities are positive since small neighborhoods of $k$ successive interior points on the central segment give a chain.

For $s$ interior to the dual cone define
$$
\phi(s)=\int_K e^{-\langle s,y\rangle}dy,\qquad
g_s(y)=\phi(s)^{-1}e^{-\langle s,y\rangle}f(y).
$$
The integral and all moments are finite because $\langle s,y\rangle\ge c_s\|y\|$ on $K$. Write $m_s,\Sigma_s$ for the mean and covariance of $g_s$. By differentiation, $m_s=-\nabla\log\phi(s)$ and $\Sigma_s=\nabla^2\log\phi(s)$ is positive definite. Scaling gives $\langle s,m_s\rangle=D$.

There is a unique $s$ such that $m_s=x$. Indeed $\log\phi(s)+\langle s,x\rangle$ is strictly convex. It tends to infinity with $\|s\|$ because $\langle s,x\rangle\ge c_x\|s\|$ on the dual cone and $\phi(s)\ge c\|s\|^{-D}$ by integrating on $K$ truncated at radius $1/\|s\|$. At any finite dual boundary point, the integral diverges. There is a nonzero cone direction with zero pairing, along which disjoint translates of one small interior ball all contribute the same positive mass. Fatou's lemma gives divergence along sequences approaching the boundary. Hence there is one interior minimum with the desired gradient.

The tilted law associates a compact section $C_s=\{y\in K:\langle s,y\rangle=1\}$ to the specified interval. For a convex body $C$ in $d$ dimensions define
$$
J(C)=\frac{\det\operatorname{Cov}(\operatorname{Unif} C)}{|C|^2}.
$$
This is unchanged by invertible affine changes of coordinates. The following identity is Klartag's hyperplane-section formula [1, Lemma 7.1] in the present notation.
$$
\frac{\det\Sigma_s}{\phi(s)^2}=\kappa_D J(C_s),
\qquad \kappa_D=\frac{D^D(D+1)^{D-1}}{((D-1)!)^2}. \tag{3}
$$
For a direct verification write $y=L(h,hz)$ where $h=\langle s,y\rangle$, $L$ is an invertible linear map, and $z$ ranges over an affine copy $C$ of $C_s$ centered at its centroid. The Jacobian is $|\det L|h^d$. Thus $h$ is gamma of shape $D$ and unit rate, independent of $z$ uniform on $C$, and $\phi(s)=|\det L|(D-1)!|C|$. Before applying $L$ the covariance is block diagonal with blocks $D$ and $D(D+1)\operatorname{Cov}(z)$. This proves (3).

## 3. The chain probability asymptotic

**Lemma.** At the mean of a sum of $n$ independent draws from $g_s$,
$$
g_s^{*n}(n m_s)
=\frac{1+O_D(n^{-1})}{(2\pi n)^{D/2}\sqrt{\det\Sigma_s}}. \tag{4}
$$
The implied constant may depend on dimension but is uniform in the proper cone and tilt.

**Proof.** It suffices to standardize to zero mean and identity covariance. Formula (3)'s coordinates allow the standardized vector to be taken as
$$
Y=\left(\frac{h-D}{\sqrt D},\frac{h Z}{\sqrt{D(D+1)}}\right),
$$
where $Z$ is uniform in a $d$-body of centroid zero and covariance identity. All such bodies lie inside a dimensional ball and contain a dimensional ball centered at zero. For the outer bound take any point $z$ of the body. Its half-sum with the body is a subset of relative volume $2^{-d}$. Integrating squared radius gives $d\ge 2^{-d}(\|z\|^2+d)/4$. Let $R$ be the resulting uniform bound for the radius. For any unit projection $U$ of $Z$ with maximum $b$, $\mathbb E[(b-U)(U+R)]\ge0$ yields $bR\ge1$. Separation gives the inner ball.

In particular $Y$ has uniformly bounded fourth moment. The density is uniformly bounded above, and is bounded below by a positive dimensional constant on a common small cube about zero. Both follow directly from cancellation of $h^d$ in the Jacobian, the two ball bounds and restriction to $h$ near $D$ for the lower bound. For the characteristic function $\chi$ of $Y$, Plancherel thus gives a uniform bound on $\int|\chi|^2$. Outside any fixed ball about zero, $|\chi|\le q<1$ uniformly. To see this, split off a common positive weight of the uniform distribution on the small cube. The cube characteristic function is a product of sinc functions, of modulus strictly below one off zero and tending to zero at infinity.

On a sufficiently small ball the logarithm at zero has the uniform expansion
$$
\log\chi(v)=-\|v\|^2/2-i\mathbb E (v\cdot Y)^3/6+O_D(\|v\|^4).
$$
In the Fourier inversion integral for the normalized sum, write $v=w/\sqrt n$. On $\|w\|\le c_D\sqrt n$ the difference between $\chi(w/\sqrt n)^n$ and
$$
e^{-\|w\|^2/2}\left(1-\frac{i\,\mathbb E (w\cdot Y)^3}{6\sqrt n}\right)
$$
has absolute value at most $C_D n^{-1}(\|w\|^4+\|w\|^6)e^{-\|w\|^2/4}$. This follows by choosing $c_D$ so the fourth-order remainder in the exponent is bounded by $\|w\|^2/4$ and using $|e^{ia}-1-ia|\le a^2/2$ for the real cubic phase. The odd term integrates to zero. Outside the ball the Fourier tail is bounded by $n^{D/2}q^{n-2}\int|\chi|^2$ and the Gaussian tail is exponentially small. Inversion at zero proves (4) after undoing the affine normalization. For $n\ge2$ the convolution densities are continuous by square integrability, so the pointwise evaluation is valid.

**Substitution.** With $s$ chosen by $m_s=x$, evaluate the tilted convolution at $nx$. Equations (2) and (4) give
$$
\begin{aligned}
g_s^{*n}(nx)&=e^{-nD}\phi(s)^{-n}n^{Dk}f^{*n}(x),\\
P_k(x)&=A_k\left(\frac{\phi(s)}{V(x)}\right)^k
\frac{1+O_D(k^{-1})}{\sqrt{\kappa_D J(C_s)}},\\
A_k&=\frac{k!\,e^{(k+1)D}}{(k+1)^{Dk}(2\pi(k+1))^{D/2}} .
\end{aligned} \tag{5}
$$
The exponential factor depending on the window cancels in $B_k$. By Stirling's formula,
$$
\frac{A_{2k}}{A_k^2}=(\pi k)^{d/2}4^{-dk}(1+O_D(k^{-1})).
$$
Consequently
$$
\frac{4^{dk}B_k(x)}{(\pi k)^{d/2}}
=\sqrt{\kappa_D J(C_s)}\,(1+O_D(k^{-1})). \tag{6}
$$
This yields the dimension formula, together with an affine invariant of a section from just the probabilities of total order.

## 4. Rigidity and a quantitative version

Translate the associated section to its centroid, make its covariance a scalar multiple of the identity and give it volume $\omega_d$ by an invertible affine map. Write $C$ for the resulting body and $B$ for the Euclidean unit ball. Of all bodies with this volume the ball uniquely minimizes the integral of squared radius. Indeed the mass outside the ball has squared radius at least one and replaces the same mass inside with squared radius at most one. Equality requires equality almost everywhere and hence equality of the closed convex bodies. The ball has covariance $I/(d+2)$. For the normalized body this proves
$$
J(C)\ge J(B)=\frac{1}{(d+2)^d\omega_d^2}.
$$
Equality means the original section is an ellipsoid. The cone over a bounded ellipsoidal section is linearly equivalent to the Lorentz cone by homogenizing the affine map to the ball. Conversely every bounded transverse section of a Lorentz cone is ellipsoidal, as seen by intersecting its quadratic boundary with the hyperplane whose normal is strictly dual-positive. Equations (3) and (6) now prove Theorem 1.

**Stability.** Let $L$ be the ratio of the observed theoretical limit in (1) to its lower endpoint. Put $r=1+2/d$ and $\delta=|C\setminus B|/\omega_d=|B\setminus C|/\omega_d$ after the same normalization. Then
$$
1+r(r-1)\delta^2\le (1+\delta)^r+(1-\delta)^r-1\le L^{2/d}. \tag{7}
$$
For the upper bound, the added mass has least possible inertia in the adjacent outer shell and the deleted mass has greatest possible inertia in the adjacent inner shell. The ratio of the resulting inertia to the ball's is the middle expression by radial integration. The actual inertia ratio is $(J(C)/J(B))^{1/d}=L^{2/d}$. For the lower bound in $d\ge2$ the second derivative of the middle expression is at least $2r(r-1)$ by convexity of the power $r-2\le0$, followed by integration twice. The $d=1$ case is immediate because every normalized section is an interval identical to the ball.

The error here is normalized volume of a symmetric difference. It is not a uniform error bound on the duration of near-boundary increments. The asymptotic remainder in (6) has no explicit computational constant here.

## 5. A test without fixing the extremal value

**Corollary.** Suppose one bounded section has at least one boundary point admitting a positive definite quadratic expansion in tangential coordinates. If $P_k(x)$ is independent of the interval for an unbounded sequence of $k$, then $K$ is Lorentzian. It is sufficient instead that $B_k(x)/B_k(y)\to1$ for all interior $x,y$ along an unbounded sequence.

For the second premise, (6) makes $J(C_s)$ constant over all dual-interior $s$. For the first, divide (5) for two intervals. The ratio of the two positive exponential bases must be one, since otherwise the probability ratio tends to zero or infinity. The remaining factors then again imply constant $J(C_s)$.

In coordinates on the given base assume the supporting plane is $t=0$ and the local body lies above a graph $t=\|z\|^2/2+o(\|z\|^2)$ at the origin. Positive curvature excludes any other contact point with the support plane by convexity, giving a global bound $t\ge c\|z\|^2$ by compactness. In cone coordinates $(h,hz,ht)$ take the sections $\epsilon h+ht=1$. In rescaled section coordinates $u=\epsilon h$, $w=\sqrt\epsilon\,h z$ the bodies satisfy $0<u\le1$ and $c\|w\|^2\le u(1-u)$. For fixed $0<u<1$ the inverse coordinates are $t=\epsilon(1-u)/u$, $z=\sqrt\epsilon\,w/u$. The graph expansion implies convergence of the indicators almost everywhere to that of $\|w\|^2\le2u(1-u)$, an ellipsoid. All moments through order two and volumes converge by domination. The common $J$ is thus the ball value. Theorem 1 applies.

## 6. A finite test for polyhedral cones

**Proposition 2.** For a full-dimensional proper polyhedral cone, constancy across intervals of just $P_{D+1}(x)$ forces the cone to be linearly an orthant. The converse is immediate by independent rescalings of coordinates.

For a compact neighborhood inside $K$, cut off $f$ by a smooth compactly supported function identically one on every closed order interval from zero to a point of the neighborhood. This is possible by uniform boundedness of those intervals. The convolution powers agree with the original ones there because every summand of a cone decomposition belongs to the interval of its sum. The cut-off function times $f$ has finite measures for its first distributional derivatives by integration on the polyhedral faces. Its $(D+2)$-fold convolution is $C^D$. Each partial derivative up to order $D$ can be placed on a different factor, leaving two bounded square-integrable functions whose convolution is continuous, convolved against compactly supported finite measures and integrable functions. Continuous distributional derivatives through order $D$ give classical $C^D$ regularity by mollification.

By (2), constancy of $P_{D+1}$ implies $V$ is $C^D$ on the interior after taking a positive root. Yet $V$ is piecewise polynomial there of degree at most $D$. Indeed if the cone is defined by $Az\ge0$, the closed interval is $0\le Az\le Ax$. Every potential vertex is obtained by solving $D$ independent equalities and is linear in $x$. Finitely many linear feasibility and incidence tests split the interior into polyhedral chambers with constant labelled face lattice. One fixed pulling triangulation in each chamber gives its volume by sums of determinants with constant signs. A $C^D$ function piecewise polynomial of degree at most $D$ on finitely many such chambers is one polynomial. Adjacent pieces have identical Taylor data to order $D$ at their common wall, and a generic interior path joins any two chambers.

The polynomial $V$ vanishes on every facet by continuity, since a boundary interval is contained in a supporting hyperplane. It is divisible by each distinct facet equation. At most $D$ facets are possible since $V$ has degree $D$ and is nonzero. Pointedness requires at least $D$ linearly independent facet normals, completing the proof.

## 7. Checks and interpretation

For the orthant each coordinate gives an independent ranking and $P_k=(k!)^{-d}$. Its scaled ratio tends to one. On the Lorentz cone write $Q(t,z)=t^2-\|z\|^2$. At $(1,0)$ the direct convolution formula is
$$
C_j=\frac{\Gamma(D(j+1))\pi^{d/2}\Gamma(Dj/2+1)}
{\Gamma(Dj/2+1+d/2)},\qquad
P_k=\frac{k!\,C_1^k}{C_k C_0^{k-1}} .
$$
Indeed by Lorentz invariance and homogeneity $f^{*(j+1)}$ is a constant times $Q^{Dj/2}$ inside the cone. Integrating against $e^{-t}$ gives $C_0^{j+1}$ on the convolution side and $C_j$ times the unknown constant on the other by radial beta integration. Substitution into (2) gives the result. The script chainrigidity_check.py checks both families and an additional product example. The Lorentz chain formula has established causal-set precedents [2].

The data used by the theorem consist only of frequencies of the maximal possible chain depth in one sampling window, at increasing sample sizes. A chain detector can report the same bit by asking whether a threshold of $k$ was reached by the $k$th accepted point. Formula (5) also shows that $\log P_k=-d k\log k+O_{K,x}(k)$, which rules out casual estimation of the limit from modest simulations. The theorem establishes a mathematical characterization and no claim of experimental practicality. It neither explains why the extremal value should be selected by physical dynamics nor identifies clock readings with necessary computation.

## 8. A nonhomogeneous control

In the three-dimensional cone over a square, $K=\{(t,u,v):t\ge\max(|u|,|v|)\}$, the span from zero to $(1,r,r)$ with $0\le r<1$ gives an independent check. Put $F_k(r)=f^{*(k+1)}(1,r,r)$. Direct integration gives
$$
F_k(r)=\frac{(2k)!}{(k!)^4}
\sum_{j=0}^{k}\binom{k}{j}\frac{r^{k-j}(1-r)^{2k+j}(k+j)!}{2^j(2k+j)!}.
$$
Thus $P_4(1,0,0)=7/5632$ and $P_4(1,1/2,1/2)=2159/1441792$, illustrating the finite polyhedral test.

Here are details of the formula. For $s=(a,b,c)$ in the dual interior, integrate first on the square at fixed $t$, then against $e^{-at}$, to obtain $\phi(s)=8a/\prod_{\epsilon,\eta=\pm1}(a+\epsilon b+\eta c)$. The transform of the convolution of four positive ray measures, each parametrized by $q(1,\epsilon,\eta)$ with weight $q^k\,dq/k!$, is the product of the four reciprocal factors to power $k+1$. To obtain $f^{*(k+1)}$ apply $8^{k+1}\partial_t^{k+1}$ to its density, by the Laplace transform differentiation rule. These identities hold first as distributions supported on the cone by Fourier uniqueness after exponential tilting.

At $(t,r,r)$ the four ray parameters in order $++,+-,-+,--$ are $r+w,(t-r)/2-w,(t-r)/2-w,w$, with $0\le w\le(t-r)/2$. The linear change to $(t,u,v,w)$ has inverse Jacobian $1/4$. Hence the density is
$$
\frac1{4(k!)^4}\int_0^{(t-r)/2}
(r+w)^k w^k ((t-r)/2-w)^{2k}\,dw.
$$
For general nearby $(t,u,v)$ the parameters are $w+(u+v)/2,(t-v)/2-w,(t-u)/2-w,w$. The lower integration limit is independent of $t$ and the upper limit varies with slope $1/2$, so differentiation on the interior gives a continuous function there, including the ties. Binomial expansion, integration of monomials by the beta integral and differentiation give the formula for $F_k$. At $r=0$ it simplifies to $2^{-k}\binom{2k}k^2/(3k)!$. The scaled ratio tends to $\sqrt3/2$ by Stirling's formula, agreeing with (6) for a square section.

The script also considers a direct product of one ray and a Lorentz cone. All points must form a chain in the latter, then the independent ray ranking must match that order, multiplying its probability by $1/k!$. Thus the scaled limiting factor in dimension four for this product is $3\sqrt3/(2\pi)$, strictly between $2/\pi$ and one.

## References and status

[1] B. Klartag (2018). [Isotropic constants and Mahler volumes](https://arxiv.org/pdf/1710.08084#page=26), Lemma 7.1. The hyperplane-section identity (3) is established there.

[2] M. Roy, D. Sinha and S. Surya. [The Discrete Geometry of a Small Causal Diamond](https://arxiv.org/abs/1212.0631), flat-space chain counts and curved corrections.

The convolution-to-inertia argument, single-window characterization and polyhedral test are offered for independent review. No publication priority is claimed.
