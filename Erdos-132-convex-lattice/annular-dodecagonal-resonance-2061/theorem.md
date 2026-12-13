# Two rare distances at the dodecagonal resonance of a radial band

Let $n\ge19$ distinct planar sites have shortest distance one and next distinct distance
$$
                      d=\sqrt{2+\sqrt3}=2\cos15^\circ .
$$
About some fixed $O$, write $r,R$ for the least and greatest **positive** radii. Assume
$$
               R-r\le c=\sqrt3/2,\qquad
               O\text{ is absent or }r\ne d .
$$

**Theorem.** At least two distinct positive lengths each occur on at most $n$ unordered pairs.

This is a partial result toward [Erdős #132](https://www.erdosproblems.com/132). It handles one of the two special short-distance ratios of [2050](../annular-nonresonant-2050/theorem.md) without a bound on the number of concentric circles. The case of a center site tied for the second shortest length is not included.

## 1. Unit triangles and their attachments

Suppose at most one length is rare, where rare means represented on at most $n$ pairs. The diameter is rare by the plane diameter bound (or the rotating projection count of 2050 §1). It exceeds $2.33$: disjoint open disks of radius $1/2$ lie in a square of side one more than the diameter and $19\pi/4>(3.33)^2$. Thus each of the first two lengths has more than $n$ pairs.

Put $\epsilon=\mathbf1_{O\text{ present}}$, $N=n-\epsilon$. We can take $r\le13/4$ by [2042](../wider-annular-band-two-rare-2042/theorem.md). By [2045](../annular-two-rank-local-configurations-2045/theorem.md) we have $r>1.06$. Thus if $O$ is present, $r\ge d$ and in fact $r>d$ by hypothesis. Neither of the first two lengths uses the center or joins opposite rays. The $N$ noncentral rays are distinct by the width bound; use their cyclic order, directing each short pair along its counterclockwise minor arc.

For angles in radians set $S=r+.867$ and use the bounds in 2050 §2:
$$
 a=2\arcsin\frac1{4\sqrt{rS}},\quad
 B=2\arcsin\sqrt{\min\left\{\frac{d^2}{4S^2},
                         \frac{d^2-3/4}{4rS}\right\}},\qquad
 A_d=2\arcsin\frac d{2r}.
$$
All gaps have width at least $a$, a length at least $d$ requires minor angle at least $B$, and a $d$ pair spans at most $A_d$. By [2039](../radial-band-shortest-triangles-2039/theorem.md) a unit pair spans at most two gaps and two unit skips cannot share a gap.

We have
$$
                            r>1.60,\qquad A_d<2a+B.             \tag{1}
$$
For the first assertion, if $r\le1.60$ there is no center and $N\ge19$. Among the $N$ directed two-gap intervals no two successive starts have unit endpoints (a unit interval cannot use the complementary $N-2$ gaps as its minor arc). Reserve a nonunit start and take nine adjacent pairs of starts in the remaining linear order. The widths in each pair sum to at least $2a+B$, and the reserved start contributes at least $B$. This gives $4\pi\ge18a+10B$, impossible at $r\le1.60$ even replacing $d$ by $1.931$. The numerical guards including the second assertion are checked in §5.

By 2050 §3, every unit skip now gives a unit equilateral triangle on the three consecutive sites. That argument uses the bound $d>1.30$ only, not nonresonance. Call each such triangle an **ear**, the middle point its apex, the chord skipping it the base. The apex is at radius $>r+.6$. Every unit triangle arises this way: its three directions have pairwise minor angles at most $2\arcsin(1/(2r))<60^\circ$. Unwrapping about one shows they lie in an open semicircle, so the extreme pair skips the third.

No site has four unit neighbors. Among rays from a site to unit neighbors, each pair is separated by $60^\circ$ or at least $150^\circ$ by the length gap. Four such rays are impossible: cyclic gaps are at least $60^\circ$, and at most one can be at least $150^\circ$ if four are present. Two adjacent gaps of $60^\circ$ give the forbidden $120^\circ$. Also, for any three rays one gap must be $60^\circ$ and the two others exactly $150^\circ$. Indeed a gap of $300^\circ$ is impossible, two $60^\circ$ gaps are impossible, and three gaps of at least $150^\circ$ are impossible.

Consequently distinct ears are vertex-disjoint: disjointness of their gap sets leaves at most a shared base endpoint, which would have four unit neighbors. Whenever an extra unit step is attached at a base endpoint the step points on the symmetry axis **away** from the opposite edge of the triangle, by the two $150^\circ$ gaps. Call it a spoke. Each incident side is counted separately, so a unit link between two ears is a spoke for both.

### Counting the missing triangle flanks

Let $t$ count ears, $j$ nonunit cyclic gaps (meaning their endpoints are not at unit distance), and $p$ occupied spoke incidences. An ear has two possible spoke incidences, directly preceding and directly following the triple. Any unit neighbor external to an ear must be such a step, since a skip would create a second ear with a common vertex. The number of unit pairs is $N-j+t$, so
$$
                                j\le t-1-\epsilon.             \tag{2}
$$

There are no $d$-chords spanning four or more gaps: the first–third and second–fourth pairs on the minor arc would have angles below $B$ by (1), hence would be overlapping unit skips. On a three-gap $d$-arc, all three consecutive steps are unit by (1). If neither two-step chord were unit, both absolute turns of this path would be at most $30^\circ$. The square of its end distance would be at least $3+4\cos30^\circ+2\cos60^\circ>d^2$. Thus exactly one of the two-step chords is an ear base and the remaining step a spoke. This charges a specific incident side of that ear. A fixed incident side determines the four consecutive positions uniquely, so at most $p$ such chords occur.

There are at most $j$ one-gap pairs of length $d$. Among two-gap intervals the $t$ bases cannot contribute. Each of the $2t-p$ missing incident sides excludes another interval: read in either direction, let $Y$ be the apex, $Z$ the endpoint on this side, $W$ its next neighbor with $ZW\ge d$. Then $YW\ne d$. Otherwise $YZ=1,\ YW=d$ with both rays on one open side of $OY$ (each short chord uses the displayed arc, not its long complement). These directions at $Y$ require angle at least $\arccos(1/(2d))=75^\circ$. In outward order $(d,1)$ this violates 2045 (2), and in order $(1,d)$ it violates the high-pin bound of §5. The intervals just excluded have the apex as one endpoint, so are not bases. No interval is charged twice: each apex and outgoing side determine one interval, the two sides at that apex are different, and **two different apices cannot be two steps apart** by disjointness of their three-site ears. This includes consecutive ears with no ordinary point between.

The resulting bound is
$$
                 N+\epsilon+1\le\mu(d)
             \le j+N-t-(2t-p)+p=N+j-3t+2p.
$$
Together with (2) it forces $p\ge t+1+\epsilon$. In particular there are at least $1+\epsilon$ **full** ears, with a spoke on both sides.

## 2. Radial bounds from ears

Use coordinates relative to $O$ as in 2050 §3, with the first axis along the directed baseline and positive second axis pointing toward $O$ from its line. The apex is on the right of the directed base: it lies on the intermediate ray beyond the chord (its radius exceeds both endpoint radii). Up to these axes the three points are
$$
           (v-1/2,-x),\quad (v,-x-c),\quad(v+1/2,-x).
$$
The coordinate bounds from the unit triangle in 2050 §3, allowing either sign of $v$, give
$$
 |v|<1/2,\qquad \sqrt{r^2-1/4}\le x\le r,\qquad
 \frac{v^2}{2(r+c)}\le r-x\le
         \frac{(1/2-|v|)^2}{r+\sqrt{r^2-1/4}}.
$$
The last two estimates on $r-x$ follow respectively from the apex and the smaller base radius. Thus $|v|<.28$: the ratio $2(r+c)/(r+\sqrt{r^2-1/4})$ at $r\ge1.60$ is below $1.6<(.28/.22)^2$.

The possible spoke tips are
$$
                       (v\pm(1/2+c),-x+1/2).
$$
For a full ear at least one of them has squared radius at most $(1/2+c)^2+(r-1/2)^2$. Hence
$$
                         r\le 5/4+c <2.117.                   \tag{3}
$$

Call a spoke between two ears a shared link. Two ears joined in this way have base directions differing by a positive $60^\circ$: in the chart of the first the outgoing spoke has heading $30^\circ$, and in that of the second the incoming spoke has heading $-30^\circ$. The following consequences of this rigid placement are checked by the center boxes of §5:

* A full ear joined by a shared link to another ear forces $r\le2.011$.
* Three successive ears joined by two shared links force $r\le1.96$.

Reflection and reversal of the reading order allow the full ear in the first test to be taken first. For a run of six such ears, the last endpoint and the first endpoint are also a unit step apart: each transition from one first endpoint to the next is the sum of a unit base step and a unit spoke step, rotated by successive multiples of $60^\circ$. The six sums add to zero, so the sixth outgoing step would reach the first endpoint. If there are further sites between them, this would be a unit skip producing another ear sharing a vertex (the other arc already has more than two gaps), impossible.

## 3. Charging every gap after removing the apices

Suppose first $N\ge19$. Delete each apex from the cyclic list, retaining the original angles. There are $N-t$ gaps now, including $t$ bases; every other gap is still an original gap. There is no unit chord over two consecutive compressed gaps: it could only have spanned one or two original gaps on its minor arc, and a unit skip now has its apex removed. The other compressed arc has more than two gaps.

Use the following lower bounds in **milliradians**; all numerical entries are verified in §5.
$$
\begin{array}{c|rrrrr}
 r & A & P & E & D & a_*\\\hline
 (1.60,1.96] &355&468&489&695&210\\
 (1.96,2.011]&348&459&477&683&207\\
 (2.011,2.117]&336&442&455&658&199
\end{array}                                                     \tag{4}
$$
Here $E$ bounds every base, $P$ every spoke, $D$ every nonunit gap and $a_*$ every gap from below. The entry $A$ applies to any unit gap $XY$ under the following rule. Read it from the endpoint of smaller radius to the endpoint of larger radius (choose either in a tie). If the next gap $YZ$ in that reading direction is unit too, then the angle of $XY$ is at least $A$. Indeed $XZ\ge d$ by the preceding observation, so the turn is at most $30^\circ$ in absolute value, enabling the estimate in §5.

A link means any compressed gap other than a base. Give it a type $k\in\{0,1,2\}$ counting how many of its endpoints are ear vertices. Request $A+k(P-A)$ from this link. Type 1 or 2 unit links are spokes; a shared link (type 2 unit) falls short of its request by at most $P-A$. A type 0 unit link paying less than $A$ assigns its deficit, at most $A-a_*$, to the next link in its chosen direction. By the rule this is necessarily a nonunit link. This assignment works also at the seam: a given nonunit link of type $k$ can receive at most $2-k$ assignments, one from each adjacent gap at a non-ear endpoint. Its available surplus after paying these is at least
$$
                Q_k=D-A-k(P-A)-(2-k)(A-a_*).
$$
All three $Q_k$ are nonnegative in each row.

Let $h$ be the number of shared links and $j_k$ the number of type $k$ nonunit links. There are $N-2t$ links and their types sum to $2t$, since each ear supplies two outside incidences. Summing all the charges gives
$$
 2000\pi\ \ge\ AN+(E+2P-4A)t-(P-A)h+\sum_{k=0}^2 Q_k j_k .       \tag{5}
$$

* First row: the first three terms are $355N+5t-113h$. For $N\ge20$ this is at least $319N$, since $h\le t\le N/3$. At $N=19$, $h\le4$: otherwise at least five shared links occur on at most six ears, requiring either a cycle filling all sites with ears (impossible at 19) or a run of six, excluded by §2. Since $t\ge h$, the lower bound is at least $355\cdot19-108\cdot4=6313$.
* Second row: $h\le t/2$ because three successive linked ears are impossible. The bound $348N+3t-111h$ exceeds $2000\pi$: for $N\ge20$ it is at least $(348-52.5/3)N$; at $N=19$ we have $h\le3$ and $t\ge2h$, giving at least $348\cdot19-105\cdot3=6297$.
* Third row: neither ear on a shared link can be full. They are disjoint pairs of ears and their other incident sides are missing. Thus $j_1+2j_2\ge2h$. Since $Q_1=79$ and $Q_2=110$, the surplus covers the loss $106h$. This leaves $336N-5t\ge(336-5/3)N>2000\pi$.

All cases contradict (5).

## 4. Eighteen rays and the center

The only remaining case is $N=18,n=19$ with $O$ present. Then $r>d$. In a full ear the two base radii are at most $\sqrt{2.117^2+.79^2}<2.26$ and the two spoke tip radii at most $\sqrt{1.617^2+1.657^2}<2.33$. These four radii cannot all agree: in the chart with the base at $(\pm1/2,0)$ and tips $(\pm(1/2+c),1/2)$, their unique common circle (three points noncollinear) has center $(0,1+c)$ and radius $\sqrt{1/4+(1+c)^2}=d$. This is excluded by $r>d$. Thus at least four distinct realized lengths lie in $(0,2.33]$: the first two and at least two center lengths. They require at least 80 pairs.

But every noncentral pair of length at most $2.33$ spans at most three gaps. To verify this, its minor angle is below $1.297$ radians since the radii exceed $1.931$; opposite rays are impossible. For a minor arc of four or more gaps consider its initial and final two gaps. If both subchords are nonunit, the angle is at least $2(.658)>1.297$ by (4). Otherwise read from the unit end; the first two gaps span an ear base $XZ$, followed by a remaining segment $ZU$ of two or more gaps. That segment cannot be unit since it would have to be another base sharing $Z$. Thus $ZU\ge d$ and the angle at $O$ across $XZ$ is at least $.455$.

If $|OU|\le2.4$, then $|OZ|\le2.26$ gives angle across $ZU$ greater than $.848$, and $.455+.848>1.297$. If $|OU|\ge2.4$, then $|OU|\le2.984$, the angle across $ZU$ exceeds $.685$, and the angle across $XU$ is below $1.120$. Again this contradicts $.455+.685>1.120$. Details of the cosine bounds are in §5. Hence there are at most $3N$ noncentral pairs at these lengths plus at most $N$ central ones, totaling at most 72. This is impossible.

## 5. Exact numerical checks

Run `python3 -IB verify.py` and compare stdout with `replay.txt`. The proof uses the following closed interval enclosures; no floating-point operations enter the verification.

**Packing, openings.** Replace $d$ by $1.931$ for lower bounds on $B$, by $1.932$ for an upper bound on $A_d$. In the first packing test and for $a_*,D$ in (4), use the respective upper endpoints of $r$. The lower bound on $\arcsin s$ used is $s+s^3/6+3s^5/40+5s^7/112$, with positive remaining terms and input radicals rounded down to $10^{-9}$. For (1), partition $[1.60,3.25]$ in closed steps of $.001$. Use the upper endpoint to get lower bounds $u,v$ on the squared half-sines of $a,B$. They satisfy $u<1/20,v<1/4$, so the sum of twice the first bounding half-angle and the second is below $\pi/2$. Its sine
$$
                 2\sqrt{u(1-u)(1-v)}+(1-2u)\sqrt v
$$
with the same downward rounding exceeds $1.932/(2r_{\rm low})$ in every box. This proves (1).

For the high apex assertion of §1, use exactly the [2045 §2](../annular-two-rank-local-configurations-2045/theorem.md) opening enclosure in order $(1,d)$ with $1.931\le d\le1.932$, partitioning $r\in[1.60,3.25]$ and the apex radius minus $r$ in $[.6,.867]$ into closed intervals of width $.01$, truncating the last. Taking the upper first cosine with the highest allowed radius and lower second cosine with the smallest, the sign-aware radical comparison in that proof gives cosine greater than $1/2$, so the opening is less than $60^\circ$.

**Base and spoke bounds.** For all positive angles $w$ tested by tangent we use the upper bound
$$
   \tan w\le\frac{w-w^3/6+w^5/120}{1-w^2/2+w^4/24-w^6/720}
$$
from alternating Taylor bounds, with denominator positive. By the base coordinates the angle across a base has tangent $x/(x^2+v^2-1/4)\ge r/(r^2-.16)$, since $|v|<.28$ and $x\le r$; both dot and directed cross products are positive. Test against $\tan(E/1000)$ at each upper radial endpoint.

For the right spoke, its angle has tangent
$$
       \frac{cx+1/4+v/2}{x^2-x/2+(.5+v)(.5+c+v)} .
$$
The left case replaces $v$ by $-v$. Again both parts are positive. For a row of upper radial endpoint $T$, test against $\tan(P/1000)$ on
$$
 \begin{array}{cc}
 - .28\le v\le .25,& 1.51\le x\le T,\\
 .25\le v\le .28,&1.51\le x\le T-.01 .
 \end{array}
$$
Indeed $x\ge\sqrt{1.6^2-1/4}>1.51$, and in the second interval $r-x\ge v^2/(2(r+c))>.01$. After clearing the denominator, the lower numerator minus the upper tangent times the upper denominator is concave separately in $x$ and $v$, so the four corners suffice. Use $.866025<c<.866026$.

**Ordinary unit bound.** Write $x=|OX|$, $y=|OY|\ge x$, and let $\theta$ be the angle of $XY$ at $X$ from the outward radial direction. For $XY=YZ=1$, $XZ\ge d$, the angle of $XZ$ with $XY$ is at most $15^\circ$. Put $T$ equal to the row's upper radial endpoint plus $.867$. The cosine of the angle from the outward ray to $XZ$ is at most
$$
                   b=\frac{T^2-x^2-1.931^2}{2x\cdot1.931}.
$$
This takes the largest possible radius of $Z$ and a lower bound on $XZ$ (the expression decreases in $XZ$ since $T\ge x$). Therefore
$$
 \cos\theta\le q=
     \min\left\{ b\cos15^\circ+\sqrt{1-b^2}\sin15^\circ,\
                       \frac{T^2-x^2-1}{2x}\right\}.
$$
In each $.001$ box for $x$ from the row's lower radial endpoint to $T$, use $x_{\rm low}$ for both expressions, as the cosine bounds prior to the $15^\circ$ adjustment decrease in $x$. The code verifies $-1<b<.9$ at this endpoint, so $\arccos b>15^\circ$. It upper-rounds the radical by adding $10^{-9}$ after rounding down, and uses $.9659<\cos15^\circ<.966,\ \sin15^\circ<.25882$ with signs respected.

Since $y\ge x$, $\cos\theta\ge-1/(2x)$. The tangent of the minor angle at $O$ is $\sin\theta/(x+\cos\theta)$; this increases with $\theta$ on the allowed range, as $1+x\cos\theta>0$. Thus it is bounded below by $\sqrt{1-q^2}/(x_{\rm high}+q)$ using the upper-rounded $q$. The checker verifies $|q|<1$ and that this exceeds the upper bound on $\tan(A/1000)$ by squaring. The denominator is positive because $x>1$. This proves the ordinary bound in (4).

**Rigid links.** Translate the midpoint of the first base to $(0,0)$, giving the first ear $(-.5,0),(0,-c),(.5,0)$ and center $O=(-v,x)$, so the center lies in a square of half-width $2^{21}$ millionths centered at $(0,2^{21})$ in those units. In the first cap test add the left spoke tip and the second ear; in the second cap test use all three ears with no exterior tips required. Successive triangle headings are $0^\circ,60^\circ,120^\circ$, successive joining steps have headings $30^\circ,90^\circ$. This gives the coordinates in the checker to within ten millionths in either coordinate using the displayed bounds for $c$.

In a center square of half-width $h$ in millionths, compute the floored distance $q$ from the center of the square to each approximate site by integer square root. Its actual radius lies in $[q-2h-20,q+2h+21]$. A lower bound on $r$ is the largest lower radius minus $866026$, and an upper bound is the smallest upper radius. If the interval is empty or its upper bound is at most the claimed cap, finish the square. Otherwise halve the width exactly in both coordinates, covering the square by four closed children. Both tests finish with no unresolved boxes, including boundary cases.

**Center case.** The checker compares cosines by alternating Taylor polynomials through powers six (lower) and eight (upper), on angles at most $1.297$. At fixed length $2.33$ the cosine increases with each radius throughout $[1.931,2.984]$, since $1.931^2+2.33^2>2.984^2$. The upper angle tests thus use first radius $1.931$, second $1.931$ or $2.4$ respectively. For the lower angle tests at length at least $d$, replace it by $1.931$ and maximize the cosine on $[1.931,2.26]\times[1.931,H]$, $H=2.4$ or $2.984$. With one variable fixed, the cosine is of the form $az+b/z$ with $a>0$ on positive $z$, so its maximum is at an endpoint. Testing the four corners gives the comparisons used in §4.
