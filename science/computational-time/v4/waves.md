# A positive signal on the front selects the cone and dimension

**Research draft.** Suppose allowed changes add, and a single signal is carried only by the outer front of the allowed changes. Two identical serial signals should give equal total weight to equal volumes of reachable outcomes. Subject to the qualifications below, this rule forces a four-dimensional Lorentz cone. The argument uses a convex body inequality and does not postulate a wave equation, a quadratic metric, a rotation group or optimal parallelism.

The assumption about two signals is substantive. It is a composition law for positive weights. Quantum amplitudes may interfere and need not be positive. Ordinary propagation in nature has no general obligation to obey this law. The result supplies a sufficient mechanism, a stability test and counterexamples.

## 1. Exact statement

Let $K$ be a closed pointed convex cone with nonempty interior in a real vector space of dimension $D\ge2$. Equip this space with translation-invariant volume $dx$, with arbitrary normalization. Write $m=D-2$. Take a bounded transverse section $B$ cut by a strictly positive linear functional at height one. Regard $B$ as a convex body of dimension $d=D-1=m+1$ in affine coordinates. A boundary point is called curved here if its convex graph over the tangent plane has a second-order expansion with positive definite Hessian. Say that the section has a curved point if at least one such expansion exists. This holds, for example, for every convex body of dimension at least two with $C^2$ boundary. A circumscribed ball touches somewhere, forcing positive curvature there and on a neighborhood by continuity.

Let $k\ge2$ be an integer and $\mu$ a positive locally finite measure carried by $\partial K$. Assume
$$
\mu^{*k}=\mathbf 1_K\,dx. \tag{1}
$$
The star denotes convolution under addition. Multiplying the right side by a positive scalar is immaterial since the signal can be rescaled.

**Theorem 1.**

1. If $(k-1)m<2$, (1) is impossible.
2. If $(k-1)m=2$, (1) holds exactly for cones linearly equivalent to $\{(h,z):h\ge\|z\|_2\}$. The positive signal measure is unique. This conclusion needs no regularity of the section or of the signal.
3. If $(k-1)m>2$, (1) is impossible whenever one transverse section has even one curved point.

Consequently, in the presence of a curved point, the only possibilities are $(k,D)=(2,4)$ and $(3,3)$, both with Lorentz geometry. In particular a two-stage rule forces one temporal and three spatial coordinates in the resulting quadratic description. In dimension four the rule alone forces the cone, including when one starts with a nonsmooth candidate. Without the curved-point qualification in unknown dimension there are other solutions. Section 7 gives a six-dimensional example.

By the interval extremum in the companion research on serial work, either Lorentz solution also minimizes the worst probability of serialization in its dimension. This implication requires no microscopic preference for that probability.

## 2. The probability experiment and the sharp bound

Choose linear coordinates $(h,hz)$ on the cone, with $h>0$ and $z\in B$. The volume element is a constant times $h^{D-1}dh\,dz$. Let $\phi(s)=\int_K e^{-s(x)}dx$ for $s$ in the interior of the dual cone. Tonelli's theorem implies that the Laplace transform of $\mu$ is $\phi(s)^{1/k}$. This determines $\mu$ uniquely. Indeed after tilting by one such exponential the measure is finite with moment generating function in a neighborhood of zero. Homogeneity of this transform and uniqueness imply $\mu(cE)=c^{D/k}\mu(E)$ for all $c>0$. In particular there is no atom at zero.

Put $a=D/k$. For each measurable subset of the section the measure below height $h$ in those directions is proportional to $h^a$. Thus
$$
d\mu=\mathrm{const}\, h^{a-1}dh\,d\nu(z)
$$
for a probability law $\nu$ carried by $\partial B$. Tilt all $k$ factors by $e^{-h}$ and normalize. Their heights are independent gamma variables of shape $a$ and rate one, independent of the directions $Z_i$ of law $\nu$. Their sum has shape $D$. Dividing the heights by their sum gives positive weights $T_1,\ldots,T_k$ independent of that sum, with the Dirichlet distribution of parameters $(a,\ldots,a)$. Both assertions follow by changing variables to total height and proportions in the product of the gamma densities. Equation (1) now says precisely that
$$
Z=\sum_{i=1}^k T_i Z_i \quad\text{is uniform in } B. \tag{2}
$$
Conversely (2) gives (1) after restoring the normalization and undoing the tilt. In the two-stage four-dimensional case $T_1$ has density $6t(1-t)$ on $(0,1)$.

**Theorem 2.** In the critical cases $(k-1)m=2$, consider (2) with any boundary probability $\nu$. Suppose the output law satisfies
$$
\Pr(Z\in A)\le M\,|A|/|B| \quad\hbox{for every measurable } A\subset B . \tag{3}
$$
For a ball $B_0$ of the same volume as $B$,
$$
M\ge\big(\Omega(B_0)/\Omega(B)\big)^k\ge1,\qquad
\Omega(B)=\int_{\partial B}\kappa^{1/(d+1)}\,dS, \tag{4}
$$
where $\kappa$ is generalized Gauss curvature and $dS$ is surface area. A zero denominator rules out every finite $M$. The number $\Omega$ is classical affine surface area. Moreover
$$
d\nu\le \frac{M^{1/k}}{\Omega(B_0)}\,\kappa^{1/(d+1)}dS. \tag{5}
$$
The upper bound in (3) is much stronger than agreement of a few moments. It constrains arbitrarily small regions. Exact uniformity is equivalent to $M=1$.

## 3. A hull estimate excludes singular front measures at criticality

For any compact patch $E$ on the surface, whenever all signals land in $E$ their combination lands in its convex hull. Thus (3) implies
$$
\nu(E)^k\le M\,|\operatorname{conv} E|/|B|. \tag{6}
$$
If $m=0$, the two endpoints cannot carry any mass by (6), a contradiction. For $m\ge1$ cover the boundary by local graphs of convex Lipschitz functions $f$ on open subsets of $\mathbb R^m$, working on smaller compact patches. Such charts exist by viewing the body from a fixed interior point near each boundary point. The cone from a boundary neighborhood to an interior ball bounds the slopes. In each chart let $\sigma=\Delta f$ be the distributional Laplacian, a positive locally finite measure. Positivity follows by smoothing convex functions and passing to the distributional limit.

The volume of the convex hull of the graph above a ball of radius $r$ is at most
$$
C_m r^2\sigma(B_{2r})
$$
when the larger concentric ball is inside the chart. To see this, center the ball at zero and subtract a supporting affine function there. The resulting convex function $g$ is nonnegative with $g(0)=0$ and $\nabla g(u)\cdot u\ge g(u)$ almost everywhere. Choose a smooth nonnegative cutoff $\chi$ supported in $B_{2r}$ with gradient $-u\psi(\|u\|/r)$, where $\psi\ge0$ is one up to $3/2$ and vanishes before $2$. One may take the radial integral of $s\psi(s/r)$ from the radius to infinity. Then
$$
\int_{B_{3r/2}}g\le-\int \nabla g\cdot\nabla\chi
=\int\chi\,d\sigma\le C r^2\sigma(B_{2r}).
$$
Averaging over balls of radius $r/2$ and applying convexity gives $\sup_{B_r}g\le C_m r^{2-m}\sigma(B_{2r})$. The graph hull lies in a cylinder with this height, and the affine subtraction preserves volume. This proves the estimate.

Let $F$ be a compact subset in the chart base. Take a maximal $r$-separated set in $F$. The $r$-balls cover $F$, the doubled balls have bounded overlap and the number of centers is at most $C_m |F_{2r}|/r^m$ where $F_t$ is the $t$-neighborhood. Applying (6) on these balls, then Hölder's inequality, bounds the mass above $F$ by
$$
C\,r^{[2-m(k-1)]/k}|F_{2r}|^{(k-1)/k}\sigma(F_{3r})^{1/k}. \tag{7}
$$
Below criticality the right side tends to zero for every compact $F$. At criticality it tends to zero for every compact null $F$. Regularity of measures proves item 1 of Theorem 1 and at criticality gives $\nu=w\,dS$.

At almost every boundary point there is an Alexandrov second-order expansion [1,2]. Translate and rotate so the supporting plane is horizontal with the body above it. Denote the graph by $f$ with
$$
f(u)=\tfrac12 u^\top A u+o(\|u\|^2),\qquad A\ge0,\qquad \kappa=\det A.
$$
The tangent graph has area Jacobian tending to one almost everywhere as the radius tends to zero, since all nearby subgradients converge to the unique gradient at a differentiability point. Take a differentiation point of $w$ on the surface. If $\det A=0$, fix $\eta>0$ and use the graph over the ellipsoid $u^\top(A+\eta I)u\le r^2$. For sufficiently small $r$ its height is at most $r^2$. Its projected volume is $v_m r^m/\sqrt{\det(A+\eta I)}$, where $v_m$ is the unit $m$-ball volume. The mass divided by this projected volume tends to $w$ since, for fixed $\eta$, the ellipsoids have bounded eccentricity. By (6) and $m(k-1)=2$,
$$
w^k\le \frac{M}{|B|}\,v_m^{1-k} \det(A+\eta I)^{(k-1)/2}.
$$
Letting $\eta$ decrease to zero shows that the density vanishes almost everywhere on the set of zero curvature.

## 4. Measuring a signal at an exposed point

For any strictly positive affine function $L$ on $B$, the gamma integral gives
$$
\mathbb E[L(Z)^{-D}]=\left(\int_{\partial B}L(z)^{-a}\,d\nu(z)\right)^k. \tag{8}
$$
Indeed evaluate the expectation of $\exp(-\sum_i (L(Z_i)-1)H_i)$ first with independent gamma heights $H_i$, then conditional on proportions and directions using the independent total height. By (3) the right side of (8) is at most $M$ times the uniform expectation, with equality for exact propagation and $M=1$.

At a curved point in the above tangent coordinates let $L(z)=\epsilon+h(z)$, where $h$ is the height above the support and $\epsilon>0$. Here $h$ is a local support distance on the section, distinct from the cone height in Section 2. Positive definiteness gives a unique contact point by convexity and $h\ge c\|u\|^2$ on the local graph. Write $J_m$ for the positive finite integral
$$
J_m=\int_{\mathbb R^m}\int_{\|v\|^2/2}^\infty (1+s)^{-(m+2)}\,ds\,dv.
$$
As $\epsilon\downarrow0$,
$$
\int_B L^{-D}dz\sim\epsilon^{-D/2}\frac{J_m}{\sqrt{\kappa}}. \tag{9}
$$
Indeed set $u=\sqrt\epsilon A^{-1/2}v$ and $h=\epsilon s$. The limiting domain is above the indicated paraboloid and a fixed narrower quadratic lower bound supplies an integrable majorant. Away from the patch the support distance is bounded below by compactness and uniqueness of contact.

At criticality $a=m$. For a differentiation point of $w$ with positive curvature the corresponding surface integral satisfies
$$
\lim_{\epsilon\downarrow0}\epsilon^{m/2}
\int_{\partial B}L^{-m}d\nu=
\frac{w}{\sqrt{\kappa}}\,I_m,\qquad
I_m=\int_{\mathbb R^m}(1+\|v\|^2/2)^{-m}dv. \tag{10}
$$
On bounded rescaled sets this follows from the same expansion and the differentiation property, since the mean absolute deviation tends to zero. For the tail the mass over radius $r$ is $O(r^m)$. On annuli of radii $2^j\sqrt\epsilon$ the normalized contributions are $O(2^{-jm})$ by the quadratic lower bound. The part outside the patch vanishes after normalization.

Since $mk=D$ at criticality, substitution in (8) gives
$$
w^k\le \frac{M J_m}{|B|\,I_m^k}\,\kappa^{(k-1)/2}. \tag{11}
$$
In the case $m=2$, radial integration gives $I_2=2\pi$ and $J_2=\pi/3$. For $m=1$ the substitution $v=\sqrt2\tan\theta$ gives $I_1=\sqrt2\pi$ and $J_1=\pi/(2\sqrt2)$. Thus $\Omega(B_0)^k=|B|\,I_m^k/J_m$, equal to $12\pi |B|$ for a three-dimensional ball and $8\pi^2 |B|$ for a disk. Also $(k-1)/(2k)=1/(d+1)$. Together with the zero-curvature conclusion this proves (5).

Integrate (5) and apply the classical affine isoperimetric inequality for arbitrary convex bodies [1,3], with equality precisely for ellipsoids. This gives (4) and the necessity assertion at criticality. Homogenizing the affine map from an ellipsoid to a ball gives the linear Lorentz-cone identification.

## 5. Excluding the remaining dimensions at curved patches

**A single point suffices for the exact law.** Equation (1) is unchanged under invertible linear transformations, up to rescaling the signal by a constant. In particular (2) must hold in every transverse section, with the corresponding boundary law, and after every invertible affine change of section coordinates.

Suppose one point has the stated positive definite quadratic expansion. Write the section coordinates near it as $(u,s)$ with supporting plane $s=0$ and boundary $s=\|u\|^2/2+o(\|u\|^2)$ after a linear change. There is a global bound $s\ge c\|u\|^2$ by uniqueness of contact and compactness. In cone coordinates $(t,tu,ts)$ take the transverse section $\epsilon t+ts=1$. Use affine coordinates $v=\epsilon t$, $w=\sqrt\epsilon\,tu$ on it. The resulting bodies lie in
$$
0\le v\le1,\qquad c\|w\|^2\le v(1-v)
$$
and converge in Hausdorff distance to the ellipsoid $\|w\|^2\le 2v(1-v)$. Indeed for fixed $0<v<1$ invert the coordinates to $u=\sqrt\epsilon\,w/v$ and $s=\epsilon(1-v)/v$. The expansion gives eventual containment of every strictly interior point and forces every subsequential limit into the ellipsoid. The two possible end values $v=0,1$ force $w=0$. Compactness and density of the interior finish the assertion. Uniform volume laws converge by bounded convergence. No compact subset of the limiting interior meets the varying boundaries eventually, by the same expansion uniformly there.

Apply a fixed affine map from the limiting ellipsoid to the unit ball. The transformed boundary laws have a weakly convergent subsequence by common compact support, and its limit is supported on the sphere. The interpolation law (2) passes to this limit, since independent product distributions converge weakly and the combination map is continuous. Uniformity of the output forces the mean of the common limiting boundary law to be zero. Thus by independence, with no assumption of angular symmetry,
$$
\frac{D-1}{D+1}=\mathbb E\|Z\|^2=
\mathbb E\sum_i T_i^2=\frac{D/k+1}{D+1}.
$$
The left side is the uniform ball moment and the right side follows by the Dirichlet integral. This gives $(k-1)m=2$ and proves item 3. The same argument excludes any cone admitting a sequence of transverse sections that can be affinely normalized to approach a ball in noncritical dimensions.

For a finite version, suppose a normalized section contains the concentric ball of radius $r$ and is contained in the unit ball. Write $c=(D/k+1)/(D+1)$ and $c_0=(D-1)/(D+1)$. A necessary condition for (1) is
$$
c_0 r^2\le c+(1-c)(1-r^d)^2,\qquad c r^2\le c_0 .
$$
The uniform squared-radius moment lies between $c_0 r^2$ and $c_0$ by radial integration. The mean has norm at most $1-r^d$, since at least $r^d$ of the volume is a centered ball. The same moment calculated from independent directions equals $c\,\mathbb E\|Z_1\|^2+(1-c)\|\mathbb E Z_1\|^2$, and the boundary squared radius is between $r^2$ and one. This yields both inequalities.

**A separate obstruction for approximate laws.** Suppose $(k-1)m>2$, and the curved points have positive surface measure in a fixed section. Even for a singular probability $\nu$, the differentiation theorem for measures gives mass $O(r^m)$ in surface neighborhoods of radius $r$ at surface-almost every point. This follows also by projecting the measure to a Lipschitz graph chart and applying Euclidean differentiation there. Choose such a curved point. The same annulus bound used in (10) gives
$$
\int_{\partial B}L^{-a}d\nu
= \begin{cases}
O(\epsilon^{m/2-a}) & a>m/2,\\
O(1+|\log\epsilon|) & a=m/2,\\
O(1) & a<m/2.
\end{cases}
$$
In all cases the $k$th power is $o(\epsilon^{-D/2})$, because $km>D=m+2$. This contradicts (8) and (9) under (2). Even a fixed positive lower bound on the output density relative to uniform is impossible under these hypotheses.

## 6. Existence, stability and alternatives to exact uniformity

For the unit $d$-ball take uniform directions on its sphere. Let $L(z)=b+c\cdot z$ with $b>\|c\|$. In $d=3$ integrating the uniform axial coordinate on $[-1,1]$ gives $\mathbb E L(Z_1)^{-2}=(b^2-\|c\|^2)^{-1}$. In $d=2$ integration on the circle with the tangent half-angle substitution gives $\mathbb E L(Z_1)^{-1}=(b^2-\|c\|^2)^{-1/2}$. In both cases (8) then yields $(b^2-\|c\|^2)^{-D/2}$. This equals the uniform ball average of $L^{-D}$. To see this directly, the map $z\mapsto z/L(z)$ has Jacobian $b/L(z)^D$ and maps the ball onto $\{y:b\|y\|\le1-c\cdot y\}$. Completing the square gives an ellipsoid of volume $|B|\,b/(b^2-\|c\|^2)^{D/2}$. The averages for all such $L$ determine the law by expanding at $b=1,c=0$ and using polynomial approximation on a compact set. This proves (2), and affine transport gives every ellipsoidal example. These forward constructions are instances of known Dirichlet random walks [4].

There are two stability conclusions.

- In both critical cases, normalize affine surface area on the actual section to a probability $\nu_{\rm aff}$. Equation (5) implies $\nu\le M^{1/k}\nu_{\rm aff}$, hence the total variation distance is at most $1-M^{-1/k}$ by integration of the common part.
- When $D=4$ and $M\le1+\epsilon$ for small positive $\epsilon$, (4) implies $\Omega(B)^4/\Omega(B_0)^4\ge(1+\epsilon)^{-2}$. Böröczky's stability theorem [1, Theorem 1.2] gives an affine Banach–Mazur distance to the ball at most $1+C\epsilon^{1/18}|\log\epsilon|^{1/6}$. The exponent is an available bound and no claim of optimality is made.

A weaker condition in dimension four has the same exact conclusion. For every support distance $h$ at surface-almost every curved point, it suffices to have
$$
\limsup_{\epsilon\downarrow0}\frac{\mathbb E[(\epsilon+h(Z))^{-4}]}
{|B|^{-1}\int_B(\epsilon+h(z))^{-4}dz}\le1
$$
together with any finite global bound (3). Indeed (3) first removes singular mass and zero-curvature mass. The limit then supplies (11) with $M=1$, so normalization forces equality throughout. The front density is the affine one on an ellipsoid, giving exact uniformity everywhere by the forward construction.

## 7. Controls and physical scope

**Higher-dimensional counterexample.** Take the six real coordinates of a symmetric $3\times3$ matrix with $K$ the positive semidefinite cone. Map Lebesgue measure on real $3\times2$ matrices $U$ by $U\mapsto UU^\top$. The resulting measure is locally finite, positive and carried by boundary matrices of rank at most two. At a positive definite test matrix $S$ its Laplace transform is $\pi^3(\det S)^{-1}$ by independent Gaussian column integrals. On the other hand the Laplace transform of Lebesgue volume on $K$ is a positive constant times $(\det S)^{-2}$. Substitute $X=S^{-1/2}YS^{-1/2}$ and diagonalize $S$ to see this Jacobian on the six independent entries. Thus rescaling the boundary measure gives (1) with $k=2$. This is the classical Riesz measure mechanism [5]. The cone is not Lorentz since it has boundary line segments in a transverse section. Rank-two boundary points sit inside nontrivial flat faces, and rank-one points have several distinct supporting planes in a trace-one section. Hence the curved-point requirement matters. Product constructions give further exceptions.

**Nonidentical steps.** In a coordinate orthant, partition the coordinate axes into two nonempty sets. Lebesgue measures on the respective complementary coordinate faces convolve to full orthant volume. Positivity and boundary support alone do not suffice when the steps can differ.

**A signed signal would change the problem.** Positivity makes the convex-hull argument work. Interference or negative weights invalidate (6). Real experimental checks on a finite set of regions cannot establish the uniform upper bound for arbitrarily small regions. The mathematical construction does not establish that signals in nature obey (1) or that the statistical weights are clock readings. It selects a geometry under a specified rule, without supplying a preferred time orientation or a theory of gravity.

## 8. Quantitative controls

For $B=\{z:\sum |z_i|^p\le1\}$, $p\ge2$, put $b=(p+d-1)/(p(d+1))$. The volume and affine surface area are
$$
|B|=\frac{(2\Gamma(1+1/p))^d}{\Gamma(1+d/p)},\qquad
\Omega(B)=p(2/p)^d(p-1)^{(d-1)/(d+1)}
\frac{\Gamma(b)^d}{\Gamma(db)}.
$$
Indeed let $F=\sum |z_i|^p$ and $g=\|\nabla F\|/p$. The curvature of $F=1$ away from coordinate zeros is $(p-1)^{d-1}\prod |z_i|^{p-2}/g^{d+1}$ by restricting its Hessian to the tangent space. The coarea factor for $dS/g$ is $p$ times the level-density factor for $F$. Substituting $u_i=|z_i|^p$ gives the beta integral over the simplex in the displayed expression. Integrating over $\sum u_i\le1$ gives the volume formula. In dimension four (4) now requires $M\ge1.6288$ for $p=4$ and $M\ge8.0031$ for $p=10$, for **every** choice of the front law. No optimized law was numerically assumed.

The script waves_check.py tests the scalar integrals, the preceding bounds and simulated examples. For uniform directions on a sphere $\mathbb E\|Z\|^2=\mathbb E\sum_i T_i^2=(D/k+1)/(D+1)$, against $(D-1)/(D+1)$ for the uniform ball. In 200,000 draws per setting the two-stage signal in four dimensions gave 0.60126 against the prediction 0.60000. Two stages in five dimensions gave 0.58361 against 0.58333, well below the uniform target 0.66667. The three-stage signal in three dimensions gave 0.49883 against 0.50000. Separate checks use the full radial distribution and the tilted transform of the six-dimensional matrix example. These experiments check forward examples and their controls. The inverse theorem relies on the argument above.

## 9. Sources and status

[1] K. J. Böröczky, [Stability of the Blaschke–Santaló and the affine isoperimetric inequality](https://arxiv.org/pdf/0901.3340), equation (4), discussion of generalized Gauss curvature and Theorem 1.2.

[2] D. Azagra, A. Cappello and P. Hajłasz, [A geometric approach to second-order differentiability of convex functions](https://arxiv.org/abs/2303.06265), the classical Alexandrov theorem.

[3] M. Ludwig, [General affine surface areas](https://dmg.tuwien.ac.at/ludwig/gasa.pdf), Theorem 3. The centered-body restriction there is harmless for ordinary affine surface area by translation invariance.

[4] G. Letac and M. Piccioni, [Dirichlet random walks](https://arxiv.org/abs/1310.6279), and G. Le Caër, [A Pearson–Dirichlet random walk](https://arxiv.org/abs/0912.3500). The sphere calculations are included as direct checks.

[5] A. D. Sokal, [When is a Riesz distribution a complex measure?](https://arxiv.org/pdf/0906.3027), Proposition 3.3 and the surrounding discussion of positive boundary measures on symmetric cones.

The inverse theorem for arbitrary convex sections, the density bound and their consequences are proposed for independent review. The forward examples, differential and convex geometry tools, and symmetric-cone measure constructions have substantial prior literature. No priority is claimed.
