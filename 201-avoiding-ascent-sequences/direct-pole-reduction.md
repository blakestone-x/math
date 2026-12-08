# A202062: direct algebraic normalization of the counting invariant

The classical manuscript uses a local root exchange to show that the regular part of \(J-aD\) has zero linear term at \(x=1\). The counting tree gives a simpler proof of this cancellation, and also exposes simultaneous cancellation of the other two catalytic denominators. This is a companion, not a new claim that the full counting-to-scalar proof is Lean formalized.

Write \(t=1-z\), \(c=4z^2/t\), \(d=1-tx\), \(u=x-1\), \(a=-c\), and \(B(x)=F(x,x)\). Let \(H=J-aD\), \(b=H(1)\), and \(L=D(H-b)\). The existing expression for \(D\) gives
\[
ztu^2D=ztu^2d B-z t^2u^2x^2+t u^2x+(t^2+t-1)u-z+t^2u^2.
\]
In the actual counting tree, \(B(0)=0\) and \(t B'(0)=z\): every label has \(s\ge1\), and exactly one label at each nonempty length has \(a=0\), namely \((0,1,1)\) from the all-zero word. Thus \(B=xz/t+x^2V\), coefficientwise in \(z\), with polynomial coefficients in \(x\) for \(V\). Substituting into the displayed numerator yields the factorization
\[
ztu^2D=x^2d\,R_D,\qquad R_D=ztu^2V+zx-1-z.
\]

The verified rational decomposition is
\[
H=cdB-4z^2x+\frac{4z}{t}+\frac{c}{d}
    -\frac{4(z^2-z+1)}{tx}+\frac4{x^2}.
\]
It has no pole at \(x=1\) for fixed \(z\ne0\), and \(tb=4z^3B(1)-4z^2t+4z(1+t)\). Its derivative there is
\[
H'(1)=cz\left(B'(1)-\frac{tB(1)}z+1\right).
\]
A label \((a,s,h)\) has exactly \(a+s+1\) children, while its exponent in \(B(x)\) is \(a+s\). Consequently the sum of the diagonal exponents at a fixed nonempty length is the next length count minus the current one. Equivalently,
\[
z(B'(1)+1)=tB(1).
\]
This is exact and makes \(H'(1)=0\) directly, without specializing a formal \(x\)-swap to the local \(x=1\) coordinate.

Write the genuine Taylor form \(B=B(1)+uB'(1)+u^2W\). The numerator \(N_H=tx^2d(H-b)\) is polynomial in \(x\) with formal \(z\)-series coefficients. Its constant and linear terms in \(u\) vanish: the first because of the formula for \(b\), the second because its coefficient is \(4z^3(z(B'(1)+1)-tB(1))\). The explicit polynomial quotient \(R_H=N_H/u^2\) is checked in the companion files; both \(V\) and \(W\) themselves have rational-polynomial coefficients at each \(z\)-degree. The two factorizations now give the clean normalization
\[
zt^2 L=R_D R_H.
\]
All apparent \(x\)-denominators are gone, and \(t\) is a unit of the formal series ring. Thus as a classical formal expression \(L\) has polynomial coefficients in \(x\) and at most a fixed Laurent shift in \(z\). The existing two-root invariance can then be used for constancy in \(x\).

[The exact checker](verify_direct_pole_reduction.py) checks the exact rational expansions and finite algebra. Lean independently checks the two actual counting jets (`CountingPoleAtZero.lean`, `CountingBoundaryAtOne.lean`), their interpretation as Taylor expansions of the same polynomial-coefficient generating series with polynomial remainders (`BoundaryJetIntegration.lean`), and the cleared numerator and double-zero factorizations (`PoleReduction.lean`). This does not yet identify the normalized expression with the invariant of the two actual Hensel roots in Lean, or prove the critical-value/scalar-branch link there.


For replay, first build the dependencies as in [the prior Lean notes](formal-pole-normalization.md), saving their .olean files. Then compile CountingPoleAtZero, MovingPoleDivision, CountingBoundaryAtOne, PoleReduction, and BoundaryJetIntegration. All three new modules and the separate `python3 verify_direct_pole_reduction.py` check replayed independently.
