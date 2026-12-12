# Optimal two-wall weights for the direct pointwise lower bound

Use the notation of the [limit argument](../transport-extensions/asymptotics/limit.md). Let $a$ be nonincreasing with $a(0)=1,\ a(t)+a(1-t)=1$ and $a''\le0$ on the left half. Allow $C^1$, piecewise $C^2$ weights. In both inward coordinates $t=z,1-z$, the correct sign is
$$
 H_a^2=\sum_t\left(\frac{a(t)}{t^2}+\frac{a'(t)}{2t}\right).
$$
Indeed multiplying the identity for $P_t,J_t$ in limit.md by $a$ and integrating yields
$$
 \int a' J_t=\int\left[-4a'(w')^2/t-6a''w^2/t^2+
 k^2(4a'/t+a'')w^2\right].
$$
The unweighted $a''$ terms cancel between inward coordinates. Therefore
$$
 k^2(E_k-8\int H_a^2w^2)=
 \sum_t\int\left[a(P_tw)^2-4a'(w')^2/t-6a''w^2/t^2\right]\ge0.
$$
The last terms must be paired between walls. On $t<1/2$ their sign follows from $-a''(t)[t^{-2}-(1-t)^{-2}]\ge0$. The linear choice recovers the original bound.

Put $u=t(1-t)$ and $h=uH_a$. On the left half
$$
 h^2=t^2+u'a+ua'/2.
$$
A real nonnegative square root requires $b=-a'(1/2)\le2$ and this suffices, because $a\ge1/2,\ a'\ge-b$ imply $h^2\ge t^2+u'/2-u=2(t-1/2)^2$. We restrict to such weights for direct pointwise minimization. The normalization $a(0)=1$ preserves the full singular coefficient. The endpoint argument of limit.md gives
$$
 c_*\ge \mathcal B(a):=-3\log 2+\frac12\int_0^{1/2}(h-1)\frac{dt}{u}.
$$
In particular $H_a=1/t+O(1)$ at the left plate. The supremum of $\mathcal B$ over the stated class lies strictly between $-2.581853$ and $-2.581852$. The upper endpoint restricts this lower-bound method alone. It leaves open larger values of $c_*$.

## Candidate and proof of optimality

Take parameters $0<r<s<1/2$, $1<b<2$, $C=(1-r)u(r)^2$. Define $a=1$ through $r$, and on $[r,s]$ use
$$
 (u^2a)'=2C^2/u^3-2t^2u,\qquad a(r)=1.
$$
This gives $h=C/u^2$, or $H_a=C/u^3$, and $a'(r)=0$. On $[s,1/2]$ put
$$
 \delta=1/2-t,\qquad a=1/2+b\delta,\quad
 h^2=A+D\delta^2,\qquad A=(2-b)/8,\quad D=1+5b/2 .
$$
The three matching conditions are equality of $a$ at $s$, equality of $h$ there (which also matches $a'$), and
$$
 \int_s^{1/2}W(t)\delta\,dt=0,\qquad
 W=\frac{u'}{2uh}+\frac{h'}{4h^2}
   =\frac{(u^2h)'}{4u^2h^2}.
$$
Existence and concavity are certified below. Approximately $r=0.1731078381,\ s=0.1874016009,\ b=1.559698424$.

For any competing weight $\widetilde a$, write $v=\widetilde a-a$. The tangent inequality for the square root and integration by parts give
$$
 2(\mathcal B(\widetilde a)-\mathcal B(a))
 \le \int_0^{1/2}\left(\frac{u'v}{2uh}+\frac{v'}{4h}\right)
 =\int_0^{1/2}Wv.
$$
Endpoint values of $v$ vanish and $h$ is continuous, positive. On the outer arc $h=1-t$, so $W\ge0$ since $r<2/5$, and $v\le0$. On the free arc $W=0$. On the central arc
$$
 W=\frac{\delta(4A-D/4+5D\delta^2)}{4u h^3}.
$$
The sign is negative then positive with increasing $\delta$. The quotient $v/\delta$ is nonincreasing with increasing $\delta$ since $v$ is concave there and vanishes at $\delta=0$. Subtracting its value at the sign change, using the zero moment of $W$, yields $\int_s^{1/2}Wv\le0$. Strict concavity of the square root makes the optimizer unique, since equality requires the same $h^2$ and hence $(u^2v)'=0$. The same supremum holds for smooth weights by extending the candidate constantly past the endpoints and mollifying with small symmetric nonnegative kernels. It is affine near the midpoint and constant near the walls, so the symmetry, sign conditions and singular normalization are preserved.

## Interval certificate

The script weight.py uses python-flint 0.9.0 with 160-bit Arb intervals. The following formulas describe its checks. For $d=1/2-s,\ h_s=\sqrt{A+Dd^2},\ p=\sqrt{D+4A}$, put
$$
 J=\int_s^{1/2}\frac{dt}{uh}=\frac4p\operatorname{atanh}(pd/h_s),
 \qquad K=\int_s^{1/2}\frac{dt}{h}=\frac{\operatorname{asinh}(d\sqrt{D/A})}{\sqrt D}.
$$
Integration by parts gives
$$
 M(s,b)=\int_s^{1/2}W\delta\,dt=J/4-5K/4+d/(4h_s).
$$
In the parameter box
$$
 .1874016008\le s\le.1874016010,\quad
 1.55969842\le b\le1.55969843,\quad
 .17310783\le r\le.17310785,
$$
$M$ decreases strictly in $s$ since $W(s)>0$. It also decreases strictly in $b$. Indeed, with $E=\partial_b h^2=1/2-5u/2$, the first two terms are $\int E/(2uh)$, whose derivative is $-\int E^2/(4uh^3)$, and the last term decreases since $E(s)>0$. Opposite corner signs bracket a unique continuous $b(s)$. Then $C(r)=u(s)^2 h_s$ uniquely determines a continuous $r(s)$ by monotonicity of $C$ and the interval bounds. Define
$$
 J_3(t)=\int_t^{1/2}\frac{dx}{u(x)^3}=
 \frac{8y}{(1-y^2)^2}+\frac{12y}{1-y^2}+12\operatorname{atanh}y,\qquad y=1-2t .
$$
The free arc value is given by
$$
 u(t)^2a(t)=u(r)^2+2C^2(J_3(r)-J_3(t))-[x^4/2-2x^5/5]_{x=r}^{x=t}.
$$
Refining the $b,r$ brackets at the two $s$ endpoints gives strictly opposite signs of the mismatch in $a(s)$. The intermediate value theorem solves all three equations. On sixteen subintervals covering all possible free arcs the script verifies
$$
 -a''=[8u'h^2/u+4(t-a)+3u'a']/u>0.
$$
Thus the piecewise solution obeys the required shape assumptions. Finally the script encloses
$$
 \mathcal B(a)=-3\log2+
 \tfrac12[\log r+C(J_3(r)-J_3(s))+(A+D/4)J-DK]
$$
and checks both strict decimal comparisons directly. The formulas and optimization argument above are informal mathematical proofs. The interval code checks the finite sign and range conditions only.
