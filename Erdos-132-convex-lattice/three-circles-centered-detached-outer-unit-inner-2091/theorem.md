# When the center ties the minimum and the outer circle is detached

**Theorem.** Suppose $n\ge19$ distinct planar points consist of their common center $O$ and points on each of three concentric circles of positive radii $u<v<R$. Write $m$ for the minimum distance. If
$$
                         u=m,\qquad R-v\ge2m ,
$$
then two distinct positive lengths each occur on at most $n$ unordered pairs.

The point of the center condition is that a whole circle can now contribute to the minimum, and another to a second short distance. A rare length found before adding the center need not stay rare. We pool labels around the middle radius and use a separate far-angle obstruction at the hexagonal endpoints. This is the selected-center companion to [2071](https://github.com/blakestone-x/math/blob/fecb346370e3c625b9daf4118bf938078dfdb658/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-tiny-inner-2071/theorem.md); it is not an assertion for all three-circle sets or all planar sets.

## 1. Normalization and the far angles

Scale $m=1$ and keep the letters $v,R$ for the scaled radii. Write $B,A,C$ for the sets of sizes $b,a,c$ on the circles of radii $1,v,R$, so $n=a+b+c+1$. In particular $b\le6$, since directions of distinct $B$ sites are at least $60^\circ$ apart. A length is *short* if it is less than two. The diameter $D\ge R>3$ is rare: each ordered diameter pair is uniquely extremal for projection in its direction and hence on a nonempty open interval, and over one turn each of the two extremes changes at most once per hull edge. The collinear case is immediate. Suppose henceforth that only $D$ is rare, so each realized smaller length has at least $n+1=a+b+c+2$ pairs.

Write $e_X(z)$ for the count at length $z$ within a circle $X$, and $Q(z)$ for the count between $A,B$. We have $e_X(z)\le |X|$ and $Q(z)\le2\min(a,b)$ by circle intersection. At all short lengths these are the only possible sources, apart from $b$ center pairs at one and $a$ at $v$ if $v<2$. Use the notation
$$
 L(w)^2=v^2+1-2v\cos w,\qquad
 \theta_t(z)=2\arcsin(z/(2t)),\qquad h_t=\sqrt{4-1/t^2}.
$$
Thus $L$ is the mixed length at angular separation $w$ and $\theta_t$ the own-circle angle at radius $t$. For $t>1$ every chord of length less than $h_t$ uses a single consecutive gap: two minimum angular steps already give $h_t$. Also two unit neighbors of one vertex on that circle realize $h_t$.

For $v\le2$ we record some geometry, including refinements of [2071, §1](https://github.com/blakestone-x/math/blob/fecb346370e3c625b9daf4118bf938078dfdb658/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-tiny-inner-2071/theorem.md). First,
$$
 v+2\le R<3v,\qquad a\le12,\quad c\le10.                       \tag{1}
$$
Indeed $a\le2\pi v$ by minimum separation. If $a+b\le3$, unit richness on including $C$ forces more unit pairs than vertices in $A\cup B\cup\{O\}$. This requires four vertices and five unit pairs, hence two equilateral triangles sharing a side; the residual length $\sqrt3$ remains rare since $C$ adds at most $c$ and has no mixed edge that short. For $a+b\ge4$ apply the [two-circle theorem 2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md) to the inner two circles and center. If $R\ge3v$, the smaller of its two rare lengths is strictly below $2v$, so remains rare.

Here are the sector details for $C$, since we also need the bound $c\le8$ when $v\le1.59$. Set
$$
 \lambda=2\arcsin((R+v)/(2R))<98^\circ,\qquad
 R\lambda<6v\arcsin(2/3)<4.38v
$$
using radians in products. Indeed $v/R\le1/2$ and the derivative of $R\lambda$ in $R$ at fixed $v$ is at least $\pi/3-(1/2)/\sqrt{1-(3/4)^2}>0$. Any $C$ pair farther apart in angle than $\lambda$ has length greater than $R+v$ and therefore must be diametral. If there is none, all $C$ sites fit within an arc of width $\lambda$: unwrap about one site into $[-\lambda,\lambda]$ and use $3\lambda<360^\circ$.

Otherwise take such diameter directions $0,\beta$, where $\lambda<\beta\le180^\circ$. Except for these and possibly $2\beta,-\beta$, every direction belongs to
$$
 [\beta-\lambda,\lambda]\quad\text{or}\quad[360^\circ-\lambda,\beta+\lambda]
$$
(reversed intervals are empty). The second arc has width less than $16^\circ$, hence at most two sites as the minimum step is at least $1/R>9^\circ$. If both arcs are occupied, every cross pair has minor separation at least $360^\circ-2\lambda>\lambda$ and must be diametral, so each arc has at most two sites. This gives $c\le8$; the same holds if the first arc is empty. If only the first is occupied and there is an extra site, reflect to take it at $2\beta$, with $\beta<180^\circ$. For $x$ in the first arc, $2\beta-x>\beta$, so $x=3\beta-360^\circ$ or $x\le 2\beta+\lambda-360^\circ$. The latter portion of the first arc has width at most $\beta+2\lambda-360^\circ<16^\circ$, leaving at most three sites in this arc altogether. In the remaining case all but at most one site fit in an arc of width $\lambda$. Then $c\le R\lambda+2$, giving both claimed bounds.

In particular on $C$ one cyclic gap exceeds the angle of a chord of length two. For $c\le9$ this follows from $R>3$; $c=10$ requires $R\lambda\ge8$ and hence $R>4$, which also suffices. For $c=1$ take the whole turn as this gap. Thus any family of chords of length at most two with at most one forward target per pin contributes at most $c-1$ pairs.

For $1<v\le2$ put
$$
          \alpha=\theta_v(1),\qquad \gamma=\arccos(v/2).
$$
The minimum own $A$ separation is $\alpha$, and $L(\gamma)=1$. At $v\le1.59$ we have $\gamma,\alpha>36^\circ$, so $a+b\le9$ by merging the directions of $A,B$. Together with $c\le8$ this is too small. At $v<\sqrt3$ the same comparison at $30^\circ$ gives
$$
                   a+b\le11,\qquad c\ge7,\qquad b\le5,         \tag{2}
$$
where the last inequality follows since a full hexagon would leave no $A$ direction.

We will use the following **far-angle test** twice. At $v=\sqrt3$ or $2$, suppose $A$ uses at least five directions of a regular hexagon and no others, $a\le b+1$, and $c\ge5$. Each $C$ direction has some $A$ site at separation at least $120^\circ$, because the closed interval of such directions contains at least two grid points. Every such length is above $R+1$:
$$
                R^2+v^2+Rv-(R+1)^2=v^2-1-(2-v)R>0
$$
by (1). At such a length only $AC$ and $CC$ contribute, at most $2a+c\le n$ pairs. Consequently these are all diameters, and $D\le R+v$. Then all $C$ sites lie in an arc of width $\lambda$ as above. They also belong to at most two classes modulo $60^\circ$, since a fixed mixed distance to the grid fixes separation up to sign. This permits at most four sites in an arc shorter than $120^\circ$, impossible.

## 2. An outer middle radius: $v>2$

There are no mixed unit edges. Put $g_A=a-e_A(1)$ and $g_C=c-e_C(1)$. Then
$$
             g_A+g_C\le e_B(1)-2\le4 .
$$
Two unit chords on $B$ ensure some $1<y\le\sqrt3$ there. Shared endpoints give a $120^\circ$ step. If disjoint, rotate and reflect to write the steps as $(0,60^\circ)$ and $(w,w+60^\circ)$ with $120^\circ\le w\le180^\circ$; use $w-60^\circ$ unless $w=120^\circ$, when $w$ itself works.

At any realized $1<z<h_v$ the own pairs in $A,C$ together use at most $g_A+g_C$ nonunit gaps; $h_R>h_v$. Thus
$$
                  20\le n+1\le4+3b .
$$
Consequently $b=6$ and $B$ is a regular hexagon. Every such $z$ must occur on $B$, as otherwise the right side would be at most $4+2b$. Hence the only such $z$ is $\sqrt3$ and $Q(\sqrt3)\ge10$, implying $v\le1+\sqrt3$.

Each $A$ site sees its nearest $B$ direction at length in $(1,h_v)$, since
$$
           L(30^\circ)^2\le 2+\sqrt3<15/4<h_v^2 .
$$
It is therefore at one fixed angular distance $\sigma\in[0,30^\circ]$ from the nearest grid direction. If $\sigma<30^\circ$ each $A$ site gives just one mixed $\sqrt3$ pair. At most two own unit edges can meet a vertex, and in fact at most one: three such consecutive sites would fit in an interval of width $2\theta_v(1)<60^\circ$, which contains at most two directions from the two classes $\pm\sigma$ modulo $60^\circ$. Thus $g_A\ge a/2$ and $Q(\sqrt3)=a\le8$. If $\sigma=30^\circ$ there are no own $A$ unit edges, so $Q(\sqrt3)=2a\le8$. Both are impossible.

## 3. The contaminated middle label: $1.59<v<2$

Now $v$ itself is short. We prove that the only short labels are
$$
                                 1,\ v .                      \tag{3}
$$

**Upper part of the short range.** Suppose a short $y\ne1,v$ satisfies $y>v-1/v$. The combined own count at $v,y$ on $A,C$ is at most $a+c-1$. Indeed $|y-v|<.63$ and on either radius $t\ge v$ the angular difference is bounded by
$$
      \frac{.63}{t\sqrt{1-1/t^2}}<1/t\le\theta_t(1).
$$
Thus both targets in one forward direction cannot occur, and (1) and the subsequent gap observation apply on $C$. The mixed angle for $v$ is $\sigma=90^\circ-\alpha/2$, with
$$
             L(\sigma-\alpha)=v-1/v,\qquad
             L(\sigma+\alpha)=\sqrt{v^2+2}>2.
$$
Hence $Q(v)+Q(y)\le2b$ by the two signs at each $B$ pin. Including the $a$ center contacts gives
$$
       2(n+1)\le a+c-1+2b+a+e_B(v)+e_B(y),
       \qquad c+5\le e_B(v)+e_B(y).                           \tag{4}
$$
For $v<\sqrt3$ this is impossible by (2) and $e_B(v)+e_B(y)\le2b$. It is also impossible when $b\le4$, since $c\ge2$ and $\binom b2\le6$.

For $v\ge\sqrt3$ and $y\ge\sqrt3$, the right side of (4) is at most $b$ by the angular width of $[120^\circ,180^\circ)$ and minimum spacing $60^\circ$. This rules out such $y$ unless $b=6,c=1$. At $v=\sqrt3$, $a\le10$ since $\alpha>360^\circ/11$, excluding this exception. At $\sqrt3<v<2$, $b=6$ is impossible even independently of $y$. Indeed $\sqrt3$ occurs on this regular hexagon and would need a mixed pair, since all own counts total at most $a+b+c$ and no center contributes there. But its mixed angle lies strictly between $60^\circ$ and $60^\circ+\gamma$:
$$
 L(60^\circ)^2=v^2-v+1<3,\qquad
 L(60^\circ+\gamma)^2-3
       =2\sin\gamma(\sqrt3\cos\gamma-\sin\gamma)>0 .
$$
Such a ray is forbidden by the next grid site. Thus in the range $v\ge\sqrt3$ there is **no** short label in $[\sqrt3,2)$ other than $v$.

**Lower part.** If $1<y\le v-1/v$, in particular $y\le3/2$. At $1,y$ together the own pairs on $A,C$ number at most $a+c-1$ by the single-gap test; on $B$ at most $b$ for the same reason. The center contributes $b$. Hence
$$
                     Q(1)+Q(y)\ge a+c+5 .                     \tag{5}
$$
This is impossible if $b\le4$ by $a+c\ge18-b$ and $Q(1)+Q(y)\le4b$. For $v<\sqrt3$ both mixed angles are at most $\sigma-\alpha<60^\circ$, so $Q(1)+Q(y)\le2a$ by minimum spacing on $B$. This would force $a\ge c+5$, impossible by (2).

**Five or six inner sites at $v\ge\sqrt3$.** For $b=5$, each cyclic $B$ gap is $60^\circ+\delta_i$ with $\delta_i\ge0$ and $\sum\delta_i=60^\circ$. Each pair of consecutive gaps sums to an angle in $[120^\circ,180^\circ]$, so the sum is either $\theta_1(v)$ or $180^\circ$ by the upper-part argument.

* If $v>\sqrt3$, a sum of $180^\circ$ would leave three consecutive zero offsets and hence a forbidden $120^\circ$ sum. Otherwise all sums agree and the odd cycle gives a regular pentagon, $v=2\sin72^\circ$, $\gamma=18^\circ$. The side label $y=2\sin36^\circ$ satisfies $1<y< v-1/v$. Its mixed angle is less than $45^\circ$ since $L(45^\circ)>y$. Thus $Q(1)+Q(y)\le2b$ by $45^\circ-18^\circ<\alpha$, contradicting (5).
* If $v=\sqrt3$, all adjacent offset sums are zero or $60^\circ$. A positive offset forces each sum with a neighbor to be $60^\circ$, hence the offset itself is $60^\circ$ by the total. So $B$ is five sites of a regular hexagon. With $b=6$ the hexagon is full and $v=\sqrt3$ was already forced.

In the hexagonal cases the nearest $B$ angle of each $A$ site lies in $[30^\circ,60^\circ]$. Thus $a\le6$: the full gaps only permit their midpoints, and a gap of $120^\circ$ admits at most two sites since the available interval is $60^\circ$ wide and $\alpha>30^\circ$. Hence $c\ge6$. For any other short label $y$ in the upper part, (4) gives $c+5\le b$ since $B$ has no such $y$. In the lower part (5) gives $a\ge c+5$ by the same two-sign test at $A$ as before. This proves (3) in all cases.

## 4. Consequences of having just $1,v$

For $v<\sqrt3$ there cannot be three sites on $B$. For three cyclic gaps all less than $180^\circ$, each must be $60^\circ$ or $\theta_1(v)<120^\circ$, insufficient for a turn. If a gap is at least $180^\circ$, the other two sum to at most $180^\circ$ and each is $60^\circ$ or $\theta_1(v)\in(90^\circ,120^\circ)$. No such sum is an allowed minor separation $60^\circ,\theta_1(v),180^\circ$. Thus $b\le2$ in this case.

For $v>\sqrt3$, we already have $b\le4$. Equality is impossible: the four gaps are at most $180^\circ$, and each is $60^\circ$ or greater than $120^\circ$. Consecutive $60^\circ$ gaps are forbidden by (3), so at least two are greater than $120^\circ$. Thus $b\le3$.

**All cases with $b\le3$.** Unit richness requires
$$
            a+c+2\le e_A(1)+e_C(1)+e_B(1)+Q(1).               \tag{6}
$$
Here $e_B(1)\le2$ and $Q(1)\le6$. On $A,C$ all unit pairs form matchings unless $v=h_v$ or $v=h_R$, respectively, since a double unit realizes the corresponding short $h$. Two matchings are impossible by (6) and $a+c\ge15$.

If $v=h_v$, then $v=2\cos15^\circ$, $\gamma=15^\circ$, $\alpha=30^\circ$. Every mixed unit prohibits the own unit step on $A$ away from the mixed ray, and the own unit step on $B$ toward it: either step would give mixed angle $45^\circ$ and length strictly between $1,v$. These forbidden signed steps are distinct by pin and sign, so
$$
       2e_A(1)+Q(1)\le2a,\qquad 2e_B(1)+Q(1)\le2b .
$$
Since $C$ has a matching, (6) forces $c/2+2\le b$, but $c\ge18-12-b\ge3$.

If $v=h_R$, then $\gamma=\arcsin(1/(2R))<10^\circ$. A $B$ site of a mixed unit has no own unit: either would give the forbidden angle $60^\circ\pm\gamma$ strictly between $\gamma$ and $\sigma$ (here $v>\sqrt3$, $\sigma>70^\circ$). It has only one mixed unit since $2\gamma<\alpha$. Thus $e_B(1)+Q(1)\le b$. Now $e_C(1)\le c-1$ and $A$ has a matching, forcing $a/2+3\le b$, impossible.

**Remaining case: $v=\sqrt3,\ b\ge4$.** By (3) the $B$ sites are a subset of a regular hexagon and the antipodal label two occurs. In any cyclic gap the nearest $B$ separation of an $A$ site is at most $90^\circ$ (even the largest gap has width at most $180^\circ$). Consequently it is one of
$$
                         30^\circ,\quad \sigma,\quad90^\circ
$$
by (3) and $L(90^\circ)=2$. In gaps shorter than $180^\circ$ this puts all $A$ sites on the midpoint grid, $30^\circ$ modulo $60^\circ$ after rotation. In a $180^\circ$ gap an off-grid opportunity at $\sigma$ from one end rules out its neighboring midpoint at $30^\circ$ from the same end: their angular separation $\sigma-30^\circ$ is strictly between $\alpha$ and $60^\circ$ (indeed $\alpha<40^\circ$ and $\sigma>70^\circ$), giving a forbidden chord. These two possible exclusions concern distinct midpoints. Thus $a\le6$, and all sites are on the midpoint grid if $b\ge5$.

Pool the three realized labels $1,\sqrt3,2$. Their own pairs on $A,C$ use only consecutive gaps. Indeed an intervening site requires both subchords to be strictly shorter, hence unit or $\sqrt3$; two units would give $h_t\in(\sqrt3,2)$, while even the angle sum for one of each exceeds $\theta_t(2)$ at $t\ge\sqrt3$ (the corresponding chord is $\sqrt{1-3/(4t^2)}+\sqrt3\sqrt{1-1/(4t^2)}>2$). Thus these pairs number at most $a+c-1$. Each $A$ site sees at most four $B$ sites within angle $90^\circ$. The only possible additional mixed pairs are $AC$ alignments at two, at most $a$. Counting the center and all $B$ pairs gives
$$
 3(n+1)\le a+c-1+4a+a+(a+b)+\binom b2,\qquad
             2c+2b+7\le4a+\binom b2 .
$$
Using $c\ge18-a-b$ this requires $6a\ge43-\binom b2$, impossible at $b=4$, forcing $a\ge6$ at $b=5$ and $a\ge5$ at $b=6$. But then $c\ge6$ and the far-angle test applies. This finishes $v<2$.


## 5. The endpoint $v=2$

Here a mixed unit is an alignment, so $Q(1)\le b$. The center contributes $b$ at one and nothing at other short lengths. As before let $g_X=|X|-e_X(1)$ for $X=A,C$. Then
$$
           g_A+g_C\le Q(1)+e_B(1)-2\le2b-2.                   \tag{7}
$$
There must be a realized label
$$
                       1<y<h_2=\sqrt{15}/2 .
$$
Otherwise $e_B(1)\le1$ by the two-unit observation of §2, and each aligned $A$ site is isolated in its own unit graph: an own unit step gives a mixed length $L(\alpha)=\sqrt{3/2}$. Thus $g_A\ge Q(1)$, contradicting (7).

At such $y$, the single-gap test and (7) give $20\le n+1\le 2b-2+b+2b$, hence $b\ge5$. Pooling $1,y$ gives
$$
  2(n+1)\le a+c-1+3b+b+e_B(1)+e_B(y),\quad
  e_B(1)+e_B(y)\ge a+c+5-2b\ge23-3b .                         \tag{8}
$$
For $b=5$, this requires at least three unit edges on $B$, hence two consecutive ones, so $\sqrt3$ occurs and we may take $y=\sqrt3$. If there are exactly three unit edges, the other two gaps have positive offsets from $60^\circ$ summing to $60^\circ$, hence neither gap is $120^\circ$. There are at most two consecutive pairs of zero offsets, so $e_B(\sqrt3)\le2$, contradicting (8). Therefore $B$ occupies five sites of a regular hexagon. By (8) no other $y$ in this range occurs.

For $b=6$ the hexagon is full and $\sqrt3$ is realized. If another $y$ in the range occurred, pool $1,\sqrt3,y$. The own pairs on $A,C$ still use consecutive gaps, and $B$ contributes twelve, so
$$
                 3(a+c+8)\le a+c-1+12+6+5b,
$$
which fails for $a+c\ge12$. This proves in both cases that below $h_2$ only $1,\sqrt3$ occur.

The nearest $B$ direction to each $A$ site is at most $60^\circ$ away, giving length at most $\sqrt3$. Thus the angle is zero or $60^\circ$, and $A$ lies on the same hexagonal grid, $a\le6$. The only short mixed lengths are then $1,\sqrt3$. Any other short length would get no center or mixed contribution and therefore be rare, so none occurs.

Consequently $A$ has no own unit edges and the unit edges on $C$ form a matching, since $h_R\in(\sqrt3,2)$. Using $Q(1)\le a$ in the unit count gives $c/2+2\le e_B(1)$, impossible at $b=5$ since $c\ge7$. For $b=6$, pool $1,\sqrt3$ once more, now with no own $A$ edges at these lengths and at most $3a$ mixed pairs:
$$
                   2(a+c+8)\le c-1+3a+6+12.
$$
Thus $c\le a+1$, which with $a+c\ge12$ forces $a=6$, $c\ge6$. The far-angle test gives the last contradiction. $\square$

## Reproduction and scope

Run `python3 -IB verify.py | cmp - replay.txt` in this directory. The script checks elementary numerical inequalities by rational enclosures and a finite integer ledger independently of the geometric arguments. It is supplementary, not a search over the positions of the points. Neither the nonselected-center case nor the case $u>m$ is needed as an input here.
