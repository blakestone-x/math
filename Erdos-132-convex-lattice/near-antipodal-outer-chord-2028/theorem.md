# A near-antipodal outer chord forces two rare lengths

**Theorem.** On two concentric circles of radii $1$ and $0<t<1$, take nonempty finite point sets $A,B$, respectively. Write $a=|A|\ge6$, $b=|B|$, and allow the common center as an optional additional point, so $n=a+b+\epsilon$ with $\epsilon=0$ or $1$. Let $\alpha$ be the smallest minor angular separation between sites of $A$. Suppose $A$ realizes a chord at an angle
$$
                   \pi-\delta,\qquad 0<\delta\le\alpha ,
$$
whose length is strictly below the diameter of the entire set. Then at least two distinct positive distances occur on at most $n$ unordered pairs each.

In particular it suffices that there be two **distinct** outer chord angles in $[\pi-\alpha,\pi]$: choose the smaller one. There is no population ordering, no required antipodal symmetry, and no rotation or density condition on $B$. This is a sufficient condition toward [Erdős #132](https://www.erdosproblems.com/132). The proof uses directional slots and consecutive gaps, not a finite classification.

Call a length rare at multiplicity at most $n$. The diameter is rare: as an axis rotates once, the maximizing and minimizing vertices change at most $n$ times each, and every ordered diameter pair uniquely realizes both extrema in its direction. Thus at most $2n$ ordered diameter pairs occur. Suppose for contradiction that all other lengths are nonrare.

Let $d=2\sin(\alpha/2)$ be the shortest $A$-chord, $m$ the shortest length in the entire set, and $y=2\cos(\delta/2)$ the specified nondiametral chord. Since $\alpha\le2\pi/a\le\pi/3$,
$$
               d\le1,\qquad \sqrt3\le y<2 .
$$
For any one positive length each shell contributes at most its population in within-shell pairs, by circle intersection. Thus $y$ must have a mixed ($A$–$B$) occurrence since it has no center pairs. In particular
$$
              t\ge y-1\ge\sqrt3-1>1/\sqrt2,\qquad
              d^2\ge4-y^2\ge 4-(1+t)^2.                         \tag{1}
$$

## 1. Removing directed slots at the long chord

We claim $m<td$. Suppose instead $m\ge td$. For a mixed pair of angular separation $s\in[0,\pi]$, set
$$
                    L(s)^2=1+t^2-2t\cos s .
$$
Every mixed pair at $y$ has the same separation $\pi-\xi$ with $0\le\xi<\pi/2$. Then
$$
  L(\xi)^2=2(1+t^2)-y^2\le d^2-2(1-t^2)<t^2d^2\le m^2 .
$$
Here $L(\xi)$ is a formal value only. No reflected site is assumed. By strict monotonicity, every actual mixed pair has separation strictly greater than $\xi$. We also have $\xi<\delta$, since $L(\pi-\delta)<2\cos(\delta/2)$ for $t<1$.

Write $E_A,E_B,Q_y$ for the within-$A$, within-$B$ and mixed counts at $y$. For $\xi<\delta/2$, a site of $B$ cannot have two contacts at $y$ in $A$: the two possible rays are separated by $2\xi<\alpha$ (one ray if $\xi=0$). Also $y>2t$. Indeed, writing $c=\cos(\delta/2)$, if $t\ge c$ then
$$
      \cos\xi=\frac{4c^2-1-t^2}{2t}
         \le \frac{3c^2-1}{2c}<c ,
$$
which forces $\xi>\delta/2$. Thus in this case $E_A+E_B+Q_y\le a+0+b$, impossible.

For $\xi\ge\delta/2$, each mixed contact from an outer angle $u$ to an inner angle $v=u\pm(\pi-\xi)$ prevents the corresponding within-$A$ contact at $u\pm(\pi-\delta)$, because that candidate would have angular distance $\delta-\xi\le\xi$ from $v$. These are **signed slots at the initial vertex**. Different mixed pairs with the same $u$ use different signs, so no slot is charged twice. This proves
$$
                              2E_A+Q_y\le2a.                    \tag{2}
$$
If $y>2t$ then $2E_B+Q_y\le2b$ just by $E_B=0$ and the two possible mixed directions per inner vertex.

Otherwise write $y=2t\cos(\xi_B/2)$, $0\le\xi_B<\xi$. For the strict inequality, the separation $\pi-\xi_B$ at which two inner sites have length $y$ is obtuse or straight, and replacing one radius $t$ by $1$ strictly increases that length. Now reverse each mixed incidence and use the sign in $u=v\pm(\pi-\xi)$. The inner slot at $v\pm(\pi-\xi_B)$ is impossible: it is within $\xi-\xi_B\le\xi$ of $u$. For $\xi_B>0$ this again charges distinct signed slots. If $\xi_B=0$, the single antipodal candidate is absent whenever any mixed contact occurs at $v$, while with no mixed contact its within-$B$ degree is at most one. Either way $2E_B+Q_y\le2b$.

Adding this to (2) and halving contradicts nonrarity at $y$. We have proved
$$
                          m<td\le t.                           \tag{3}
$$

## 2. The shortest gap and the equilateral exception

By (3) the shortest pairs have no center or within-$A$ contributions. They must include mixed pairs. Write $Q$ for the mixed count at $m$, $\gamma$ for their angular separation, and
$$
                \eta=2\arcsin(m/(2t))\in(0,\pi/3)
$$
for the separation giving inner chord $m$. All mixed separations are at least $\gamma$, where $0\le\gamma<\pi/2$ by $m<t$. All within-$B$ separations are at least $\eta$.

If $Q\le a$ then $m$ is already rare. Otherwise some outer sites have two mixed contacts each, at offsets $\pm\gamma$ with $\gamma>0$. Their minor inner gaps have width $2\gamma\ge\eta$ and empty interior in the $B$ order, since an intervening site would give a shorter mixed pair. Distinct such doubles determine distinct gaps because the midpoint ray determines the outer site. For $2\gamma>\eta$, every double accounts for one gap not realizing $m$. Each within-$B$ shortest pair uses a consecutive gap of size $\eta$ (for $b=2$ use the shorter gap). Thus if there are $c$ doubles, at most $a+c$ mixed and $b-c$ inner shortest pairs occur. This too is impossible.

It remains that $2\gamma=\eta$. A double gives an equilateral triangle with one outer and two inner vertices. Its altitude and half-base give
$$
   1-t\cos\gamma=\sqrt3\,m/2,\quad t\sin\gamma=m/2,\quad
   t=\frac1{\cos\gamma+\sqrt3\sin\gamma},\quad
   1-t^2=\sqrt3\,m-m^2 .
$$
Since $\gamma<\pi/6$ and $t>1/\sqrt2$ by (1), the increasing denominator forces $\gamma<\pi/12$. Hence $m=2t\sin\gamma<2\sin(\pi/12)<1/\sqrt3$, and
$$
          d^2\ge4-(1+t)^2>2(1-t^2)=2\sqrt3m-2m^2>4m^2.         \tag{4}
$$

## 3. A second inner step pays for the doubles

No inner site can have two mixed shortest contacts: their outer chord would have length $2\sin\gamma=m/t<d$ by (3). Thus $Q\le b$, and also $Q\le2a$. Let $g$ count the consecutive counterclockwise gaps of $B$ not equal to $\eta$. There are exactly $b-g$ inner shortest pairs. Nonrarity gives
$$
            Q>a+g,\qquad g<\min(a,b-a)\le b/2 .                \tag{5}
$$
There must therefore be two cyclically adjacent $\eta$ gaps, since otherwise each $\eta$ gap could be assigned its distinct non-$\eta$ successor. Here $b>a\ge6$. The length
$$
                      d_2=2t\sin\eta
$$
is **realized** between their extreme sites, since $2\eta<\pi/3$. It is smaller than $t$ and smaller than $2m<d$ by (4), so receives neither center nor outer pairs.

Write $g_2$ for the number of gaps of size $2\eta$, and $g'=g-g_2$. Every inner pair at $d_2$ uses either one $2\eta$ gap or two successive $\eta$ gaps, because the minimum separation is $\eta$. The within-$B$ count at $d_2$ is therefore at most $g_2+b-g$.

The unique mixed separation $\omega$ for $d_2$, whether occupied or not, satisfies
$$
                           3\gamma<\omega<5\gamma .
$$
Indeed, with $c=\cos\gamma,\ s=\sin\gamma$,
$$
 \begin{aligned}
  L(3\gamma)^2-m^2&=8tcs^2,\\
  d_2^2-m^2&=4t^2s^2(4c^2-1),\\
  L(5\gamma)^2-m^2&=8tcs^2(4c^2-1).
 \end{aligned}
$$
The first is strictly smaller than the second since $t(4c^2-1)>2c$ is equivalent to $\cos(2\gamma)>\sqrt3\sin(2\gamma)$; the last is larger since $2c>t$. Monotonicity of $L$ on this range proves the claim.

Use two signed slots at each outer site, one for each angular direction. A slot containing both an inner site at offset $\pm\gamma$ and another at the same-sign offset $\pm\omega$ uses a directed inner gap of width
$$
                         \eta<\omega-\gamma<2\eta.
$$
There is no intermediate inner site by separation. A given directed gap is charged at most once: the initial ray and the sign determine the outer ray by reversing the $\gamma$ step. Each undirected gap can be used in either direction, so at most $2g'$ slots are occupied at both lengths. Since $Q$ slots are occupied at $m$, the mixed count at $d_2$ is at most $2a-Q+2g'$.

Adding the two bounds gives
$$
        \mu(d_2)\le b-g+g_2+2a-Q+2g'=b+2a-Q+g'<a+b
$$
by (5). This is a second rare length, finishing the proof.
