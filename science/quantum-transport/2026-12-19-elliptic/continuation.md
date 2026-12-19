# Independent check of the elliptic power identity

I reviewed the first-kind height proof, the second-kind power proof and the independent residue reduction through the normalized derivative. I found no unresolved mathematical gap in the contour continuation, branch choices, period reduction or resulting formula. This conclusion uses the previously established structure, spectral identity, symmetry and degree transfer. The physical conclusion concerns the limiting reciprocal switch coefficient under those model assumptions.

## Regularizing the moving endpoint

Put $w=\kappa^2$, $B=z^2-1$, $y^2=B^2u^2+w(u^2-1)^2/4$, $\omega=du/(iy)$ and $\eta=(y^2/u^2-B^2)\omega$. The exact identity
$$
 \eta-d_u(iy/u)=\frac{w}{2}(u^2-1)\omega
$$
follows from $yy_u=B^2u+wu(u^2-1)/2$. In particular the entire regularized quantity $\Omega$ is one integral of the form on the right. This simplification is now in the revised power draft.

The latter form is holomorphic over $u=0$. Its only poles are at the two points over infinity. In $v=1/u$ the factor $v^2y$ is a locally even unit with values $\pm\kappa/2$ at $v=0$, so the poles are double with zero residue. The endpoint $p$ stays finite because $\Delta$ has no upper root, including on the axes. Its second coordinate $\lambda B(P^2-Q^2)/\Delta^2$ is regular at every zero of $T$, regardless of multiplicity. In the open quadrant the quartic remains smooth because $\operatorname{Im}B>0$. In the compact smooth family, relative paths can be transported locally while fixing the two points at infinity. At a branch value use a square-root chart. When endpoint sections coincide one may continue a path by short terminal arcs in a common chart. These local integral germs continue along all paths, and the simply connected quadrant has trivial monodromy. The original large arc and short terminal segment give uniform $O(|z|^{-2})$ on the chosen sheet at large radius. This validates the quadrant contour independently of possible zeros of $T$ on its imaginary side.

## Traces and signs

For $u=e^{it}$ on the large arc write $d=y/u=B\sqrt{1-w\sin^2t/B^2}$. Then $\omega=dt/d$ and $\eta=(d-B^2/d)dt$. At $z=iv$, $B=-(1+v^2)$, so the real part from the circle is $(n-1)(1+v^2)(K-E)$ with argument $w/(1+v^2)^2$. The short path belongs to the fixed locus of the involution at large $v$. Its contribution is purely imaginary, and the rational correction there is imaginary as well. The trace of the regularized holomorphic integral is real analytic on the entire axis. Therefore equality near infinity proves the formula all along that axis, without continuing the unregularized integral through an endpoint pole.

At $x>b$, $R>0$ fixes the sheet. The substitution $\sin t=(B/\kappa)\sin s$ near $b$ gives
$$
 \eta=-\kappa M\frac{\sin^2s}{\sqrt{1-M\sin^2s}}\,ds,\qquad M=B^2/w .
$$
The transformed integral is regular at $b$ since $s(b)<\pi/2$. It stays regular through $B=0$. Near $a$, $s(a)>\pi/2$ gives a complete contribution $2\kappa(E(M)-K(M))$ minus a regular incomplete integral. On reversal of the substitution, $B<0$ and $t(a)\in(-\pi/2,0)$ fix the sign of the latter integral. It extends as a real value for $0\le x<a$ using the continuous phase.

The argument $M$ reaches $(1,\infty)$ from below. The radicand $1-M\sin^2 s$ reaches the negative axis from above. Its square root has positive imaginary part, so
$$
 \operatorname{Im}(E(M-i0)-K(M-i0))
 =\sqrt M\,E(1-1/M).
$$
This gives the positive correction $2(1-x^2)E(1-w/(1-x^2)^2)$ on the inner interval. The singularity of the complete term at $a$ is logarithmic, and the integral over the indentation vanishes. The sign in the contour is $\int\Omega(x)dx=i\int\Omega(iv)dv$. Since $\int_0^\infty B(1-R)dx=-4R_n/3$, the resulting identity is $4R_n/3=2\mathcal C-(n-1)\mathcal D$.

## Reduction and a useful reformulation

For a free $0<w<1$, differentiation under the integral is legitimate on compact parameter subintervals. On the unbounded side the differentiated integrands are $O(v^{-2})$. On the bounded side the moving endpoint obeys $1-x^2=\sqrt w$, so the endpoint terms for $\mathcal C'$ and $w\mathcal A'$ agree. Integration of the draft's (7) gives
$$
 \mathcal C=\frac23+w\mathcal A-\frac12\int_0^w\mathcal A(t)dt,
 \qquad
 \mathcal D=w\mathcal B-\frac12\int_0^w\mathcal B(t)dt.
$$
Here $w\mathcal A(w),w\mathcal B(w)\to0$ at zero. At $w=1$ both $\mathcal C$ and $\mathcal A$ tend to zero, hence $\int_0^1\mathcal A=4/3$. Write $w_n$ for the unique zero of $Y=2\mathcal A-(n-1)\mathcal B$. It is unique for every real $n>1$ since $\mathcal A$ decreases strictly from infinity to zero and $\mathcal B$ increases strictly from $\pi^2/4$. Then
$$
 \begin{split}
 1-R_n&=\frac38\int_0^{w_n}Y(t)dt
       =\frac38\int_0^1[Y(t)]_+dt,\\
 R_n&=\frac38\int_0^1\min\{2\mathcal A(t),(n-1)\mathcal B(t)\}\,dt.
 \end{split}
$$
The first expression also follows from the independent residue approach in the other power proof. The last one makes strict diminishing returns immediate. For the smooth real interpolation,
$$
 R'(n)=\frac38\int_0^{w_n}\mathcal B(t)dt>0,\qquad
 R''(n)=\frac38\mathcal B(w_n)w_n'<0 .
$$
These statements concern interpolation. Physical pole budgets remain integers.

I checked $J'=-3Y/32$ by symbolic reduction using the height equation. Its endpoint constant follows from the integrating factor argument given in the draft, since the coefficient in the equation for $Y_t$ is integrable and $wY\to0$ for $t=\log(1/w)$. Thus $Y_t=O(1+t)$ and $Y_{tt}$ tends to $J(0)$, which is twice the leading quadratic coefficient of $Y$. With $f,h$ as in the height proof, the Wronskian is $-\pi/(8\sqrt{1-w})$, and the coefficient of $\theta Y$ in $J[Y]$ cancels after the symmetric-square substitution. The Legendre substitution gives the stated elliptic expression. Averaging the two fourth powers retains even sums of four squares and yields the Lambert coefficients $24\sum_{d\mid j,\ d\text{ odd}}d$ in the nome $e^{-2\pi r}$. The first two terms of the inversion give the claimed integer threshold up to bounded error.

The two-candidate bounds for integer orders hold on $q\le1/500$. Exact equality in comparison with arbitrary real tolerances must be admitted. For algebraic tolerances equality cannot occur because the separate polynomial analysis proves $R_n/\pi$ is nonzero algebraic. The fixed-scale certificate is sufficient for its listed thresholds. An arbitrary precision request outside that range would need a suitable scale.

## Independent numerical diagnostics

Run from this folder with Python, SymPy, SciPy, NumPy and mpmath.

* `python3 algebra.py` checks the exact differential, the auxiliary continuation equations, parameter derivatives, operator reduction, Wronskian algebra and Legendre substitution. Its last test enumerates the first 200 even four-square coefficients by direct convolution.
* `python3 boundary.py` starts from the explicit order-two and order-three polynomials. It transports both absolute integrals numerically from $z=4$ without using the claimed boundary traces. It tests seven points on the real side and ten on the imaginary side for each order, including the imaginary-axis zero $T(i/\sqrt3)=0$ at order three. It also compares two paths terminating at an interior zero of $T$ in each case. Maximum discrepancy was $1.2\times10^{-13}$.
* `python3 duplication.py` verifies the second-kind period combination by direct quadrature at ten free parameter values from $10^{-8}$ through $0.999$ against elliptic evaluation using an independent AGM inversion. The maximum discrepancy was $2.7\times10^{-16}$. It independently checks both sides of every listed integer threshold through relative loss $10^{-100}$, without the Lambert series. These are floating diagnostics, separate from the integer certification.

For the continuation test set $F=\Psi$, $O=\Omega$, $u=T$, $L=B^2+w(u^2-1)/2$ at the endpoint, and put $d=y/u$ along the path. One has
$$
 w d^3\,\partial_t(\sin t\cos t/d)=d^4-B^2(B^2-w).
$$
Differentiation at fixed $t$ plus the endpoint terms, followed by replacing $\int\eta$ by $O+i(d-B)$, gives the two first-order equations used in the test,
$$
 \begin{aligned}
 dF&=-\frac{O+B^2F-iB+iuL/y}{B(B^2-w)}\,dB-\frac{i}{y}\,du,\\
 dO&=-BF\,dB-B^2\,dF+i\,dB-\frac{i}{y}(Bu\,dB+L\,du).
 \end{aligned}
$$
The equations remain regular at $u=0$. The test paths avoid $y=0$, $B=0$ and $B^2=w$. Derivation only requires a local path avoiding the two pole sections and the branch values, followed by continuation.
