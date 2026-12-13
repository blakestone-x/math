# Three concentric circles with a detached outer circle and inner radius at most $m$

**Theorem.** Suppose $n\ge19$ distinct planar points occupy three concentric circles of positive radii $u<v<R$, without their center. Write $m$ for the minimum distance. If
$$
                        u\le m,\qquad R-v\ge2m ,
$$
two distinct positive distances each occur on at most $n$ unordered pairs.

In fact the center is impossible under $u<m$. The outer gap may equal $2m$. The equality case $u=m$ is treated separately in §4; adding the center in that case is not asserted. Nor does the proof cover every closer outer circle, or unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132). For fewer occupied circles the [two-circle theorem 2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md) applies directly.

## 1. Reduction and a sector bound

Normalize $m=1$. We work without the center throughout, explicitly indicating where strictness is used. Label the inner, middle and outer sets $B,A,C$, at radii $u,v,R$ and of sizes $b,a,c$. Thus $u\le1$, $R-v\ge2$ and $n=a+b+c$.

Call a realized length rare if its count is at most $n$, short if it is below $2$. The diameter $D$ exceeds two (open half-unit disks fit disjointly in a square of side $D+1$). It is rare: every ordered diameter pair is uniquely extremal along its direction and hence on an open interval about it, while the two extreme hull vertices change at most $2n$ times in a turn. The collinear assertion is immediate. Assume for contradiction that **only** $D$ is rare.

At each length the pairs on any one circle number at most its population by degree at most two. Thus every short label has mixed pairs; they must be $AB$ pairs. In particular $v-u\le1$, $v\le2$. If $a+b\le4$ the unit count on $A\cup B$ must exceed $a+b$ since $C$ adds at most $c$. This requires four sites and at least five unit edges: they form two equilateral triangles sharing a side on opposite sides of its line, so the sixth edge has length $\sqrt3$ and remains rare after adding $C$. Therefore $a+b\ge5$. If $R\ge3v$, by [2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md) on $A\cup B$ there are two lengths of count at most $a+b$, the smaller strictly below $2v$. It remains rare since mixed contacts to $C$ start at $R-v\ge2v$. Consequently
$$
              1<v\le2,\qquad v+2\le R<3v\le6,\qquad
                         a\le12,\quad b\le6,                  \tag{1}
$$
using circumference for $A$ and separation at least $60^\circ$ for $B$ (automatic population bound for a singleton).

**Outer sector.** Put $\theta=2\arcsin((R+v)/(2R))$, $\omega=2\arcsin(1/(2R))$. Then $\theta<98^\circ$, $\omega>9^\circ$ and
$$
                           R\theta<9                         \tag{2}
$$
with angles in radians in products with a radius. In fact $v/R\le1/2$ and $R\theta$ increases with $R$ at fixed $v$ in this range: its derivative is at least $\pi/3-(1/2)/\sqrt{1-(3/4)^2}>0$. At $R=3v$ it is at most $12\arcsin(2/3)<9$.

Every outer pair with angular separation greater than $\theta$ has length greater than $R+v$ and must be diametral, as no other pair of radii can realize it. We show
$$
                      c\le10,\qquad c=10\ \Rightarrow\ R>4.   \tag{3}
$$
If no such pair occurs, all of $C$ lies in a sector of width $\theta$. Indeed, with one vertex at zero the angles lie in $[-\theta,\theta]$, and a span over $\theta$ would have both arcs between the extremes longer than $\theta$ since $3\theta<360^\circ$. By angular separation $\omega\ge1/R$ such a sector has at most nine sites by (2).

Otherwise take outer diameter endpoints $0,\beta$ with $\theta<\beta\le180^\circ$. Apart from these, at most two exceptional sites $2\beta,-\beta$ (modulo $360^\circ$) can be at angular distance $\beta$ from an endpoint. All other sites must be within $\theta$ of both, so lie in
$$
            I=[\beta-\theta,\theta],\qquad
            J=[360^\circ-\theta,\beta+\theta]
$$
where reversed intervals are empty. The latter has width less than $16^\circ$ and at most two sites. If both intervals are occupied, every cross pair has minor separation at least $360^\circ-2\theta>\theta$, and hence is diametral. Thus each interval then has at most two sites. This gives $c\le8$; also $I$ empty gives $c\le6$.

When only $I$ is occupied and there is no exceptional site, $C$ apart from $\beta$ lies in $[0,\theta]$, so $c\le10$, with $R\theta\ge8$ and thus $R>4$ if $c=10$. If an exceptional site exists reflect to make it $2\beta$ ($\beta<180^\circ$). For $x\in I$ we have $\beta<2\beta-x<360^\circ$. Its minor separation from $2\beta$ is $\beta$ or at most $\theta$, so
$$
               x=3\beta-360^\circ \quad\text{or}\quad
                            x\le2\beta+\theta-360^\circ.
$$
The latter part of $I$ has width at most $\beta+2\theta-360^\circ<16^\circ$. Thus $I$ has at most three sites, giving (3). This angular split uses the sector device of [2036 §2](https://github.com/blakestone-x/math/blob/03926185fa83c5b54d6ceefec1ec6dadd692b37c/Erdos-132-convex-lattice/separated-radii-concentric-shells-2036/theorem.md), without assuming uniqueness or nonuniqueness of a diameter.

## 2. Short label budget

For any radius $w>1$ write $\theta_w(d)=2\arcsin(d/(2w))$ and $h_w=\sqrt{4-1/w^2}$. A short own pair has at most one intervening point on its minor arc. Indeed three minimum steps have chord $3-1/w^2>2$ at angle $3\theta_w(1)<180^\circ$. There are at most $2a$ short own pairs on $A$. On $C$, cut at a gap wider than the short-angle bound $2\arcsin(1/R)$: such a gap exists since this bound is below $40^\circ$ for $R>3$, and below $36^\circ$ if $c=10$ by (3). For $c\ge2$, only the first two forward steps in the cut order are available, giving at most $2c-3$ short pairs.

There are two useful refinements.

* If the only short label is one, then on each of $A,C$ the unit pairs are a matching, since two unit neighbors of one site give the different short chord $h_w$.
* If the only short labels are one and $y>1$, a short own chord with an intervening site must have length $y$ and both subchords must be unit, hence $y=h_w$. Therefore unless $y=h_w$ the short own count is at most $a$ on $A$ or at most $c-1$ on $C$, respectively, and the unit edges on that circle form a matching. In particular the two circles cannot both need the two-step allowance.

If $b\le5$ then $c\ge2$ by (1). For any $j$ distinct short labels using $AB$ capacity at most $2b$ each, we have
$$
                j(n+1)\le2a+2c-3+\binom b2+2jb .              \tag{4}
$$
This is impossible for $b\le4,j=3$ (it gives $n\le16$), and for $b=5,j=4$ ($2n\le37$). Thus
$$
     \#\{\text{short labels}\}\le
         \begin{cases}2&b\le4,\\3&b=5.\end{cases}              \tag{5}
$$

### 2.1. At most four inner sites

If there is only one short label, $b\le3$. Indeed four sites with all distances one or two, on a circle of radius at most one, cannot occur: for $u<1$ all would be equidistant, and for $u=1$ a vertex at zero can have only $60^\circ,-60^\circ,180^\circ$ as partners, but these have forbidden $120^\circ$ separations. Now
$$
                n+1\le(a+c)/2+\binom b2+2b
$$
is impossible at $b\le3,n\ge19$.

Let $1,y$ be the two short labels. If $y\notin\{h_v,h_R\}$ then
$$
               2(n+1)\le a+c-1+\binom b2+4b
$$
is impossible for $b\le4$. Thus $y>\sqrt3$.

This excludes $b=4$. For details let $\eta=\theta_u(1)\in[60^\circ,90^\circ]$. Every cyclic gap is at most $180^\circ$, so has to be $\eta$ or greater than $120^\circ$: the only other possibilities correspond to $y$ or to an antipode when $u=1$. At most one gap exceeds $120^\circ$. If none does, all four are $90^\circ$, and the diagonal chord $\sqrt2$ is forbidden. Otherwise three gaps are $\eta$. For $\eta=60^\circ$ a diagonal has length $\sqrt3$, again impossible. For $\eta>60^\circ$, the large gap $360^\circ-3\eta$ and a diagonal $2\eta$ must both give $y$, forcing $\eta=72^\circ$ and $y=2\cos36^\circ<\sqrt3$.

Suppose $b\le3$. If $y=h_R$, we get
$$
         2(n+1)\le a+2c-3+\binom b2+4b,\qquad
                  a\le\binom b2+2b-5\le4,
$$
contradicting $n\ge19$ by (3). So $y=h_v$, and the unit edges on $C$ form a matching. For $b\le2$, $c\ge5$ and
$$
             a+\lfloor c/2\rfloor +\binom b2+2b\le n
$$
already bounds the unit count.

For $b=3$, put $\eta=\theta_u(1)\le120^\circ,\ \alpha=\theta_v(1)<60^\circ$. The mixed angular step $\gamma$ for unit length satisfies $2\gamma\le\eta$: otherwise every unit edge in $A\cup B$ is consecutive in the merged order, since an opposite-circle ray inside an own unit arc would require width at least $2\gamma$, and mixed unit edges have minimum mixed separation. This would give at most $a+b$ such pairs.

Count the $Q$ mixed unit edges from $A$. Each prevents an own unit step on $A$ away from the mixed contact: otherwise the resulting mixed separation $\alpha+\gamma$ gives a chord strictly between one and $h_v$, since
$$
 L(w)^2=(v-u)^2+4uv\sin^2(w/2),\qquad
 L(\alpha+\gamma)^2
 =1+(u/v)(\cos\gamma+\cot(\alpha/2)\sin\gamma)<3 .
$$
Here $\sin\gamma\le1/(2u)$. The blocked signed slots are distinct by the pin and signed mixed angle (for $\gamma=0$ choose a fixed sign). Hence the $A$ unit count is at most $a-Q/2$. Together with $Q\le 2b$ this bounds the total unit count by $a+b+\lfloor c/2\rfloor+e_B$, with $e_B$ the unit count within $B$. We need $e_B>\lceil c/2\rceil$. Since $c\ge4$, this forces $c=4$, $a\ge12$ and $e_B=3$. Then $u=1/\sqrt3$ and $v\le1+1/\sqrt3$, too small for twelve sites. This proves the exclusion of $b\le4$.

## 3. Five inner sites: the pentagon gate

If $u<1$ and $b=5$, the five gaps are all strictly between $60^\circ$ and $120^\circ$. Each two-gap sum is greater than $120^\circ$ and less than $180^\circ$ since its other arc consists of three gaps each greater than $60^\circ$. These are **all short chords**, since $2u<2$. The adjacent and two-step lists are disjoint. By (5) one of them is a singleton. If the gaps are all equal we are done with this inference. Otherwise all two-gap sums agree, forcing equal gaps by the odd cycle. In either case $B$ is a regular pentagon.

We now exclude a regular pentagon $B$ for *all* $u\le1$. Use $L$ from §2.1. We have
$$
       u\ge \frac1{2\sin36^\circ}>.85,\qquad
       L(72^\circ)^2\le 1+8\sin^2 36^\circ<4 .
$$
Rotate so the rays of $B$ are the multiples of $72^\circ$. Classify the rays of $A$ by their nearest angular separation $w\in[0,36^\circ]$ from this grid. A class is contained in the positions $\pm w$ modulo $72^\circ$. Different classes have **disjoint** mixed length sets: any mixed length fixes the angle up to sign, hence fixes $w$. In a generic class $0<w<36^\circ$, every $A$ site sees at least two distinct short mixed labels $L(w),L(72^\circ-w)$, and each mixed label occurs just once per pin if at all. In the two aligned classes:
* $w=0$ requires $v=u+1$ by the unit minimum. Each pin supplies exactly three short mixed contacts (angles $0,72^\circ,72^\circ$), since $v^2+u^2>4$ excludes obtuse angles.
* At $w=36^\circ$ there are at most four short mixed contacts, because $v+u>2$ in this class. Indeed $L(36^\circ)\ge1$ gives $v\ge u\cos36^\circ+\sqrt{1-u^2\sin^236^\circ}>1.4$.

### 3.1. Exactly two short labels

The adjacent and diagonal inner chords are then $1$ and $\varphi=2\cos36^\circ=(1+\sqrt5)/2$. In particular $u=1/(2\sin36^\circ)<.86$. Both $A$ and $C$ can use only first steps at the two lengths. Thus the total short mixed count is at least
$$
                 2(n+1)-(a+c-1)-10=n-2\ge17.
$$
But $L(36^\circ)^2\le1+8\sin^218^\circ<\varphi^2$, so the nearest mixed length at every $A$ site is one. All these sites are in one class, at the mixed unit angle $\gamma$.
If $\gamma=0$, $L(72^\circ)^2=1+v/u>\varphi^2$, impossible. If $\gamma=36^\circ$, there is no mixed $\varphi$ pair: $L(108^\circ)^2=1+\sqrt5uv>\varphi^2$, and the next angle is larger still. Yet every short length must have mixed pairs.

Otherwise this single generic class gives at most two mixed short contacts per site. Hence $a\ge9$. Among the ten possible positions, an angular pair $2\gamma$ must occur, so $\gamma\ge\theta_v(1)/2>14^\circ$ since $v\le2$. Now $L(72^\circ-\gamma)$ occurs strictly between one and $\varphi$:
$$
   L(72^\circ-\gamma)^2\le 1+4uv\sin^229^\circ
            <1+1.86\cdot .86 <\varphi^2 .
$$

### 3.2. Three short labels

Here the short mixed count is at least $3(n+1)-(2a+2c-3)-10=n+6\ge25$. If there is a generic class, it is the only such one by disjointness, and cannot coexist with the $0$ class. If it coexists with the $36^\circ$ class, the labels must split two and one, respectively. Each site then supplies at most two mixed short contacts, insufficient since $a\le12$.

If there are only aligned classes, both must occur as each alone gives at most twenty contacts. Now $v=u+1$ forces the $36^\circ$ class to contribute just two per pin, since $v^2+u^2>4$. To reach twenty-five requires both full classes. The three mixed short labels are $1,L(36^\circ),L(72^\circ)$. The actual $36^\circ$ chord on $A$ is strictly between $1$ and $L(36^\circ)$:
$$
  1<2v\sin18^\circ,\qquad
   4v^2\sin^218^\circ\le16\sin^218^\circ
     <1+4(.85)(1.85)\sin^218^\circ\le L(36^\circ)^2 .
$$
This is impossible.

Finally consider a single generic class. Every site supplies at most three short mixed contacts, hence $a\ge9$. Both angular spacings $2w$ and $72^\circ-2w$ occur among at least nine of ten positions. Both must exceed $28^\circ$; thus $14^\circ<w<22^\circ$. The nearest mixed length is one, since some mixed unit edge exists and the class is fixed. So
$$
       v=u\cos w+\sqrt{1-u^2\sin^2 w}
                  >1.85\cos22^\circ>1/\sin36^\circ.
$$
Consequently every $72^\circ$ chord on $A$ is longer than two; only adjacent positions among the ten cyclic candidate positions can form a short pair. There are at most $a$ such pairs. Therefore
$$
               3(n+1)\le a+3a+10+2c-3 ,
$$
forcing $a-c\ge11$, impossible for $a\le10$. This completes the **strict** $u<1$ case.

## 4. Equality $u=1$, without the center

The cases $b\le4$ and a regular pentagon have been excluded. Consider first $b=5$. Write its cyclic gaps as $60^\circ+\delta_i$ with $\delta_i\ge0$ and $\sum\delta_i=60^\circ$. A single positive offset gives five sites of a regular hexagon. Five positive offsets give a regular pentagon by the disjoint-list proof at the start of §3, because all two-gap sums are then strictly below $180^\circ$.

If there are two to four positive offsets, all five gaps are below $120^\circ$ and use at least two labels. The two-step minor angles are $120^\circ+\delta_i+\delta_{i+1}\le180^\circ$. They give short labels **only when** $\delta_i+\delta_{i+1}<60^\circ$, and these labels are disjoint from the gap labels. If all are short they must be identical by (5), impossible on the odd cycle with unequal gaps. Otherwise the positive offsets are exactly two adjacent ones; their common two-step chord is a diameter of the unit circle of length exactly two, and is not counted. Among the other sums there is zero and a strictly positive sum below $60^\circ$, again too many labels.

Thus $B$ consists of five or six sites of a regular hexagon. Take the full hexagonal grid to have angles the multiples of $60^\circ$, with the absent site, if any, at zero. Its two short labels $1,\sqrt3$ both occur, with a combined $8$ pairs for $b=5$, $12$ for $b=6$.

### 4.1. Mixed capacity in the hexagonal case

In fact $v\ge\sqrt3$. Otherwise the mixed unit angle $\gamma$ given by $v=2\cos\gamma$ exceeds $30^\circ$. There is no $A$ site at all if $B$ is full. If a ray of $B$ is missing the only permitted interval has width $120^\circ-2\gamma<60^\circ$ around that ray. There can be at most two $A$ sites there by angular separation $>28^\circ$ and in fact $>30^\circ$ when $v<\sqrt3$. This contradicts $n\ge19$ by (3).

Now $L(90^\circ)^2=v^2+1\ge4$, so each $A$ site sees at most three short mixed contacts: an open semicircle of the grid contains at most three rays. For $b=6$ even if $c=1$ the short count on $C$ is at most $2c-2$. Four short labels would give $4(n+1)\le5a+2c-2+12$, impossible since $a\le12$. Thus in both cases there are two or three short labels. If there are three, then
$$
             3a\ge
       \begin{cases}
        3(n+1)-(2a+2c-3)-8=n+8 & (b=5),\\
        3(n+1)-(2a+2c-2)-12=n+5 &(b=6).
       \end{cases}                                          \tag{6}
$$
In particular $a\ge9$ or $a\ge8$, respectively.

### 4.2. The bracket argument

Every ray of $A$ lies in a closed grid cell of width $60^\circ$ with at least one occupied endpoint. Both bracketing sites are present outside the open interval $(-60^\circ,60^\circ)$ around a missing site (at a boundary choose the cell away from the missing ray). For $v<2$ we have
$$
                L(60^\circ)^2=v^2-v+1<3.
$$
Any bracketing angular separation therefore gives a short mixed label below $\sqrt3$.

If there are just two short labels, every such angle has to be $\gamma$. For a full bracket this forces $\gamma=30^\circ$ and midpoint alignment. Some full bracket exists: otherwise $b=5$ and all $A$ sites lie in an open arc of width $120^\circ$, giving at most five sites by the angle bound. The mixed short count would have to be at least
$$
            2(n+1)-(a+c-1)-8=n\ge19
$$
by the one-step bound at $\sqrt3$, whereas five sites give at most fifteen contacts even with the three-contact cap. Thus a full bracket exists. With $\gamma=30^\circ$ even a one-sided bracket forces a midpoint; the only short mixed contacts then have angle $30^\circ$, contradicting the required mixed $\sqrt3$.

If there are three short labels, (6) ensures a full bracket. When some full bracket has unequal separations, the two positive angles must be $\gamma$ and $60^\circ-\gamma$ (two different short labels below $\sqrt3$). All $A$ sites, including those with just one bracket, then lie in the positions $\pm\gamma$ modulo $60^\circ$. As $a>6$, each spacing $2\gamma,60^\circ-2\gamma$ occurs on $A$. Since $v=2\cos\gamma$,
$$
              2\sin(2\gamma)\ge1,\qquad
              1+2\sin(30^\circ-2\gamma)\ge1
$$
by the two corresponding chords. Thus $\gamma=15^\circ$. From a full bracket one obtains mixed $15^\circ,45^\circ$ and also a $75^\circ$ contact when the grid ray on the nearer endpoint's other side is present. At least one such $75^\circ$ contact always occurs: among twelve candidate positions at most two would use the missing site at that signed or unsigned separation, and at most two positions inside the cells incident to the missing site lack full brackets. The three mixed lengths at $15^\circ,45^\circ,75^\circ$ are $1,\sqrt2,v$, respectively. Together with $\sqrt3$ this gives four short labels.

If instead every full bracket is a midpoint, $a\le6$ when the grid is full. When $b=5$ there are at most four full-bracket positions outside the open exceptional arc, all midpoints. In each of the two cells with a missing endpoint, the remaining endpoint supplies a separation from at most two permitted angles (there are at most two short labels below $\sqrt3$), so there are at most four further positions. Both alternatives contradict (6).

Finally let $v=2$, so $\gamma=0$ and $L(60^\circ)=\sqrt3$. If every $A$ ray is a grid ray, the total unit count is at most $a+b+c$: $A$ has no own unit edges, and a mixed unit pair requires alignment. Otherwise consider an off-grid $A$ ray. Its occupied bracket has a separation strictly between $0,60^\circ$, requiring an auxiliary label. Thus there are three short labels, and the auxiliary label determines a unique allowed interior separation $\lambda$. Every off-grid ray with a full bracket is a midpoint, forcing $\lambda=30^\circ$ if one occurs. Then all positions on $A$ are multiples of $30^\circ$. But the chord $4\sin15^\circ$ is strictly between $1$ and $L(30^\circ)=\sqrt{5-2\sqrt3}$, so consecutive $30^\circ$ positions cannot both be used and $a\le6$. If no off-grid ray has a full bracket, at most six grid rays and two one-sided positions are available, the latter requiring $b=5$. Again (6) excludes both alternatives.

This completes the centerless equality case and the proof.

## Reproduction and scope

Run `python3 -IB verify.py` and compare with `replay.txt`. The checker certifies auxiliary numerical inequalities, tests finite population and offset cases, and checks the exceptional angular identities. It does not enumerate arbitrary configurations; the proof is analytic. In particular the center is not allowed at $u=m$, where its unit pairs would change the short-label budgets.

