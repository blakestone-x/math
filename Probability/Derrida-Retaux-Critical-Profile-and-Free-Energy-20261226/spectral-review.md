# Spectral formula and finite-distance blowup audit

26 December 2026. I checked the 203-line spectral.tex, including the
corresponding stablewindow.tex assumptions and continuation argument,
and the finite-distance blowup extension in the 130-line blowup.tex.
I found no blocking gap. I reconstructed the off-diagonal wave identity
and the blowup shape at distances of order \(T-t\) before seeing the
stronger fixed-distance proof. I suggested the subsequent extension to
all spatial distances with a fitted exponential rate. Consequently this
report does not constitute independent review of that last extension.

## Operator and wave equation

The normalization matters at three different steps.

1. The mild equation gives \(V_t=V_z+(V*V)/2\) in the interior.
   For \(A(x,z)=V(u+x,z/2)/4\),
   \(A*A=(V*V)(u+x,z/2)/8\), giving \(A_x=2 A_z+A*A\).
   The causal extension across zero contributes
   \(-2 A(x,0)\delta_0\) on the right. The sign is required since
   the zero extension adds \(A(x,0)\delta_0\) to \(A_z\).
2. With \(B_x=\int_0^x A(v,\cdot)\,dv\), the causal convolution
   exponential \(I+h_x\) has derivative \(-A(x,\cdot)*(I+h_x)\)
   on every compact spatial and time rectangle. The factorial bound
   follows by bounding \(B_x\) on the rectangle and integrating over
   simplices. Convolution against a smooth causal test makes all time
   derivatives continuous. Differentiating
   \(U_x=-U_t-A*U\) once more gives
   \(U_{xx}=U_{tt}+2 A(x,0)U\). The distributional step only uses
   smoothness in the convolution variable and one continuous derivative
   in \(x\), available from the first equation. Its continuous right
   side gives the classical second derivative in \(x\).
3. Integration by parts in \(x\) in the wave inner product cancels
   the same potential at both times. At \(x=l\) the first wave and its
   spatial derivative both vanish for \(0\le t\le l\). At \(x=0\)
   the sign gives \(+(f'(t)+A_0*f(t))f(s)\) and its antisymmetric
   counterpart. Cauchy data vanish since the first wave is zero near
   \(t=0\). D'Alembert integration yields half the integral on the
   backward triangle. Integrating the derivative terms gives
   \(\int f^2\), as is also seen when \(A=0\).
   In the other terms the lag is between \(|v-w|\) and \(2l-v-w\)
   after cancellation. Replacing \(v,w\) by \(l-x,l-y\) and dividing
   the lag by two gives the coefficient \(1/4\) and endpoints
   \(|x-y|/2,(x+y)/2\).

The resulting \(G_l\) is the identity plus an upper triangular integral
operator with bounded kernel. Its iterates satisfy the simplex bound
in both row and column integrals, giving a bounded inverse on \(L^2\).
Thus \(I-K_{u,l}\) is bounded below by a strictly positive multiple of
the identity. Since the symmetric kernel is pointwise nonnegative,
\(|\langle g,Kg\rangle|\le\langle |g|,K|g|\rangle\). This step controls
the negative spectrum as well. No assertion that \(K\) is positive
semidefinite is needed.

## Converse and continuation

At fixed \(u\) the kernel is Lipschitz on bounded rectangles by
continuity and boundedness of \(V(u,\cdot)\) there. If the norm at
\(L=T-u\) were below one, all shorter compressions would have uniformly
bounded resolvents. Expanding the inverses in a norm-convergent series,
and taking the first intermediate coordinate in \((l,b]\), gives
\[
 Z_b(x,y)-Z_l(x,y)=\int_l^b Z_l(x,z)Z_b(z,y)\,dz .
\]
The series for the continuous kernels are uniformly bounded by the
operator norm estimate applied to the endpoint sections of \(K\).
This gives a uniform Lipschitz constant for the resolvents in length.

The continuous off-diagonal kernel in \(I-G_l^*G_l\) for \(x<y\)
is \(-h_x(y-x)-\int_0^x h_z(x-z)h_z(y-z)\,dz\).
Continuity of \(K\) fixes the diagonal by a one-sided limit, avoiding
a spurious factor two. With \(w(x)=h_x(l-x)\) one has
\(K(\cdot,l)=-G_l^*w\). Thus the quadratic term in \(Z_l(l,l)\)
is exactly \(\|w\|^2\) and the sum is
\(-h_l(0)=\int_0^l V(u+x,0)\,dx/4\). The Lipschitz result therefore
bounds \(V(u+l,0)\) up to \(l=L\). The continuation argument in
stablewindow.tex, lines 265–303 of the 431-line version, rules this out.
In particular a bounded boundary value bounds an initial strip of width
\(T-t_0\) by transport positivity. Continuity permits a slightly wider
strip. A contraction over time a little greater than \(T-t_0\) works
there because the product of time, width and the uniform bound tends
to zero. Width enlargement uses the smaller argument in the convolution
as a known coefficient on the preceding cone. This confirms that the
criterion uses local finiteness, irrespective of the total mass after
restart. Norm monotonicity under compression completes the equivalence.

## Spectral limit

For the unitary sine transform, odd extension turns the multiplier
\(\sin(2kx)/(2k)\) into convolution with
\(\mathbf1_{[-2x,2x]}/4\). On the half-line its kernel is the difference
of the indicators at the absolute difference and sum. Integrating against
\(V(u,x)\,dx\) recovers exactly \(K_{u,l}\) since
\(\int x V(u,x)\,dx<\infty\) at small positive times.

The transform \(F(s)\) of \(V_r\) satisfies
\(H_*(k)=1-\operatorname{Im} F(-2ik)/(2k)\) for \(k>0\).
The identity multiplied by \(K_\nu(s/2)\) extends analytically through
the right half-plane and continuously to the imaginary point at issue.
Writing \(K_\nu(-ik)\) as a constant times \(J_\nu(k)+iY_\nu(k)\)
and using the Wronskian gives
\[
 H_*(k)=\frac{2}{\pi k(J_\nu(k)^2+Y_\nu(k)^2)}.
\]
The Wronskian also precludes a zero denominator. Since
\(Y_\nu(k)\sim-\Gamma(\nu)(2/k)^\nu/\pi\), the leading term is
\(\pi 2^{-r}k^r/\Gamma(\nu)^2\), valid also at \(\nu=1\).
At infinity \(H_*\to1\) by integrability. The entrance estimates
bound the difference with \(H_*(uk)\) by \(O(u^r)\) globally. In the
difference, replacing the sinc factor by one costs
\(O(k^\delta u^{r+\delta})\) by the weighted absolute moment.
The signed first moment supplies the negative sign of \(-\lambda\).

The rescaled quadratic form is bounded below by a constant times the
integral against \(\min(k^r,u^{-r})\), minus a constant times squared
norm. Finite-energy tests give a uniform upper bound on its infimum.
Along near-minimizers the squared frequency tail above \(M\) is
\(O(M^{-r})\) once \(u<1/M\). The restricted sine transform is
Hilbert–Schmidt on bounded frequency and spatial intervals, so weak
extraction and this tail estimate preserve unit norm. Adding a common
constant to the multipliers gives nonnegativity, allowing a liminf pass
first on compact intervals and then on the entire half-line. Scaling by
\(l\) gives \(l^{-r}\Lambda_r\). The signs on either side of the unique
zero and the operator criterion give the asserted \(T_\lambda\).
For \(r=2\) the odd extension forces the zero trace at zero and compact
support forces the other endpoint trace. The ordinary Dirichlet quotient
is \(\pi^2\) and \(d_2=1\).

## Off-diagonal identity and blowup

An independent route to the off-diagonal identity uses a second wave
from a test function supported in \((0,l+D)\) evaluated at time \(l+D\).
D'Alembert integration for \(W(l,l+D)\) uses
\(D+t<s<2l+D-t\). Transforming inputs by \(v=l-x,\ w=l+D-y\)
returns the same kernel on \(x\le l,\ y\le l+D\).
Taking the second reflected test supported on \(y>l\) gives
\(K(\cdot,y)=-G_l^*h_\cdot(y-\cdot)\). This is equivalent by time
translation to the proof with an earlier second wave. Resolvent
substitution gives \(Q(l,v)=-h_l(v)\) for every \(v\ge0\);
differentiation at fixed \(v\) gives \(A=\partial_l Q+Q*A\).

At the terminal length the positive compact kernel has simple top
eigenvalue one by strict positivity away from zero. Hilbert–Schmidt
convergence gives a uniform inverse bound on the complement of the
top eigenspace. The map \(x\mapsto K(x,\cdot)\) has a continuous
derivative into \(L^2\) by dominated convergence off its moving diagonal.
The derivative along \((1,1)\) of the kernel itself is continuous even
on the diagonal, since the absolute difference stays constant.
Consequently the bounded remainder in the resolvent expansion has the
claimed Lipschitz bound and bounded simultaneous derivative. Taking
the length derivative at fixed endpoints gives the endpoint product by
the resolvent identity. Thus the diagonal \(P=Q(l,0)\) satisfies
\(P'=P^2+2bP+o(P)\). Integrating \(1/P\) from \(l\) to \(T-u\) gives
\(P=d^{-1}-b+o(1)\), \(d=T-u-l\). The sign of the second term cancels
the linear error in the approximate exponential renewal kernel.
On any bounded interval the resulting kernel error has \(L^1\) norm
\(o(d)\), sufficient since the reference inverse is
\(f\mapsto f+P\int_0^\cdot f\). Absorption yields the claimed uniform
finite-distance relative equivalent. The direct diagonal and
off-diagonal calculation I derived independently gives the same leading
profile \(4e^{2z}\) at points \(y=dz\).

## Additional extension to all spatial distances

I checked the integration of the extension I suggested into the 180-line
blowup.tex draft. This is a contribution check. Under the bounded,
integrable restart assumption the kernel \(K\) is globally bounded and
Lipschitz, which gives the same uniform bounds for the normalized
eigenfunction extensions and the remainder. At large \(P\), the integral
of \(e^{-(P+c)v}Q(l,v)\) is \(1+(b-c+o(1))/P\) by the compact first-order
expansion and the global bounds. Strict positivity of the resolvent
kernel yields a unique positive rate \(\beta=P+b+o(1)\) with integral
one. This removes the nonzero mean of the kernel error in comparing to
the exponential density of rate \(P\). The exponential bound in the
rescaled variable gives zeroth and first absolute moments of that error
of orders \(o(d)\) and \(o(d^2)\), respectively. Its primitive can now
be integrated from infinity, so multiplication of that primitive by
\(P\) still costs \(o(1)\) in \(L^1\). The reference inverse on each
finite interval therefore admits absorption with constants uniform
over all lengths. The result extends to the whole half-line, and
the two-sided relative bounds then force \(2\beta\) to be the Laplace
abscissa. A new reader should independently check this extension before
relying on it.
