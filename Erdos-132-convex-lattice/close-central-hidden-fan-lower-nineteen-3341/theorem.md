# Closing the central hidden fan in the nineteen-point lower band

**Theorem.** Let there be 19 distinct planar sites with three largest attained distances $D>1>d$, minimum at least $m_0=\sqrt{D^2-1/4}-\sqrt{3}/2$, and an original diameter forest with $h$ nontrivial components. After suppressing strictly intermediate diameter-fan leaves, suppose one whole retained component is a path on $R$ vertices, where $(h,R)$ is $(5,5)$ or $(6,3)$. Put $p=D^2-1$, $\delta=1-d^2$, and $\sigma=D-1$. If $\delta<p-2\sigma^2$ or $\delta\ge p$, then two distances each occur on at most 19 unordered pairs. There is no hidden-leaf, cut, pin, or missing-mark restriction beyond these hypotheses. This removes the last lower-band exception of [3340][cases], but does not settle the upper middle band or unrestricted Erdős #132.

## Exact symmetry in the surviving configuration

Suppose the conclusion fails. By [3340][cases] only $(h,R)=(5,5)$ remains. In the necessary row of that theorem, write the retained path as $A,B,C,E,F$, with $H$ hidden in the fan at $C$. Then
$$
AB=BC=CH=CE=EF=D,\qquad AE=BF=d,\qquad AH=FH=1.
$$
The original unit flags follow directly by reading the five original cells $(A,B),(C,B),(C,H),(C,E),(F,E)$ and the two changed switch comparisons, as in the lifted-word argument of [3339][word]. The two reduced flags are missing and their diagonals are $d$ by [3340][cases]. Reflect the path if necessary so that an actual lost $d$-pair is $HX$, where the ordinary double $X$ has $BX=1$. The residual band satisfies $0<\sigma<1/25$ and $2p/3<\delta<p-2\sigma^2$.

Put $B=(-b,0), E=(b,0)$ with $b>0$. The simultaneous circle equations from $AB=EF=D$, $AE=BF=d$ give horizontal coordinates $a,-a$ for $A,F$, with
$$
a=\frac{p+\delta}{4b}>0,
$$
and the same squared vertical coordinate. Both lie on the same side of $BE$ as $C$: the distinct diameter edges $AB,CE$ cross, as do $EF,CB$. Indeed every diameter endpoint is strictly extreme by strict convexity of a disk about its mate, so the four endpoints of two disjoint diameters lie in strictly convex position; if the two diameters were sides instead of diagonals the strict diagonal-sum inequality would contradict maximality of $D$. Thus $A,F$ are mirror images. Also $C$ and $H$ lie on the perpendicular bisector, by $CB=CE$ and $AH=FH$. Orient $C$ below the horizontal axis. Since $H$ is strictly inside the short fan arc from $B$ to $E$ centered at $C$, it is above $BE$.

Write $C=(0,-c)$, $H=(0,k)$ with $c=\sqrt{D^2-b^2}$ and $k=D-c$. Put $s=\sqrt{1-a^2}$. The negative ordinate of $A$ and $AH=1$ imply $A=(a,k-s)$ and $F=(-a,k-s)$. With $z=BH=EH$, this gives
$$
z^2=2Dk,\qquad
b^2=z^2-\frac{z^4}{4D^2},\qquad
p-\delta=4k(D-s)=\frac{2z^2(D-s)}D . \tag{1}
$$
The last identity follows from $(AB^2+AE^2)/2=1+z^2-2ks=1+(p-\delta)/2$. Neither $AF$ nor $BE$ is a diameter since no such edges exist in the original tree. Thus $2a=AF\le1$, $2b=BE\le1$, and $s\ge\sqrt3/2$. Rationalizing $z^2=2D(D-\sqrt{D^2-b^2})$ yields $z^2\le 2-\sqrt3$, hence $z<13/25$.

## The forced double is too close to the terminal leaf

Let
$$
g^2=1-\frac{z^2}{4D^2},\qquad
x=\frac{z^2+p}{2z},\qquad
\Delta=\frac{p-\delta}{2z},\qquad t=\frac{\Delta}{\sigma}.
$$
The strict band gives $p+\delta<4\sigma$. Also $g^2>93/100$ by the bound on $z$, and $s>\!86/100$. Since $b^2=z^2g^2$,
$$
z^2(1-s)=\frac{(p+\delta)^2}{16g^2(1+s)}<\frac35\sigma^2,
$$
using $(93/100)(186/100)>5/3$. Applying (1) to $p-\delta>2\sigma^2$ now gives
$$
z^2(D-s)>D\sigma^2,\qquad z^2>\frac25\sigma.
$$
The same bound on $z^2(1-s)$ is strictly less than $\sigma p$, so $D\Delta<2\sigma x$ by (1); equivalently $2x-\Delta>t$.

For use below, we have the simple rational enclosures $x<2/5$, $t<57/100$. Indeed
$$
x<z/2+\frac{(51/50)\sigma}{z},\qquad
t=\frac{z(D-s)}{D\sigma}< z+\frac{(3/5)\sigma}{z}.
$$
For fixed $\sigma$ each expression on the right is convex on $[\sqrt{2\sigma/5},13/25]$. At the left endpoint the two values are $(61/50)\sqrt{5\sigma/2}$ and $\sqrt{5\sigma/2}$, respectively, bounded by $(61/50)\sqrt{1/10}<2/5$ and $\sqrt{1/10}<57/100$. At the right endpoint, using $\sigma<1/25$, they are less than $13/50+51/650<2/5$ and $13/25+3/65<57/100$.

Now choose coordinates with $B=(0,0)$ and $H=(z,0)$, taking $C$ above that axis. The angle $CBH$ lies in $(\pi/3,\pi/2)$ since its cosine is $z/(2D)<1/2$. Because $AC,CX\le1$ (there are no corresponding diameter edges), the cosine law bounds the cosines of $ABC,XBC$ below by $1-1/(2D^2)>1/2$ and $D/2>1/2$. Thus $A,X$ both lie above the axis. From $AB=D, AH=1, BX=1, HX=d$, their first coordinates are $x,x-\Delta$ and their second coordinates are $Y=\sqrt{D^2-x^2}$, $Y'=\sqrt{1-(x-\Delta)^2}$. In particular $x-\Delta>0$, since $x\ge\sqrt p>\sigma$ and $\Delta<(57/100)\sigma$.

As in the vertical comparison of [3339][word], set $Y_0=\sqrt{1-x^2}$, $V=Y-Y_0$, $\eta=Y'-Y_0$ and $v=Y-Y'=V-\eta$. We use different bounds here because the band is strict lower. First,
$$
V=\frac p{Y+Y_0}\ge\sigma,\qquad
V\le \frac{\sigma}{\sqrt{1-x^2}}
$$
by $Y+Y_0\le D+1$ and $Y+Y_0\ge(D+1)\sqrt{1-x^2}$. Also
$$
Y^2-(Y')^2=p-(2x-\Delta)\Delta\ge p-2x\Delta>0,
$$
since $p\ge2\sigma$, $x<2/5$, and $\Delta<(57/100)\sigma$. Dividing by $Y+Y'\le D+1$ gives $v\ge\sigma-x\Delta$. On the other hand,
$$
\eta=\frac{(2x-\Delta)\Delta}{Y'+Y_0}>\frac{\Delta^2}{2\sigma}
$$
by $2x-\Delta>t$ and $Y'+Y_0\le2$. Hence, using $V+v\ge2\sigma-x\Delta>0$,
$$
\begin{aligned}
AX^2&=V^2+\Delta^2-\eta(V+v)\\
&< V^2+\frac{x}{2}t^3\sigma^2
<\left(\frac{25}{21}+\frac15\Big(\frac{57}{100}\Big)^3\right)\sigma^2
<\left(\frac98\right)^2\sigma^2 .
\end{aligned}
$$
Finally $m_0(m_0+\sqrt3)=2\sigma+\sigma^2$. At $m_0=9\sigma/8$ the left side would be strictly smaller, since $(9/8)(7/4)+((9/8)^2-1)/25<2$ and $\sqrt3<7/4$. Thus $AX<9\sigma/8<m_0$, contrary to the weak minimum for two distinct original sites. This closes the last residual.

[cases]: https://github.com/blakestone-x/math/blob/dc0f93573220c0b7053e33a767ae199eb35c18de/Erdos-132-convex-lattice/nineteen-short-path-lower-deficits-3340/theorem.md
[word]: https://github.com/blakestone-x/math/blob/1429bd326a45cea4b54e09d096d942b542844e5c/Erdos-132-convex-lattice/five-double-quadratic-chord-w18-3339/theorem.md
