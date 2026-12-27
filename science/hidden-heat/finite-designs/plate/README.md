# One insert in a uniform plate raises its peak at every contrast

**Research draft · 27 December 2026.** This is an explicit continuum example with only two materials, one connected insert, and the entire perimeter cooled. It provides a second route to the sign reversal independently of the ball estimates and the rectangular certificate.
[Geometry and insert](Insert.pdf) · [Plot source](figure.py)


## 1. Geometry and result

Let $\mathbb D$ be the unit disk in the complex plane. Use

$$
 s=3/4,\qquad a=11/20,\qquad q=1/2,\qquad
 F(z)=\frac{z}{1-s z^2},\qquad Z(w)=\frac{w-a}{1-a w}.
$$

The plate is $\Omega=F(\mathbb D)$. The insert is $D=F(Z(q\mathbb D))$. Both boundaries are analytic simple closed curves. Indeed $Z$ is a disk automorphism and equality of two values of $F$ forces $(z_1-z_2)(1+s z_1z_2)=0$. Its derivative is nonzero on the closed disk. The insert lies strictly inside the left lobe. The diameter circle in the $z$ plane has real endpoints $(-q-a)/(1+aq)$ and $(q-a)/(1-aq)$, both negative, and $\Re F(z)$ has the sign of $\Re z$.

Start with conductivity one. Change only $D$ to a larger constant $\kappa$. Impose unit heat generation throughout, continuity of temperature and normal heat flux at the interface, and zero temperature along the entire perimeter. Write $u_\kappa$ for the solution and $M_\kappa$ for its maximum. The same solution extends unchanged through any thickness with insulated flat faces, material constant through thickness and all lateral walls cooled.

**Theorem.** At the former right-hand maximum $X_+$ the temperature is strictly increasing in $\kappa$ for $\kappa\ge1$. In particular
$$
 \frac{M_\kappa}{M_1}-1\ \ge\
 \frac{u_\kappa(X_+)}{M_1}-1\
 \ge \frac{0.003\,\beta}{1-\beta/4},
 \qquad \beta=\frac{\kappa-1}{\kappa+1}.
$$
The mean strictly decreases. At tenfold conductivity the old right peak rises by more than **0.47704%**. This number bounds the increase in the new maximum from below. The old observation point is fixed.

| Insert conductivity | Relative increase at the old right peak, percent |
|---:|---:|
| 1.1 | 0.01758010 to 0.01758011 |
| 2 | 0.14560717 to 0.14560718 |
| 4 | 0.30692223 to 0.30692224 |
| 10 | 0.47704499 to 0.47704500 |
| 20 | 0.55598954 to 0.55598955 |
| 100 | 0.63079148 to 0.63079149 |

This shows a sharp difference from the unit ball with all of its boundary cooled. There is a fixed insert in a fixed nonconvex shape giving a first-order rise already at the uniform material, with no spatial feature shrinking as contrast tends to zero. The geometry matters.

## 2. Baseline field

In the disk coordinates $z$ the homogeneous solution is
$$
 U(z)=u_1(F(z))=\frac{(1-|z|^2)(1+s^2 |z|^2)}{4(1-s^2)|1-s z^2|^2}.
$$
Indeed $4U+|F|^2=(1-s^2|z|^4)/((1-s^2)|1-s z^2|^2)$ is the real part of $(1+s z^2)/((1-s^2)(1-s z^2))$. Therefore $-\Delta U=|F'|^2$, with zero boundary value. At fixed radius the denominator is smallest on the real axis. Differentiating there with respect to $v=|z|^2$ gives the sign of
$$
 s^2-1+2s-s(1+2s-s^2)v .
$$
Thus the two peaks are $X_\pm=F(\pm p)$ with $p^2=68/93$, $p>0$, and $M_1=625/588$. The coordinate of $X_+$ in the $w$ disk is $R=(p+a)/(1+ap)>q$.

## 3. Transmission across the circular interface

Write $V=U\circ Z$ and use $w=r e^{i\theta}$ as the independent variable. The source in this disk is $|(F\circ Z)'|^2$ for both devices. Normal derivatives acquire the same scale on the two sides of the circle, so one can match flux directly in $w$ coordinates. The new exterior solution for $r>q$ is $V+v$ with $v$ harmonic and zero at $r=1$. The interior solution is $V/\kappa+h$ with $h$ harmonic. On the circle $r=q$ the conditions are
$$
 h=(1-1/\kappa)V+v,\qquad
 \partial_r v=\kappa\,\partial_r h .
$$

Let $g_n$ be the complex Fourier coefficients of $V(qe^{i\theta})/M_1$. They are real, $g_n=g_{-n}$, and $|g_n|\le1$. The constant mode gives zero exterior correction. For $n\ge1$ the radial logarithmic derivatives of the regular interior mode and the zero-boundary exterior mode at $q$ are $n/q$ and $-(n/q)(1+q^{2n})/(1-q^{2n})$. Solving the two linear conditions gives the exact exterior rise
$$
 \frac{v(r e^{i\theta})}{M_1}=
 -2\beta\sum_{n\ge1}g_n
 \frac{(q/r)^n-(qr)^n}{1-\beta q^{2n}}\cos(n\theta).
 \tag{1}
$$
The series and its derivative in $\beta$ converge uniformly for $r\ge R$, including the limiting value $\beta=1$. We only claim monotonicity at $r=R$, $\theta=0$.

## 4. Rational calculation

Put $D_0(t)=(1-aqt)^2-s(qt-a)^2=d_0+d_1 t+d_2 t^2$. On the unit circle the normalized baseline trace is
$$
 C\frac{A-B(t+t^{-1})}{D_0(t)D_0(1/t)},\quad
 A=1+a^2 q^2+s^2(a^2+q^2),\quad B=aq(1+s^2),\quad
 C=\frac{(1-a^2)(1-q^2)}{4(1-s^2)M_1}.
$$
The coefficients $r_n=r_{-n}$ of the reciprocal denominator obey
$$
 d_0r_0+d_1r_1+d_2r_2=1/d_0,\qquad
 d_0r_n+d_1r_{n-1}+d_2r_{n-2}=0\quad(n\ge1).
$$
To see this multiply by $D_0(t)$ and note $d_0>|d_1|+|d_2|$. The result $1/D_0(1/t)$ has no positive powers. The first three equations determine $r_0,r_1,r_2$ and then the recurrence continues. Consequently $g_n=C(A r_n-B(r_{n-1}+r_{n+1}))$ requires only rational arithmetic.

Write $W_n(R)=(q/R)^n-(qR)^n>0$. Differentiate (1) at the observation point and multiply by $(1-\beta q^2)^2$. The first term is $-2g_1 W_1(R)>0$. Each other term has magnitude at most $2|g_n|W_n(R)$ since $(1-\beta q^2)/(1-\beta q^{2n})\le1$. With $N=48$, the [exact script](check.py) verifies
$$
 -2g_1W_1(R)-2\sum_{n=2}^{N}|g_n|W_n(R)
 -\frac{2(q/R)^{N+1}}{1-q/R}>0.003 .
$$
The last term controls the whole remainder. We bracket $p$ by integer square roots scaled by $10^{19}$, use that $R$ increases in $p$ and $W_n$ decreases in $R$, and round only the printed enclosures. Integrating the derivative bound proves the theorem's peak claim. For the individual readings the remainder in (1) is at most $2\beta(q/R)^{N+1}/((1-q/R)(1-\beta q^{2N+2}))$.

Finally the integral of temperature is the supremum over zero-boundary test fields $f$ of $2\int f-\int k|\nabla f|^2$. At the new optimizer the integral of the original temperature exceeds the new one by at least $(\kappa-1)\int_D|\nabla u_\kappa|^2>0$. Constancy in $D$ is impossible by its nonzero heat source. The same comparison works between any two finite conductivities. $\square$

## 5. Tolerances, reproducibility and open questions

At $\kappa=10$ the strict peak ordering survives independent deviations up to $0.1\%$ in heat generation pointwise and wall temperature errors up to $0.001M_1$ pointwise in each test. Indeed by the maximum principle the old peak is at most $1.002 M_1$ and the new one is at least $(0.999\cdot1.00477-0.001)M_1$. The model fixes the geometry and conductivities. It assumes perfect thermal contact. Neither interface resistance nor imperfect insulation of the flat faces is covered by this comparison.

Run **python3 -B check.py** to reproduce [the enclosures](results.txt) with standard-library Python. The [figure generator](figure.py) uses NumPy and Matplotlib. The [design search](explore.py) uses SciPy. Its discrete Fourier values guided the choice of parameters. The proof uses only the fixed rational geometry and the rational recurrence.

The unperturbed temperature and the interface calculation use classical conformal invariance in two dimensions and separation of variables. For broad context on conduction in composites see G. W. Milton, [The Theory of Composites](https://doi.org/10.1017/CBO9780511613357). We have not verified priority for this example. The construction supplies a lower bound for one shape. It leaves open the best gain possible with a single insert under geometric thickness constraints and the corresponding fully cooled convex-domain question starting from a uniform material.
