# A sharp third-moment ratio for planar double bubbles

## Abstract

The two independent components of the centered third moment of the standard planar double-bubble potential have opposite signs for unequal areas. Their negative ratio is a strictly increasing function of the smaller area share, with sharp range
\[
       \left(3,\ 
       \frac{134400\pi^2+751680\sqrt3\,\pi+1712421}
            {89600\pi^2+108000\sqrt3\,\pi+69984}\right).
\]
Consequently a cubic form, evaluated in the axes of this figure and averaged against the centered potential, has either no zero, one simple zero, or is identically zero as the share varies. The proof combines an exact three-cap reduction, a separate calculation at equal radii, and a short outward-rounded interval certificate.

## 1. Definitions and result

A standard Euclidean double bubble has two exterior circles. Take \(x\) along the line of centers, increasing from the larger outer circle toward the smaller one, and \(z\) transverse. The potential density is the maximum of zero and the two downward quadratics \((R_i^2-|y-c_i|^2)/(2R_i)\) for outer radii \(R_i\), centers \(c_i\), and \(y=(x,z)\). Write \(\mathbb E\) for expectation after normalizing this density to mass one. Put
\[
   \bar x=\mathbb E x,\qquad
   T_x=\mathbb E(x-\bar x)^3,\qquad T_z=\mathbb E[(x-\bar x)z^2],
\]
where the line of centers has \(z=0\). The other third components are zero by reflection. Let \(p\) be the smaller area divided by the sum of the two areas. Areas here are Euclidean **chamber areas**, not the two masses of the potential.

**Theorem.** For \(0<p<1/2\), \(T_z<0<T_x\). The ratio
\[
                 \mathcal R(p)=-T_x/T_z
\]
is independent of scale and is smooth with strictly positive derivative. Its limiting values at 0 and \(1/2\) are respectively 3 and
\[
        R_*=\frac{134400\pi^2+751680\sqrt3\,\pi+1712421}
                    {89600\pi^2+108000\sqrt3\,\pi+69984},
        \qquad 4.623357647<R_*<4.623357648.                 \tag{1}
\]
At equal areas both third moments vanish. If the chambers are followed through equality with the directed axis from label one to label two, both moments have simple zeros in the area share of label two at fixed total area.

**Cubic consequence.** Let \(A\) be a fixed symmetric trilinear form and \(X,Z\) the unit axial and transverse directions. Write \(a_3=A[X,X,X]\) and \(b_3=A[X,Z,Z]\). The centered cubic average is
\[
        a_3 T_x+3b_3 T_z=T_z(3b_3-a_3\mathcal R(p)).          \tag{2}
\]
If both coefficients vanish this is identically zero. Otherwise there is exactly one zero on \(0<p<1/2\) if and only if
\[
                a_3\ne0,\qquad 3<3b_3/a_3<R_*.
\]
It is simple; in all other cases there is no zero. This is a statement about the cubic coefficient, not on its own an assertion about minimizers on a curved surface.

## 2. Shape and area parameter

By a similarity take the larger radius to 1 and the smaller to \(h\), with respective centers \(0,d\) on the axis. At a vertex the two outward radial directions have angle \(60^\circ\), by the \(120^\circ\) triple angles. Hence
\[
 \begin{gathered}
     d=\sqrt{1-h+h^2},\quad
     w_1=(1-x^2-z^2)/2,\quad
     w_2=(h^2-(x-d)^2-z^2)/(2h),\\
     w=\max(0,w_1,w_2).
 \end{gathered}
\]
The cells are the regions of strict dominance of their scores, as in [R, §4]. Equivalently these formulas can be taken as the definition of the planar score diagrams to which we apply the calculation. The unnormalized moments below are for \(w\,dx\,dz\). Scaling a diagram by \(c>0\) multiplies both normalized third moments by \(c^3\).

The area share of label two is a smooth function of \(h>0\) with positive derivative. Indeed
\[
  \partial_h w_2=\tfrac12+
       \frac{(x-d)^2+z^2}{2h^2}+\frac{x-d}{h}d'
               \ge\tfrac12(1-(d')^2)>0,
\]
since \(4d^2-(2h-1)^2=3\). The second chamber grows and the first shrinks. All bounding arcs depend smoothly on \(h\) locally, including when \(h=1\): the regular ties have nonzero gradient difference (of length one), the vertices are transverse intersections, and the support is locally uniformly bounded. For instance one may cover the boundary by finitely many charts using the defining score difference as a coordinate, or two independent differences at a vertex. In these coordinates the corresponding inequalities are fixed; a smooth partition of unity gives smooth dependence of areas and polynomial moment integrals. On a compact subarc of the second outer boundary the positive normal speed \(\partial_h w_2/|\nabla w_2|\) contributes strictly positive growth, so the derivative of the second area is positive. As \(h\to0\) that area is at most \(\pi h^2\), while the first area is at least \(\pi(1-h^2)\). At \(h=1\) the areas agree by reflection. Thus \(0<h<1\) corresponds precisely to \(0<p<1/2\); in particular the ordering of the radii used above agrees with the ordering of the areas. Existence of standard doubles at every positive area pair is classical [MN]; the strict monotonicity also fixes the shape within the displayed diagrams.

## 3. A three-cap reduction

Let the vertices be \((a,\pm Z_0)\), where
\[
 a=\frac{2-h}{2d},\qquad Z_0=\frac{\sqrt3\,h}{2d},\qquad
 a^2+Z_0^2=1.
\]
For \(0<h<1\), the difference \(w_3=w_2-w_1\) is a downward quadratic of the same form with radius \(h/(1-h)\) and center \(d/(1-h)\). The density \(w\) is obtained from the positive part of \(w_1\) on its full disk by the following corrections:

1. remove its right cap \(x\ge a\);
2. add the positive part of \(w_2\) on its right cap \(x\ge a\);
3. add the positive part of \(w_3\) on its left cap \(x\le a\).

To verify the description, write \(A_0=1-x^2,\ B_0=h^2-(x-d)^2\). Then
\(B_0-A_0=2d(x-a)\), and \(w_3>0\) precisely when \(z^2<(B_0-hA_0)/(1-h)\). To the right this last threshold is at least \(B_0\ge A_0\), so \(w=(w_2)_+\). To the left it is at most \(B_0\le A_0\), so the added weight is exactly \((w_3)_+\).

Write \(\theta=\arccos a\in(0,\pi/3)\). The half-angles of these caps, measured at their circle centers from the direction of the cap tip, are
\[
                \theta,\quad \pi/3+\theta,\quad \pi/3-\theta .
\]
Indeed the other cosines are \((1-2h)/(2d)\) and \((1+h)/(2d)\). Use the increasing coordinate \(s=\sqrt3\tan(\theta/2)\), ranging from 0 to 1. Then
\[
 h=\frac{4s}{3+2s-s^2},\quad a=\frac{3-s^2}{3+s^2},\quad
 Z_0=\frac{2\sqrt3\,s}{3+s^2},\qquad
 t_1=\frac{s}{\sqrt3},\quad
 t_2=\frac{\sqrt3(1+s)}{3-s},\quad
 t_3=\frac{\sqrt3(1-s)}{3+s},                              \tag{3}
\]
where \(t_i\) is the tangent of half the corresponding half-angle. The displayed \(h(s)\) has positive derivative, including at the endpoints.

For nonnegative integers \(k,l\) put
\[
 A_{kl}(t)=\frac{4t^{k+2}}{(1+t^2)(2l+1)(2l+3)}
     \int_0^1 u^k(1-u)^{l+3/2}(1+t^2u)^{l+3/2}\,du .         \tag{4}
\]
The moment of \((x-a)^k z^{2l}\) on a cap, with its paraboloid weight, equals
\[
            (\pm1)^k Z_0^{3+k+2l} A_{kl}(t),
\]
using plus for right and minus for left. In fact the longitudinal coordinate is \(x=a\pm Z_0tu\), \(0\le u\le1\), the circle radius is \(Z_0(1+t^2)/(2t)\), and the squared transverse half-width is \(Z_0^2(1-u)(1+t^2u)\). Integrating the quadratic density times \(z^{2l}\) in the transverse direction gives (4). This includes a cap larger than a semicircle.

Set
\[
 \begin{aligned}
  D_{kl}&=A_{kl}(t_2)-A_{kl}(t_1)+(-1)^k A_{kl}(t_3),\\
  U_k&=\sum_{j=0}^k {k\choose j}a^{k-j} Z_0^j D_{j0}
                    \quad(0\le k\le3),\qquad
  V_1=aD_{01}+Z_0 D_{11}.
 \end{aligned}
\]
Write \(M_{kl}=\int x^k z^{2l} w\,dx\,dz,\ M=M_{00}\). By translating the cap moments and including the full first disk,
\[
 \begin{array}{ll}
 M=\pi/4+Z_0^3 U_0,&M_{10}=Z_0^3 U_1,\quad M_{30}=Z_0^3 U_3,\\
 M_{20}=\pi/24+Z_0^3 U_2,&M_{01}=\pi/24+Z_0^5 D_{01},
                    \quad M_{11}=Z_0^5 V_1.
 \end{array}                                                   \tag{5}
\]
Now define
\[
 \begin{aligned}
      N&=U_3 M^2-3U_1 M_{20}M+2Z_0^6 U_1^3,\\
      D&=U_1 M_{01}M-Z_0^2 V_1 M^2,\qquad
      W=N'D-ND',
 \end{aligned}                                                  \tag{6}
\]
with prime denoting \(s\)-derivative. Then
\[
       T_x=Z_0^3N/M^3,\qquad T_z=-Z_0^3 D/M^3,\qquad
       \mathcal R=N/D\quad(D\ne0).
\]
In particular (6) avoids dividing small differences by \(Z_0^3\).

## 4. Exact endpoint facts

All quantities in (3)–(6) extend smoothly to the closed interval, by (4). At \(s=0\), \(D_{10}=0\) because \(t_1=0\) and \(t_2=t_3\). Also \(D_{00}>0,\ a=1,\ a'=0,\ Z_0=0\). Thus \(U_1=U_3=D_{00}\) and \(U_1'=U_3'\) there. The first derivatives of \(M,M_{20},M_{01}\) vanish by (5), so
\[
              D(0)>0,\quad N(0)=3D(0),\quad W(0)=0.           \tag{7}
\]

At \(s=1\) one has \(N=D=0\) by reflection. The nonzero first derivative of the denominator at this endpoint can be checked separately from the interval argument. Use radii \(1+v,1-v\) and centers
\(-\sqrt{1+3v^2}/2,\sqrt{1+3v^2}/2\). This changes only the scale and origin for \(h=(1-v)/(1+v)\). In this paragraph denote the raw moments in these coordinates by \(m_{kl}\), their mass by \(m\), and derivatives in \(v\) by a dot, all evaluated at \(v=0\). Direct integration gives
\[
\begin{array}{ll}
 m=\pi/3+3\sqrt3/16,& m_{20}=5\pi/36+39\sqrt3/320,\qquad
                         m_{01}=\pi/18+3\sqrt3/80,\\
 \dot m_{10}=-\pi/2-93\sqrt3/160,&
 \dot m_{30}=-13\pi/24-2259\sqrt3/4480,\qquad
 \dot m_{11}=-5\pi/36-159\sqrt3/1120.
\end{array}                                                     \tag{8}
\]
Here are details for reproducing all six evaluations. On the right circular piece put \(u=x-1/2\). Its range is \(-1/2<u<1\) and \(z^2<1-u^2\). For the even \(k\) moments in (8) integrate \((u+1/2)^k z^{2l}(1-u^2-z^2)\) over this piece. For the odd \(k\) derivatives integrate \(-(u+1/2)^k z^{2l}(1+u^2+z^2)\) instead: the centers have zero derivative and the derivative of the maximum is that of the active quadratic almost everywhere, with bounded difference quotient on a fixed compact support. In both cases the left piece is included by reflection. After integrating out \(z\), the weights in \(u\) multiplying \((u+1/2)^k\) are respectively
\[
 \frac{4(1-u^2)^{l+3/2}}{(2l+1)(2l+3)},\qquad
 \frac{4(1-u^2)^{l+3/2}}{(2l+1)(2l+3)}
                -\frac{4(1-u^2)^{l+1/2}}{2l+1}.
\]
For \(B_{jl}=\int_{-1/2}^1 u^j(1-u^2)^{l+1/2}\,du\) use
\[
\begin{aligned}
 B_{00}&=\pi/3+\sqrt3/8,\qquad B_{1l}=(3/4)^{l+3/2}/(2l+3),\\
 (2l+4) B_{0,l+1}&=(2l+3) B_{0l}+\tfrac12(3/4)^{l+3/2},\\
 B_{j+2,l}&=B_{jl}-B_{j,l+1}.
\end{aligned}
\]
The middle identity follows by integrating the derivative of \(u(1-u^2)^{l+3/2}\).

At zero the axial mean is zero. Using (8),
\[
 \left.\frac{dT_z}{dv}\right|_{v=0}
        =\frac{\dot m_{11}m-\dot m_{10}m_{01}}{m^2}<0,\qquad
 -\frac{\dot m_{30}m-3\dot m_{10}m_{20}}
         {\dot m_{11}m-\dot m_{10}m_{01}}=R_* .
\]
For example the denominator of the ratio before the leading minus is
\(-336(89600\pi^2+108000\sqrt3\,\pi+69984)/40320^2\). Therefore both moments have simple zeros, also under any smooth positive rescaling, and \(D'(1)<0\). Their quotient extends smoothly across equality by the smooth dependence in §2. Replacing \(v\) by \(-v\) reflects both third moments, so their quotient is even in \(v\). Its first derivative in \(s\) vanishes at 1. Since \(W=D^2(N/D)'\), this proves the exact vanishings
\[
                       W(1)=W'(1)=W''(1)=0 .                   \tag{9}
\]
In particular the endpoint logic does not assume a sign for a rounded difference of two equal quantities.

## 5. Sign certificate

The accompanying file `verify.js` proves
\[
                     D>0,\quad W>0\qquad (0<s<1)              \tag{10}
\]
by subdivision with rational interval enclosures. This yields \(\mathcal R'=W/D^2>0\) in the \(s\) coordinate. Together with (7)–(9), the positive derivative of \(p(s)\) and the moment identities, this proves the theorem.

### Reduction to rational expressions with bounded remainders

For each of the six index pairs in (5), put \(\eta=l+3/2,\ \rho=t^2/(1+t^2)\). Equations (3) give \(0\le\rho\le3/4\). The integral in (4) equals
\[
    (1+t^2)^\eta\sum_{m=0}^\infty c_m\rho^m,\qquad
    c_m=(-1)^m{\eta\choose m}\mathrm B(\eta+m+1,k+1),
\]
where \(\mathrm B\) denotes the Euler beta integral. This follows by expanding \((1-\rho(1-u))^\eta\), uniformly convergently with four derivatives. In particular
\[
 c_0=\frac{k!}{\prod_{j=0}^k(\eta+1+j)},\qquad
 c_{m+1}=c_m\frac{(m-\eta)(\eta+m+1)}{(m+1)(\eta+m+k+2)}.
\]
For \(m\ge3\), \(|c_m|\le1\): the beta integral is at most one, and the absolute binomial coefficient at \(3\) is below one for both values of \(\eta\) and decreases thereafter. With truncation through \(M_0=176\), the absolute remainder in derivative order \(j\) **divided by \(j!\)**, \(0\le j\le4\), is bounded by
\[
  {M_0+1\choose j}(3/4)^{M_0+1-j}
       \frac{4(M_0+2-j)}{M_0+2-4j}.
\]
This is the geometric-series bound using the largest ratio of consecutive majorants. The checker evaluates the polynomial and these normalized derivatives by Horner's rule, adds the two-sided remainders, then composes with the jet of \(\rho(s)\). The prefactor from (4) includes \((1+t^2)^{\eta-1}\).

### Enclosures and exhaustive coverage

The arithmetic uses integer endpoints divided by \(2^{82}\), rounding outwards after multiplication and reciprocation. Square roots are enclosed by integer square roots of rescaled endpoints, with the upper endpoint raised by one integer unit. Machin's identity \(\pi=16\arctan(1/5)-4\arctan(1/239)\) uses the first 24 terms and the next alternating bound. No trigonometric or floating-point library estimates enter the check.

A jet on a whole interval encloses the value and derivatives divided by factorials at every point in the interval. Products use convolution; reciprocal and square-root jets follow by solving the product identities order by order, dividing only by positive quantities. Thus (3)–(6) give \(N,D\) through order four and \(W\) through order three. The checker begins with \([0,1]\) and uses only exact bisections. A terminal box must satisfy one of the following tests:

* At the left endpoint, \(D>0\) and \(W'>0\) throughout the box. Use (7).
* At the right endpoint, \(D'<0\) and \(W'''<0\) throughout the box. Use \(D(1)=0\) and (9), integrating back from 1.
* In the interior, Taylor-expand \(W\) at the midpoint through order two and \(D\) through order three, bounding the next normalized derivative on the entire box. Both resulting interval lower endpoints must be positive.

Both children are required whenever a test fails; reaching excessive depth aborts with an error. The successful run includes both endpoint tests, checks total coverage, checks \(D'(1)<0\) and independently encloses the ratio of derivatives and the closed form (1). The analytic identities (7) and (9) are used, not inferred computationally.

Run `node verify.js` with a JavaScript engine supporting BigInt. The file has SHA-256 `8e6a85411b393affc018824f7746b57bad0150ada1b6860aafa7ed3c56fcc418`. Expected output:

```text
PASS: D,W>0 on (0,1); 4.623357647<R*<4.623357648.
left endpoint boxes: 1 right endpoint boxes: 1 interior boxes: 78 maximum depth: 19
```

## References and scope

* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md), §4, equation (5) for the score convention.
* [MN] E. Milman and J. Neeman, [The Structure of Isoperimetric Bubbles on Euclidean Space and the Sphere](https://arxiv.org/pdf/2205.09102), Theorem 1.13 with three labels including the exterior.

The sign computation concerns the specified quadratic potential, not the uniform density on the union of the two cells. The literature screen of December 17, 2026 covered standard double bubbles, quadratic diagrams, third moments and curvature selection. No historical priority, formal proof or external peer review is claimed.
