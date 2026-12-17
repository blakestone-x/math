# Nonlinear moment equations for equal-length planar fences

December 17, 2026. Exact compatibility of two wall parameterizations and a nonlinear obstruction at every circular resonance. This does not settle the all-share disk conjecture.

## Setup and statement

Fix a length \(L>0\). Let \(k(\phi)\) be a \(C^2\), \(2\pi\)-periodic function with \(0<kL<\pi\). For any pressure argument \(k\) in that interval define
\[
 a=kL/2,\quad \delta=\pi/2-a,\quad f=k\cot a,\quad R=1/f,\quad
 D=\sin(a)/k,\quad b=2(1-a\cot a)/k^2,\quad
 \psi=(L-fb)/2.
\]
Use \(e=(\cos\phi,\sin\phi)\), \(N=Je\) for \(J\) rotation by \(+\pi/2\). To avoid mixing rotation with a scalar primitive, write \(B'(k)=b/2\), \(F'(k)=\cot(a)D'(k)\), and \(H'(k)=B(k)\cot(a)D'(k)\), where primes here differentiate in \(k\). Suppose the speed and tangent-map guards \(R\pm\partial_\phi B>0\) and \(1\pm\partial_\phi\delta>0\) hold everywhere. Define
\[
 G(k)=R\sin a+F(k),\quad
 Z(k)=DR+B(k)R\sin a+H(k),
\]
\[
 V_j'(k)=\tfrac12 b\cos(j\delta),\qquad W_j(k)=R\sin(j\delta)+jV_j(k).
\]
Then there is a common regular \(C^2\) positively curved convex wall realizing these parameterized endpoint data for the orthogonal minor circular arcs of length \(L\) if and only if
\[
 \int_0^{2\pi}eG(k)\,d\phi=\int_0^{2\pi}eZ(k)\,d\phi=0,\qquad
 \int_0^{2\pi}\exp(ij\phi)W_j(k)\,d\phi=0\quad(j\ge2).
 \tag{1}
\]
“Carrying endpoint data” means the arcs join endpoints on the wall with the asserted tangent and length. It does not assert that the arcs are internally contained, proper, stable or minimizing. If the arcs are proper for each \(\phi\) in a connected interval, orthogonality and constant length do imply constant cap area on that interval. Primitive constants in (1) do not matter after the first condition. If \(k\) is \(2\pi/m\)-periodic for an integer \(m\ge2\), both vector equations hold automatically and only the scalar equations at \(j=m,2m,\ldots\) remain.

For a nonconstant \(2\pi/m\)-periodic pressure unimodal on the period circle (nondecreasing from one minimum to one maximum and nonincreasing back, allowing plateaus), the derivative \(W'_m\) must take both signs inside the realized pressure range. In particular no such pressure is possible for \(m=2,3\). Moreover, for each fixed \(m\ge2\) and compact pressure interval in \(0<kL<\pi\), there are no compatible nonconstant pure cosine waves \(k=c+\epsilon\cos(m(\phi-\phi_0))\) of sufficiently small amplitude whose ranges lie in that interval. More quantitatively, a compatible expansion
\[
 k=k_0+\epsilon(c_1+\cos m\phi)+\epsilon^2v(\phi)+o(\epsilon^2)
\]
uniformly in \(\phi\) requires a resonance \(W'_m(k_0)=0\); the cosine-\(2m\) coefficient of \(v\) is \(-W''_{2m}(k_0)/(4W'_{2m}(k_0))>0\) and the sine-\(2m\) coefficient is zero.

## Endpoint reconstruction and tests

Define the chord midpoint \(C\), up to a constant vector, by
\[
 C_\phi=R\sin a\,e+\cot(a)D_\phi N .
\]
Put \(p=C-De,\ q=C+De\). Directly \(D_k=-b\sin(a)/2\), \(D=R\cos a\). It follows that
\[
 p_\phi=(R+B_\phi)(\sin a\,e-\cos a\,N),\qquad
 q_\phi=(R-B_\phi)(\sin a\,e+\cos a\,N).
\]
The tangent angles are \(\phi-\delta,\phi+\delta\) and their oriented tangent vectors \(T,U\) have sum \(2\sin(a)e\). Thus \(q-p=(T+U)/k\); the circle centered at \(p+T/k=q-U/k\) has clockwise minor arc of turn \(2a\) joining them with orthogonal entry and exit, so its length is \(L\). Conversely, for a global regular equal-length positive-curvature family, using start arclength \(s\) the two-positive-wall endpoint identity is \(\kappa_p=f+\psi k_s\), \(q_s=1-bk_s\) in partner arclength. These follow by projecting the derivative of \(q=p+(T+U)/k\), \(U=\operatorname{Rot}(\pi-kL)T\), as in [3598]. The midpoint arclength variable \(t=(s+s_q)/2\) therefore satisfies \(\phi_t=f\), since \(\phi=\arg T+\delta\) and \(\psi=(L-fb)/2\); substituting the two wall velocities gives the displayed \(C_\phi\). This converse uses the stated positive orientation/diffeomorphism guards.

Closure of \(C\), equivalent to closure of both walls, is \(\int eG=0\) by integration by parts with \(N_\phi=-e\). The guards then make each wall a regular closed convex curve traversed once: its tangent turns strictly once, and for any fixed direction the projection along the corresponding normal has just one maximum and one minimum, so each supporting contact is unique and the curve is embedded. At equal tangent angle the two walls have the same derivative exactly when the arclength measures pushed to tangent angle are equal. Subtract the two pushforwards tested by \(\exp(ij\cdot)\), divide by \(-2\), and obtain the integrand
\[
 \exp(ij\phi)\,[iR\sin(j\delta)-B_\phi\cos(j\delta)].
\]
The second term is \(-\partial_\phi V_j(k)\) after factoring the exponential. Integration by parts gives \(i\int \exp(ij\phi)W_j(k)\,d\phi\). At \(j=0\) both lengths agree by periodicity of \(B\). At \(j=1\), \(W_1\) is constant by the derivative calculation below. Thus the scalar equations in (1), together with complex conjugates, are equivalent to equality of finite arclength measures by density of trigonometric polynomials. They give equality up to a translation. The signed difference of the arclength-centroid numerators (end wall minus start wall) is
\[
 2\int (DR\,e-C B_\phi)\,d\phi
 =2\int (DR\,e+B C_\phi)\,d\phi
 =2\int eZ(k)\,d\phi .
\]
The first equality after expansion is integration by parts on a closed \(C\); for the last one, \(B\cot(a)D_\phi N=H_\phi N\) and integrate by parts again. Equal centroid numerators give the zero translation because both walls have the same positive total arclength. Adding a constant to \(B\) changes the centroid condition by a multiple of the closure condition. This proves (1). For \(m\)-periodicity, integrating either vector under the shift \(2\pi/m\) rotates the result by \(2\pi/m\); the only invariant plane vector is zero. The same shift multiplies a scalar moment by \(\exp(2\pi ij/m)\), killing nonmultiples.

## Unimodality and the forced second harmonic

Differentiating gives \(f'=-k\psi\), \(\delta'=-L/2\), and
\[
 W'_j=(k\psi/f^2)\{\sin(j\delta)-j\tan\delta\cos(j\delta)\}.
 \tag{2}
\]
Here \(\psi=(a-\sin a\cos a)/(k\sin^2 a)>0\) and \(k/f=\tan\delta\). This verifies \(W'_1=0\). The brackets for \(j=2,3\) simplify to \(2\sin^3\delta/\cos\delta,\ 8\sin^3\delta\), respectively. In general, if \(W_m\) is monotone on the realized interval, it is strictly monotone there: it is real analytic and nonconstant since the bracket in (2) is not identically zero for \(m\ge2\) (its third-order expansion at \(\delta=0\) is \(m(m^2-1)\delta^3/3\)). The function \(h=\pm W_m(k)\) is then nonconstant unimodal, with the choice of sign making the composition increasing in \(k\). In the variable \(u=m\phi\) on one period, put a minimum at 0 and a maximum at \(x\in(0,2\pi)\). For every level strictly between minimum and maximum, the strict superlevel is an interval \((a_0,b_0)\) with \(0<a_0\le x\le b_0<2\pi\) up to endpoints. Its first Fourier integral is \(2\sin((b_0-a_0)/2)\exp(i(a_0+b_0)/2)\). All such nonzero vectors make an angle strictly less than \(\pi/2\) with the direction of \((x+\pi)/2\), because \(x<a_0+b_0<x+2\pi\). Integrating the level sets forces a nonzero first Fourier integral, contradicting the \(m\)-moment. If \(W'_m\) does not take both signs its integral function is monotone, so the sign change condition follows.

At a resonance \(W'_m(k_0)=0\) set \(x=\tan\delta\) and \(A=k\psi/f^2=L^2(a-\sin a\cos a)/(4a^2\cos^2a)\). Let \(B_j^*(\delta)\) denote the bracket in (2) (unrelated to the primitive \(B\)). The resonance gives \(\tan(m\delta)=mx\), with nonzero cosine. The double-angle formulas give
\[
 B^*_{2m}=\frac{2(mx)^3}{1+(mx)^2}>0,\qquad
 \frac{(B^*_{2m})_\delta}{B^*_{2m}}=x+\frac{4-1/m^2}{x}.
\]
In the second identity use \((B_j^*)_\delta=-j x^2\cos(j\delta)+j^2x\sin(j\delta)\). But
\[
 \frac{A_a}{A}=\frac{2\sin^2a}{a-\sin a\cos a}-\frac2a+\frac2x
 <x+\frac3x .
\]
After subtracting \(2/x\) and multiplying by \(a(a-\sin a\cos a)\sin a\cos a>0\), the positive difference is one quarter of \(U(2a)\), where \(U(t)=t^2+t\sin t\cos t-2\sin^2t\). Since \(U(0)=U'(0)=0\) and \(U''(t)=4\sin t(\sin t-t\cos t)>0\) for \(0<t<\pi\), the strict inequality follows. With \(\delta_a=-1\) and \(a_k=L/2>0\), this proves \(W'_{2m}(k_0)>0>W''_{2m}(k_0)\).

For a sequence of pure cosine pressures with amplitudes tending to zero in the compact pressure interval, rotate the phase and pass to a subsequence with means \(c\to k_0\). Dividing the \(m\)-moment by amplitude gives \(W'_m(k_0)=0\). In the \(2m\)-moment the constant and linear terms vanish exactly at each mean, and division by amplitude squared gives \(W''_{2m}(k_0)=0\), contradiction. For the uniform second-order expansion in the statement, the only contribution at \(2m\) from the square of \(c_1+\cos m\phi\) has cosine coefficient \(1/2\) and sine coefficient zero. The \(2m\)-moment thus gives \(W'_{2m}(k_0)v_{2m}^{\rm cos}+W''_{2m}(k_0)/4=0\) and \(v_{2m}^{\rm sin}=0\). Resulting harmonics are a necessary condition, not a proof that any nonround family exists or is excluded in all cases.

[3598]: [Stable pressure intervals and analytic shortest-cap continuation](https://github.com/blakestone-x/math/blob/60e93853bd193aecc5e3535d3971bf15c541fc36/Square-Partitions/stable-pressure-intervals-analytic-fences-3598/theorem.md). The classical linear resonance arises in [Gutkin's equal-angle chord problem](https://arxiv.org/abs/1012.2448); [magnetic Gutkin examples](https://arxiv.org/abs/2001.02119) use fixed field curvature. These are analogues, not the variable-pressure fixed-length system above. No numerical calculation, priority claim or conjecture resolution is asserted.
