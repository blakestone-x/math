# A rare first or second distance at the limiting annular width

Let $S$ consist of $n\ge5$ distinct planar sites. Scale its shortest distance to $1$, write $d$ for its second-shortest distinct distance, and let $\mu(z)$ count unordered pairs at distance $z$. Let $O$ be any point, possibly a site. Put
$$
          h=\sin72^\circ,\qquad f=(1+\sqrt5)/2 .
$$

**Theorem.** If all positive radii about $O$ lie in the interval
$$
                    [r,r+w],\qquad r\ge600,\qquad
                    w\le h+\frac1{5r},                         \tag{1}
$$
then $\min\{\mu(1),\mu(d)\}\le n$. In particular this includes $w=h$ itself, and the range $w\le h+.04/r$.

The [projection bound 2069](../annular-projection-bound-2069/theorem.md) gives the first-two conclusion for every fixed width below $h$ at sufficiently large inner radius. The [ladder construction 2074](../annular-projection-threshold-sharpness-2074/theorem.md) defeats that conclusion at arbitrarily large inner radii for every fixed width above $h$. Thus (1) supplies the equality case, with a positive finite-radius margin. No optimality of $1/5$, nor any obstruction to rarity at other ranks, is asserted.

We prove a stronger local fact at $d=f$: the number of pairs at distance $f$ then cannot exceed the number of noncentral sites under (1). Our only use of [2075](../annular-near-critical-two-rank-optimum-2075/theorem.md) is its conclusion that if both first lengths are nonrare then $d=f$, since
$$
           w+2/r\le h+2.2/600<.955 .
$$
Consequently the local fact proves the theorem. The argument does not assume any lower bound on the angular density of sites, nor any bound on the number of distinct radii.

## 1. A pair of outgoing $f$-edges

In the remainder suppose $d=f$, so that every positive length is $1$ or at least $f$. Put
$$
         s=\cos72^\circ=1/(2f),\qquad q=f-s=1+s .
$$
In particular $q-s=1,\ sq=f/4,\ (q,h)=f(\cos36^\circ,\sin36^\circ)$. We use exact decimals; elementary bounds are collected below.

No $f$-edge uses $O$; no two positive sites have the same ray since $w<1$; and $f<2r$ excludes opposite rays for an $f$-edge. Orient each such edge along the counterclockwise minor arc about $O$. All outgoing vectors at $X$ are in the forward open half-plane, with positive component on the counterclockwise tangent. If $X$ and $Y$ have radii $x,y$, the component along the outward radial unit vector at $X$ is
$$
           y-x-\frac{|XY|^2-(y-x)^2}{2x}.
$$
Thus the radial components of the outgoing $f$-vectors, together with zero, have span less than $.955$. Each makes angle less than $37^\circ$ in magnitude with the tangent since $f\sin37^\circ>.955$.

Two such vectors subtend an angle of at least $36^\circ$, since $2f\sin18^\circ=1$. A separation of $60^\circ$ or greater is impossible: even the least radial span for two directions separated by $60^\circ$ within $37^\circ$ of tangency exceeds $.955$, since the two offsets would have opposite signs and magnitudes at least $23^\circ$, giving span at least $2f\sin23^\circ$. So two targets must be at distance $1$, giving separation exactly $36^\circ$. There are at most two outgoing edges at $X$.

Call $X$ a **double start** if there are two. Choose one of the two radial signs so that the directions of its outgoing edges $XY,XZ$, measured from the forward tangent toward that signed radial axis, have offsets $\theta,\theta+36^\circ$ with $\theta\ge-18^\circ$. Then
$$
                             |\theta|<1^\circ .                \tag{2}
$$
The upper bound follows from $37^\circ$; if $\theta\le-1^\circ$, the two radial components have difference $2f\sin18^\circ\cos(\theta+18^\circ)\ge\cos17^\circ>.955$.

Take Cartesian coordinates with origin $X$, first axis along $XY$ and second toward $Z$. Thus
$$
             X=(0,0),\quad Y=(f,0),\quad Z=(q,h),\quad
             O=(a,\pm b),\quad |a|<.019r,\quad b>.999r .     \tag{3}
$$
Indeed $|a|\le(r+1)\sin1^\circ$ and $b\ge r\cos1^\circ$. Either choice of handedness is allowed. At $Y$ or $Z$, any outgoing $f$-vector has angle in $(-39^\circ,39^\circ)$ relative to the first axis, measured toward the second: the local tangent rotated by at most $2\arcsin(f/(2r))<1^\circ$ since $X$, and we use (2).

## 2. Which side can contain the origin?

The following quantitative observation is the source of the endpoint improvement. Suppose a point $P$ on a horizontal line has coordinates $(p,0)$ and two higher points at height $h$ bracket its abscissa at offsets $-s,q$, or $-q,s$. In these coordinates let the origin of the annulus be $O=(a,-B)$, where $B>.997r,\ |a-p|\le .025r$. It is impossible that $|OP|\ge r$ and **both** higher points have radius at most $r+w$. The higher points may be virtual, not sites.

Indeed put $t=a-p$; reversing the horizontal axis lets us take the offsets $-s,q$. The larger squared radius of the higher points exceeds $(|OP|+h)^2$ by
$$
 \begin{aligned}
 D
 &=\max\{(t+s)^2,(t-q)^2\}-t^2-2h(\sqrt{B^2+t^2}-B)\\
 &\ge sq+2s(|t|-1/2)_+-\frac{t^2}{.997r} > .403 .             \tag{4}
 \end{aligned}
$$
Here $u_+=\max(u,0)$. The maximum of the two affine differences attains its minimum $sq$ at $t=(q-s)/2=1/2$; the two slopes have magnitudes $2s,2q$. For the final bound use $sq=f/4>.4045$ and
$$
       t^2\le 1/4+(.025r+1/2)(|t|-1/2)_+,\qquad
            \frac{.025r+1/2}{.997r}<.03<2s .
$$
But (1) would give
$$
           D\le(r+h+1/(5r))^2-(r+h)^2 < .401 .
$$
This proves the observation.

If $O=(a,+b)$ in (3), reflect the vertical coordinate and translate so that $Z$ is at height zero. The two higher points are $X,Y$ at offsets $-q,s$ from $Z$, and $B=b-h>.997r,\ |a-q|<.025r$. This is impossible by (4). Thus
$$
                            O=(a,-b).                           \tag{5}
$$
In particular $Z$ is outward. A second consequence of (4), with $P=Y$ and $B=b$, is
$$
                     |O-(q+f,h)|>r+w .                        \tag{6}
$$
Indeed $Z$ and this virtual point bracket $Y$ at offsets $-s,q$, and $|a-f|<.025r$.

## 3. The missing successor

If $Z$ has an outgoing $f$-edge, write its target
$$
                   W=Z+f(\cos\lambda,\sin\lambda),
                      \qquad |\lambda|<39^\circ.
$$
For $\lambda\ge0$ its squared radius differs from that of the virtual point in (6) by
$$
               2f\{(q-a)(\cos\lambda-1)+(b+h)\sin\lambda\}
                        \ \ge\ 0 ,
$$
because $1-\cos\lambda\le\sin\lambda$ and $|q-a|<b+h$. Thus $\lambda<0$. The unit vector $ZY=(s,-h)$ has angle $-72^\circ$, so $\angle YZW=72^\circ+\lambda<72^\circ$. By the cosine rule $YW<f$ and $W\ne Y$, hence $YW=1$. The same rule now gives $\angle YZW=36^\circ$. We have proved
$$
                       \lambda=-36^\circ,\qquad
                       W=(2q,0)=(f+1,0).                      \tag{7}
$$

In this case $Y$ has **no** outgoing $f$-edge. Indeed any such $YP$ would have angle $|\nu|<39^\circ$ relative to the first axis. Since $YW=1$, this gives $0<WP<f$, forcing $WP=1$ and $\nu=\pm36^\circ$. The positive sign gives the virtual point excluded in (6). For the negative sign $P=(f+q,-h)$, and
$$
              |OZ|^2-|OP|^2=4bh+f(2a-2q-f)>3r,
$$
by (3), (5) and $r\ge600$. Two squared radii in our band differ by at most $(r+w)^2-r^2<3r$, a contradiction.

## 4. No double spending

Mark $Z$ if it has no outgoing $f$-edge, and otherwise mark $Y$, which has no such edge by §3. We show that the map from double starts to marks is injective **even when different triples have vertices in common**.

Each $Z$ has radius greater than $r+.92$: from (5), its radial gain from $X$ is at least the outward component $f\sin(\theta+36^\circ)> f\sin35^\circ>.92$, using (2) and the component formula. Each $Y$ differs in radius from $X$ by at most $f\sin1^\circ+f^2/(2r)<.04$. Thus $|OY|< r+.08$, since $|OX|<r+w-.92$. Marks of opposite roles cannot coincide.

For either fixed role, at a shared mark all candidate reverse vectors to their starts have length $f$, in the backward open half-plane. For role $Y$ they make angle less than $2^\circ$ with the reversed tangent by (2) and the tangent rotation bound. For role $Z$ they make signed angles between $34^\circ$ and $38^\circ$ from the reversed tangent toward the **inward** radial axis, again by (2), (5) and the rotation bound. In either case two different starts would subtend less than $4^\circ$ at the mark, impossible for distinct points of separation at least one. This proves injectivity.

There are therefore at least as many noncentral sites with zero outgoing $f$-edges as with two. Summing outdegrees gives $\mu(f)\le |S\setminus\{O\}|$, as required. $\square$

**Reproduction.** The proof uses only elementary estimates. The accompanying [script](verify.py) checks the numerical margins by rational arithmetic; run python3 -IB verify.py and compare [replay.txt](replay.txt). It does not sample configurations or determine which contacts occur.
