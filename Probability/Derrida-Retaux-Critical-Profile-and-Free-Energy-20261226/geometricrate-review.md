# Independent review of the geometric parameter correction, 26 December 2026

I checked the 180-line [geometricrate.tex](geometricrate.tex) draft against [geometricwindow.tex](geometricwindow.tex), the transversality theorem in [transverse.tex](transverse.tex), and the explicit index-two profile. I found no gap. The conclusion and the sign of the correction hold for both the exponential and the scaled geometric input families. This is an internal mathematical review.

## Free energy derivatives and the backward expansion, lines 36–77

For $s>\sigma$, $0<u<s$, all later conditional means remain at least $s$, so subsequent ordinary means grow at least geometrically with ratio $\omega(s)>1$. The mean test gives positive energy. Wasserstein continuity on compact subsets follows by a coupling of retention indicators and monotone coupling of the two active laws. Thus $u_j/m^j$ is bounded below uniformly on each compact subset by the minimum energy there and above by the largest initial mean. In both cases $(\log\omega)'(s)=1/[s(s-d)]$. For the partial derivatives in the draft the initial pair $(P_0,Q_0)$ is either $(1,0)$ or $(0,1/u)$. Positivity and monotonicity of $Q_j$ give
$$
 P_{j+1}\le 1+a Q_j\sum_{i=0}^j u_i\le C m^j(1+Q_j).
$$
Since $s_{j+1}\ge u_{j+1}\ge c m^{j+1}$, differentiation of the logarithm gives $0\le Q_{j+1}-Q_j\le C m^{-j}(1+Q_j)$. This yields uniform boundedness and uniform convergence by the summability of $m^{-j}$. The limiting derivatives of the log energy are strictly positive since $Q_1>0$ in both cases. The limiting orbit is interior because $S_i>\sigma$ and $U_i/S_i=mU_{i-1}\psi(S_i)/S_i\le\psi(S_i)<1$.

The increments of $S$ form a partition of $[\sigma,S_i]$ with mesh at most $a U_i$. The right sum for $U_i$ has positive increasing integrand $(\omega-1)/a$. At $h=S_i-\sigma$ the crude upper bound is $O(h^2)$, and the mesh error is then $O(h^3)$ by a uniform derivative bound. Therefore $U_i=\lambda_0 h^2/(2a)+O(h^3)$. If $h_r=S_{-r}-\sigma$ then $h_r-h_{r+1}=a U_{-r-1}$, giving
$$
 \frac1{h_{r+1}}-\frac1{h_r}=\frac{\lambda_0}{2}+O(h_{r+1}).
$$
This first gives $h_r=O(1/r)$ and then $1/h_r=\lambda_0 r/2+O(\log r)$, yielding both stated expansions. Uniformity follows by bounding the orbits by the endpoint orbits of each compact positive $f$-interval.

## Variational equation and the actual mismatch, lines 79–126

The scaled matrix update for $(X_r,Y_r)$ has second row $(b_r,1)/w_r$. The first row is its convex combination with $(1,0)$ with respective weights $1/(r+1)$ and $r/(r+1)$. Both row sums are $1+O(\log(r)/r^2)$ at large $r$, since $b_r=w_r-1+O(\log(r)/r^2)$. Finite initial products are strictly positive on positive vectors. The large-index lower and upper row-sum products are bounded away from zero and infinity uniformly on compact parameter intervals. Subtracting coordinates gives
$$
 Y_{r+1}-X_{r+1}
 =\frac r{(r+1)w_r}\big(Y_r-X_r+(b_r+1-w_r)X_r\big).
$$
Since $w_r>1$, summation after multiplication by $r+1$ proves the claimed $O(\log^2(r)/r)$ difference. Also $X_{r+1}-X_r=(Y_{r+1}-X_r)/(r+1)$ is absolutely summable. Uniform convergence proves continuity of the positive limit $B(f)$.

At comparison index $n-r$ the actual energy is $m^{-r}f$, equal to the limiting energy at $-r$. If parameters are strictly ordered in one coordinate and weakly in the other, the ordinary mean ratio is strictly above one after at most one further step and is nondecreasing afterwards. The energies would differ. Exact equality of both parameter pairs would propagate back to $s_0=S_{-n}$, which is impossible. Thus at each comparison the inequalities must point in opposite directions. The orientation at generation zero fixes all later orientations, since the forward update of the ordinary mean would keep it larger whenever a larger actual mean is combined with a larger or equal next conditional mean. Consequently both $D_r,H_r$ are strictly positive. The mean-value integral for the common energy gives $H_0/D_0\to a\,\partial_s\mathcal F/\partial_u\mathcal F$ uniformly. The exact backward equations follow from $u^-=u/\omega(s)$ and $s^-=s-a u^-$, including the denominator evaluated at the actual parameter.

## Matching at a positive fraction of the time, lines 128–180

The active law has a tilted exponential margin by $s_0<\sigma$, so the third tilted moment exists. At criticality finite-time contact is excluded by the pole of the arity generating function and the zero-energy moment bound. Thus transversality applies. The energy identity with $K=n-\log_m f$ gives $n^2(p_n(f)-p_c)\to\pi^2/(\kappa L)$ uniformly on each compact $f$-interval. In the index-two profile the corresponding parameter is $\lambda=\pi^2$ and the spatial dependence at $t=1-\epsilon$ is
$$
 \exp(-2\pi\cot(\pi(1-\epsilon))x)
   =\exp(2\pi\cot(\pi\epsilon)x).
$$
The scaled time $(n-\lfloor\epsilon n\rfloor)/n$ differs from this by $O(1/n)$ and remains in a compact subinterval of $(0,1)$ for fixed $\epsilon>0$. In the exponential family translation of the tilted density by $n$ multiplies it by $m^n e^{-n/s}$. In the geometric family translation by $n$ is exactly $n/d$ steps and multiplies the mass by $m^n(1-d/s)^{n/d}$. Thus in both cases the ratio of the indicated interval masses is $\omega(s)^n$. Their limiting scaled denominator is positive, also when $\epsilon=1/2$. Taking logarithms and using $(\log\omega)'(\sigma)=\lambda_0$ proves
$$
 n(s_{n-r}-\sigma)\longrightarrow 2\pi\cot(\pi\epsilon)/\lambda_0 .
$$
This gives the mismatch in the manuscript with the stated sign.

At $\epsilon=1/2$ the mismatch bounds all $D_r$ through $n/2$ by $C/n$, using monotonicity of $D_r$. On this range the actual and limiting conditional means remain in a common compact subset of $(d,\infty)$. Replacing the derivative by the secant and the denominator by the actual $\omega$ changes the scaled matrix by $O(1/n)$, since $r U_{-r-1}=O(1)$. The products are uniformly bounded through $n/2$ by the row-sum estimate with accumulated extra factor at most $\exp(C)$. Telescoping over $\lfloor\epsilon n\rfloor$ factors costs $O(\epsilon)$, with a uniform constant independent of $\epsilon$. The initial difference at $r=1$ is $o(1)$ from the ratio at zero and convergence of the parameters. As $B(f)$ is bounded below on compact positive intervals, division is valid for small fixed $\epsilon$. Taking $n\to\infty$ then $\epsilon\downarrow0$ gives
$$
 n^2D_0=\frac{2\pi^2}{3\lambda_0 B(f)}+o(1)
$$
by the cotangent expansion. The initial ratio supplies the second coordinate. Its positive coefficient gives a lower bound of order $n^{-2}$ for the first Wasserstein distance via the ordinary means. Monotone coupling on the common active event and the bounded conditional means on the exceptional event give the upper bound of the same order.
