# Complete single-hidden closure at the four-surplus boundary W=18

**Theorem.** Let $S$ have at most 22 distinct planar sites with largest three distances $D>1>d$, minimum at least $m_0=\sqrt{D^2-1/4}-\sqrt3/2$, and an original diameter forest with $h\ge4$ nontrivial components. After suppressing strictly intermediate diameter-fan leaves suppose one whole retained component is a path on $R\ge3$ vertices with $R+2h=18$. If there is exactly one original hidden leaf, then two distinct distances each occur at most $|S|$ times in unordered pairs. This closes the whole single-hidden scope of [3337][base]. It does not cover the separate hidden-free row left by [3335][zero] or unrestricted Erdős #132.

## Both changed comparisons must cost a direct pair

Assume failure, and use the exact five-double residual of [3337][base] on the reduced genuine path. Here $n=22$, $(h,R)=(5,8)$ or $(6,6)$, and $0<\sigma=D-1<1/25$. Write $p=D^2-1$, $\delta=1-d^2$, and $\lambda=p-\delta$. We have $0<\lambda\le2\sigma^2$. Reflect so the unique lost isolate pair is $HX$ at distance $d$, where the genuine double $X$ satisfies $Xv_2=1$ and $H$ is attached to $v_3$.

As checked in [3339][word], the original bordering comparators are $v_1H,Hv_5$, both unit, and their two replacements $v_1v_4,v_2v_5$ are both missing. These two reduced switches are consecutive. In the raw upper middle charge of [3331][bill] used by [3337][base] (2), a missing switch has a budget of one pair, combining its direct chord at $d$ with its possible outer XYXY exception. For the latter it must be the middle switch of five actual alternating diameter cells and both adjoining switches must be unit: see the literal five-cell local ownership in [3306][local]. That geometry applies on this actual hidden-free reduction at the stated scale, not as the full-size theorem of 3306. Neither of our two changed switches can pay for an outer exception, because the adjoining switch in their direction is the other missing switch. Therefore each can spend its raw allowance only on its direct chord at $d$.

Indeed formula (2) of [3337][base] gives original raw excess at most two in this row ($M=2,r=0,t=0,\ell=3$ in that notation). The nonempty double forest saves at least one pair. If either of these two direct debits is unspent, its allowance saves one more pair, contradicting richness. Hence
$$
v_1v_4=v_2v_5=d.
$$

## The same symmetric fan, now in the upper band

Set $A=v_1,B=v_2,C=v_3,E=v_4,F=v_5$. The local equalities are $AB=BC=CH=CE=EF=D$, $AE=BF=d$, and $AH=FH=1$. In the first section of [3341][symmetry] the crossing and reflection proof uses exactly these local equalities, the short fan and the non-diameter lengths $AF,BE\le1$, not its strict lower band or the full path order. Thus write $B=(-b,0),E=(b,0),C=(0,-\sqrt{D^2-b^2}),H=(0,k)$, and $A=(a,k-s), F=(-a,k-s)$, where
$$
z=BH=EH,\quad z^2=2Dk,\quad a=(p+\delta)/(4b),\quad s=\sqrt{1-a^2},\quad
\lambda=2z^2(D-s)/D .
$$
Also $0<a\le1/2$, $z<13/25$, and with $g=b/z$ we have $g^2=1-z^2/(4D^2)>93/100$. Use the same identity as in [3341][symmetry], with the slightly relaxed upper-band estimate
$$
z^2(1-s)=\frac{(p+\delta)^2}{16g^2(1+s)}
<\frac{(51/50)^2}{(93/100)(186/100)}\sigma^2
<\frac{61}{100}\sigma^2. \tag{1}
$$
Here $p+\delta<2p=4\sigma+2\sigma^2<4(51/50)\sigma$, and $s>\!86/100$.

Since $a\le1/2$, $z\ge b\ge(p+\delta)/2\ge p-\sigma^2=2\sigma$. Put $x=(z^2+p)/(2z)$, $\Delta=\lambda/(2z)$, and $t=\Delta/\sigma$. The necessary condition of [3339][word] is $x>1/2$, equivalently $z^2-z+p>0$. But the quadratic is negative at $9\sigma/4$ (use $(97/16)\sigma<1/4$) and at $13/25$ (use $p<51/625$). Convexity therefore gives $z<9\sigma/4$.

We record bounds for the exact cancellation. Since $0<\Delta\le\sigma/2$, the identity $x=z/2+ag+\Delta/2$ gives $a\ge ag> 1/2-(11/8)\sigma>89/200$. Thus $s<112/125$ and
$$
t=\frac{z(D-s)}{D\sigma}>\frac{2(1-112/125)}{26/25}=\frac15 .
$$
By (1), $t< z+(61/100)\sigma/z<9/100+61/200=79/200$. Also $x\le11/20$ by convexity in $z$ on $[2\sigma,9\sigma/4]$: the endpoint values are $1/2+5\sigma/4<11/20$ and $4/9+(97/72)\sigma<11/20$.

## Contradiction in the final range

In the coordinates with $B=(0,0),H=(z,0)$ and $C$ above the axis, the cosine-law calculation of [3341][symmetry] puts $A,X$ above that axis, since $AC,CX\le1$ and $z<13/25$. Their horizontal coordinates are $x,x-\Delta$, and their second coordinates are $Y=\sqrt{D^2-x^2}$ and $Y'=\sqrt{1-(x-\Delta)^2}$. Write $Y_0=\sqrt{1-x^2}$, $V=Y-Y_0$, $v=Y-Y'$, and $\eta=Y'-Y_0$. Then
$$
\sigma\le V\le\sigma/\sqrt{1-x^2},\quad
v\ge\sigma-x\Delta>0,\quad
\eta=\frac{(2x-\Delta)\Delta}{Y'+Y_0}>\frac{49}{100}\Delta.
$$
For the first inequality use the same denominator bounds as [3341][symmetry]. For the second, $Y^2-(Y')^2\ge p-2x\Delta>0$, $Y+Y'\le D+1$, and $D+1>2$. For the third, $2x>1$, $\Delta\le\sigma/2<1/50$, and $Y'+Y_0\le2$. Consequently
$$
\eta(V+v)>
\frac{49}{100}t\bigl(2-(11/20)(79/200)\bigr)\sigma^2>
\frac{87}{100}t\sigma^2.
$$
As in the symmetric lower argument, subtract squares to obtain
$$
\frac{AX^2}{\sigma^2}
<\frac{400}{279}+t^2-\frac{87}{100}t
\le \max_{u\in\{1/5,79/200\}}
\left(\frac{400}{279}+u^2-\frac{87}{100}u\right)
<\left(\frac87\right)^2 .
$$
The middle inequality uses the convex quadratic on the enclosing interval. Finally $(8/7)(26/15)+((8/7)^2-1)/25<2$ and $\sqrt3<26/15$, so $m_0(m_0+\sqrt3)=2\sigma+\sigma^2$ implies $8\sigma/7<m_0$. This puts the distinct original sites $A,X$ closer than the original minimum and concludes the proof.

[base]: https://github.com/blakestone-x/math/blob/cc98c9db876ac15c0e3549ba52201e2fe271bf3c/Erdos-132-convex-lattice/one-hidden-four-surplus-w18-3337/theorem.md
[zero]: https://github.com/blakestone-x/math/blob/b53caf39aaa1614afb60befaba0bfb44aa505592/Erdos-132-convex-lattice/four-surplus-w18-endpoint-parity-3335/theorem.md
[word]: https://github.com/blakestone-x/math/blob/1429bd326a45cea4b54e09d096d942b542844e5c/Erdos-132-convex-lattice/five-double-quadratic-chord-w18-3339/theorem.md
[bill]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[local]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[symmetry]: https://github.com/blakestone-x/math/blob/fb883715b44153dc9b99f3cb1fed9c5623ff9d4f/Erdos-132-convex-lattice/close-central-hidden-fan-lower-nineteen-3341/theorem.md
