# Three local tests on a diameter path

Basis for the [path account](theorem.md). Orient a component as
$v_0,v_1,\ldots,v_t$, successive distances $D$, even and odd vertices in increasing order on the two rows. For an interior vertex $U=v_k$ write $P=v_{k-1}, Q=v_{k+1}$, and when present $T=v_{k-2}, V=v_{k+2}, R=v_{k+3}$. Thus $P,U,Q,V$ in this appendix are four consecutive path vertices. Pair names may stand for distances. The two active rows have orders
\[
             \ldots,P,Q,R,\ldots,\qquad \ldots,T,U,V,\ldots .
\]
In the first two tests the reflected statements use the reversed path. In the third test $T$ is required, but $R$ is not. Every comparison includes $\delta=p$.

## 1. A selected seam has a private pool of at least two units

At pivot $U$ put $x=PQ$, use the coordinates
\[
 P=(-x/2,0),\quad Q=(x/2,0),\quad U=(0,H),\quad
 H=\sqrt{D^2-x^2/4},\quad A_0=\sqrt{1-x^2/4},\quad
 J=(0,A_0),\quad t_0=H-A_0=p/(H+A_0).
\]
Here $x<d$, and $J$ is strictly in $PQU$. For any site $Y$ other than $P,Q,U$ and either extra mate $T,V$ that exists, the two unit disks at $P,Q$ give $Y_y\le A_0$, whence $YJ<YU\le1$. At the extra mate $V$, set $y=UV$, $x=2D\sin(\alpha/2), y=2D\sin(\beta/2)$. As in [H1 geometry §1](../high-deficit-one-diameter-hinge-2054/geometry.md),
\[
             VJ^2=y^2+t_0^2-2yt_0\sin((\alpha+\beta)/2)<1
\]
since $y^2<d^2\le 1-p$ and $t_0^2<p^2/3$. Reflect at $T$. Thus $J$ covers all sites by its unit disk, has only $P,Q$ as unit partners if selected, and cannot be tight at any pin in $I$. At two successive pivots selected junctions cannot coexist: their geometric separation is $>d$ by the secant estimate of H1 geometry §1 applied just to those four consecutive vertices. This test is independent of any further mates at the two ends.

Assume $J$ selected. Any inactive site $X=(u,v)$ on $C_U$ has $XJ\le d$, so
\[
 \delta\le1-XJ^2=p-2t_0 v,\qquad
 v\le0,\qquad u^2=1-(H-v)^2\le x^2/4-p<x^2/4.                  \tag{L1}
\]
In particular $x\ge2\sqrt p$. The direction from $U$ lies strictly between $UP,UQ$. For $v=0$ one has $\delta=p,\ XJ=d$ and $X$ strictly in segment $PQ$. These sites are singles of $E$: they cannot be cut sites because an exposed site with that direction would insert between the consecutive leaves or pivots $P,Q$ in the active hull, a seam with no cuts. The possible second supports at either end of the arc are absent: a neighboring seam junction is excluded by noncoexistence, an ordinary junction lies beyond the corresponding facing radial step, not strictly between the two steps, by the facing matching comparison. No such $X$ can be marked, since both radial steps lie strictly inside each enclosing $d$-disk at a pin of $I$.

We claim that in the graph of $d$-pairs on $B$ all edges incident to
\[
                       \mathcal C_U=\{J\}\cup(F\cap C_U)
\]
are edges **inside it**, joining $J$ to a position on $C_U$. Indeed every $B$ neighbor of $J$ at $d$ must have $YU=1$ since $YJ<YU$. For $X\in F\cap C_U$ a neighbor on the same support is impossible by boundary locality in a matching restriction keeping $U$. A neighbor $Y$ satisfying $YU,YP,YQ\le d$ is impossible by the two radial steps from $U$ toward $P,Q$: both are strictly within $d$ from $Y$, and $X$ is strictly between them on the short unit arc, so is strictly within $d$ as well. The remaining possibility other than $J$ has, up to reflection, $YP=1,\ YQ\le d$. Then
\[
          Y_x\ge\delta/(2x)>0,\qquad Y_y>0 .
\]
The latter follows from $YU\le1$: with $Y_y\le0$ one would get $YU^2\ge1+D^2-x>1$ by projecting the unit vector $PY$ onto $PU$. Thus $PY$ points strictly between the positive horizontal and $PJ$. Since $PX$ points right at nonpositive slope, the angles satisfy $0<\angle XPY<\angle XPJ<\pi$. Hence $XY<XJ\le d$, also at $v=0$. This proves the claim.

Each $X$ above is unavailable for any **ordinary** degree debit. For a terminal pivot, a vacant ordinary slot at $U$ would need $XL=d$ at the neighboring active $L$ outside this component. Here $LQ\le d$ if $P$ is the facing mate; if $LP=1$ the preceding angular proof with $Y=L$ gives $XL<d$, otherwise the two radial steps do. Reverse on the other side. An occupied slot has no positive degree debit. An interior pivot has no ordinary slot.

Writing $z_Y=2-\deg_{d,B}(Y)$, the total reserve is therefore
\[
    \sum_{Y\in\mathcal C_U}z_Y
       =2+2|F\cap C_U|-2\deg_{d,B}(J)\ \ge\ 2.                 \tag{L2}
\]
These pools are disjoint: their nonjunction members are singles with the particular active support $U$; the selected junctions have two supports and each belongs to just its own seam. Junctions two pivots apart might appear to share a support position, but such a position would need both pivot supports, hence would be the intermediate seam junction, already excluded. A selected seam junction itself never consumes an ordinary degree debit: at a terminal side compare with the facing pivot by the strict projection above if the leg is below one, otherwise use the bad direction for a good slot (M (9)); a seam junction is not an ordinary-jump junction.

## 2. A dual inward use and the strict height split

Suppose $P,U,Q,V,R$ are consecutive, so the two windows $P,U,Q,V$ and $U,Q,V,R$ can request charges at a single $X$ supported by $Q$. Assume
\[
             PV=UR=d,\qquad QX=1,\quad XP=XR=d.                 \tag{L3}
\]
Then neither $U$ nor $V$ can have **both** a selected seam junction and a selected position on its own support arc.

To see this reset coordinates to
\[
 U=(-a,0),\quad V=(a,0),\quad Q=(0,H),\quad
 P=(b,B_0),\quad R=(-b,B_0).
\]
The coordinates follow by the equal diameters and (L3): $4ab=p+\delta$, $H^2=D^2-a^2$, $B_0^2=D^2-(a+b)^2$. Both heights are positive by the active order on the same side of $UV$. Thus $b>0$, $H>B_0$. The two equalities $XP=XR$ and $QX=1$ give $X=(0,H-1)$; the upper solution cannot see $U$ within one. Consequently
\[
        \delta=2ab+2(H-B_0)(1-H),\qquad
        \delta-p=4(H-B_0)(1-H).                               \tag{L4}
\]
Hence $H\le1$, with $H=1$ allowed precisely at $\delta=p$.

If the seam at $U$ is selected and there is a position on $C_U$, return temporarily to the seam coordinates of §1 and denote that height by $H_U$. From (L1), using $v\ge H_U-1$, we have
\[
 x=PQ\ge 2\sqrt p,\qquad
 \delta\le p+2\,\frac{p}{H_U+A_0}(1-H_U)
                 \le \frac{2}{\sqrt3}p ,
\]
since $H_U,A_0\ge\sqrt3/2$ and $H_U\le1$. In the present coordinates write $2a=2D\sin(\beta/2)$ and $x=2D\sin(\alpha/2)$. The $UP,UQ$ directions from the upward vertical toward the right are $(\beta/2+\alpha),\beta/2$ respectively, by the active order and the two lengths $D$. Therefore
\[
 b=x\cos((\alpha+\beta)/2)>x/2\ge\sqrt p,\qquad
 a=\frac{p+\delta}{4b}<\frac{1+2/\sqrt3}{4}\sqrt p<\sqrt p .
\]
This gives $H^2=1+p-a^2>1$, a contradiction even at equality in (L4). Reflection gives the result at $V$.

The height comparison is separate from the case where the **middle** seam at $Q$ is selected. In that case $X$ is in the pool of §1; at $H=1$ it can lie at the midpoint of $UV$, and one must use the whole pool, **not** assume $z_X=2$.

## 3. Both slots of a marked pivot are unused

An active mark at $U$ forbids inactive unit contacts there by the middle test M (5) and the three-point contradiction. The two extremes at its marking pin must see both $P,Q$ at distances above $d$. No active vertex other than $U$ can see both consecutive $P,Q$ at one, by the scan either side from its mate block. The only inactive possibility would be $J$, which cannot be tight at such a pin. Thus both extra mates $T,V$ are necessary and
\[
                          TQ=PV=1.                             \tag{L5}
\]
The pivot has two within-row neighbors $T,V$. It has no inactive unit assignment in its slots. We rule out any active assignment too.

Use the coordinates
\[
 P=(-x/2,0),\quad Q=(x/2,0),\quad U=(0,H),\quad
 T=(b,B_0),\quad V=(-b,B_0),\quad L=H-B_0 .
\]
The two sites $T,V$ have the same positive height by (L5) and the active order; $2bx=p$, $B_0^2=D^2-(b+x/2)^2$, $H^2=D^2-x^2/4$, so $L>0$. The marking pin is $(0,s)$ with $s=H-d$ since the upper possibility cannot see $P$ within $d$. The equation of its $d$-circle through $U,T,V$ and the height difference give
\[
                b^2=L(2d-L),\qquad 4Ls=p .                    \tag{L6}
\]
In particular $s>0$. As $2b=TV\le d$ by the two-step bound and $L<H<D\le\sqrt2\,d$, the smaller root satisfies $L\le(1-\sqrt3/2)d$. Set $k_*=\delta/p$. From $H^2=1+p-x^2/4$ and (L6),
\[
                4L(1+k_*)=2d+s+x^2/(4s)>2d.                  \tag{L7}
\]

Any active use of $U\to V$ must pass through a site $Y$ immediately preceding $P$ in its row, with $UY=1, VY=d$. Indeed the other possible unit neighbor just beyond $Q$ is a mate of $V$ if it exists in this component; otherwise the scan there from its own mate passes $V$ before $U$, precluding a unit. Likewise the predecessor $Y$ must be in this path and have $TY=D$: if $T$ is terminal, the scan at the preceding component from its facing mate must pass $T$ before $U$. There is no cut between $T,U$ or between $P,Q$.

Subtracting $VY^2$ from $TY^2$ gives $-4bY_x=p+\delta$. Also
\[
             TY^2-UY^2=-2bY_x+2L Y_y-bx=p .
\]
Hence $Y_y=(2p-\delta)/(4L)=s(2-k_*)$. Since $k_*\ge1$,
\[
           1=UY^2\ge(d+s(k_*-1))^2\ge d^2+2ds(k_*-1),
\]
so $4L k_*\ge2d(k_*-1)$. But $2L/d\le2-\sqrt3$ now gives
\[
          k_*\le1/(\sqrt3-1)<3/2,
\]
whereas (L7) gives $1+k_*>1/(2-\sqrt3)>3$. This contradiction leaves $U\to V$ unused; reflection leaves $U\to T$ unused. Thus the two negative weights pay the full doubled mark. No assumption on selection of the seam at this pivot was used, and its two possible selection surcharges are separately paid by (L2).
