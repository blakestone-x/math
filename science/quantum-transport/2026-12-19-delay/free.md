# Free rational order under a peak delay bound

In the [normalized lossless switch class](delay.md) let $\mathcal R(D)$ be the supremal fraction $R$ over rational switches of any finite order with peak proper delay at most $D$. Our proposed bounds are
$$
 \boxed{\frac32\left(\frac{\pi^2}4-2\right)\le
 \liminf_{D\to\infty} D^2(1-\mathcal R(D))
 \le\limsup_{D\to\infty} D^2(1-\mathcal R(D))
 \le6\pi^2.}
$$
They determine the power of $D$ but leave a gap in the constants. The power-optimal profiles at fixed order incur loss of order $\log(D)/D^2$ under the same delay ceiling. The comparison is at **equal normalized spread**, with no cap on the number of poles. It does not establish which filter has the smaller fabrication cost.

## 1. A lower bound from the speed of a unitary column

For a fixed input basis vector $e$ let $u=S e$ and let $\Pi$ be the projector onto a through port with $W=u^\dagger\Pi u$. Write $H=S\mathcal Q_S S^\dagger$, so $u'=i H u$ with $0\preceq H\preceq D I$. Since $W'$ is twice the real part of $u^\dagger\Pi u'$, we may replace $\Pi$ by $\Pi-WI$ and $H$ by $H-(D/2)I$ in that expression. The norm of $(\Pi-WI)u$ is $\sqrt{W(1-W)}$, so
$$
 |W'|\le D\sqrt{W(1-W)} .
$$
The same inequality holds for the even average $w(x)=(W(x)+W(-x))/2$ by concavity of the right side. Its mass and second moment are unchanged. Thus $\arccos(2w-1)$ is $D$-Lipschitz, by integration between the isolated zeros and ones and continuity there.

Write $R=\int w/2$ and $a=\pi/(2D)$. If $R\ge a$, compare $w$ with the convolution $w_0$ of the indicator of $[-R,R]$ and the probability density $(D/2)\cos(Dx)$ on $[-a,a]$, zero elsewhere. On $x\ge0$ it has angle $\arccos(2w_0-1)$ equal to zero up to $R-a$, increasing linearly to $\pi$ at $R+a$, then constant. Consequently $w-w_0$ changes sign at most once from negative to positive in the weak sense. Indeed on the ramp the difference of the angles is nonincreasing, and outside it the range fixes the comparison. The equal masses now give $\int x^2 w\ge\int x^2 w_0$ by subtracting the squared crossing location from the weight.

The variance of $w_0/(2R)$ is $R^2/3+(\pi^2/4-2)/D^2$ by independence in convolution. The prescribed variance is $1/3$, so
$$
 R^2\le 1-3(\pi^2/4-2)/D^2 .
$$
For $D\ge2$ this bound holds also when $R<a$ by direct comparison. This proves the lower bound on loss. Equality in the relaxed derivative problem is achieved by $w_0$ when $R$ is the positive square root of the right side. Its flat portions prevent it from being a nonconstant rational probability.

## 2. A causal construction using a repeated pole

For integer $m\ge3$ put $\theta=2\arctan x$, $-\pi<\theta<\pi$. On the circle with integration measure $d\theta/(2\pi)$ set
$$
 K_m(\theta)=\frac2m\left|\sum_{j=1}^{m-1}\sin(\pi j/m)e^{ij\theta}\right|^2,\qquad
 B_m=\mathbf1_{[-\pi/2,\pi/2]}*K_m .
$$
By orthogonality $K_m$ has mass one. Set $l=\lceil m^{1/3}\rceil$ and take
$$
 W_m(x)= B_m(2\arctan x)
 \left(1-\left(\frac{x^2}{1+x^2}\right)^l\right)^2,\qquad d=m-2+2l.
$$
This is even, between zero and one and $O_m(x^{-4})$ at infinity. The Fourier degree of $K_m$ is at most $m-2$ and $\exp(i\theta)=(1+ix)/(1-ix)$. Hence the only denominator needed is $(1+x^2)^d$. The final multiplier ensures a finite second moment even with nonzero far sidelobes.

Apply the [two-by-two factorization](../2026-12-19-resonances/exact-switch.md) to $W_m$ and $1-W_m$ with common lower factor $(x+i)^d$, leaving any cancellable factors in place. It gives a rational symmetric unitary switch, analytic and contractive in the upper half-plane. Its transmission block has determinant $((x-i)/(x+i))^d$. The Wigner–Smith matrix for that block is positive semidefinite with trace $2d/(1+x^2)$ by logarithmic differentiation. The transposed block has the same delays, by transposition and unitary conjugation, so
$$
 D(S_m)\le2d
$$
before standardizing the variance. The determinant of the full four-port counts $2d$ poles with multiplicity. They can all share the same location. The construction needs no unbounded analytic factors.

## 3. Second moment of the circular kernel

The coefficient of the first cosine moment of $K_m$ is $\cos(\pi/m)$ by the sine recurrence with zero boundary coefficients. Equivalently
$$
 \int 2(1-\cos\theta)K_m(\theta)\,\frac{d\theta}{2\pi}
 =2(1-\cos(\pi/m)).
$$

Away from any fixed neighborhood of zero $K_m=O(m^{-3})$ uniformly. Indeed multiplying the sine sum by $1-2z\cos(\pi/m)+z^2$, $z=e^{i\theta}$, gives $\sin(\pi/m)(z+z^{m+1})$. Thus the mass away from zero is $o(m^{-2})$. By comparing $\theta^2$ with $2(1-\cos\theta)$ first near zero, then shrinking that neighborhood,
$$
 \int_{-\pi}^\pi\theta^2 K_m(\theta)\frac{d\theta}{2\pi}
 \sim\pi^2/m^2=:\nu_m .
$$
The same argument gives absolute third moment $o(m^{-2})$.

## 4. Loss after mapping back to the line

For $j=0,2$ put $I_j=\int x^j W_m(x)\,dx$. For a circular shift $t$ with $|t|<\pi/8$, the transmitted interval in $x$ is
$$
 [-b(-t),b(t)],\qquad b(t)=\tan(\pi/4+t/2)=1+t+t^2/2+O(|t|^3).
$$
It stays in a fixed compact set, so there the multiplier is one up to $O(e^{-c m^{1/3}})$ for some $c>0$. The shifted interval has length $2+t^2+O(|t|^3)$ and second moment $(b(t)^3+b(-t)^3)/3=2/3+3t^2+O(|t|^3)$. For the remaining shifts, some intervals touch infinity. Uniformly in the shift the multiplier is at most
$$
 \min\{1,l/(1+x^2)\}^2 .
$$
Its integral with weight $1+x^2$ is $O(l^{3/2})$ by splitting at $\sqrt l$. Thus the remaining shifts contribute $O(m^{-3}l^{3/2})=o(m^{-2})$, which is why the extra factor can have sublinear degree.

Averaging the shifts therefore gives
$$
 I_0=2+\nu_m+o(\nu_m),\qquad I_2=2/3+3\nu_m+o(\nu_m).
$$
Put $a_m=\sqrt{3I_2/I_0}=1+2\nu_m+o(\nu_m)$. The standardized switch $S_m(a_m x)$ has peak delay at most $2d a_m=2m+O(m^{1/3})$, and
$$
 R=\frac{I_0}{2a_m}=1-\frac32\nu_m+o(\nu_m).
$$
For a given large $D$, take $m=\lfloor D/2-D^{3/4}\rfloor$. The switch fits the delay budget eventually and $m\sim D/2$, proving the upper loss estimate.

This construction sacrifices pole count. At small relative loss $\varepsilon$ it uses $O(\varepsilon^{-1/2})$ determinant poles while the extremal fixed-order solution uses order $\log^2(1/\varepsilon)$. Exact co-location of many poles could create its own fabrication problem. The comparison establishes asymptotic separation, with no estimate of a cost-effective crossover in a laboratory.
