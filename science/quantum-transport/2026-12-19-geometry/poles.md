# Complex resonance locations for the optimal switch

The normalized optimizer has a lower spectral factor $\Delta$ of degree $n$. We describe the **entire** pole set asymptotically. Work with the conjugate roots $z$ of $\Delta^\#$ in the upper half-plane, so the switch resonances are at $\bar z$. The large-order counting argument below is independent of the [exact pole index](pole-map.md), which establishes determinant multiplicity two at every order. The argument uses the [height proof](../2026-12-19-elliptic/height.md) and [real-axis estimates](roots.md).

Write $s=\pi\sqrt{n/2}$, $\kappa=2\tau_n\sim16e^{-s}$. For all sufficiently large $n$, there are $\lfloor n/2\rfloor$ simple roots $z_j$ in the open first quadrant, their reflections $-\bar z_j$, and, for odd $n$, one additional simple root on the positive imaginary axis. The index $j$ ranges from one to $\lfloor n/2\rfloor$. It labels the elliptic integrals below. Use coordinates
$$
 w=\frac{z-1}{z+1}=i e^v,\qquad v=\log w-i\pi/2,
 \qquad v_0=-s+\pi\sqrt j.
$$
All logs of $w$ use $0<\arg w<\pi$. Put
$$
 C(v)=-\pi/4+\frac4\pi\operatorname{Li}_2(1-i e^v)
                 +2i\log(1-i e^v)
$$
using principal branches on a neighborhood of the real axis.

**Uniform large-index formula.** As $j\to\infty$, uniformly in the admissible orders,
$$
 \boxed{\displaystyle
 v_j=v_0-\frac{C(v_0)}{2\sqrt j+C'(v_0)}+O(j^{-3/2}).}
 \tag{1}
$$
The odd central root also obeys (1) with $j=(n+1)/2$. The large-index poles thus approach the unit semicircle in the original coordinate. For example $2j/n\to\alpha\in(0,1)$ implies $-\log|w_j|/s\to1-\sqrt\alpha$ and $\arg w_j\to\pi/2$.

**Fixed-index formula.** Set
$$
 N(Y)=\frac2\pi\int_0^1\frac{u K(1-u^2)}{u^2+Y^{-2}}\,du,
 \qquad D_j(Y)=N(Y)-(2j-1)K(-Y^{-2}).
$$
For each fixed $j\ge1$ there is one positive zero $Y_j$ of $D_j$, with $D_j'(Y_j)>0$. Then
$$
 \boxed{\displaystyle
 \frac{z_j^2-1}{\kappa}=iY_j-
 \frac{Y_j}{D_j'(Y_j)}\frac{\kappa(s+1)}{\pi}
 +O_j(\kappa^2 s^2).}
 \tag{2}
$$
The smallest positive height of the upper roots, or the smallest absolute imaginary part of any switch pole, is asymptotic to $\kappa Y_1/2$. It is reached by the two poles related by reflection about the imaginary axis. Numerically $Y_1/2$ is about $1.327020165$. For large $j$,
$$
 \log(4Y_j)=\pi\sqrt{j-5/12}+O(j^{-3/2}).
$$
These conclusions quantify the progressively smaller energy scale required to realize the optimal design. They concern the normalized transmission before any physical translation or energy rescaling.

## 1. A sufficient condition for a pole

In the first quadrant let $B=z^2-1$, $m=\kappa^2/B^2$ and take the integral $\Psi$ of the height proof. Continue $K(1-m)$ from real $B>\kappa$ by $0<\arg B<\pi$. Thus $\log m=2\log(\kappa/B)$, with imaginary part between $-2\pi$ and zero. In particular the upper bank of $K(1-m)$ is reached when $m<0$. The function $K(m)$ itself is on the principal branch. We claim that for every integer $j$,
$$
 B\Psi(z)=2j K(m)+i K(1-m)
 \quad\Longrightarrow\quad \Delta^\#(z)=0 .
 \tag{3}
$$

Indeed use the smooth fiber and the marked point $p_0=(1,B)$ of the height proof. For real $B>\kappa$ first take the arc $u=e^{it}$ to angle $j\pi$ on the original sheet, then the radial segment $u=(-1)^j e^{-a}$ with $0\le a<\infty$. Its endpoint on the fiber is $(0,(-1)^j\kappa/2)$. The integral of $B\,du/(iy)$ is exactly the right side of (3), since on the radial segment the integral is
$$
 i\int_0^\infty (1+m\sinh^2 a)^{-1/2}da=i K(1-m)
$$
by $\tanh a=\sin\theta$. Continue this path class holomorphically as in the height proof. Thus (3) equates integrals from the same base point to two endpoints on a smooth genus-one curve. The Abel integral of a nonzero holomorphic differential modulo periods is injective there, by the standard genus-one Abel map theorem. Hence the marked endpoint $p$ of the height proof has $T=0$, proving the claim. The same implication holds on any small continuation across the positive imaginary axis with nonsingular fibers. This proof only uses sufficiency and counts the roots at the end.

## 2. Complex continuation of the phase estimate

Take $v$ in a thin strip $|\operatorname{Im} v|<c$ with $\operatorname{Re} v<c$, for a small fixed $c>0$. Then $z=(1+w)/(1-w)$ lies in the first quadrant or a small neighborhood of $i$ in the upper half-plane, and
$$
 |B|\asymp|z-1|\asymp\operatorname{Im} z\asymp|w|.
$$
For $|w|\ge8\kappa$ we have uniformly
$$
 B\Psi(z)=\frac{(s+\log w)^2}{\pi}-\frac\pi2+
 \frac4\pi\operatorname{Li}_2(1-w)+
 O\!\left(\frac{\kappa}{|w|}\right).
 \tag{4}
$$
To see this, start with (4) of the real-axis estimates for real $x>\sqrt{1+\kappa}$, so $V(x)=\Psi(x)$. Continue with $x=z$ in the first quadrant, using ordinary integrals. The imaginary-axis integral after its prefactor is $\pi(n-1)/2+O(n\kappa^2)$. The estimate is uniform near $z=i$ by deforming its integration path above a fixed small disk around $1$ in the integration variable. Indeed the pole at $-iz$ initially lies below the path and the continued $K$ factor is $\pi/2+O(\kappa^2)$ uniformly on the detour. This proves the same formula through the imaginary axis locally. Away from $i$ in the stated region the integral estimate follows directly as in the real case.

In the remaining integral, the logarithmic replacement of section 1 in the real-axis estimates costs $O(\kappa/|w|)$ by its $L^1$ error and the distance to the real line. The integral with numerator $s+\log((1-u^2)/4)$ is evaluated by continuing (5) of those estimates from real $x>1$. Here $h=-w$, the indicator term is zero, and $\log r$ continues to $\log w$. The $O(\kappa)$ constant in replacing $\log(16/\kappa)$ by $s$ costs $O(\kappa(1+|\log w|))$. Combining gives (4).

On disks $|v-v_0|\le M/\sqrt j$ for any fixed $M$ and sufficiently large $j$, we have $\kappa/|w|=O(e^{-\pi\sqrt j})$. The elliptic expansions on the specified continuation give
$$
 K(m)=\pi/2+O(|m|),\qquad
 K(1-m)=\log(4B/\kappa)+O(|m|(1+|\log m|)).
$$
The latter follows from the usual convergent logarithmic expansion at zero on a bounded range of arguments. Here
$$
 \log(4B/\kappa)=s+\log w-2\log(1-w)+O(\kappa),
$$
since $B=4w/(1-w)^2$. Substitution into (4) yields
$$
 B\Psi-2jK(m)-i K(1-m)
 =\frac{(s+v)^2}{\pi}-j\pi+C(v)+O(e^{-\pi\sqrt j}).
 \tag{5}
$$
The function $C$ and its first two derivatives are bounded in this strip, shrinking $c$ if necessary. For $\operatorname{Re} v\to-\infty$ this follows directly from the expansion of the dilogarithm at one.

Take $M$ larger than $1+\sup |C|$. On the disk boundary the linear term $2\sqrt j(v-v_0)$ dominates $C(v)$, $(v-v_0)^2/\pi$ and the error in (5). Rouché's theorem gives exactly one simple zero of the left side there. Taylor expansion at $v_0$ then gives (1). Distinct indices produce distinct points, since a common zero in (3) would require $K(m)=0$ where it is close to $\pi/2$.

For $j\le n/2$ these points are in the first quadrant for all sufficiently large $j$. Indeed $v_0\le0$, and $C(0)$ has real part $\pi/2$. The latter follows from $\operatorname{Re}\operatorname{Li}_2(1-i)=\pi^2/16$, using the dilogarithm reflection formula at $i$ and $\operatorname{Re}\operatorname{Li}_2(i)=-\pi^2/48$. Thus even when $v_0$ approaches zero, (1) gives $\operatorname{Re}v_j<0$, or $|w_j|<1$. More precisely for $j$ near $n/2$ the real part is at most $-c_1/\sqrt n$ for some $c_1>0$. For odd $n$ and $j=(n+1)/2$, one has $v_0=\pi/(4\sqrt j)+O(j^{-3/2})$. Then $\operatorname{Re}v_j=O(j^{-1})$, separated from all of those previous points and their reflections. It will be the central root by counting.

## 3. Finite-index poles and counting

Take $z=\sqrt{1+\kappa\xi}$ with $\xi$ in a fixed compact set in the upper half-plane. The estimates (10)–(11) of the real-axis analysis extend to
$$
 \kappa\Psi(z)=J(\xi)-\delta_n+O(\kappa^2s),
 \qquad \delta_n=\kappa(s+1)/\pi .
 \tag{6}
$$
Indeed continue (10) from positive $\xi$ using $\Psi,J$ in place of their real parts. On the right there are no singular denominators for bounded complex $\xi$ and large $n$, and all estimates apply uniformly. In (3) now $m=\xi^{-2}$. The left side minus the right side tends locally uniformly to
$$
 G_j(\xi)=\xi J(\xi)-2jK(\xi^{-2})-iK(1-\xi^{-2}).
$$
For $\xi=iY$, $Y>0$, this reduces exactly to $D_j(Y)$. In detail,
$$
 \operatorname{Re}(iY J(iY))=N(Y),\qquad
 \operatorname{Im}(iY J(iY))=Y K(-Y^2)
$$
by the integral and $J(iY)+J(-iY)=2K(-Y^2)$. Also
$$
 K(1+Y^{-2}+i0)=Y K(-Y^2)+i K(-Y^{-2}).
$$
This follows by splitting the complete integral at its turning point as in the height proof, using $K(-a)=(1+a)^{-1/2}K(a/(1+a))$ by the change $\theta\mapsto\pi/2-\theta$.

The ratio $N(Y)/K(-Y^{-2})$ tends to zero at zero by $N(Y)=O(Y^2)$ and $K(-Y^{-2})\ge(\pi/2)Y/\sqrt{1+Y^2}$. It tends to infinity at infinity by monotone convergence in $N$. Its logarithmic derivative in $\log Y$ is positive. In fact that derivative for the numerator is a weighted average of $2/(1+Y^2u^2)$, at least $2/(1+Y^2)$, while for the denominator it averages $\sin^2\theta/(Y^2+\sin^2\theta)$, at most $1/(1+Y^2)$. Thus $D_j$ has a unique simple zero, and $Y_j$ increases with $j$.

Apply Rouché's theorem near $iY_j$ to $G_j(\xi)-\xi\delta_n+O(\kappa^2s)$ from (6). There is exactly one zero of (3) near this point. Since $G_j'(iY_j)=-iD'_j(Y_j)$, its Taylor expansion gives (2). This produces first-quadrant roots for every fixed finite set of indices as $n$ becomes large. None can overlap a different index from the large-index argument, since (3) would again imply $K(m)=0$ and $K(-Y_j^{-2})>0$.

Choose a fixed threshold beyond which section 2 applies, and use section 3 below it. The constructed roots and their reflections, including the extra odd root once, account for the degree $n$. Thus they are all simple and there are no others. Reflection symmetry forces the last odd root onto the imaginary axis. The fixed-index labeling agrees with the uniform formula wherever both apply, by the same count and distinctness of different indices.

For large-index roots $\operatorname{Im}z_j/\kappa$ is bounded below by a positive constant times $e^{\pi\sqrt j}$ by (1) and the coordinate change. For each fixed $j$ it tends to $Y_j/2$, proving the assertion on the closest poles. Finally let $n\to\infty$ in (1) for sufficiently large fixed $j$. Equation (2) gives $w_j\sim i\kappa Y_j/4$, while $C(v_0)\to5\pi/12$ and $C'(v_0)\to0$. Therefore
$$
 \log(4Y_j)=\pi\sqrt j-\frac{5\pi}{24\sqrt j}+O(j^{-3/2}),
$$
which proves the stated form.
