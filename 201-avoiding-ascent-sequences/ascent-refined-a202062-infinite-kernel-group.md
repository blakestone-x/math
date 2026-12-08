# The strict-ascent refinement of A202062 has an infinite kernel group

For the length enumerator of 201-avoiding ascent sequences, the two on-curve kernel flips have order-seven product, as in the [pinned order-seven calculation](https://github.com/blakestone-x/math/blob/6054e2ed4039ce4bc1376d655ef3b24a0730081c/201-avoiding-ascent-sequences/kernel-group-and-decoupling.md). **When the counting series is refined by the number of strict ascents, the two flips instead have an infinite-order product over the generic two-parameter field \(\mathbb Q(z,q)\).** Thus the finite order-seven averaging cannot be repeated unchanged for the bivariate refinement. This says nothing by itself about algebraicity or D-finiteness of the bivariate counting series.

## 1. Exact refinement of the counting kernel

Use the [proved generating tree](https://github.com/blakestone-x/math/blob/6054e2ed4039ce4bc1376d655ef3b24a0730081c/201-avoiding-ascent-sequences/README.md). After a nonempty avoiding prefix, let \(M\) be its maximum, \(A\) the number of strict ascents, \(a\) the number of allowed letters below \(M\), and \(s=A+1-M\). The remaining state bit says whether the last letter equals \(M\). Let \(x,y\) mark \(a,s\), \(z\) the length, and \(q\) the number of strict ascents. Write \(L,H\) for the low and high last-letter state series and \(F=L+H\). The desired bivariate series is \(1+F(1,1)\).

The seed \(0\) contributes \(zy\) to \(H\), since it has no ascent and state \((0,1,\text{high})\). An allowed letter below \(M\) does not create a strict ascent: if the last letter is high this is immediate, while if the last letter is \(b<M\), no allowed letter lies strictly between \(b\) and \(M\), because an earlier \(M\) and last letter \(b\) would then form a 201 with the new letter. Thus low children carry weight \(z\) and labels \((i,s,\text{low})\) for \(1\le i\le a\). An appended \(M\) creates a strict ascent exactly from a low state, then \(s\) increments by 1 and the label becomes high; it gives \(qzyL\) and \(zH\) for its two cases. Every letter \(M+j\), \(1\le j\le s\), creates one strict ascent and yields labels \((a+j,s+1-j,\text{high})\). Hence the exact polynomial-coefficient identities are
\[
 L=\frac{zx}{1-x}\bigl(F(1,y)-F(x,y)\bigr),\qquad
 H=zy+zH+qzyL+\frac{qzxy}{y-x}\bigl(F(x,y)-F(x,x)\bigr).
\]
The apparent denominators are finite geometric sums on each tree coefficient. Put \(t=1-z\). Multiplying the eliminated equation by \((1-x)(y-x)\) gives
\[
\begin{aligned}
 K_q F(x,y) &=zy(1-x)(y-x)+(t+qzy)zx(y-x)F(1,y)
             -qzxy(1-x)F(x,x),\\
 K_q(x,y)&=qz^2xy^2+(1-tx)(t-qzx)y-tx(1-tx).
\end{aligned}
\]
This recovers the ordinary counting kernel exactly at \(q=1\).

## 2. Smooth genus-one model and translation point

Let \(\mathcal X\) exchange the two \(x\)-roots at fixed \(y\), and \(\mathcal Y\) exchange the \(y\)-roots at fixed \(x\). In the generic function field the Vieta formulas for the coordinates that change are \(x'=y/(x(t+qzy))\) and \(y'=-t(1-tx)/(qz^2y)\). These are rational formulas on the normalized kernel curve; near exceptional fibers we instead use its projective points.

Define \(c=4qz^2/t\), \(d=1-tx\), and
\[
 U=\frac{c}{d},\qquad V=\frac{c(2qz^2xy+d(t-qzx))}{d^2}.
\]
Completing the square in \(K_q=0\) yields
\[
 V^2=U(U-c)^2+\frac{((t^2-qz)U+cqz)^2}{t^2}.
\]
To check, the squared numerator before scaling is \(d^2(t-qzx)^2+4qz^2t x^2d\), and \(x=(U-c)/(tU)\). The displayed formulas recover \(x\) rationally and recover \(y\) by solving the linear equation for \(V\). The specialized discriminant below is nonzero, so the generic short cubic is nonsingular and the kernel function field has this genus-one model.

Choose the elliptic origin at \((x,y)=(1/t,0)\), the point at infinity on the Weierstrass model. It is fixed by \(\mathcal Y\): at \(x=1/t\), the only \(y\)-root is the double root zero. Indeed \(K_x(1/t,0)=t\ne0\), and \(U\) has its pole there. On an elliptic curve the sum of the two points in a degree-two fiber is constant in the group law, since its fiber divisors are linearly equivalent. Thus \(\mathcal Y\) acts by negation (its fixed origin gives constant sum zero); \(\mathcal X\) acts by negation followed by a translation. The product \(\mathcal Y\mathcal X\) is a translation by the image of the origin. At \(y=0\) the two roots are \(x=1/t,0\), and at \(x=0\) the two projective \(y\)-roots are \(0,\infty\). The composite therefore sends the origin to \((0,\infty)\). To determine its sign in the Weierstrass chart, at \(x=0,Y_0=1/y=0\) the reciprocal kernel equation is \(qz^2x+d(t-qzx)Y_0-txdY_0^2=0\), which gives \(xy\to-t/(qz^2)\). Hence the translation point is \((U,V)=(c,-ct)\). The sign is immaterial for torsion but is fixed here by composing in the indicated order.

## 3. Exact nontorsion specialization

Set \(z=1/3,q=2,t=2/3\), so \(c=4/3\). In the specialized Weierstrass equation the squared linear term becomes \((U-4)^2/9\). Set \(X=9U,Y=27V\). The equation and point are
\[
 Y^2=X^3-23X^2+72X+1296,\qquad Q=(12,-24).
\]
The cubic discriminant is \(-19657728\ne0\). Independently, its reduction modulo 5 is \((X+1)(X^2+X+1)\), squarefree. Using the usual tangent formula for the displayed monic cubic,
\[
 2Q=(0,36),\qquad 4Q=(24,-60),\qquad
 8Q=(216/25,-3636/125).
\]
Transform to the short integral equation \(v^2=u^3-8451u+690174\) by \(u=9X-69,v=27Y\). The point \(8Q\) has \(u=219/25\), not an integer. Nagell–Lutz's integrality conclusion for a rational torsion point on a nonsingular integral short Weierstrass equation therefore proves that \(8Q\), and hence \(Q\), is nontorsion. The companion \(\texttt{python verify_ascent_refined_a202062_nontorsion.py}\) checks the specialized coefficients, discriminant, all three exact doublings, and short-model coordinates using only Python's standard-library rational arithmetic.

Finally one can restrict the parameter plane to the integral open locus where \(qzt\) and the generic cubic discriminant are nonzero. There the Weierstrass model is a smooth elliptic curve over the base with the point \((c,-ct)\) a section. If a fixed positive integer annihilated the generic point, its multiple as a section would coincide with the zero section everywhere on that open locus, since the elliptic curve is separated and the sections agree at the dense generic point. Our specialization lies in that locus and is nontorsion, a contradiction. Thus the refined generic translation really has infinite order, not merely a specialized orbit taking more than seven steps.
