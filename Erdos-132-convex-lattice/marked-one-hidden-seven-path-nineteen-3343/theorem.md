# All bands for the fully marked nineteen-point seven-path with one hidden leaf

**Theorem.** Let $S$ be 19 distinct planar sites with three largest distances $D>1>d$ and minimum at least $m_0=\sqrt{D^2-1/4}-\sqrt3/2$. Suppose the original diameter graph is a forest with exactly four nontrivial components, one of whose whole paths after suppression of strictly intermediate diameter-fan leaves is a seven-path. Suppose there is exactly one original hidden leaf, and every original switch, vacant crossed leg and occupied arm is unit. Then two distances each occur on at most 19 unordered pairs. Actual cuts and pins are permitted. This does not treat missing original marks or unrestricted Erdős #132.

## Original and reduced accounts

The chosen retained seven-path and the three other components provide five genuinely induced diameter edges (choose the first and fourth path edges and one from each other component). By the head exchange in [3336][lower], $D\le\sec(\pi/10)<263/250$. Thus for $p=D^2-1,\delta=1-d^2,\sigma=D-1$, we have $\sigma<.052$, $p<.107$, and $m_0>\sigma$. The original weak minimum excludes selected seams. The diameter is rare, so assume both $1,d$ are rich. The two extreme ranges $\delta\ge p$ and $\delta\le2p/3$ follow by the original arguments of [3331][deletion] and the local scale checks of [3336][lower]: the low-deficit bound is $19-(a-u)-c-2h-1<0$ since the retained active population is at least 13. For the high extreme the original arbitrary-forest theorem used in [3331][deletion] includes hidden leaves.

Use the notation of [3331][deletion]: $a=14+T+y$ active sites, $T$ other nonbare components, $y\ge0$ with $y=0$ if $T=0$, $q$ occupied jumps, $c=2q+x$ cut sites, $e,j,i$ singles, doubles and pins, $f=4-q-j$, and $F$ all sites outside actives and cuts. Original richness and population with one hidden leaf and no absent marks give
$$
f+i\le1-T,\qquad e+2i+q+x+2T+y\le2. \tag{1}
$$
In particular $j\ge3-q+T+i>0$. Delete the hidden leaf $H$; by [3331][deletion], the actual three ranks, weak minimum, ordinary lists, supports, leg and arm marks are preserved (unit loses at most two and $d$ at most four pairs). Let $M'$ count reduced missing marks, all switches, and $\ell$ count $d$-pairs lost on deletion. Then $M'\le2$ and $\ell\le4$; the latter is at most two to actives/cuts and at most one to an isolate supported at each of the two actual fan extremes. The original excess is the reduced excess plus $\ell-1$.

On the reduced set, the five-witness local charges of [3336][lower] and [3338][upper] have the same scale, minimum, true active/cut witnesses, and unchanged occupied list status. For the strict lower middle, allow a potential rebate on each of the three strict centers, using [3292][window]'s marked four-edge argument. Its actual four-edge neighborhood needs only its two genuine local marks, and the same cosine identity yields $C_0>\sqrt3/2-p/2>4/5$ at $p<.107$. The proof of $\delta/p<1/(2C_0)$ if a single ties both true flanks is therefore unchanged. A missing switch damages at most two potential rebates in total across strict and terminal positions as in [3293][damage]. Counting the three potential strict rebates and their damage, the raw strict lower bound is
$$
\mu'(d)-18\le |F|-12+a_\star-3+f+3M'+i,
$$
where $a_\star\le T$ is the number of reduced nonbare stars. This uses precisely the ordinary/strip, terminal and pin bounds of [3336][lower], adding only the checked local strict-window credit and its damage. With $|F|=5-T-y-c$ and (1), restoring $H$ gives original excess at most $-10-T-y-c+3M'+\ell\le0$.

## No strict single is restored in the upper middle

Suppose $p-2\sigma^2\le\delta<p$. If $T=1$ then (1) already forces $e=0$. Otherwise $H$ belongs to the chosen path; let its pivot be $v_m$, $2\le m\le6$. In the true lifted row of its extreme mates the order is $v_{m-1},H,v_{m+1}$. No cut is inserted inside this run. At a strict center unaffected by that run, the usual two-mark upper comparison of [3289][marked] still uses its actual original witnesses. For a single the true unit ray's cosine to a flank of span $z$ exceeds the reference cosine from a real diameter mate a unit from that flank, since their difference is bounded below by
$$
\frac{\sigma z^2+D\delta-p}{2Dz}>0
$$
using $z\ge m_0>\sigma$ and $D\delta-p\ge-\sigma^3$.

At the strict fan pivot $v_m$ the two actual flanks $v_{m-2},v_{m+2}$ are both unit to the **same** real hidden mate $H$: these are the two original end switch diagonals. Both flank angle gains would use that same ray, so a single is impossible. At a strict adjacent center $v_{m+1}$ the original flank pair is $H,v_{m+3}$; use the actual five sites $H,v_m,v_{m+1},v_{m+2},v_{m+3}$ and the passed real mark $Hv_{m+2}=1$. The signed-ray proof of [3321][onegood] is applied literally to this local wedge, as in [3337][strictsingle]; its scale conditions are the ones checked at five witnesses in [3338][upper]. Reflect for the left adjacent center. When a named strict center does not exist, there is no associated test to make. Where a flank moves from an old extreme to $H$, the unit ray is still inside the actual wedge: the new flank through $H$ shares a diameter mate with its center, so makes angle greater than $\pi/3$ with that mate ray, whereas the actual unit ray lies within $\arccos(D/2)<\pi/3$ of that real diameter ray. The active row puts the new flank on the same side of the mate ray as the flank it replaces. The other flank is unchanged. If the neighbors do not change, the reduced inside-wedge comparison applies directly. No positive support arc at $H$ is required.

The same upper comparison of [3289][marked] forbids singles at genuine bare ends, and at both terminal leaves: at a leaf the real mate is at $D$ from the true seam sibling, at one from the other flank, and the first reference cosine is then $z/(2D)$, again strictly smaller than the unit-ray bound. A terminal pivot retains the common real mate exactly one from both flanks unless it is itself the pivot of the hidden fan: the outside flag is its original actual leg/arm, and the inside flag uses the original seam neighbor (for example, $v_1H$ at $v_2$ when $m=3$). Thus for $T=0$ there are no singles when $m=3,4,5$. For $m=2,6$ the only possible single support is that actual terminal pivot. These are comparisons on the original real neighbors, not uses of a hidden-free no-single theorem on a set with a hidden leaf.

## Upper charge

As no restored strict center is occupied, the actual supported graph on the reduced set is a forest by [3338][upper]'s local host and empty strict center test. In particular its nonempty doubles save at least one internal pair. All arms and vacant legs are genuinely marked; the same pin-placement rule forbids any pin tie to the supported sites, and by (1) there is at most one pin. Hence one further internal pair is saved if $i=1$. The raw upper count of [3338][upper] and [3331][deletion] gives after restoration and these savings
$$
\mu(d)-19\le M'+k+i+\ell-5-I, \tag{2}
$$
where $k\le e$ counts extra full columns, and $I\ge0$ is any independently counted idle-base credit. We need only $I=0$. Indeed the charges before restoration are $M'+k+2i-3$ with the $|F|$ internal allowance, then add $\ell-1$ and subtract $1+i$.

If $T=1$ and $H$ lies on the other star, that star has no switches and $M'=0$, $\ell\le4$, $k=i=0$. Otherwise $H$ lies on the chosen path. If $m=2,6$, there is at most one changed switch, only one possible extra full column, and at most one eligible isolate-support extreme (the terminal leaf), so $M'\le1$, $k\le1$, $\ell\le3$. If $i=1$, (1) forces $e=0$ and $k=0$. Hence (2) is nonpositive. For $m=3,4,5$ we have $k=0$ and $\ell\le3$; at $m=4$ both extremes are strict, so in fact $\ell\le2$. Thus the only possible excess requires $i=1,M'=2,\ell=3,m=3$ or $5$. Here (1) forces $T=q=x=e=y=0$ and $j=4$.

Reflect to take $m=3$ and the lost isolate pair $HX=d$ with a genuine double supported at $v_2$. The changed switches of the reduced word are consecutive, with original flags $v_1H=Hv_5=1$. Since each of these adjacent missing switches needs its neighboring mark unit in order to use an outer XYXY debit, neither has such an extension, by the local word count at the five-witness scale in [3338][upper]. Any unused direct debit decreases (2) by one. Thus $v_1v_4=v_2v_5=d$ is forced.

## Symmetric local contradiction at the five-witness scale

Put $A=v_1,B=v_2,C=v_3,E=v_4,F=v_5$, with $HX=d$ and $BX=1$. The local reflection and identities of [3341][symmetry] apply to these exact equalities independently of the band. In its symmetric coordinates write $z=BH=EH$, $a$ for the horizontal coordinate of $A$, $s=\sqrt{1-a^2}$, $b=BE/2$, and $g=b/z$. Then
$$
a=(p+\delta)/(4b)\le1/2,\quad
z<13/25,\quad g^2=1-z^2/(4D^2)>93/100,\quad
p-\delta=2z^2(D-s)/D .
$$
Use $x=(z^2+p)/(2z)$, $\Delta=(p-\delta)/(2z)$, $t=\Delta/\sigma$ in this local paragraph (not the cut-excess variable of (1)). In the coordinates of [3341][symmetry] based on $B,H$, $A$ and $X$ have first coordinates $x,x-\Delta$ and strictly positive ordinates $Y=\sqrt{D^2-x^2},Y'=\sqrt{1-(x-\Delta)^2}$ by the same cosine-law check with $AC,CX\le1$ and $z<13/25$. Set $Y_0=\sqrt{1-x^2}$ when $x\le .565$, $V=Y-Y_0$, $v=Y-Y'$, $\eta=Y'-Y_0$.

If $x\le1/2$, the upper band gives $0<t\le\sigma/z\le x$ and $\Delta< x$. As in [3339][local], $V\ge\sigma$, $v\ge\sigma-x\Delta$, and $\eta\ge(1-\sigma/2)\Delta^2/\sigma$ from $2x-\Delta\ge(2-\sigma)t$, $Y'+Y_0\le2$. Hence $\eta(V+v)>\Delta^2$ because $V+v\ge(2-1/4)\sigma$ and $(1-.052/2)(2-1/4)>1$. Thus $AX<V\le m_0$ as in [3339][local]. If $x>1/2$ and $\sigma\le1/25$, the local tail proof of [3342][tail] applies without other path or ledger hypotheses (its strict scale check still holds at $\sigma=1/25$ by the displayed strict rational margins, $p+\delta<2p$, and the same true equalities).

It remains to verify the extra scale $1/25<\sigma<13/250$ with $x>1/2$. Set $\lambda=p-\delta$. Since $z\ge b\ge(p+\delta)/2\ge2\sigma$ and $z^2-z+p>0$, we have $z<(47/20)\sigma$: the quadratic is negative at $(47/20)\sigma$ by $(((47/20)^2+1)(13/250))<7/20$, and at $13/25$ by $p<.107$, and is convex. Here $g^2>.93$, $s>.86$, and $p+\delta<4(513/500)\sigma$, so
$$
z^2(1-s)=\frac{(p+\delta)^2}{16g^2(1+s)}<.61\sigma^2 .
$$
Consequently $t=z(D-s)/(D\sigma)<z+.61\sigma/z<.428$, and $\Delta\le\sigma/2<.026$. Convexity of $x=z/2+p/(2z)$ on $[2\sigma,(47/20)\sigma]$ gives $x\le.565$: check the endpoints $1/2+5\sigma/4$ and $20/47+(47/40+10/47)\sigma$.

Also $a\ge ag=x-z/2-\Delta/2>x-(57/40)(13/250)$. Thus if $1/2<x\le.55$, then $a>.4259$, $s<.906$, and $t>2(.04+.094)/1.052>1/4$. If $.55<x\le.565$, then $a>.4759$, $s<.88$, and $t>2(.04+.12)/1.052>3/10$. In both cases $x-\Delta>0$; the vertical estimates again give $V\ge\sigma$, $V\le\sigma/\sqrt{1-x^2}$, $v\ge\sigma-x\Delta$, and $\eta>(.974/2)\Delta$. Therefore
$$
\eta(V+v)>\tfrac{.974}2(2-.565\cdot.428)t\sigma^2>.855t\sigma^2 .
$$
For each of $(x_{\max},t_{\min})=(.55,1/4)$ and $(.565,3/10)$, the convex quadratic in $t$ gives
$$
\frac{AX^2}{\sigma^2}<\frac1{1-x_{\max}^2}+t^2-.855t
\le \max_{u\in\{t_{\min},.428\}}
\left(\frac1{1-x_{\max}^2}+u^2-.855u\right)<(8/7)^2 .
$$
All finite decimals in these estimates are rational. Since $(8/7)(26/15)+((8/7)^2-1)(13/250)<2$ and $\sqrt3<26/15$, we have $8\sigma/7<m_0$. This gives the same contradiction in the final pin row and proves the theorem.

[deletion]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[lower]: https://github.com/blakestone-x/math/blob/1d7e11dc7cea994e2bcc96207a29f78f473d1291/Erdos-132-convex-lattice/five-witness-seven-path-lower-through-19-3336/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/54043d73ab1158009435935d4cb18350e8aab82f/Erdos-132-convex-lattice/five-witness-seven-path-all-deficits-through-19-3338/theorem.md
[window]: https://github.com/blakestone-x/math/blob/db4356b0a51442ec134cd62f1c7eedb88f989831/Erdos-132-convex-lattice/fully-marked-lower-middle-interior-3292/theorem.md
[damage]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[marked]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
[onegood]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[strictsingle]: https://github.com/blakestone-x/math/blob/cc98c9db876ac15c0e3549ba52201e2fe271bf3c/Erdos-132-convex-lattice/one-hidden-four-surplus-w18-3337/theorem.md
[symmetry]: https://github.com/blakestone-x/math/blob/fb883715b44153dc9b99f3cb1fed9c5623ff9d4f/Erdos-132-convex-lattice/close-central-hidden-fan-lower-nineteen-3341/theorem.md
[local]: https://github.com/blakestone-x/math/blob/1429bd326a45cea4b54e09d096d942b542844e5c/Erdos-132-convex-lattice/five-double-quadratic-chord-w18-3339/theorem.md
[tail]: https://github.com/blakestone-x/math/blob/dd0f504a672452dd3527965d84f852c4bf385dc2/Erdos-132-convex-lattice/complete-one-hidden-w18-3342/theorem.md
