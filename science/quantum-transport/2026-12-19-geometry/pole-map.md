# An exact pole index at every order

Use the normalized notation of the [height proof](../2026-12-19-elliptic/height.md). The following statements hold for **every integer $n\ge2$**. They strengthen the counting and simplicity assertions used in the [asymptotic analysis](poles.md).

For $z$ in the first quadrant put $B=z^2-1$, $m=\kappa^2/B^2$ and
$$
 G(z)=\frac{B\Psi(z)-i K(1-m)}{2K(m)},\qquad M=\frac{n+1}{2}.
$$
Use principal $K(m)$ and continue $K(1-m)$ from real $B>\kappa$ by $0<\arg B<\pi$, so $-2\pi<\operatorname{Im}\log m<0$. Then

* $0<\operatorname{Re}G<M$ throughout the open quadrant.
* For **each real** $1/2<c<M$, $G(z)=c$ has exactly one solution in the open quadrant. It is simple.
* The value $M$ is taken at exactly one point on the positive imaginary axis, also simply.
* Taking $c=j$ for $j=1,\ldots,\lfloor n/2\rfloor$ gives all first-quadrant zeros of $\Delta^\#$. Include their reflections in the imaginary axis and, at odd order, the axis point $c=M$. This is the complete set of upper roots, all simple. Thus each resonance of the normalized commuting switch has determinant multiplicity exactly two.

The construction reduces locating the resonances to inverting an analytic map along one real interval. It does not assume a previously known zero pattern in the complex plane.

## The boundary curve

The function $G$ is holomorphic in the first quadrant. Indeed $B$ lies strictly above the real axis, hence $m$ avoids $[1,\infty)$ and zero. For such $m$ the integral defining $K(m)$ has strictly positive real part. The continued $K(1-m)$ exists by its differential equation with singularities at $0,1,\infty$, using simple connectivity of the quadrant. Denote by $K_c(m)$ the principal value of $K(1-m)$ when $m\in(0,1)$. At real $B<-\kappa$ the continued value is $K_c(m)+2iK(m)$, by the clockwise monodromy of the logarithmic expansion
$$
 K(1-m)=-\pi^{-1}K(m)\log m+H(m)
$$
with $H$ regular at zero. This follows first for large negative $B$ by the expansion, then along $B<-\kappa$ by continuation.

On $x>b=\sqrt{1+\kappa}$ the phase $t=t(x)$ lies strictly between zero and $(n-1)\pi/2$. By (4) of the height proof,
$$
 G(x)=\frac{F(t;m)-i K_c(m)}{2K(m)},\qquad
 F(t;m)=\int_0^t(1-m\sin^2 u)^{-1/2}du.
$$
Thus $\operatorname{Im}G<0$ and $0<\operatorname{Re}G<(n-1)/2$. On $0\le x<a=\sqrt{1-\kappa}$, formula (6) of the height proof gives $B\Psi=-2K(m)+2iK_c(m)-F(t;m)$. Thus
$$
 G(x)=\frac{-F(t;m)+i K_c(m)}{2K(m)}.
$$
Hence $\operatorname{Im}G>0$ and $0<\operatorname{Re}G\le M$, with equality at zero. These bounds follow from strict increase of $F$ in $t$ and $F(k\pi/2;m)=kK(m)$ for integer $k$. On the imaginary axis (3) of the height proof gives
$$
 \operatorname{Re}G(iv)=M \qquad(v\ge0).
$$

In the transition $a<x<b$, $x\ne1$, put $r=B^2/\kappa^2$, $A=K(r)$, $D=K(1-r)$ and $S=\kappa\Psi(x)$. By (5) of the height proof $0<S<2A$. Direct continuation yields
$$
 G(x)=
 \begin{cases}
 (S-iD)/(2(A-iD)),& 1<x<b,\\
 (2A-S+iD)/(2(A+iD)),& a<x<1.
 \end{cases}
 \tag{1}
$$
Indeed for $x>1$ one has $K(m-i0)=\sqrt r\,(A-iD)$ and $K(1-m)=\sqrt r\,D$ by splitting the complete integral at its turning point and by the negative-parameter identity for $K$. For $x<1$ use $K(m+i0)=\sqrt r\,(A+iD)$ and the continued $K(1-m)=\sqrt r\,D+2i K(m+i0)$. The latter follows by continuing the monodromy formula from $B<-\kappa$ across $-\kappa$ in the upper $B$ half-plane. Thus $0<\operatorname{Re}G<1$ in the transition, and $G$ is real there only when $S=A$, giving $G=1/2$.

The boundary values extend continuously to $G(a)=G(b)=0$, $G(1)=1/2$ from the closed quadrant. At $a,b$ use the exterior formulas above, where $F(t;m)$ stays regular by $|t(a)|,|t(b)|<\pi/2$ whereas $K(m)$ diverges logarithmically. At one use (1) from the right with $A,S$ regular and $D$ diverging logarithmically. These identities hold in the corresponding punctured half-neighborhoods by analytic continuation. The logarithmic limits are uniform there. Hence all real values in the transition including its endpoints are at most $1/2$.

At large $z=R e^{i\theta}$, $0\le\theta\le\pi/2$, the initial arc defining $\Psi$ gives $B\Psi=(n-1)\pi/2+o(1)$ uniformly, with the order held fixed. The small-$m$ expansion gives
$$
 G(z)=\frac{n-1}2+\frac{2\theta}{\pi}
 -\frac{i}{\pi}\log(4R^2/\kappa)+o(1).
 \tag{2}
$$
In particular the imaginary part tends to minus infinity. The maximum and minimum principles on quadrant disks, followed by the strong maximum principle, give $0<\operatorname{Re}G<M$ in the interior.

## Winding and the pole count

Fix $1/2<c<M$. On the boundary of a large quadrant disk oriented positively, the image starts at $G(0)$ in the upper half-plane with real part $M$, reaches zero through the upper half-plane as $x$ increases to $a$, and returns to zero at $b$ by a closed excursion avoiding the ray $[c,\infty)$ by (1). This excursion has winding number zero about $c$. The image continues in the lower half-plane up to the large arc and along it by (2), then returns to $G(0)$ on the vertical line of real part $M$. This gives winding number one around $c$. For instance the upper and lower paths can be deformed to straight segments with endpoints fixed. The boundary map is continuous and avoids $c$, so slightly inset curves have the same winding. The argument principle therefore counts one zero of $G-c$ with multiplicity, giving uniqueness and simplicity.

On the open positive imaginary axis $G$ is locally holomorphic across the boundary by the height continuation and the nonsingular periods. The strict interior upper bound and constant boundary value for $\operatorname{Re}G$ give $\partial_x\operatorname{Re}G(iv)<0$ by the Hopf boundary lemma, since $x>0$ is the inward side. The Cauchy–Riemann equations yield $d\operatorname{Im}G(iv)/dv<0$. As its imaginary part is positive at zero and tends to minus infinity, the value $M$ occurs exactly once and simply.

Finally integer targets satisfy (3) of the [pole analysis](poles.md). That implication uses only equality of the Abel integrals, independently of any asymptotic estimate or count. Hence the stated points are zeros of $\Delta^\#$. The spectral parity gives their reflections as zeros as well. There are exactly $n$ distinct points after including the axis point for odd $n$, so these exhaust the degree and all roots are simple. In particular the integer targets uniquely specify the labels even at low order.

## Half-integer labels

The same argument identifies all nonreal roots of $P^2-Q^2$. Take the half-integers $c=j+1/2$ with $1/2<c\le M$. Use the open quadrant for $c<M$ and the axis for equality, which now occurs at even order. For real $B>\kappa$ take the initial arc of the Abel integral to angle $c\pi$, then follow $u=i(-1)^j e^{-a}$ from $a=0$ to $a=\operatorname{arcosh}(1/\sqrt m)$. The endpoint has fiber coordinate $y=0$. The radial contribution to the integral of $B\,du/(iy)$ is
$$
 i\int_0^{\operatorname{arcosh}(1/\sqrt m)}
 \frac{da}{\sqrt{1-m\cosh^2 a}}=i K(1-m)
$$
by $\tanh a=\sqrt{1-m}\sin\theta$. The branch-point section continues on the same nonsingular family. Hence $G(z)=c$ again implies equality of the endpoints by the Abel map theorem, giving
$$
 0=y=\lambda B(P^2-Q^2)/\Delta^2.
$$
This gives $n-1$ distinct upper roots after reflection, since $B\ne0$. Include their conjugates and the two real crossings $\pm x_{1/2}$ from section 3 of the [edge analysis](roots.md). These account for the degree $2n$, proving simplicity and exhaustiveness. Thus the inverse of $G$ alternates between resonance and half-transmission equations at consecutive integer and half-integer labels.
