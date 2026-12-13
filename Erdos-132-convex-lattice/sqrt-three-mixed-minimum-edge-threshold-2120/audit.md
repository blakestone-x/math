# Nonauthor review: mixed inheritance with a third diameter component

**PASS.** Independent internal analytic review by the flagship worker;
not a formal proof check or external peer review.

* 2120 theorem.md SHA-256: def4b7b798ec10d7076cb03d77ae4a96e7d88332eb17f41eab557d8886916d47
* 2116 theorem.md SHA-256: f1d7cb28c0f106aa6801284de99760eb0314ae99635091d408c3fc60ab93ee9c
* 2106 theorem.md SHA-256: b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1

1. In the three-disk cap, the intermediate direction is a nonnegative
   combination of the extreme unit directions; its coefficients sum
   to at least one by the triangle inequality. Hence every cap point
   is inside the two extra disks used to make a unit equilateral
   triangle with the chosen intersection. At each vertex the two
   incident edges directed toward it support the body, with normals
   in a sector of width $\pi/3$. The three such sectors, at angles
   $2\pi/3$ apart, and their negatives cover the circle. The opposing
   support follows from that vertex's own disk. Thus every projected
   width is at most one; the separation bound includes $L=1$.

2. For a mixed edge the support triangle gives $d\ge1-m>m$.
   In the forbidden case $T$ is distinct from $X,Y,P$ and
   $XT\le d$. The arc-endpoint estimate of 2116 uses only the
   stated lower bound on $k$ in this application; its stronger
   comparison to $D^2$ is not imported. Since
   $1-2mk+m^2=d^2$, direct subtraction after squaring gives
   $(4k^2-3)d^2$ as claimed and $1-mk>0$. This proves $PT>d$
   strictly, allowing both $PT=1$ and $PT=D$.

3. With $P,T$ symmetric about zero, the difference of squared
   witness distances is $2Lu$ in absolute value up to sign.
   The numerator is bounded by $d^2-(1-m)^2=(2-s-m)m$;
   hence $|u|<.14m$. The nearer and farther centers give the
   lower and upper vertical bounds respectively. The second
   derivative of $f(z)=\sqrt{z^2-L^2/4}$ is
   $-L^2/(4f(z)^3)<0$ on the stated interval.
   At $L=5/4$ the two squared radicals are $.609375$ and
   $.127775$, above $.78^2$ and $.35^2$.
   Thus $(H-v)/m<1.72/1.13<1.53$ and
   $.14^2+1.53^2<1.54^2$. Rationalizing $w_*$ gives
   $\sigma/w_*=(\sqrt{D^2-1/4}+\sqrt3/2)/(D+1)\ge\sqrt3/2$,
   so $(D-d)/m>\sqrt3-.14>1.54$. A third nontrivial
   component misses $P,T$ even if both are active. Its chosen
   diameter endpoints are at distance at most one from both,
   at most $d$ from $Y$ by its class, and therefore strictly
   below $D$ from $J$. Contraction by $1/r$ about $J$
   preserves both unit disks by convexity, enters the third,
   and keeps the pair more than one apart. This contradiction
   establishes inheritance.

4. The first threshold gives uniqueness at $X$ and the
   shared-support exclusion; it does not require uniqueness at
   $Y$. The second threshold implies the first, and yields
   $(s-m)^2-3d^2=s^2+sm+m^2-3>0$ with $s>m$.
   The reverse cone then yields uniqueness at $Y$. Both strict
   tests hold for $s=\sqrt3$ since $m>0$. Under the forest
   hypotheses, 2106 gives the stated scales, active incidence
   bound and two separate layer degree bounds; no absence of
   mixed edges is needed there. In the first case each mixed
   edge removes one distinct vertex from the internal $B$
   charge. In the second, $m<\sigma$ removes all active charges
   and the mixed load is at most $i\le a$. The arithmetic
   remains valid for zero mixed edges.

The scope is as stated: the local component argument and the
forest counting corollaries have different assumptions.
