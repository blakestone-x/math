# One-sided configurations at the two shortest ranks in an annulus

Let $S$ have $n\ge19$ distinct planar sites; fix $O$ and let $r,R$ be the smallest and largest **positive** radii about $O$. The center is optional. Normalize the shortest distance to $1$ and let $d$ be the next distinct distance. Assume
$$
               R-r\le\sqrt3/2,\qquad
               \#\{\{P,Q\}: |PQ|=1\}>n .
$$
Thus the shortest distance is nonrare. Write $d_0=\sqrt{2+\sqrt3}$ and $\varphi=(1+\sqrt5)/2$.

**Theorem.** We have $r>1.06$ and $1<d\le d_0$. If also $r\le13/4$, choose any noncentral site $X$ and either open half-plane bounded by $OX$. In this half-plane at most three sites are at distances in $\{1,d\}$ from $X$. If three occur, then $d>1.30$. Order them as $Y,Z,W$ by increasing angle **at $X$ from the outward radial ray**, on this side. Their distances must fit one of these rows:
$$
\begin{array}{c|ccc|ccc|l}
 &XY&XZ&XW&YZ&YW&ZW&\text{constraint}\\\hline
 1&1&1&d&1&\ge d&1&YW=d\iff d=d_0\\
 2&1&d&d&1&\ge d&1&d\le\varphi,\quad YW=d\iff d=\varphi\\
 3&1&d&d&\ge d&>d&1&\\
 4&d&1&d&1&1&1&d=d_0
\end{array}
$$
In particular the patterns with all six pair lengths among the two shortest can only be the four consecutive vertices of a regular unit-edge pentagon, or a unit equilateral triangle with the fourth point one unit out from a vertex on the axis of symmetry away from the opposite edge. These are necessary local alternatives; the theorem does not assert they extend to an entire set satisfying the hypotheses.

This addresses a local obstacle in the range not covered by a large-inner-radius argument toward [Erdős #132](https://www.erdosproblems.com/132). The order here is **not** assumed to coincide with cyclic order about $O$. The theorem does not bound the global multiplicity of $d$ in this range, and the one-sided counts do not include center pairs.

## 1. The two initial guards

If $r\le1.06$, two noncentral radii of difference $\Delta$ and separation angle $\theta$ satisfy
$$
 \sin^2(\theta/2)\ge
 \frac{1-\Delta^2}{4(r+.867)(r+.867-\Delta)}
 \ge\min\left\{\frac1{4(r+.867)^2},\
               \frac{1-.867^2}{4r(r+.867)}\right\}.
$$
For the last comparison subtract the proposed minimum times the denominator from the numerator; the resulting quadratic is concave and nonnegative at $0,.867$. For a slightly sharper bound use the actual width cap $c=\sqrt3/2$ in the same argument **before** rounding: the minimum becomes
$$
              \min\left\{\frac1{4(r+c)^2},\frac1{16r(r+c)}\right\}.
$$
Both terms decrease with $r$; at $1.06$ the second is smaller and is strictly greater than $(\pi/18)^2$, since $16(1.06)(1.927)(22/7)^2<18^2$. Every cyclic gap would be strictly larger than $2\pi/18$, impossible with at least $18$ noncentral sites. This proves $r>1.06$. The band width also shows no two noncentral rays coincide.

The unit graph has average degree greater than two, so choose a vertex and three of its unit neighbors. Each two neighbors are at minor angular separation at least $60^\circ$ there, with equality precisely for a unit chord. If $d>d_0=2\sin75^\circ$, each other separation must exceed $150^\circ$. Consequently each of the three cyclic gaps is either $60^\circ$ or greater than $150^\circ$ (a gap $300^\circ$ is impossible since the other two are each at least $60^\circ$). With at least two large gaps their sum with the third exceeds $360^\circ$. With at least two $60^\circ$ gaps, the two extreme rays across those gaps have separation $120^\circ$, also impossible. This proves $d\le d_0<2$.

## 2. Certified opening bounds

Use $r\in[1.06,3.25]$, and enlarge the radial band to width $.867$. Let the pin radius be $x=r+h$, $0\le h\le .867$. For an outgoing length $p\in\{1,d\}$ to a site of radius $y$, let $\theta$ be its direction angle at $X$ from the outward radial ray in the specified half-plane. Then
$$
                     \cos\theta=\frac{y^2-x^2-p^2}{2xp}.       \tag{1}
$$
These directions are distinct: if two coincide then the targets are either identical or at distance $d-1<1$. In fact no noncentral contact can be on $OX$, by the width bound and $2r>d$. For two ordered directions, let $p,q$ be the lengths in that order. The following strict upper bounds on the increase of angle follow from (1):
$$
\begin{array}{c|cccc}
 & (1,1)&(1,d)&(d,1)&(d,d)\\\hline
 1\le d\le1.30 &90^\circ&90^\circ&90^\circ&90^\circ\\
 1.30\le d\le2 &90^\circ&120^\circ&60^\circ&60^\circ
\end{array}                                                   \tag{2}
$$

Here are full details of the finite rational certificate. Partition $[1.06,3.25]$ in steps of $.05$ and $[0,.867]$ in steps of $.04$, truncating the final interval. Partition each displayed $d$ range in steps of $.02$; all intervals are closed. The constant pair $(1,1)$ needs only one check per radial box. The other three pairs use all $15+35$ intervals, relaxing the two $d$ lengths to vary independently within the same interval. This gives $44\cdot22\cdot151=146168$ boxes.

To upper-bound the first cosine put $y=r+.867$; to lower-bound the second put $y=r$. At either of these choices (1), with $z=y-x$ fixed by $h$, becomes
$$
                   z/p+(z^2-p^2)/(2xp)
$$
(or with $q$). This increases with $r$ since $|z|\le.867<1$. Thus take the upper and lower respective $r$ endpoints.

For the first cosine, at fixed $r$, $y=r+.867\ge x$. The cosine in (1) decreases with $x$ and with $p$; take the smallest $h,p$. For the second cosine $y=r\le x$. At fixed $q$ the dependence on $x$ is of the form $(y^2-q^2)/(2qx)-x/(2q)$, decreasing or concave, so the minimum is at an endpoint. At fixed $x$, the dependence on $q$ is likewise decreasing or concave. Thus use the least of the four $h,q$ corner values.

Write the resulting first upper and second lower bounds as $A/B,C/D$ with positive denominators. All four endpoint lengths in (1) meet strict triangle inequalities ($|x-y|<1$ and $x+y>2$). If $A/B\le C/D$, two ordered directions cannot occur. Otherwise the cosine of the largest allowed opening is
$$
             \frac{AC+\sqrt{(B^2-A^2)(D^2-C^2)}}{BD}.
$$
To check that it exceeds $k/l\in\{0,-1/2,1/2\}$, either $kBD-lAC<0$ or square the positive-root comparison with a strict sign. The verifier uses integer lengths in thousandths, visits all stated boxes, and discards no box except the impossible order just described.

## 3. Separation rules and the local list

Put
$$
  \gamma=\arccos(d/2),\qquad \beta=2\arcsin(1/(2d)),
       \qquad \lambda=90^\circ-\beta/2 .
$$
In particular $15^\circ\le\gamma<60^\circ$, $30^\circ\le\beta<60^\circ$ and $\lambda>60^\circ$. For the angle between any two outgoing contacts on the chosen side, the cosine rule and the absence of distances strictly between $1$ and $d$ give:
$$
\begin{array}{c|cc}
\text{lengths}& \text{target pair at }1&\text{target pair at least }d\\\hline
1,1&60^\circ&\ge180^\circ-2\gamma\\
d,d&\beta&\ge60^\circ\\
1,d\text{ or } d,1&\gamma&\ge\lambda
\end{array}                                                   \tag{3}
$$
Equality at the right threshold means target length exactly $d$. For $d\le1.30$ both $\gamma,\beta>45^\circ$ (use $2\sin22.5^\circ<1/1.30$). Thus any ordered three contacts span more than $90^\circ$, forbidden by (2). Henceforth $d>1.30$.

At most two contacts can have length one, since three require at least $120^\circ$; at most two can have length $d$, since three require at least $2\beta\ge60^\circ$. Two $d$ contacts on this side always have angular difference exactly $\beta$ by (2)–(3).

Consider any three contacts in angular order, writing their outgoing lengths as a word.

* $d11$ spans more than $60^\circ$, contradicting the $(d,1)$ bound. For $dd1$ the total is strictly greater than $\gamma$, forcing at least $\lambda>60^\circ$ between the extremes, again impossible.
* In $1d1$ the total is below $90^\circ$. If either gap is at least $\lambda$, the span exceeds $60^\circ$ and the extreme separation must be at least $180^\circ-2\gamma$. To be below $90^\circ$ this requires $\gamma>45^\circ$, and then even $\lambda+\gamma$ is too large. Otherwise both gaps are $\gamma$, and $2\gamma<90^\circ$ rules out $2\gamma\ge180^\circ-2\gamma$. Thus $2\gamma=60^\circ$. All three targets would be pairwise at distance one, and the pin would also be a unit neighbor of the two extreme targets. This would give five unit chords on four noncentral sites, impossible by the skipped-apex obstruction below.
* For $11d$, the second gap must be $\gamma$ since $60^\circ+\lambda>120^\circ$. The first must be $60^\circ$, as $180^\circ-2\gamma+\gamma>120^\circ$. The sum $60^\circ+\gamma$ exceeds $\gamma$, so $YW\ge d$; equality requires $60^\circ+\gamma=\lambda$. Here $\gamma$ strictly decreases and $\lambda$ strictly increases with $d$, and equality holds exactly at $d_0$ where $\gamma=15^\circ,\ \beta=30^\circ$. This gives row 1.
* For $1dd$, the second gap is $\beta$. If the first is at least $\lambda$, the total strictly exceeds $\lambda$, giving row 3. Otherwise the first gap is $\gamma$ and $\gamma+\beta>\gamma$ forces $\gamma+\beta\ge\lambda$. This is $d\le\varphi$, with equality exactly at $\varphi$: the left side decreases strictly, the right increases strictly, and $\gamma=\beta=36^\circ$ at $\varphi$. This gives row 2.
* For $d1d$, both gaps are $\gamma$ by the strict $60^\circ$ cap, and $2\gamma=\beta$. Thus $1-d^2/4=\sin^2\gamma=1/(4d^2)$, forcing $d=d_0$ since $d>1$. This is row 4.

For the obstruction in $1d1$, here $d=\sqrt3$. The four sites form two unit equilateral triangles sharing the side $YW$ with distinct apices $X,Z$, hence fit in the disk of radius $\sqrt3/2$ about the midpoint $P$ of $YW$. The origin cannot lie in their convex hull: if $O$ were a convex combination of the sites, their weighted mean squared distance from $P$ would equal their weighted mean squared distance from $O$ plus $OP^2$, thus exceeding one. Hence by strict separation their four directions about $O$ lie in one open semicircle.

Now use [2039, §§1–2](../radial-band-shortest-triangles-2039/theorem.md): every unit chord spans at most two cyclic gaps about $O$, and a two-gap chord has the intermediate site at strictly greater radius than its two ends. The hypotheses hold since $r>1.06$. In the order of the four chosen sites on their semicircle the extreme pair spans at least three gaps and cannot be unit. Thus all other pairs must be unit. In particular the first–third and second–fourth pairs each skip exactly one site, respectively the second and third. Each skipped radius must then exceed the other, a contradiction.

Four contacts would have to contain exactly two of each length. Given the allowed triples, their word can only be $11dd$: the two unit contacts cannot surround a $d$, and a $d$ cannot precede both. But its two $11d$ subwords prescribe the same angle $\gamma$ from the second unit contact to each $d$ contact. This contradicts distinct directions.

Finally, in row 2 with $YW=d$, the path $X,Y,Z,W$ has three unit edges and all three other pairs have the pentagon diagonal length $\varphi$. These distances occur on four consecutive vertices of the regular unit-edge pentagon. In rows 1 and 4 with all six lengths among $1,d$, three sites form a unit equilateral triangle, and the remaining point is at distance one from one vertex and $d_0$ from the other two. It is the stated exterior point on the symmetry axis since $d_0^2=(1+\sqrt3/2)^2+1/4$. In both descriptions the complete pair distances determine the configuration up to isometry.

**Replay.** Run `python3 -IB verify.py` with assertions enabled and compare stdout with `replay.txt`. The box argument certifies the angular caps only; it is not an exhaustive search for planar configurations.
