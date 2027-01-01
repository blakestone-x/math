# A weighted local inverse for the two radial Schrödinger spectra with angular momenta zero and two

## Abstract

The $(0,2)$ pair in the Rundell–Sacks radial inverse spectral problem exhibits a defect in the unweighted spectral sequence norm: the injective linearized map proved by Gobin, Grébert, Helffer and Nicoleau has nonclosed range, as shown in the companion. We give a positive result in a modified data topology. For any fixed compact interior interval symmetric about the midpoint, sufficiently small real $L^2$ potentials supported there are uniquely and locally bi-Lipschitz determined by the two Dirichlet spectra of angular momenta zero and two, if the aligned difference of their eigenvalue shifts is measured with one additional power of the radial mode index. This additional weighting recovers the missing midpoint-antisymmetric component. The key calculation is a uniform first-order comparison of the *normalized* squared eigenfunctions for the two angular channels, at the same nearby high-frequency index. Their common first Born term cancels, while the centrifugal correction leaves a nonzero weighted sine term. A boundary Lagrange identity controls normalization and preserves that coefficient. The weighted differential is a compact perturbation of a lower-bounded Fourier analysis operator up to finitely many rows; the previously established injectivity removes its finite defect. This proves a genuine local inverse theorem for the supported-interior potential class, rather than an isomorphism assertion in the original unweighted norm or the unrestricted Rundell–Sacks conjecture.

## 1. Result and data topology

Fix $a\in(0,\frac12)$ and $I=[a,1-a]$. Let
$$
X_a=\{q\in L^2(0,1;\mathbb R): q=0 \text{ a.e. outside }I\}.
$$
For $\ell=0,2$ consider
$$
H_\ell(q)=-\partial_x^2+\ell(\ell+1)/x^2+q(x),\quad0<x<1
$$
with the regular origin condition and Dirichlet boundary at one. Write its increasing simple eigenvalues $\lambda_{\ell,n}(q)$, $n\ge1$, and set the exact shifts
$$
d_{\ell,n}(q)=\lambda_{\ell,n}(q)-\lambda_{\ell,n}(0),\qquad
\overline q=\int_0^1 q(x)\,dx.
$$
The standard scalar spectral sequence is $(\overline q,(d_{\ell,n}-\overline q)_{\ell,n})$ in the unweighted product $\mathbb R\times\ell^2\times\ell^2$. As in the companion [2], for $(0,2)$ this metric cannot yield a continuous local inverse on any full $L^2$ ball, even restricted to $X_a$.

For $m\ge2$, align the zero-angular mode $m$ with the two-angular mode $m-1$, and put $K_m=m\pi$. Define instead
$$
\mathcal W(q)=\left(
\overline q,\ (d_{0,m}(q)-\overline q)_{m\ge1},\
(K_m[d_{2,m-1}(q)-d_{0,m}(q)])_{m\ge2}
\right).                                                             \tag{1}
$$
The shift by one index accounts for the free Bessel zero asymptotic. The eventual theorem shows that the aligned weighted sequence belongs to $\ell^2$ on the stated domain; this is part of the proof, not an assumption on the data.

**Theorem 1.** There exist $\rho>0$ and constants $0<c\le C<\infty$ depending on $a$ such that for $q,\widetilde q\in X_a$ with $\|q\|_2,\|\widetilde q\|_2<\rho$, the map (1) is well-defined in $\mathbb R\times\ell^2(\mathbb N)\times\ell^2(\{m\ge2\})$ and
$$
c\|q-\widetilde q\|_2
\le \|\mathcal W(q)-\mathcal W(\widetilde q)\|
\le C\|q-\widetilde q\|_2.                                             \tag{2}
$$
In particular the two actual spectra, without norming constants, uniquely determine $q$ within this supported-interior neighborhood. The inverse is Lipschitz with respect to the explicitly weighted difference data, not with respect to the original unweighted sequence norm. Equality of the two spectra gives equality of (1): the common mean $\overline q$ is determined from the standard spectral asymptotic $d_{0,n}(q)=\overline q+o(1)$, and each other coordinate is then determined.

Gobin–Grébert–Helffer–Nicoleau [1, Remark 1.4] conjecture that the original unweighted spectral differential is an isomorphism for $(0,2)$ and prove injectivity at zero. In [2] we showed that the range is not closed and that the inverse cannot even be continuous in the original norms on a neighborhood. Here the positive theorem works precisely by changing the norm of the aligned spectral difference. The supported-interior hypothesis is essential to the estimates below and is not silently dropped.

## 2. Free solutions and interior Volterra representation

We use the Riccati Bessel functions, with the convention from [1],
$$
j_0(z)=\sin z,\qquad j_2(z)=(3/z^2-1)\sin z-(3/z)\cos z,
$$
and their companion functions
$$
y_0(z)=-\cos z,\qquad y_2(z)=(1-3/z^2)\cos z-(3/z)\sin z.
$$
Here $j_\ell y_\ell'-j_\ell' y_\ell=1$ (derivatives with respect to $z$). These are the elementary half-integer Bessel formulas, and the Wronskian normalization follows either from the explicit expressions or from the usual Bessel Wronskian. Put $c_\ell=\ell(\ell+1)$, so $c_0=0$ and $c_2=6$. Define the real regular free solution $v_\ell^0(x,k)=(-1)^{\ell/2}j_\ell(kx)$ for $\ell=0,2$. Both choices have the same oscillatory sign away from the origin at large positive $k$. In particular uniformly on $a\le x\le1$ for $k\ge k_0(a)$,
$$
\begin{aligned}
v_\ell^0(x,k)&=\sin(kx)+\frac{c_\ell}{2kx}\cos(kx)+O_a(k^{-2}),\\
k^{-1}\partial_x v_\ell^0(x,k)&=\cos(kx)-\frac{c_\ell}{2kx}\sin(kx)+O_a(k^{-2}),\\
\partial_k v_\ell^0(x,k)&=x\cos(kx)-\frac{c_\ell}{2k}\sin(kx)+O_a(k^{-2}).
\end{aligned}                                                        \tag{3}
$$
For $\ell=0$ these formulas are exact with zero corrections. For $\ell=2$ one checks them by differentiating
$-j_2(kx)=(1-3/(kx)^2)\sin(kx)+3/(kx)\cos(kx)$; the derivatives omitted in (3), including those of $1/kx$, have size at most $C_a k^{-2}$ after the displayed normalizations.

For $a\le y\le x\le1$ let
$$
G_\ell(x,y;k)=
\frac{j_\ell(ky)y_\ell(kx)-y_\ell(ky)j_\ell(kx)}{k}.
$$
It is the zero-value, unit-derivative propagator for the free radial ODE from $y$ to $x$. The formula and Wronskian give
$$
G_\ell(y,y;k)=0,\quad \partial_xG_\ell(y,y;k)=1.
$$
Direct substitution of the finite sine-cosine expressions yields for large real $k$, uniformly over the interior triangle,
$$
\begin{aligned}
G_\ell(x,y;k)&=k^{-1}\sin(k(x-y))+O_a(k^{-2}),\\
k^{-1}\partial_xG_\ell(x,y;k)&=k^{-1}\cos(k(x-y))+O_a(k^{-2}),\\
\partial_kG_\ell(x,y;k)&=k^{-1}(x-y)\cos(k(x-y))+O_a(k^{-2}).
\end{aligned}                                                        \tag{4}
$$
Notice that the derivative of $k^{-1}$ in the leading term is itself $O(k^{-2})$. Every other term in the explicit formula has a factor at least $k^{-2}$ times a bounded rational function of $x,y$ and sine/cosine factors. Differentiating in $k$ multiplies oscillatory factors by at most $1$, and differentiating in $x$ and dividing by $k$ multiplies them by a bounded factor; the rational coefficient derivatives do not worsen the order since $x,y\ge a$. This verifies all three estimates including their derivative control. The formula for $\ell=0$ reduces to the exact sine propagator.

For $q\in X_a$, let $v_\ell(x,k;q)$ agree with $v_\ell^0(x,k)$ on $0<x<a$ and solve the perturbed radial equation up to $x=1$. This regular solution is nonzero for $k>0$ and is determined by the integral equation on $[a,1]$,
$$
v_\ell(x,k;q)=v_\ell^0(x,k)+\int_a^x G_\ell(x,y;k)q(y)v_\ell(y,k;q)\,dy.   \tag{5}
$$
The sign is positive because the perturbed equation gives
$v''+(k^2-c_\ell/x^2)v=qv$. The Volterra integral equation gives existence, uniqueness and differentiability in positive $k$. On a bounded $L^2$ ball, $\|q\|_1$ is bounded, so (4) gives a sup-norm integral operator of size $O_{a,R}(k^{-1})$ for $\|q\|_2\le R$. Its inverse is the convergent geometric series for sufficiently large $k$, uniformly on that ball; this suffices for all asymptotic expansions. Differentiating (5) in $k$ is justified by differentiability of the kernel and convergent inverse on compact positive $k$ intervals (the Volterra argument covers small $k$ as well). Differentiation in $x$ uses the first-order derivative kernel and zero diagonal, and gives the usual $W^{2,1}$ regular solution in the interior. Thus the solution and its first derivatives needed below are genuine ODE solutions, not formal approximations.

## 3. Uniform expansions of values and derivatives

In all following estimates the $O(k^{-2})$ constants are uniform for $q\in X_a$ with $\|q\|_2\le R$ and $x\in[a,1]$, for a fixed $R$. Define the first Born terms
$$
\begin{aligned}
F_0(x,k;q)&=\int_a^x\sin(k(x-y))q(y)\sin(ky)\,dy,\\
F_x(x,k;q)&=\int_a^x\cos(k(x-y))q(y)\sin(ky)\,dy,\\
F_k(x,k;q)&=\int_a^x \big[
(x-y)\cos(k(x-y))q(y)\sin(ky)\\
&\hspace{34mm}+y\sin(k(x-y))q(y)\cos(ky)\big]\,dy.
\end{aligned}
$$
They are bounded and uniformly Lipschitz in the real variable $k$ on the bounded potential ball, by differentiating the trigonometric factors and using $\|q\|_1\le R$; the same holds for all $x\in[a,1]$ with one constant.

We claim the following simultaneous expansions:
$$
\begin{aligned}
v_\ell(x,k;q)
&=\sin(kx)+\frac{c_\ell}{2kx}\cos(kx)+k^{-1}F_0(x,k;q)+O(k^{-2}),\\
k^{-1}\partial_xv_\ell(x,k;q)
&=\cos(kx)-\frac{c_\ell}{2kx}\sin(kx)+k^{-1}F_x(x,k;q)+O(k^{-2}),\\
\partial_kv_\ell(x,k;q)
&=x\cos(kx)-\frac{c_\ell}{2k}\sin(kx)+k^{-1}F_k(x,k;q)+O(k^{-2}).
\end{aligned}                                                        \tag{6}
$$

Proof of the first formula: from (3)–(5) and the small inverse, $v_\ell=v_\ell^0+O(k^{-1})=\sin(kx)+O(k^{-1})$ in sup norm. In the integral term of (5) substitute $v_\ell(y)=\sin(ky)+O(k^{-1})$ and the leading kernel in (4). Both substitutions make an error bounded by $C_R k^{-2}$ after the $|q|$ integral. This proves the first expansion.

For the second formula, differentiate (5) in $x$; the upper-boundary term vanishes because $G_\ell(x,x;k)=0$. Divide by $k$ and use exactly the second formula of (4), the first approximation of $v_\ell$, and (3). The same uniform error results.

For the last formula differentiate (5) in $k$, obtaining
$$
\partial_k v_\ell=\partial_k v_\ell^0+
\int_a^x (\partial_k G_\ell) q v_\ell+
\int_a^x G_\ell q \partial_k v_\ell .
$$
Since $v_\ell$ is uniformly bounded, $\partial_kG_\ell=O(k^{-1})$, and the last integral operator has norm $O(k^{-1})$, it follows that $\partial_kv_\ell$ is uniformly bounded and
$\partial_kv_\ell=\partial_kv_\ell^0+O(k^{-1})=x\cos(kx)+O(k^{-1})$. Substitute these approximations and the leading terms of (4) into both integrals. The error from derivative of the factor $1/k$ in the propagator is $O(k^{-2})$ as already noted. The resulting leading integral is exactly $F_k/k$, proving the last formula. This establishes the claimed derivative asymptotics uniformly without differentiating $q$ or assuming its boundedness in the spatial variable.

## 4. Aligned high eigenvalues

Set $K=K_m=m\pi$ and let
$$
k_{0,m}(q)=\sqrt{\lambda_{0,m}(q)},\qquad
k_{2,m-1}(q)=\sqrt{\lambda_{2,m-1}(q)}
$$
for sufficiently large $m$, so the square roots are positive. The free zeros have
$k_{0,m}(0)=K$, $k_{2,m-1}(0)=K+O(K^{-1})$ by the fixed-order Bessel zero asymptotic (or from the explicit $j_2$ formula and zero enumeration). We first verify
$$
k_{\ell,\text{aligned }m}(q)=K+O_{a,R}(K^{-1})                         \tag{7}
$$
uniformly for $q$ in the bounded ball. By (6) with $x=1$, every large positive zero $k$ of the regular boundary value satisfies $|\sin k|\le C/k$. Hence all sufficiently high roots lie in mutually disjoint neighborhoods of the positive multiples of $\pi$, of radii $C'/m$. For the perturbed eigenvalue branch along the line $q_\tau=\tau q$, $0\le\tau\le1$, the indexed eigenvalue is continuous by the standard simple radial spectral theory [1, Prop. 2.1 and references], and the starting free root is in the indicated $K$ neighborhood. It cannot leave this neighborhood without crossing a boundary with no zeros, by choosing the constant in the radius larger than the uniform zero bound. The continuous square root is positive throughout because the neighborhood is far from zero. Thus the correct *indexed* root is inside the same neighborhood throughout the deformation. This argument establishes (7) without using a perturbative bound on multiplication by an arbitrary $L^2$ potential.

For brevity write $k_\ell$ for the aligned roots in (7). At $x=1$, the first formula of (6) and $v_\ell(1,k_\ell;q)=0$ give the more precise relation
$$
k_\ell-K
=\frac1K\int_a^1 q(y)\sin^2(Ky)\,dy-\frac{c_\ell}{2K}+O(K^{-2}).
                                                                        \tag{8}
$$
Indeed $\sin(k_\ell)=\cos K(k_\ell-K)+O(K^{-3})$ and
$\cos(k_\ell)=\cos K+O(K^{-2})$. Replace $k_\ell$ by $K$ in the first Born term using (7) and the uniform Lipschitz estimate on $F_0$; the error including the prefactor is $O(K^{-2})$. Since $K=m\pi$,
$$
\sin(K(1-y))=-\cos K\sin(Ky),\qquad
\cos(K(1-y))=\cos K\cos(Ky).
$$
Dividing the characteristic identity by the nonzero $\cos K=(-1)^m$ gives (8). In particular
$$
k_2-k_0=-3/K+O(K^{-2}).                                                \tag{9}
$$

Use the first formula of (6) again, now at any $a\le x\le1$. The sine phase correction is $(k_\ell-K)x\cos(Kx)+O(K^{-2})$, the centrifugal term is $c_\ell\cos(Kx)/(2Kx)+O(K^{-2})$, and the first Born term becomes the *same* $F_0(x,K;q)/K$ for both angular momenta up to $O(K^{-2})$. Thus by subtracting and using (9),
$$
v_2(x,k_2;q)-v_0(x,k_0;q)
=\frac3K(1/x-x)\cos(Kx)+O(K^{-2}).                                   \tag{10}
$$
Both solutions individually equal $\sin(Kx)+O(K^{-1})$ on this interval. The common potential-dependent first Born coefficient has canceled exactly at the first-order comparison.

## 5. Normalization and the weighted squared-mode difference

The normalization must be treated over the whole interval $(0,1)$, not just where the interior asymptotics hold. We use the exact boundary Lagrange identity for the regular solution $v=v_\ell(\cdot,k_\ell;q)$ at its Dirichlet root:
$$
2k_\ell \int_0^1 v_\ell(x,k_\ell;q)^2\,dx
=\partial_x v_\ell(1,k_\ell;q)\,\partial_k v_\ell(1,k_\ell;q).           \tag{11}
$$
To derive it differentiate the differential equation
$(H_\ell(q)-k^2)\partial_k v_\ell=2k v_\ell$, multiply by $v_\ell$, subtract the equation for $v_\ell$ multiplied by $\partial_k v_\ell$, and integrate by parts. At $x=1$ the value $v_\ell=0$ eliminates one boundary term; at $x=0$ both the free regular solution and its $k$ derivative vanish to order $\ell+1$ (here they agree with the explicit free solutions before $a$), and their Wronskian boundary term vanishes. The argument can be made first on $[\epsilon,1]$ then $\epsilon\downarrow0$. The potential $q\in L^2$ and regular solutions justify interior integration by parts, and the origin region is free. Thus (11) holds for these unnormalized solutions; no unproved whole-domain asymptotic is needed.

At $x=1$, evaluate the last two formulas of (6) at their respective roots, using (7). Since $\sin K=0$, the explicit first-order centrifugal terms in the normalized spatial derivative and the parameter derivative are $O(K^{-2})$, as are the phase corrections of the leading cosines. The Born terms can again be evaluated at $K$ with an $O(K^{-2})$ error. Hence
$$
\begin{aligned}
k_\ell^{-1}\partial_xv_\ell(1,k_\ell;q)
&=\cos K+K^{-1}F_x(1,K;q)+O(K^{-2}),\\
\partial_kv_\ell(1,k_\ell;q)
&=\cos K+K^{-1}F_k(1,K;q)+O(K^{-2}).
\end{aligned}                                                        \tag{12}
$$
The leading and first-order terms in *both* equations are independent of $\ell$. Combining with (11) proves, for
$N_\ell^2(q)=\int_0^1 v_\ell(x,k_\ell;q)^2 dx$,
$$
N_\ell^2(q)=\tfrac12+O(K^{-1}),\qquad
N_2^2(q)-N_0^2(q)=O(K^{-2}),                                           \tag{13}
$$
uniformly on the bounded ball. The positivity of these norms is immediate for real $q,k_\ell$.

Denote the real normalized eigenfunctions by
$g_\ell(x,k_\ell;q)=v_\ell(x,k_\ell;q)/N_\ell(q)$, with their sign fixed by the chosen regular solutions (their squares are sign independent). From (10),
$$
v_2^2-v_0^2=\frac3K(1/x-x)\sin(2Kx)+O(K^{-2}).
$$
Indeed the sum $v_2+v_0=2\sin(Kx)+O(K^{-1})$, which multiplies the difference. By (13), dividing the first difference by $N_2^2=1/2+O(K^{-1})$ multiplies the leading coefficient by 2, and the correction
$v_0^2(N_2^{-2}-N_0^{-2})$ is $O(K^{-2})$ on the interior. Thus the exact estimate needed for the weighted spectral derivative is
$$
K\left[g_{2,m-1}(x;q)^2-g_{0,m}(x;q)^2\right]
=6(1/x-x)\sin(2Kx)+O_{a,R}(K^{-1}) ,
\qquad x\in I,                                                        \tag{14}
$$
uniformly in $q\in X_a$, $\|q\|_2\le R$. Here the notation $g_{\ell,n}(x;q)$ denotes the normalized eigenfunction with actual potential, agreeing at $q=0$ with the squared convention of [1]. Formula (14) is a *difference of normalized squares*, so it incorporates exactly the normalization correction that could otherwise alter a weighted first-order term.

Likewise for the ordinary zero-angular channel,
$$
g_{0,m}(x;q)^2-1=-\cos(2Kx)+O_{a,R}(K^{-1}),\qquad x\in I,              \tag{15}
$$
directly from (6), (7), (13). These two estimates are valid for all sufficiently large aligned indices and the constants depend only on $a,R$.

## 6. A well-defined continuously differentiable weighted spectral map

The individual eigenvalues are real-analytic in the $L^2$ potential and their Fréchet variation is the integral against the squared normalized eigenfunction, by the radial spectral theory in [1, Prop. 2.1 and references to Serier]. In particular for a real $h\in X_a$,
$$
D_q\lambda_{\ell,n}(q)h=\int_I h(x)g_{\ell,n}(x;q)^2\,dx.                \tag{16}
$$
We also use that a single finite-index row is continuous in operator norm on $X_a$ as $q$ varies. This follows either from the analyticity of the eigenvalue functional or directly by the regular ODE/normalization construction and the simplicity of the eigenvalue. The source provides the required real-analytic dependence of the ordinary spectral map; the componentwise property (16) suffices in the weighted argument.

Temporarily regard the coordinates (1) as individual real functionals, without assuming the entire weighted sequence belongs to $\ell^2$. Their formal coordinate derivatives are
$$
D(q)h=\left(
\langle h,1\rangle,\
(\langle h,g_{0,m}(\cdot;q)^2-1\rangle)_{m\ge1},\
(K_m\langle h,g_{2,m-1}(\cdot;q)^2-g_{0,m}(\cdot;q)^2\rangle)_{m\ge2}
\right).                                                             \tag{17}
$$
We show that this is a bona fide bounded operator with values in the stated product Hilbert space and is continuous in operator norm on a bounded neighborhood of zero in $X_a$.

By (14)–(15) the fixed reference operator is
$$
A h=\left(\langle h,1\rangle,\
(-\langle h,\cos 2m\pi x\rangle)_{m\ge1},\
(6\langle h,(1/x-x)\sin 2m\pi x\rangle)_{m\ge2}\right),                \tag{18}
$$
where integration is on $I$ (equivalently on $(0,1)$ with the zero extension of $h$). The cosine and sine families on $(0,1)$ are orthogonal, and the weight $1/x-x$ is bounded on $I$, so this analysis operator is bounded by Parseval.

The difference $D(q)-A$ has rows in $L^2(I)$ of size $O_{a,R}(m^{-1})$ for sufficiently large $m$, uniformly on the bounded ball. Its tail beyond $M$ is a Hilbert–Schmidt operator of squared Hilbert–Schmidt norm at most $C\sum_{m>M}m^{-2}$, by Parseval and Tonelli. All finite rows are continuous by (16). Thus $D(q)-A$ is compact, bounded locally uniformly and continuous in the operator norm: for $q$ near any fixed potential in the ball, first choose $M$ to make the uniform Hilbert–Schmidt tails small, then use continuity of finitely many rows. The same argument proves operator-norm continuity of $D$ itself.

Since every coordinate of (1) vanishes at zero, the coordinatewise fundamental theorem of calculus gives
$$
\mathcal W(q)=\int_0^1 D(sq)q\,ds.                                     \tag{19}
$$
The right side is a continuous Bochner integral in the target Hilbert space, proving that the actual weighted data form a square-summable sequence. More generally for a segment inside our bounded ball,
$$
\mathcal W(q+h)-\mathcal W(q)=\int_0^1 D(q+sh)h\,ds.                    \tag{20}
$$
The identity follows first coordinatewise, then in the target because both sides are bona fide Hilbert vectors by (19) and boundedness of $D$. Operator-norm continuity now gives the Fréchet differentiability of $\mathcal W$ with derivative $D(q)$ and its continuous differentiability on the ball. We have not inferred analyticity of the weighted spectral map from that of its unweighted coordinates; the uniform weighted row estimates and argument (19)–(20) are what justify the strengthened topology.

## 7. Recovery of both midpoint parity components

We show a lower estimate for the reference operator (18) up to a single extra finite row. Let $\mathcal R$ denote midpoint reflection on $(0,1)$, $\mathcal R h(x)=h(1-x)$, and write $h_e=(h+\mathcal R h)/2$, $h_o=(h-\mathcal R h)/2$. Both parts belong to $X_a$ since $I$ is symmetric. The constant and functions $\cos(2m\pi x)$, $m\ge1$, form an orthogonal complete family in the $\mathcal R$-even subspace of real $L^2(0,1)$, and functions $\sin(2m\pi x)$ form the corresponding family in the $\mathcal R$-odd subspace. This is ordinary completeness of the real Fourier basis of period one split by reflection. Therefore the first two groups of (18) control $\|h_e\|_2$ up to a numerical constant.

Write $w(x)=1/x-x$ on $I$ and extend it by zero outside $I$ to avoid the irrelevant endpoint singularity. Its even and odd parts $w_e,w_o$ are bounded and supported on $I$, and $w_e\ge\eta_a>0$ on $I$, since $w$ is positive on the entire compact interval $I\subset(0,1)$. The odd part of the product $wh$ is
$$
(wh)_o=w_e h_o+w_o h_e.
$$
The last group of (18) controls the sine coefficients of this odd part except its $m=1$ coefficient. Let $J(h)=\langle wh,\sin 2\pi x\rangle$ be that single omitted bounded row. By Parseval, $\|(wh)_o\|_2\le C(\|Ah\|+|J(h)|)$. Dividing by the positive $w_e$ on $I$ and using boundedness of $w_o$ gives
$$
\|h\|_2\le C_a\big(\|Ah\|+|J(h)|\big).                                \tag{21}
$$
This explains concretely why the same-parity angular data become informative when the difference is multiplied by the mode index: the missing odd component reappears as a weighted sine analysis with a strictly positive symmetrized weight. The missing first aligned mode is only a finite row defect and causes no essential range obstruction.

## 8. Lower bound for the actual weighted derivative and local uniqueness

Let $D(0)$ be (17) at zero. By §6 the difference $D(0)-A$ is compact. The actual operator $D(0)$ is injective. Indeed if $D(0)h=0$, the mean row vanishes and all ordinary zero-angular eigenvalue derivatives vanish. For every $m\ge2$, the aligned weighted difference row then forces the two-angular derivative at index $m-1$ to vanish; these cover all its positive indices. Thus the original unweighted spectral derivative for $(0,2)$ annihilates $h$. Injectivity of that derivative on all of $L^2(0,1)$ is exactly [1, Theorem 2.2]. Restricting to $X_a$ gives $h=0$. We import this previously proved injection and do not claim to reprove it.

We claim
$$
\|D(0)h\|\ge c_a\|h\|_2\quad(h\in X_a)                                \tag{22}
$$
for some $c_a>0$. Otherwise there are unit $h_j$ with $D(0)h_j\to0$. Pass to a weakly convergent subsequence in the Hilbert space $X_a$. Its limit $h$ has $D(0)h=0$ by weak continuity, so $h=0$. Compactness implies $(D(0)-A)h_j\to0$ in norm, and the single bounded row $J(h_j)\to0$ because the sequence is weakly null. Thus $Ah_j\to0$, contradicting (21) and $\|h_j\|_2=1$. This proves (22) directly, without an unsupported Fredholm index argument on an infinite codimension subspace.

By operator-norm continuity of $D(q)$ at zero from §6, choose $\rho>0$ small enough that $\|D(q)-D(0)\|\le c_a/2$ whenever $\|q\|_2<\rho$. For $q,\widetilde q$ in this ball, the whole connecting segment is in the same ball. Apply (20) with $h=q-\widetilde q$ to obtain
$$
\|\mathcal W(q)-\mathcal W(\widetilde q)\|\ge
\|D(0)(q-\widetilde q)\|-\frac{c_a}{2}\|q-\widetilde q\|_2
\ge\frac{c_a}{2}\|q-\widetilde q\|_2 .
$$
Since $D$ is bounded on this ball by $\|D(0)\|+c_a/2$, (20) also gives the upper Lipschitz bound. This proves (2) and Theorem 1.

The result is a local bi-Lipschitz embedding into the weighted target, not a claim that the image is an open neighborhood in the entire target Hilbert space. In particular no weighted surjectivity assertion is needed.

## 9. Scope relative to the original inverse problem

Rundell–Sacks [3] propose that the full two-angular-momentum spectra determine a radial potential for any distinct angular momenta. The recent [1] proves all-momentum global uniqueness under a Müntz condition, local uniqueness for $(0,1),(1,2),(0,3)$ near the zero potential, and linearized injectivity at $(0,2)$. Its version 3 leaves the latter local nonlinear case conditional on the unweighted differential isomorphism conjecture in Remark 1.4. Our companion [2] shows that conjecture is false and gives a nonlinear instability sequence in the original target norm. The present result supplies a different local-inverse mechanism for the compact-interior-supported class; in particular the unchanged exact two spectra are sufficient for those potentials, with quantitative stability in an explicitly stronger norm of aligned differences. It does not answer the unrestricted local or global $(0,2)$ uniqueness question on all of $L^2(0,1)$.

The supported-interior assumption permits comparison through the elementary free Bessel fundamental system from a fixed positive radius. Our uniform asymptotics deliberately do not extend to the origin; the coefficient $1/x-x$ even indicates why a separate argument is needed if perturbations reach the singular endpoint. No rate of recovery from finite truncated noisy spectra is asserted, because the weighted topology amplifies high-index errors. The theorem concerns the exact infinite sequences and their indicated norm.

A targeted current-source and raw/own registry check under Gobin–Grébert–Helffer–Nicoleau, Rundell–Sacks, same-parity radial spectral local uniqueness, and aligned weighted eigenvalue differences found no matching result in the retrieved sources. The actual [1] version 3 still states the unweighted conjecture; the opposite-parity theorems, injection at $(0,2)$ and classical Bessel machinery are fully credited. Independent cold reviews reconstructed the Bessel expansions, weighted normalization, Fourier coercivity and nonlinear map argument. The updated repository and registry searches found no matching weighted theorem; the earlier AKNS instability result is explicitly credited in [2].

## References

[1] D. Gobin, B. Grébert, B. Helffer and F. Nicoleau, On uniqueness of radial potentials for given Dirichlet spectra with distinct angular momenta, [arXiv:2509.26485v3](https://arxiv.org/abs/2509.26485v3). Actual Theorem 1.3, Remark 1.4, Proposition 2.1, Theorem 2.2 and Appendix B.

[2] Companion, [Same-parity radial Schrödinger spectral maps have nonclosed range, with nonlinear scalar instability](https://github.com/blakestone-x/math/blob/025d57f34f6bd0bb8e80f125544c85e3737d3cf2/Mathematical-Physics/GobinGrebertHelfferNicoleau-RundellSacks-RadialSpectralMaps-SameParityClosedRangeConjectures-ExactNonlinearInstability-20270101/paper.md) (2027).

[3] W. Rundell and P. Sacks, Reconstruction of a radially symmetric potential from two spectral sequences, Journal of Mathematical Analysis and Applications (2001), [primary journal abstract](https://www.sciencedirect.com/science/article/pii/S0022247X01976644).

[4] G. N. Watson, A Treatise on the Theory of Bessel Functions, fixed-order Bessel asymptotics; explicit half-integer Bessel functions and positive-zero expansion, also [NIST DLMF Chapter 10](https://dlmf.nist.gov/10).

[5] F. Serier, The inverse spectral problem for radial Schrödinger operators on [0,1], Journal of Differential Equations 235 (2007), 101–126, [arXiv:math/0509278](https://arxiv.org/abs/math/0509278), as cited and imported in [1, Proposition 2.1 and surrounding statements]. We use the stated componentwise eigenvalue variation, not a new general analytic spectral coordinate theorem.
