# Independent internal review: mixed minimum contacts

**Verdict: PASS**, analytic and scoped as stated. Reviewed by a nonauthor
research worker (flagship); neither external peer review nor formal verification.

* 2116 theorem.md SHA-256: f1d7cb28c0f106aa6801284de99760eb0314ae99635091d408c3fc60ab93ee9c
* 2106 theorem.md SHA-256: b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1

I reconstructed the following gates.

1. For a mixed edge, $m\le d<1$ and $d\ge1-m$ yield
   $s\le2-m$ and $m\le q<.27$. A fixed support forces the mixed
   neighbor strictly within $30^\circ$ of its ray since
   $k=(s+m)/2>\sqrt3/2$, excluding two neighbors. The bound is
   strict even at $s=c$. No inference $m\le q$ is made without a
   mixed edge.
2. If $YT=d$ but $XT\ne1$, then $T$ is distinct from the
   chosen support and $X,Y$ since $m<d$. On the left arc
   $x\le m/2$ about $Y$, the maximizing projection on $YP$
   has to be at an endpoint: $P_x\ge k>m$ rules out the
   forward extremum and the reverse one minimizes. At the
   endpoints the worst support abscissa is $k$ since the
   unconstrained maximizing value $m/(2d)$ is smaller.
   This reproduces (3). Before squaring, the positive margin
   is at least $D^2(3-D^2)-c\ge2-c>0$.
   Expanding the square difference by $d^2=1-ms$ gives exactly
   $s^2-D^2(4-D^2)+ms(3D^2-s^2)+D^2m^2$ (also checked by
   exact rational substitutions). Its derivative is bounded
   below by $2\sqrt3-9(.27)>0$; at $c$ the coefficient
   $3D^2-c^2=D^2(D^2-1)>0$. Thus inheritance is strict.
3. Conversely a $d$-support fixes a reverse cone at $Y$:
   the cosine $(s-m)/(2d)$ is positive, and the squared
   comparison reduces to $s^2-3+sm+m^2>0$. A minimum neighbor
   of $X$ in $B$ must share every unit support of $X$, since
   missing even one puts it and $Y$ into the same narrow cone.
   Two shared unit centers would be separated by
   $\sqrt{4-m^2}>D$. The supplementary $\beta-\alpha$ bound
   also holds by $m/4+\sqrt3/2<k$.
4. The supported-layer proof in 2106 §2 uses only $r>m$
   and its displayed cosine-law inequality, not that note's
   global $D<5/4$. It applies at $r=1,d$ because the witnesses
   cover their respective layers. From
   $D^2=2-\sqrt{4q-q^2}$ and $q<1/(2+\sqrt3)$ the proposed
   upper bound follows by squaring. In the test, $r\ge1-q$,
   $r-m\ge1-2q>0$ give $3-9q+7q^2$; the surplus quadratic
   has leading coefficient $7$ and discriminant
   $24-14\sqrt3<0$. Each layer has degree at most two.
   Mixed edges form a matching when every $I$-site has a
   witness. Its multiply supported $B$-ends are isolated in
   their own layer. Thus $e+i+b-(z-u)+z$ is the claimed bound
   with $u$ controlled by the singly supported $I$ population.
5. For forests, four components supply the numerical gates
   of 2106 §3; the sibling rule and $m\le w_*$ supply
   $e_A=0,e\le a$ by §1. With no mixed edge the two numerical
   tests of §2 apply directly, without $m<1-d$. With one,
   (4) suffices: in case 1 inheritance gives $u=0$;
   in case 2 $m<D-1$ excludes every active-to-inactive edge
   and $u\le i\le a$. The selected-seam and path hypotheses
   are used only as the stated sufficient conditions.

No claim about the unrestricted minimum or a general resolution
of Erdős #132 follows from this review.
