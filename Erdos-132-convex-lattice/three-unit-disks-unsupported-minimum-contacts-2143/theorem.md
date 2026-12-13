# Three unit disks and minimum contacts at unsupported sites

Let $S$ be a finite set of distinct points in the plane. Normalize its three greatest distinct distances to $D>1>d$. Write $m$ for the minimum distance and $\delta=1-d^2$. The diameter graph joins pairs at $D$. Partition the sites as follows:

* $A$: diameter endpoints;
* $B$: sites outside $A$ with a unit neighbor, active or not;
* $I$: sites in neither class. Write $Y$ for those in $I$ with a $d$-neighbor anywhere in $S$, and $I_0=I\setminus Y$.

Assume there are at least **three nontrivial diameter components**, and
$$
  1+\frac{\sqrt3}{2}m\le D\le1.05,\qquad
  d-m\ge .9,\qquad
  \frac{\delta}{m}+m>\sqrt3.                                      \tag{1}
$$
No forest or component-order hypothesis is required.

**Theorem.** At minimum distance, every $X\in I$ has no neighbor in $A$, at most two in $B$, at most three in $Y$, and at most four in $B\cup Y$. If its minimum degree (number of neighbors at distance $m$) is six, it has no such neighbor in $B$ and at most three in $Y$.

Consequently for every $I_0\subseteq U\subseteq I$ the number of **unordered** minimum pairs having **at least one** end in $U$, counting an internal pair once, is at most
$$
                         \left\lfloor\frac92 |U|\right\rfloor .     \tag{2}
$$
In particular this bounds the pairs incident to the sites $I_0$ with none of the three largest distances. The result is a local incidence estimate, not an assertion that the minimum is rare. We make no sharpness or originality claim for (2).

The distinction from a bound of $5|I_0|$ is the degree-five case. For that weaker bound it suffices to rule out five or six supported neighbors at degree six, using the elementary hexagon argument below. Here we also rule out five supported neighbors at degree five, using a three-disk calculation. Related support and sector tests appear in [2106](../minimum-distance-rarity-supported-forests-2106/theorem.md) and [2120](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md). We give all needed arguments.

## 1. Exact diameter of the three-disk cap

Let $O,T,T'$ satisfy $OT=OT'=1$ and write $L=TT'\in[0,2]$. Allow $T=T'$. The intersection $K$ of the three closed unit disks at these sites satisfies
$$
 \operatorname{diam}K=
 \begin{cases}
 \sqrt3\sqrt{1-L^2/4}-L/2,&0\le L\le1,\\
 1,&1\le L\le\sqrt3,\\
 \sqrt{4-L^2},&\sqrt3\le L\le2 .
 \end{cases}                                                     \tag{3}
$$

For $L\le1$, put $\theta=2\arcsin(L/2)\le\pi/3$ and take the internal bisector of $TOT'$ as direction zero, using the common ray at $\theta=0$. A point of $K$ of radius $r\in(0,1]$ about $O$ has argument in
$$
       [-\alpha+\theta/2,\ \alpha-\theta/2],\qquad
       \alpha=\arccos(r/2).
$$
Indeed the disks at $T,T'$ restrict that argument to within $\alpha$ of both center rays. For two noncentral points of radii $r,s$, writing $\beta=\arccos(s/2)$, their squared distance is therefore at most
$$
    F(r,s)=r^2+s^2-2rs\cos(\alpha+\beta-\theta).
$$
The sum angle is between zero and $\pi$. This bound is nondecreasing in each radius: for example
$$
 \tfrac12\partial_r F
   =r-s\frac{\sin(2\alpha+\beta-\theta)}{\sin\alpha}
   \ge r-s\frac{\sin(2\alpha)}{\sin\alpha}
   =r(1-s)\ge0,
$$
because $2\pi/3\le2\alpha\le2\alpha+\beta-\theta\le3\pi/2$. The case of one point at $O$ costs at most one, no larger than the displayed diameter. Thus $r=s=1$ at the extreme allowed arguments attains the maximum, giving $2\sin(\pi/3-\theta/2)$ as asserted. The nonstrict derivative also covers a radius already equal to one.

For $1\le L\le\sqrt3$, the center rays are separated by $\pi/3\le\theta\le2\pi/3$. Every intervening unit direction $W$ can be used as an additional center: for $Z\in K$ in coordinates based at $O$, both endpoint directions satisfy $2Z\cdot T,2Z\cdot T'\ge |Z|^2$. An intermediate direction is a nonnegative linear combination of them with coefficient sum at least one, proving $|Z-W|\le1$. Using any two directions $\pi/3$ apart gives diameter at most one by the preceding case. The origin and the unit point on the bisector attain it. Finally for $\sqrt3\le L\le2$ the two disks at $T,T'$ already have intersection of diameter $\sqrt{4-L^2}$: averaging squared distances puts the lens within radius $\sqrt{1-L^2/4}$ of the midpoint, and the two circle intersections attain this diameter. One intersection is $O$, so its unit disk imposes nothing further. At $L=2$ the lens is just $O$. This proves (3) with coincident values at both transitions.

## 2. Witness directions

The assumptions imply
$$
 m<\frac{.19}{1.8+\sqrt3}<.054
$$
by comparing $(.9+m)^2\le d^2$ with $d^2<1-\sqrt3m+m^2$. Also $D-d\ge\sqrt3m/2+\delta/(1+d)>m$. Thus a site $X\in I$ cannot be at distance $m$ from an active site, by comparison to its diameter mate.

A site $Z\in B$ has at most one minimum neighbor in $I$: choose a unit partner $T$. For such a neighbor $X$, $TX\le d$ implies
$$
                  \cos\angle TZX\ge(\delta/m+m)/2>\sqrt3/2 .
$$
Two such rays would be less than $60^\circ$ apart, contradicting minimality of $m$. This argument includes every possible choice of the unit partner.

Now fix $X\in I$. Denote directions of its minimum neighbors by their arguments about $X$, in degrees for the rest of the proof. These arguments are separated by at least $60^\circ$. For each such neighbor in $B\cup Y$ choose a witness $T$: a unit partner in the case of $B$, or a $d$-partner in the case of $Y$. Write $R=XT$ and take the direction $v=(X-T)/R$, pointing away from that witness. We have
$$
                  .9\le d-m\le R\le d.
$$
The angle between any two of the chosen directions is strictly below $72^\circ$: otherwise their witnesses would be separated by at least $1.8\sin36^\circ>1.05$. This uses
$|T-T'|^2=(R-R')^2+4RR'\sin^2(\angle(v,v')/2)$.
The directions therefore fit in an open interval of length $72^\circ$: unwrap about one of them, so the total span is initially less than $144^\circ$, and then apply the pairwise bound to the two extremes. Rotate to put every $v$ in $(-36^\circ,36^\circ)$. The empty family requires no argument.

For a neighbor $Z=X+m u$ in unit direction $u$,
$$
                 ZT^2=R^2+m^2+2mR\,u\cdot v .
$$
At a $B$-neighbor with its chosen witness,
$$
 u\cdot v\ge(\delta-m^2)/(2mR)>\sqrt3/2-.054>\cos36^\circ.
$$
Thus all $B$ arguments lie in $(-72^\circ,72^\circ)$. At a $Y$-neighbor the corresponding bound is $u\cdot v\ge-m/(2R)>-.03>\cos93^\circ$, so all $Y$ arguments lie in $(-129^\circ,129^\circ)$. The numerical guards use $\cos36^\circ=(1+\sqrt5)/4$ and $\sin3^\circ>.03$. All differences between the chosen witness directions and these lifted arguments have magnitude below $180^\circ$.

Each $Y$-neighbor is farthest from its own witness among the minimum neighbors in $I$, since all sites in $I$ are within $d$ of every witness. Thus its argument is nearest to the corresponding $v$ among those arguments, with ties allowed. The same holds for a $B$-neighbor among all inactive minimum neighbors, since they are within one of its witness. Only these one-sided nearest-direction comparisons are needed; a witness need not be unique or of any specified type.

## 3. The two counts

**Three $Y$-neighbors.** For arguments $y_1<y_2<y_3$ let $\lambda_j$ be their witness arguments. Then
$$
 \lambda_1\le(y_1+y_2)/2,\qquad
 \lambda_3\ge(y_2+y_3)/2.
$$
Consequently $y_3-y_1<144^\circ$. Four such neighbors are impossible, by applying this to the extremes and an intermediate one. Nor can a further supported neighbor occur with these three. Between the extremes it would require a span at least $180^\circ$; beyond $y_3$ its argument would be at least $y_3+60^\circ$, so a $B$-witness direction there would exceed $y_3+24^\circ$, whereas $\lambda_1\le y_3-90^\circ$. This contradicts the $72^\circ$ bound. Reflect at the other end.

**Three $B$-neighbors are impossible.** Suppose they have arguments $z_1<z_2<z_3$, with corresponding witnesses $T_j$, directions $\lambda_j$, and radii $R_j=XT_j$. Since $-72^\circ<z_1<z_3<72^\circ$ and the gaps are at least $60^\circ$, we have $|z_2|<12^\circ$. Hence each of $\lambda_1,\lambda_3$ is within $48^\circ$ of $z_2$. The site $Z_2$ of argument $z_2$ is therefore at distance strictly greater than $d$ from both $T_1,T_3$: compared to the unit distance of $Z_j$ from $T_j$, its squared distance drops by at most
$$
                  2mR_j(1-\cos48^\circ)<m<\delta .
$$
Since $Z_2$ is inactive, both distances must equal one. This step does not require a prior assumption about sharing witnesses.

Equality of the two cosines now forces
$$
 \lambda_1=(z_1+z_2)/2,\qquad \lambda_3=(z_2+z_3)/2,
$$
so the two directions differ by at least $60^\circ$ and each differs from its own neighbor ray by at least $30^\circ$. From $1\le R_j^2+m^2+\sqrt3mR_j$ we obtain
$$
       L:=T_1T_3\ge\min(R_1,R_3)
                   \ge\sqrt{1-m^2/4}-\sqrt3m/2 .
$$
In particular the two witnesses are distinct. They are both unit partners of $Z_2$. Choose a nontrivial diameter component containing neither witness; this is possible even if both witnesses are active in different components. Its diameter endpoints lie within one of both witnesses and of the inactive site $Z_2$. Applying (3) with $O=Z_2$ shows that $L<1$, since $D>1$, and
$$
                         D^2+DL+L^2\le3.
$$
But put $v_0=\sqrt3m/2,\ b=m^2/4$. Then $D\ge1+v_0$, $L>1-v_0-b>0$. The resulting strict lower bound on the left is
$$
                 3+v_0^2-3b+v_0 b+b^2>3,
$$
a contradiction. This proves the second count. Together the two arguments allow at most four supported minimum neighbors.

## 4. Hexagons and unordered pairs

At degree six the neighbors form an exact regular hexagon about $X$, adjacent pairs themselves at distance $m$. A $B$-neighbor would force both its neighbors around the hexagon to belong to $B$, since $X$ is already its unique minimum neighbor in $I$. This would force six in $B$, impossible. Thus at most three are in $B\cup Y$. For a direct check independent of the cap calculation, the all-$B$ case is already impossible from the $144^\circ$ interval. In the all-$I$ case, each $Y$-witness direction must be within $30^\circ$ of its neighbor by the nearest-direction test on the hexagon. Opposite supported sites would give witness directions at least $120^\circ$ apart. This is the shorter argument sufficient at degree six alone.

For $X\in U$, let $k$ be its total number of minimum neighbors and $j$ those outside $U$. The latter are supported, since there are no active minimum neighbors and $I_0\subseteq U$. Charge $X$ the amount $j+(k-j)/2$. For $k\le5$ we have $j\le4$; for $k=6$ we have $j\le3$. Thus each charge is at most $9/2$. Summing counts an edge leaving $U$ once and an edge internal to $U$ by two halves. This proves (2), including empty $U$. $\square$
