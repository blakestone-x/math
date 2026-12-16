# A quadratic chord obstruction for the one-hidden five-double row

**Theorem.** Adopt the hypotheses of [3337][row]: at most 22 planar sites with top three distances $D>1>d$, minimum at least $m_0=\sqrt{D^2-1/4}-\sqrt{3}/2$, an original diameter forest with exactly one strictly intermediate leaf, $h\ge4$ nontrivial components, and a whole retained path on $R\ge3$ vertices with $R+2h=18$. If there are not two distances each occurring on at most the number of sites in unordered pairs, apply the necessary configuration of [3337][row]. Reflect the retained path so the double $X$ tied to the hidden leaf $H$ is supported at $v_2$. Then $H$ is attached to $v_3$, and with $p=D^2-1$ and $z=|v_2H|$ the necessary inequality is
$$
z^2-z+p>0.
$$
If $h=5$, the opposite end double must also choose the true terminal pivot $v_{R-1}$ on that path. These are necessary conditions only. Neither surviving range is excluded here, and Erdős #132 remains open.

## The original switch marks

By [3337][row] the row has $n=22$, $(h,R)=(5,8)$ or $(6,6)$, and five ordinary doubles. There are no cuts or pins, and all the other components are bare. The loss of three $d$-pairs includes $HX$ and $Xv_2=1$. The scale is $0<\sigma=D-1<1/25$ and the band is $p-2\sigma^2\le\delta=1-d^2<p$. The counts of missing marks are originally $M=2$ and after deletion $M'=4$.

Put $A=v_1,B=v_2,C=v_3,E=v_4$. By the bordering-switch analysis of [3337][row] the hidden fan has pivot $C$ and extremes $B,E$. Across this run, write the five original consecutive diameter cells in their two lifted rows:
$$
(A,B),\quad(C,B),\quad(C,H),\quad(C,E),\quad(v_5,E).
$$
The changes are left, right, right, left. A switch occurs at two successive changes in different rows; its marked diagonal joins the outer nonshared endpoints of the three cells. Thus the original two switch diagonals are $AH$ and $Hv_5$. Removing $H$ gives the two new diagonals $AE$ and $Bv_5$. All other marks, including legs and arms, are unaffected by [3331][deletion] and [3337][row]. The increase of two missing marks requires both originally unit diagonals to become missing; in particular $AH=Hv_5=1$.

## The local chord inequality

We only use $AB=BC=CH=D$, $BX=AH=1$, $HX=d$, and $AC,CX\le1$. Those last two pairs are not diameters: $AC$ would create a triangle, and $X$ is not original active. To show a contradiction, assume $z^2-z+p\le0$.

Put $B=(0,0)$, $H=(z,0)$, and $C$ above the horizontal axis. Define
$$
x=\frac{z^2+p}{2z},\qquad \Delta=\frac{p-\delta}{2z},\qquad t=\frac{\Delta}{\sigma}.
$$
Here $z>0$ by distinctness. The assumed inequality is $x\le 1/2$, and gives $z<1$ since $p>0$. The angle $CBH$ has cosine $z/(2D)$ and lies in $(\pi/3,\pi/2)$. By the cosine law, $AC,CX\le1$ make the angles $ABC,XBC$ have cosines at least $1-1/(2D^2)>1/2$ and $D/2>1/2$, respectively. Thus $A$ and $X$ are both above the axis.

Subtracting their circle equations gives first coordinates $x,x-\Delta$. Their second coordinates are $Y=\sqrt{D^2-x^2}$ and $Y'=\sqrt{1-(x-\Delta)^2}$. The band gives $0<\Delta\le\sigma^2/z$, hence $0<t\le\sigma/z\le x$ since $p\ge2\sigma$. In particular $0<x-\Delta<x\le1/2$.

Set $Y_0=\sqrt{1-x^2}$, $V=Y-Y_0$, $\eta=Y'-Y_0$, and $v=Y-Y'=V-\eta$. Then $V=p/(Y+Y_0)\ge p/(D+1)=\sigma$, and
$$
Y^2-(Y')^2=p-(2x-\Delta)\Delta
\ge 2\sigma-\Delta\ge 3\sigma/2.
$$
Here $2x-\Delta\le1$ and $\Delta\le\sigma/2$. Since $Y+Y'\le D+1<51/25$, this gives $v>(25/34)\sigma$. Further, because $Y'+Y_0\le2$ and $x\ge t$,
$$
\eta=\frac{(2x-\Delta)\Delta}{Y'+Y_0}
\ge \frac{(2-\sigma)t\Delta}{2}
> \frac{49}{50}\frac{\Delta^2}{\sigma}.
$$
The rational inequality $(49/50)(1+25/34)>1$ gives $\eta(V+v)>\Delta^2$. Subtraction of squares yields
$$
AX^2=\Delta^2+v^2=V^2+\Delta^2-\eta(V+v)<V^2.
$$
Finally $V=\sqrt{Y_0^2+p}-Y_0$ decreases for positive $Y_0$, and $Y_0\ge\sqrt3/2$. Thus $V\le\sqrt{3/4+p}-\sqrt3/2=m_0$, including at $x=1/2$. This contradicts the minimum distance. The excluded interval is the closed interval between the roots of the quadratic; they are real because $p<51/625<1/4$.

## Endpoint parity of the double graph

The original raw upper excess in [3337][row], formula (2), is at most two in this row: $M=2,r=0,M'=4,\ell=3$. The double contact graph is a subgraph of the line of vacancies cut at the chosen nonbare component. If disconnected it saves at least two internal pairs against the raw five-pair allowance, contradicting richness. Thus it must be connected.

At $h=5$ all five vacancies are filled, so all four bare shortcuts must occur. By the opposite-shore nomination and complementary-route convention of [3335][parity], each shortcut flips the selected row, while the two true pivots have equal complementary-route labels for even $R$. Four flips force the opposite double to select a support on the same row as the first pivot, namely the opposite pivot and not its terminal leaf.

[row]: https://github.com/blakestone-x/math/blob/cc98c9db876ac15c0e3549ba52201e2fe271bf3c/Erdos-132-convex-lattice/one-hidden-four-surplus-w18-3337/theorem.md
[parity]: https://github.com/blakestone-x/math/blob/b53caf39aaa1614afb60befaba0bfb44aa505592/Erdos-132-convex-lattice/four-surplus-w18-endpoint-parity-3335/theorem.md
[deletion]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
