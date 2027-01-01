# Space-variable fractional diffusion: positive spectral kernels, sharp minimum-order tails, and ratio-free delayed inverse-source uniqueness

Blake Stone — 1 January 2027

## 1. Main results and exact prior

Consider the space-dependent-order subdiffusion equation
\[
 \rho(x)D_t^{\alpha(x)}u+\mathcal A u=\mu(t)h(x)
 \tag{1}
\]
with zero initial condition, Dirichlet or Neumann boundary condition, strictly positive symmetric elliptic operator, bounded positive $\rho$, and $0<\alpha_0\le\alpha(x)\le\alpha_M<1$. Kian–Liu–Yamamoto [1, Theorem 2.3, Corollary 2.3] prove delayed local inverse-source uniqueness for finitely many piecewise constant orders subject to the restriction $\alpha_M<2\alpha_0$ and a source-free connected collar of the interfaces. Their Appendix Lemma 6.1 and Proposition 6.1 use an operator norm bound of the time kernel that is locally integrable only with this order-ratio restriction. The earlier resolvent estimate of Kian–Soccorsi–Yamamoto [2, Proposition 2.1, Eqs. (2.4)–(2.6)] has an angle-dependent factor, used in [1, Eq. (6.3)]. Kian–Soccorsi [3, Eq. (1.3)] subsequently retains $\alpha_M<2\alpha_0$ in the space-variable-order singular-source setting.

We give the following results.

1. A direct rotated coercive form estimate gives the sharp upper resolvent power uniformly up to both sides of the negative real axis, for arbitrary measurable orders in a compact subinterval of $(0,1)$. The source kernel has a positive operator-valued spectral density, is completely monotone in the operator order (not necessarily a pointwise positivity assertion), and is integrable in operator norm over all positive times.
2. On a bounded spatial domain the exact large-time operator-norm asymptotic is
\[
 t^{1+\alpha_*}S(t)\longrightarrow
 \frac{\alpha_*}{\Gamma(1-\alpha_*)}
 B^{-1} M_{\rho\mathbf1_{\{\alpha=\alpha_*\}}} B^{-1},
 \qquad \alpha_*=\operatorname*{ess\,inf}\alpha.
 \tag{2}
\]
Thus the lower-order material region of positive measure gives a nonzero exact coefficient; if the essential minimum is attained only on a null set, the same rescaled kernel converges to zero in norm. Here $B$ is the unweighted self-adjoint realization of $\mathcal A$, and $S$ is the kernel for a source in (1), not the initial-state relaxation family.
3. The entire ratio restriction in [1, Theorem 2.3] can be removed while retaining its interface geometry and blind-source hypotheses. A further arithmetic mechanism removes all interface geometry and source-free collar assumptions whenever the finitely many values $\alpha_j$ obey
\[
 \sum_j k_j\alpha_j=0,\ k_j\in\mathbb Z
 \quad\Longrightarrow\quad \sum_jk_j=0 .
 \tag{3}
\]
This includes rationally independent orders and some rationally dependent affine configurations. In this class, local delayed observations determine the spatial source under just $h|_O=0$ on the observation region. They also determine both temporal and spatial factors under the early-time temporal agreement and local spatial agreement hypotheses of [1, Corollary 2.2], without their interface geometry. The known-order assumption is retained.
4. The forward weak source problem is well-posed for arbitrary compactly supported $L^1$ temporal factors without the ratio restriction, and the same source kernel yields the causal distributional Duhamel solution for temporally singular sources. The latter is a ratio-free extension in the variable-order setting of [3], for zero initial data; no novel general scalar fractional calculus claim is made.

We do not claim an interface-free inverse theorem for arbitrary commensurate unequal orders, nor a complete simultaneous-factor theorem with only equalities on a collar in that case; the precise scope is stated below. We use the actual assumptions of [1] on the coefficients and geometry for the inverse portions. The forward operator result works more abstractly.

## 2. Uniform sector estimate for arbitrary measurable orders

Let $\mathcal H=L^2(\Omega)$, and let $B$ be self-adjoint with $B\ge b_0 I>0$. Initially compact resolvent is not needed. In the PDE setting take the quadratic-form realization of the real symmetric uniformly elliptic expression
\[
 \mathcal A=-\operatorname{div}(a(x)\nabla)+c(x),
\]
with the Dirichlet or Neumann form domain, $a=a^{\mathsf T}$ real $C^1$ and uniformly elliptic, and $c\in L^q$, $q>d/2$, $c\ge\kappa>0$, as in [1]. The form is closed, positive, and has compact resolvent by bounded domain and Rellich (the potential form is controlled by Sobolev embedding and Hölder). For the abstract result let $\rho,\alpha$ be bounded measurable real multiplication coefficients with $0<\rho_0\le\rho\le\rho_M$ and $0<\alpha_0\le\alpha\le\alpha_M<1$.

Use the principal branch on $\mathbb C\setminus(-\infty,0]$. Define
\[
 R(z)=(B+M_{\rho z^\alpha})^{-1}.
 \tag{4}
\]
For $z=r e^{i\theta}$, $r>0$, $|\theta|<\pi$, rotate the complex quadratic form through the angle $\varphi=\alpha_M\theta/2$. The $B$ term has phase zero and the multiplication term at $x$ has phase $\theta\alpha(x)$. All these phases, after rotation, have absolute value at most $\alpha_M|\theta|/2$. Thus
\[
 \operatorname{Re}\left(e^{-i\varphi}
       \langle(B+M_{\rho z^\alpha})v,v\rangle\right)
 \ge \cos(\pi\alpha_M/2)
 \left(\|B^{1/2}v\|^2+\int_\Omega \rho r^{\alpha(x)}|v(x)|^2dx\right).
 \tag{5}
\]
The same inequality holds for the closed form on $D(B^{1/2})$. The form is bounded there for fixed $z$, and (5) is coercive in that Hilbert norm. The complex Lax–Milgram theorem thus gives an inverse into the form domain for every $f\in\mathcal H$. Because the multiplication term is bounded, the solution satisfies $Bv=f-M_{\rho z^\alpha}v\in\mathcal H$ in the form sense, hence $v\in D(B)$. Taking $\operatorname{Re}$ as above and bounding the right side by $\|f\|\|v\|$ gives
\[
 \|R(z)\|\le \frac{1}{\cos(\pi\alpha_M/2)}
  \left(b_0+\rho_0\min(r^{\alpha_0},r^{\alpha_M})\right)^{-1}.
 \tag{6}
\]
No comparison between $\alpha_M$ and $2\alpha_0$ appears. The same construction applies to each of the one-sided boundary values $z=-r\pm i0$ by using $\theta=\pm\pi$. The multiplier is holomorphic in operator norm away from the cut: on compact subsets the usual complex derivative and its remainder are uniformly bounded over $\alpha\in[\alpha_0,\alpha_M]$, $\rho\in[\rho_0,\rho_M]$. The resolvent identity then makes $R$ holomorphic in operator norm. It also gives norm continuity up to each open side of the cut and $R(z)\to B^{-1}$ as $z\to0$, uniformly in angle, by the operator bound
\[
 \|M_{\rho z^\alpha}\|\le \rho_M\max(r^{\alpha_0},r^{\alpha_M}).
\]
At infinity (6) is $O(r^{-\alpha_0})$ uniformly in angle, the improvement needed to remove the nonintegrable small-time power in [1, Eq. (6.2)].

If $\alpha_*=\operatorname*{ess\,inf}\alpha$, we may choose $\alpha_0=\alpha_*$ in this argument. For a constant order equal to $\alpha_*$ and any eigenvector of $B$ with constant $\rho$, the scalar resolvent at positive large $r$ behaves as a nonzero multiple of $r^{-\alpha_*}$; thus the displayed uniform resolvent power cannot be improved over this general class. No matching small-time lower power for arbitrary nonconstant $\alpha$ is asserted.

## 3. Positive spectral density and exact tail

Introduce the bounded multiplication operators
\[
 C_r=M_{\rho r^\alpha\cos(\pi\alpha)},\qquad
 D_r=M_{\rho r^\alpha\sin(\pi\alpha)}\ge0,\qquad
 R_\pm(r)=(B+C_r\pm iD_r)^{-1}.
\]
Since $B$ is self-adjoint and the multipliers are real, $R_-(r)=R_+(r)^*$. Define
\[
 \mathsf K(r)=\frac{R_-(r)-R_+(r)}{2\pi i}
 =\frac1\pi R_+(r)^* D_r R_+(r)\ge0 .
 \tag{7}
\]
The inverse-difference identity establishes the equality with the indicated operator ordering, even though the multiplication need not commute with $B$. This is positivity in the Hilbert-space quadratic-form sense, not positivity preservation of an integral kernel on the spatial cone.

The resolvent admits the exact Stieltjes representation
\[
 R(z)=\int_0^\infty\frac{\mathsf K(r)}{z+r}\,dr,\qquad
 z\in\mathbb C\setminus(-\infty,0].
 \tag{8}
\]
Indeed apply the Cauchy formula to $R(w)/(w-z)$ on a keyhole contour around the negative real axis, with large and small circular arcs. The outer arc vanishes in operator norm by (6), $O(r^{-\alpha_0})$; the inner arc vanishes by boundedness near zero. For fixed compact radial ranges the two straight sides converge in norm to the boundary values, and their difference gives (7) with the sign in (8). Near zero $\|\mathsf K(r)\|\le C r^{\alpha_0}$ by its product representation, and near infinity $\|\mathsf K(r)\|\le C r^{-\alpha_0}$ by its difference representation. These bounds dominate the truncated Cauchy integrals after division by $z+r$ and justify the infinite integral. At a $z$ not on the cut the denominator is bounded away from zero on compact radial ranges. The keyhole argument may equivalently be applied to every bounded linear functional of the operator and then identifies the Bochner integral in operator norm.

Set
\[
 S(t)=\int_0^\infty e^{-rt}\mathsf K(r)\,dr,\quad t>0.
 \tag{9}
\]
Since
\[
 \|\mathsf K(r)\|\le C\min(r^{\alpha_0},r^{-\alpha_0}),
 \tag{10}
\]
the integral is norm-convergent and defines a holomorphic operator family for $\operatorname{Re}t>0$. Differentiation under the integral gives
\[
 (-1)^kS^{(k)}(t)=\int_0^\infty r^k e^{-rt}\mathsf K(r)\,dr\ge0,\qquad k=0,1,\ldots .
 \tag{11}
\]
The positivity in (11) follows by inserting each vector into the positive form integral. The estimates (10) yield
\[
 \|S(t)\|\le
 \begin{cases}C t^{\alpha_0-1},&0<t\le1,\\
 C t^{-1-\alpha_0},&t\ge1.
 \end{cases}
 \tag{12}
\]
For small $t$, split the integral at one and use the Gamma integral for $r^{-\alpha_0}$; for large $t$, use $r^{\alpha_0}$ as an upper bound at all $r$. Thus $S\in L^1(\mathbb R_+;\mathcal B(\mathcal H))$. Fubini and (8) give its Laplace transform $R(z)$ for $\operatorname{Re}z>0$. Taking real $z\downarrow0$ under the integral gives
\[
 \int_0^\infty S(t)\,dt=B^{-1} .
 \tag{13}
\]
For later local weak equations with rough $c$ we also record a form-domain estimate. From (5) applied to $R_\pm(r)f$ and (6),
\[
 \|B^{1/2}R_\pm(r)\|\le C(1+r^{\alpha_0})^{-1/2}\qquad(r\ge1)
\]
and these norms are bounded for $0<r\le1$. Taking $B^{1/2}$ to the left in the difference formula (7) yields $\|B^{1/2}\mathsf K(r)\|\le C r^{-\alpha_0/2}$ for $r\ge1$. For $r\le1$ the product formula (7) instead yields $\|B^{1/2}\mathsf K(r)\|\le Cr^{\alpha_0}$. All these operations are legitimate since both resolvents map into $D(B)$ and the form-half-power is closed. Consequently (9) converges also in the graph norm of $D(B^{1/2})$, with
\[
 \|B^{1/2}S(t)\|\le C t^{\alpha_0/2-1}\ (0<t\le1),\qquad
 \|B^{1/2}S(t)\|\le C t^{-1-\alpha_0}\ (t\ge1).
 \tag{13a}
\]
In particular the source solution (15) below belongs to $L^1(\mathbb R_+;D(B^{1/2}))$ with its form norm. This ensures the local spatial weak equation is well-defined even for the lower-dimensional coefficient case $c\in L^q$, $d/2<q<2$, where merely multiplying an arbitrary $L^2$ function by $c$ would not suffice.

This also identifies $S$ with the inverse-Laplace source kernel defined by the contours in [1]–[3]: the same inverse transform holds, or deform their contour to the cut using the above uniform bounds.

Now suppose $B^{-1}$ is compact, as for the elliptic operator of the stated bounded domain. Take $\alpha_0=\alpha_*$. As $r\downarrow0$, $R_+(r)\to B^{-1}$ in norm. The multiplier
\[
 r^{-\alpha_*}D_r=M_{\rho r^{\alpha-\alpha_*}\sin(\pi\alpha)}
 \longrightarrow \sin(\pi\alpha_*)M_{\rho\mathbf1_{\{\alpha=\alpha_*\}}}
\]
strongly on $\mathcal H$ by dominated convergence, and its norm is uniformly bounded. It is self-adjoint. Multiplication on either side by a fixed compact operator upgrades strong convergence to norm convergence on the appropriate side (approximate the compact operator in norm by finite rank operators; on a fixed finite-dimensional range strong convergence is uniform). Hence
\[
 r^{-\alpha_*}\mathsf K(r)\longrightarrow
 \frac{\sin(\pi\alpha_*)}{\pi} B^{-1}
       M_{\rho\mathbf1_{\{\alpha=\alpha_*\}}}B^{-1}
 \quad\hbox{in operator norm}.
 \tag{14}
\]
The possible absence of a positive-measure minimum set is therefore handled without requiring norm convergence of the multiplication operator alone.

Substitute $r=u/t$ in (9), multiply by $t^{1+\alpha_*}$, and apply dominated convergence in norm using $\|\mathsf K(r)\|\le C r^{\alpha_*}$ at all $r$, so the scaled integrand is dominated by $C u^{\alpha_*} e^{-u}$. The Gamma integral and reflection formula give
\[
 \frac{\Gamma(1+\alpha_*)\sin(\pi\alpha_*)}{\pi}
 =\frac{\alpha_*}{\Gamma(1-\alpha_*)}.
\]
This proves (2). If the minimum set has positive measure, the coefficient is a nonzero positive operator: $\rho>0$ and $B^{-1}$ has dense range, so a nonzero positive multiplication operator cannot vanish after sandwiching. Then $\|S(t)\|$ is asymptotic to the norm of the displayed coefficient times $t^{-1-\alpha_*}$. If the minimum is attained only on a null set the limit operator is zero and $\|S(t)\|=o(t^{-1-\alpha_*})$. No logarithmic refinement for a continuum of orders without an atom at the minimum is asserted.

## 4. Ratio-free weak source problem and local fractional memory

For (1) with zero initial data, $\mu\in L^1(\mathbb R_+)$ compactly supported and $h\in\mathcal H$, extend all functions by zero to negative time and set
\[
 u(t)=\int_0^t\mu(t-r)S(r)h\,dr .
 \tag{15}
\]
Equation (12) gives $u\in L^1(\mathbb R_+;\mathcal H)$ and $\|u\|_{L^1}\le \|S\|_{L^1}\|\mu\|_{L^1}\|h\|$. Its Laplace transform is $\widehat\mu(p)R(p)h$ and satisfies precisely [1, Eq. (2.1)] in the stated elliptic domain. Laplace injectivity gives uniqueness among the weak solutions of their Definition 2.1. This proves their zero-initial source well-posedness Proposition 6.1 without the order-ratio restriction.

The construction also extends to the zero-initial temporally distributional source of [3]. Let $F$ be an $\mathcal H$-valued tempered distribution supported in $[0,\infty)$. Define the convolution $S*F$ in the usual causal distribution sense by duality with shifted tests, as in [3, Section 2.2]. It is tempered and causal: for $\mathcal H$-valued Schwartz test $\vartheta$, the function $s\mapsto\int_0^\infty S(t)^*\vartheta(s+t)\,dt$, restricted to $s\ge0$, has all Schwartz seminorms there bounded by corresponding seminorms of $\vartheta$ times $\|S\|_{L^1}$ (differentiate under the integral, use $s+t\ge s$). A smooth Schwartz extension from the half-line, or the standard restriction definition of causal distributions, gives the dual pairing. The Laplace transform is $R(p)\widehat F(p)$ by the causal convolution rule, which verifies the transformed equation and uniqueness among causal tempered weak solutions. This is a direct ratio-free zero-initial extension of the forward source part of [3]; we do not assert stronger initial-trace regularity or claim the general distributional convolution construction as new.

For use in the inverse problem, write the zero-initial derivative in the causal distribution sense:
\[
 D_t^{\alpha(x)}u=\partial_t\left(k_{\alpha(x)}*u\right),\qquad
 k_{\alpha(x)}(t)=\frac{t^{-\alpha(x)}}{\Gamma(1-\alpha(x))}\mathbf1_{t>0}.
 \tag{16}
\]
On bounded intervals the kernels have a common integrable bound because $0<\alpha_0\le\alpha\le\alpha_M<1$. Thus the convolution is well-defined in $L^1_{\rm loc}(\mathbb R_+;\mathcal H)$. Its time distribution derivative has Laplace transform $p^{\alpha(x)}\widehat u(p,x)$, using the causal extension. Equation (1) holds in the time-distribution/space-form sense by the transformed equation and Laplace injectivity, as in [3]. In the PDE setting (13a) gives form-domain integrability, so testing the elliptic term on compactly supported smooth spatial functions is legitimate by the form and Sobolev bounds. This formulation does not require a classical pointwise time derivative.

We record the elementary fractional memory implication used below. If $v\in L^1(0,T)$, $0<\beta<1$ fixed, and
\[
 v=0,\quad D_t^\beta v=0\quad\hbox{on }(T_1,T),\qquad 0\le T_1<T,
 \tag{17}
\]
then $v=0$ on $(0,T)$. If $T_1=0$ this is immediate. Otherwise, for $t>T_1$ define
\[
 F(t)=\int_0^{T_1}(t-r)^{-\beta}v(r)\,dr .
\]
The function is real analytic for $t>T_1$ by the convergent kernel expansion locally away from the interval of integration. By (17) its derivative vanishes on $(T_1,T)$, so it is constant on $(T_1,\infty)$ by analyticity. Since it tends to zero as $t\to\infty$, it vanishes identically. For $t>T_1$ expand
\[
 t^\beta F(t)=\sum_{n\ge0}\frac{(\beta)_n}{n!}\,t^{-n}
                \int_0^{T_1}r^n v(r)\,dr .
\]
The series converges absolutely for $1/t<1/T_1$ by uniform convergence of the binomial expansion on the integration interval. All coefficients vanish, each $(\beta)_n$ is nonzero, and polynomial density in the continuous functions on $[0,T_1]$ implies $v=0$ almost everywhere. This is the local fractional anti-memory implication used in [1] via earlier unique continuation results, with a direct proof valid for the present $L^1$ setting.

In the PDE, if $h=0$ on open $O$ and $u=0$ on $(T_1,T)\times O$, the local equation implies $\rho D_t^{\alpha(x)}u=0$ on that cylinder as a distribution, since the spatial differential expression is zero there. The derivative in (16) is a time distribution valued in $L^2(\Omega)$; restricting to $O$ and dividing by the bounded positive multiplier $\rho$ gives its vanishing on $O$ as an $L^2(O)$-valued distribution. To see this rigorously, pair first with time tests so that the resulting distributional derivative is an $L^2(O)$ function, then use smooth compact spatial test density. For almost every $x\in O$, Fubini gives $u(\cdot,x)\in L^1(0,T)$ and vanishing of its scalar fractional derivative on the interval; to pass from the vector distribution to almost every scalar, choose a countable dense family of compactly supported smooth time tests on rational compact subintervals, and use scalar distribution continuity and the uniform time-convolution integrability. Apply (17) at that $x$ with $\beta=\alpha(x)$, then Fubini: 
\[
 u=0\quad\hbox{on }(0,T)\times O .
 \tag{18}
\]
No locally constant order assumption on the observation region is necessary for this step. The exclusion of order one is essential; the previous classical delayed counterexample [4] illustrates exactly why.

## 5. From delayed observations to an elliptic resolvent family

Assume $0<T_0\le T$ and known $\mu$ nonzero in $(0,T_0)$, as in [1, Eq. (1.2)]. Put $v(t)=S(t)h$. Equation (15) and (18) imply the vanishing on $O$ of the temporal convolution $\mu*v$ in $(0,T)$. For every scalar test vector supported in $O$, the Titchmarsh convolution theorem, applied to the corresponding scalar $L^1(0,T)$ functions, gives an initial interval of vanishing of that scalar projection of $v$ of positive length: the initial zero interval of $\mu$ has length strictly smaller than $T_0\le T$. Since $v$ is analytic in time on $t>0$ by (9), each projection vanishes for all positive times. Taking all test vectors gives
\[
 S(t)h|_O=0\quad(t>0),\qquad R(p)h|_O=0\quad(p>0).
 \tag{19}
\]
The latter follows from the Laplace transform of $S$ and (12). This is the exact reduction also used in [1, Section 5], now with an integrable norm kernel for arbitrary order spread.

### 5.1. The source interface geometry: ratio-free theorem

Retain precisely the geometry of [1, Theorem 2.3]: finitely many connected Lipschitz subdomains $\Omega_j$ partition the domain up to their interfaces, with order $\alpha_j\in(0,1)$ on each; a connected open source-free subdomain $\mathcal O$ contains all interior interfaces, $h=0$ there, and $O$ is open with $h=0$ there and $O\cap\mathcal O\ne\emptyset$. No order ratio is imposed.

For fixed real $p>0$ write $y_p=R(p)h$. On $\mathcal O$ it solves the homogeneous elliptic equation
\[
 (\mathcal A+\rho p^{\alpha(x)})y_p=0 .
\]
By (19) it vanishes on $O\cap\mathcal O$, hence throughout connected $\mathcal O$ by elliptic unique continuation with these real coefficients and bounded additional potential, exactly as in [1, Eq. (5.6)–(5.7)]. On each subdomain $\Omega_j$, it satisfies
\[
 (\mathcal A+\rho p^{\alpha_j})y_p=h,\qquad y_p|_{\Omega_j\cap\mathcal O}=0 ,
\tag{20}
\]
with the indicated homogeneous Dirichlet or Neumann condition on its boundary: along external boundary it is inherited from the global problem; along interior interfaces $y_p$ vanishes in an open neighborhood, so both its value and normal derivative are zero in the relevant trace sense. In the Neumann case restriction of the form equation is valid by extension of a subdomain test across the interface within this zero collar; the boundary contributes nothing. In the Dirichlet case the same follows directly by zero extension of $H_0^1$ tests. This is exactly the restriction argument of [1, Eq. (5.8) and following]. The intersecting collar supplies a nonempty open set in each connected subdomain (for a single subdomain use $O$ directly).

Since $p^{\alpha_j}$ ranges over all positive real numbers, (20) is an ordinary weighted elliptic resolvent family on $\Omega_j$ vanishing on a nonempty open set. The elementary resolvent-spectral unique continuation argument below then gives $h|_{\Omega_j}=0$. Thus $h=0$ everywhere, proving all of [1, Theorem 2.3] with its ratio condition $\alpha_M<2\alpha_0$ deleted.

We include the ordinary weighted argument for both this and the next result. On a connected domain take the positive self-adjoint operator $\mathcal B=M_{\rho^{-1/2}} B M_{\rho^{-1/2}}$ defined by its closed quadratic form with domain $\{f:\rho^{-1/2}f\in D(B^{1/2})\}$. Multiplication by $\rho^{\pm1/2}$ is boundedly invertible, so the domain is dense, the form is closed and positive, and the embedding is compact. Its resolvent relation is
\[
 (B+zM_\rho)^{-1}
 =M_{\rho^{-1/2}}(\mathcal B+z)^{-1}M_{\rho^{-1/2}} .
 \tag{21}
\]
If the left side applied to $h$ vanishes on an open set for all $z$ in any positive real interval, its local projection extends meromorphically with all simple poles at the negatives of the distinct eigenvalues. Analytic uniqueness on the complement of the poles implies that every local residue is zero. The residue at $-\lambda$ is a function $\phi_\lambda=\rho^{-1/2}P_\lambda^{\mathcal B}\rho^{-1/2}h$ satisfying $\mathcal A\phi_\lambda=\lambda\rho\phi_\lambda$, and vanishing on the open observation set. Elliptic unique continuation therefore gives $\phi_\lambda=0$ globally, hence every spectral projection of $\rho^{-1/2}h$ vanishes. Completeness yields $h=0$. This argument does not require analytic spatial coefficients or simple eigenvalues. The unique continuation invoked is the same elliptic result under the coefficient regularity assumed in [1].

## 6. Arithmetic parameter separation removes the interface requirement

Let $\alpha(x)$ take finitely many distinct values $\alpha_1,\ldots,\alpha_m$ on an arbitrary measurable partition $E_1,\ldots,E_m$ (no smooth interfaces required). Assume (3). Even if there is no collar or no known geometry of these sets, the argument below shows that (19) forces $h=0$.

Write $M_j=M_{\rho\mathbf1_{E_j}}$. For complex parameters near the origin define the local operator-valued analytic expression (applied to the particular $h$)
\[
 F(z_1,\ldots,z_m)=
  \left(B+\sum_{j=1}^m z_j M_j\right)^{-1}h\big|_O
  \in L^2(O).
 \tag{22}
\]
This is holomorphic on a sufficiently small polydisk by the norm-convergent Neumann expansion around the bounded invertible $B$. In particular it has a power series $\sum_{k\in\mathbb N_0^m} F_k z^k$ converging absolutely in norm on a smaller closed polydisk (also directly from the multinomial Neumann expansion). The measured resolvent relation says
\[
 0=F(p^{\alpha_1},\ldots,p^{\alpha_m})
  =\sum_k F_k p^{k\cdot\alpha}\quad\hbox{for small }p>0.
 \tag{23}
\]
Because every $\alpha_j>0$, the set of nonnegative exponents $k\cdot\alpha$ has only finitely many elements in each bounded interval and every exponent group has finitely many indices. For each distinct exponent $\sigma$ define $H_\sigma=\sum_{k:k\cdot\alpha=\sigma}F_k$. We claim every $H_\sigma=0$. Otherwise there is a smallest nonzero exponent group. Divide (23) by its power of $p$ and send $p\downarrow0$: all the larger groups vanish in aggregate by dominated convergence using absolute convergence at a fixed sufficiently small $p_0>0$, after normalization by $p_0^{-\sigma}$. The smallest group then also vanishes, a contradiction. This argument is valid in the Banach space $L^2(O)$ and does not discard any coincident exponents.

Condition (3) means precisely that two multi-indices in the same exponent group have the same total degree: $(k-k')\cdot\alpha=0$ implies $|k|-|k'|=0$. Hence for every nonnegative integer $n$ the degree-$n$ coefficient $\sum_{|k|=n}F_k$ is a finite sum of zero groups $H_\sigma$ and is zero. Evaluating (22) on the diagonal therefore gives
\[
 0=F(z,\ldots,z)=(B+zM_\rho)^{-1}h|_O
 \quad\hbox{for sufficiently small }z .
 \tag{24}
\]
The ordinary argument (21) gives $h=0$.

This proves an interface-free elliptic family uniqueness theorem for the finite-order arithmetic class (3). In particular, apply (18),(19) to any known $\mu$ satisfying the source's compact-support and early-nonvanishing hypotheses, $h=0$ on the nonempty open observation region, and delayed local zero data: it follows that $h=0$ globally, without any restrictions on the interfaces or where else $h$ vanishes. Condition (3) is weaker than rational independence; for example $\alpha_j=\beta+j\gamma$ in $(0,1)$ with $\beta,\gamma$ rationally independent satisfies it. To verify this, an integer relation gives $\beta\sum k_j+\gamma\sum j k_j=0$, whence each sum zero. More generally (3) is equivalent to a well-defined rational linear functional on the rational span of all the orders assigning value one to each order. It is automatic outside the union of the countably many hyperplanes $k\cdot\alpha=0$ with $\sum k_j\ne0$, so it holds for Lebesgue almost every finite order tuple. It fails, for example, for two distinct rationally commensurate orders. We do not assert its necessity for actual inverse uniqueness, only its sufficiency for the parameter-separation proof.

### 6.1. Simultaneous temporal and spatial recovery: exact scope

Let $\mu_1,\mu_2$ be compactly supported $L^1$ functions equal on $(0,T_0)$, with $\mu_1$ nonzero there. Let $h_1,h_2\in L^2$, equal on $O$, with $h_1\ne0$. Suppose the two solutions agree on $O\times(T_1,T)$ for $0\le T_1<T_0\le T$.

In the arithmetic class (3), on the early interval $(0,T_0)$ the source difference is $\mu_1(h_1-h_2)$ and its spatial factor vanishes on $O$. The memory and resolvent argument above with horizon $T_0$ gives $h_1=h_2$ globally. The difference solution also vanishes on $O$ throughout $(0,T_0)$ by (18), hence on all of $(0,T)$ because the observation interval overlaps it. Now its source is $(\mu_1-\mu_2)h_1$. The observation response $S(t)h_1|_O$ is not identically zero for positive times, by (19),(22)–(24) applied to the implication from identically zero response to $h_1=0$ (that implication does not need $h_1=0$ on $O$ as an initial hypothesis). It is analytic in positive time, so some scalar projection cannot vanish on any positive initial interval. Titchmarsh applied to this projection of the zero convolution on $(0,T)$ implies $\mu_1-\mu_2=0$ on $(0,T)$. This is the full simultaneous source-factor identification in the arithmetic class, without collar conditions.

For arbitrary orders satisfying the geometry in Section 5.1, the same early step identifies $h_1=h_2$ as long as $h_1=h_2$ also on the given interface collar. The last temporal step is valid if the recovered common $h_1$ has non-identically-zero local impulse response. In particular this holds if $h_1$ itself vanishes in the collar (then any zero response forces $h_1=0$ by the ratio-free geometric resolvent argument), or if $h_1$ does not vanish on $O$ (then an identically zero resolvent response would imply $h_1=0$ on $O$ from the local elliptic equation). We explicitly do not claim that mere equality of $h_1,h_2$ on the collar alone forces this nonvanishing for all commensurate order sets: the collar assumption concerns their difference, not the recovered common source. The ratio-free spatial theorem of Section 5.1 and full arithmetic simultaneous theorem do not depend on resolving this additional issue. This distinction is important when comparing with the statement of [1, Corollary 2.3].

## 7. Exact antecedents and limits

[1] Yavar Kian, Yikan Liu, Masahiro Yamamoto, *Uniqueness of inverse source problems for general evolution equations*, arXiv:2105.11987v1, https://arxiv.org/html/2105.11987v1 . Actual model Eq. (1.1), Definition 2.1, Theorems 2.2–2.3, Corollaries 2.2–2.3, interface hypotheses (2.7)–(2.10), Section 5, and Appendix Lemma 6.1, Eq. (6.3), Proposition 6.1. Their exact reduction via fractional memory, Titchmarsh, analytic time evolution, and elliptic continuation is credited; we remove the ratio restriction using the uniform kernel and give the distinct arithmetic diagonal reduction.

[2] Yavar Kian, Éric Soccorsi, Masahiro Yamamoto, *On time-fractional diffusion equations with space-dependent variable order*, Annales Henri Poincaré 19 (2018), 3855–3881, arXiv:1701.04046v3, https://arxiv.org/html/1701.04046v3 . Actual Proposition 2.1, Eqs. (2.4)–(2.6), Theorem 1.1 and its contour solution. Their prior forward well-posedness and analyticity are credited. The improved uniform-across-the-cut estimate (6), positive source-kernel density and exact bounded-domain operator-norm coefficient are the precise new claims, not the existence of a Laplace resolvent representation.

[3] Yavar Kian and Éric Soccorsi, *Solving time-fractional diffusion equations with singular source term*, Inverse Problems 39 (2023), 125005, DOI 10.1088/1361-6420/ad0176, arXiv:2209.01628, https://arxiv.org/pdf/2209.01628 . Actual Eq. (1.3) still imposes $\alpha_M<2\alpha_0$ in the space-dependent order case, and Section 2.2 establishes causal convolution with distributional sources. Its general framework, definitions and Duhamel mechanism are credited; our zero-initial extension uses the sharper kernel under no ratio restriction.

[4] Blake Stone, *Delayed inverse heat-source uniqueness fails even for a positive active temporal factor*, January 1, 2027. Immutable proof https://github.com/blakestone-x/math/blob/a45d9de0854438ea20c8547fb674e7451dfe850f/Analysis/KianLiuYamamoto-DelayedHeatInverseSource-OpenQuestion-ExactSmoothPositiveTemporalCounterexamples-20270101/paper.md . Same-series companion giving the exact classical-order counterexample to the stated question in [1]. The present article concerns only orders strictly between zero and one.

[5] Jiho Hong, Bangti Jin, Yavar Kian, *Unique and stable recovery of space-variable order in multidimensional subdiffusion*, arXiv:2507.06524v1, https://arxiv.org/html/2507.06524v1 . Theorems 2.1–2.5 and Section 3 concern recovering the order itself from boundary flux and asymptotic Laplace expansions. This is an important adjacent coefficient-inverse and asymptotic antecedent, not the same inverse spatial-source problem. Earlier asymptotic results for variable-order initial-state or first-passage problems (arXiv:1901.02958 and 2604.13852) concern different solution families and spatial settings, not the compact-resolvent source-kernel operator-norm coefficient (2).

Recent and historical queries for variable-order ratio-free source inverse uniqueness, positive operator-valued source-kernel spectral density, and arithmetic order resolvent separation found the direct source and these neighboring results but no matching full theorem. Raw recent registry search returned no exact source or semantic record. The classical tools of rotated coercive forms, resolvent identities, Cauchy inversion, positive Stieltjes representations, polynomial density, elliptic unique continuation and generalized power series uniqueness are not themselves claimed new. The contribution is the stated exact refinements for the space-variable-order model and the explicit parameter-diagonal method removing geometric interfaces under (3).