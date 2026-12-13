# The $15^\circ$ profile at outer separation $\sqrt3$

**Proposition.** Take $n\ge19$ distinct sites on three occupied concentric circles of increasing radii $u,v,R$, optionally including the center. Normalize the minimum distance to one, and suppose
$$
          u=2\cos15^\circ=\sqrt{2+\sqrt3},\qquad
          v=1+\sqrt3=\sqrt2u,\qquad R-v\ge\sqrt3 .
$$
There are two different distances each occurring on at most $n$ unordered pairs.

This extends the [staggered-grid proof at separation two](https://github.com/blakestone-x/math/blob/4dd9b50bb1b3efded4c7411b03747d2cd7cd772b/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-centerless-2077/profile.md). In particular there can now be mixed contacts with the last circle at its two-step length. We prove a separate signed-degree obstruction for that label rather than assume the last circle's unit edges still form a matching.

## 1. Below $\sqrt3$

Use $B,A,C$ for the three positive circles in increasing order; denote their population by $b,a,c$, put $s=a+b$, and write $n=s+c+\epsilon$ with $\epsilon=1$ when the center is included, zero otherwise. Suppose the diameter $D$ is the only rare distance. It is rare since each ordered diameter pair is a unique extremizing pair on an open interval of support directions and the two extreme sites together change at most $2n$ times per turn. Also $D>2$ by packing disjoint open radius-$1/2$ disks in a square of side $D+1$. The number $N$ of distinct positive distances then satisfies
$$
                    (N-1)(n+1)+1\le\binom n2,\qquad
                    N\le\lfloor n/2\rfloor .                       \tag{P1}
$$
For minor angular separation $w$ use the strictly increasing functions
$$
          T(w)=2u\sin(w/2),\qquad F(w)=2v\sin(w/2),\qquad
          L(w)^2=u^2(3-2\sqrt2\cos w)
$$
for $BB,AA,AB$. Their unit angles are $30^\circ,\alpha,15^\circ$ respectively. The following strict angular bounds use degrees; their scalar checks are included:
$$
  21<\alpha<22,\qquad T(53)<\sqrt3,\quad L(39)<\sqrt3,\quad
                  L(45)=T(60)=u.
$$

**No distance lies strictly between $1$ and $\sqrt3$.** In this interval and at $1$, the center contributes nothing; $C$ contributes only own chords, at most $c$ per label by the degree-two bound. Hence each realized label needs more than $s$ pairs on $A\cup B$, including some mixed pair. The exclusion is the low-label argument of [2077, §1.1](https://github.com/blakestone-x/math/blob/4dd9b50bb1b3efded4c7411b03747d2cd7cd772b/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-centerless-2077/profile.md) restricted to this smaller interval. Here are the details so the restriction is explicit.

All own $A,B$ chords in $[1,\sqrt3)$ are consecutive gaps since two minimum steps have chord at least $u$. All mixed angles there belong to $[15,45)$. Thus at most two such labels can occur: three receive together at most $s$ own and $2a$ mixed pairs (one on each sign at each $A$ pin). Suppose the second is $z$, at mixed angle $\sigma$. Pool $1,z$. Since the degree sum on $A\cup B$ exceeds $4s$, one signed slot (clockwise or counterclockwise from a pin) has both mixed contacts and an own contact. It is on $B$. The two $A$ targets give a chord $F(\sigma-15)<z$: the derivative of $F(x-15)$ in radians is at least $v\cos15>\sqrt{uv}$ for $15\le x\le45$, while that of $L(x)$ is at most $\sqrt{uv}$, and $F(30)=\sqrt2<L(45)$. Hence $\sigma=\alpha+15$.

An own unit on this sign is impossible since $|\sigma-30|<15$. The own $z$ chord has angle $\theta$ with $30<\theta<60<2\sigma$. The separation $|\theta-\sigma|$ gives a smaller mixed length, necessarily one, so $\theta=\sigma+15$ (the other angle would be $\alpha<30$). Subtraction gives
$$
     z^2-1=T(\sigma+15)F(\sigma-15)=z,\quad
     z=T(\alpha+30)=\cos(\alpha/2)+\cos15/\sqrt2>(1+\sqrt5)/2,
$$
a contradiction.

## 2. The unit ledger before proving a matching

Let $e_A,e_B,e_C$ be the counts of own unit edges. Each such edge uses a consecutive gap; singletons have a single full-turn gap. Let $g=b-e_B,\ f=c-e_C$. Every exceptional gap on $B$ exceeds $53$, so
$$
                              30b+23g\le360.                       \tag{P2}
$$

We have $f\ge1$. Write $\lambda=2\arcsin(1/(2R))<13$ for the outermost unit angle. Any $CC$ chord with minor angle at least $110$ exceeds $R+v$ since $2\sin55>1+v/R$ for $R\ge1+2\sqrt3$. Only $CC$ pairs could contribute at such a length, so it must be $D$. In particular there cannot be two different such lengths. A full unit cycle would give two: step from a fixed site in angular increments $\lambda$ until first reaching $110$, then take one more step, still below $180$.

Let $d,\ell,t$ count the sites of $A$ with respectively two, one and zero mixed unit neighbors in $B$. Thus $a=d+\ell+t$. At least one mixed unit pair occurs by the unit multiplicity. A $B$ site has at most one such neighbor because $F(30)=\sqrt2$ is forbidden. An $A$ site with one has no own unit neighbor: the same sign gives mixed angle below $15$, the opposite gives one between $15$ and $39$. Consequently $P=t-e_A\ge0$, with $P\ge1$ if $t>0$ because the $t$ sites form a proper subset of the cyclic order. Counting unit pairs gives
$$
                 2d+\ell\le b,\qquad d\ge g+P+f+\epsilon+1.       \tag{P3}
$$
Indeed the count is $b-g+t-P+2d+\ell+c-f=n+d-g-P-f-\epsilon$.

Every site of $A$ counted by $t$ must be more than $39$ in angle from every $B$ site. Thus it lies in a gap of $B$ wider than $78$, and $j$ such sites in one gap require width greater than $78+21(j-1)$.

These facts already give
$$
                           t+\ell/2\le4 .                          \tag{P4}
$$
To check this, $g\le2$ follows from $b\ge2g+4$ and (P2). When $g=0$ the inner ring is full, giving $t=\ell=0$: every $A$ site must be a midpoint. For $g=2$ we have $8\le b\le10$, $\ell\le2$, and $t>0$ would force $b=10$ and two exceptional gaps totaling $120$, neither wider than $67$. For $g=1$ we have $b\le11$, $\ell\le b-6$. If $t>0$, then $b\ge8+\ell$ and the single exceptional gap is $390-30b$. At $b=8,9,10,11$ the bounds for $t$ are respectively $4,2,1,0$. This proves (P4).

## 3. The two-step test on $C$

Suppose two successive unit gaps occur on $C$. Their two-step chord
$$
                           z=\sqrt{4-1/R^2}
$$
is strictly between $u$ and $2$. No center pair occurs at $z$, and $R-u\ge v+\sqrt3-u>2$, so there is no $BC$ contribution. Define $\theta_B,\theta_A,\sigma$ by $T(\theta_B)=F(\theta_A)=L(\sigma)=z$. We use
$$
  60<\theta_B<64,\qquad 2\alpha<\theta_A<44,\qquad 45<\sigma<52.5 .
$$
Indeed $T(64),F(44),L(52.5)>2$, and $F(2\alpha)=\sqrt{4-1/v^2}<z$. Also
$$
 \frac{L(\theta_B-15)^2-T(\theta_B)^2}{u^2}
               =1-(\sqrt3-1)(\cos\theta_B+\sin\theta_B)>0
$$
since the sum decreases from its value at $60$. Thus $15<\theta_B-\sigma<19$.

Count incidences at $z$ on $A\cup B$ only. Each signed slot has at most one. An own and a mixed contact together would give a mixed angle below $15$ from an $A$ pin, or strictly between $15$ and $39$ from a $B$ pin. Further, each of the following signed slots is **empty** at $z$. Subtract the given unit angle from the prospective $z$ angle on the same sign. The two resulting targets would have one of the forbidden separations in the table.

| Pin and existing unit edge | Prospective own $z$ edge | Prospective mixed $z$ edge |
|---|---|---|
| $A$, mixed | $AB:\ \theta_A-15\in(27,29)$ | $BB:\ \sigma-15\in(30,37.5)$ |
| $A$, own | $AA:\ \theta_A-\alpha\in(\alpha,23)$ | $AB:\ \sigma-\alpha\in(23,31.5)$ |
| $B$, own | $BB:\ \theta_B-30\in(30,34)$ | $AB:\ \sigma-30\in(15,22.5)$ |

All displayed intervals yield lengths in $(1,\sqrt3)$ (in particular $F(23)<\sqrt3$). These slot sets are disjoint by §2. Subtracting their counts from $2s$ bounds the number of $z$ pairs internal to $A\cup B$ by
$$
                  s-\tfrac12(2d+\ell)-e_A-e_B=\ell/2+P+g.
$$
There are at most $2a$ mixed $AC$ pairs at $z$.

The own $z$ count on $C$ is at most $c-2$. Its graph has degree at most two and a path follows angular increments $2\lambda$ after its direction is chosen (reversing would immediately repeat a site). A cycle would yield two high chords as in §2: the first multiple of $2\lambda$ reaching $110$ and the next both lie below $162$. If there were $c-1$ edges without cycles, there would be one spanning path. As $C$ has a unit pair, two positions on that path have angular difference congruent to $\pm\lambda$ modulo a turn. Thus its total angular advance is at least $360-\lambda$, again giving both high chords. This proves the count.

Together the $z$ pairs number at most
$$
     \ell/2+P+g+2a+c-2
       =n+d+3\ell/2+t+P+g-b-2-\epsilon
       \le n+t+\ell/2-f-3-2\epsilon\le n
$$
by (P3), (P4) and $f\ge1$. Contradiction: the unit edges of $C$ form a matching.

## 4. Surviving populations and angles

Now $f\ge\lceil c/2\rceil$, so
$$
                 c\le2d-2g-2P-2\epsilon-2,\qquad
                 n\le2b+d+t-2g-2P-\epsilon-2 .                  \tag{P5}
$$
If $b\le7$, then $g\ge1,d\le3,P=t=0$, giving $n<19$. For $b=8,9$ we have $d\le4$. If $g=2$ then $P=t=0$ by (P3); if $g=1$ then $t\le4,2$ respectively by §2, with $P\ge1$ when $t>0$. Both alternatives give $n<19$. Therefore $10\le b\le12$.

If $b=10$ and $g=2$, then $P=t=0$ and (P5) requires $d=5$, $\ell=0$, $n=19$. The two exceptional gaps total $120$, each strictly between $53$ and $67$. If they differ, take one of width $\delta\ne60$. Across that gap the two runs of step $30$ realize all nine differences $\delta+30j$, $0\le j\le8$: the runs have ten sites in total. They are distinct as unoriented angles since $2\delta$ is not a multiple of $30$, and are distinct from the within-run step. This yields at least ten lengths, contrary to (P1).

Consequently $B$ lies in a regular dodecagon. This is automatic for $b=12$; at $b=11$ the only exceptional gap has width $60$, and at $b=10$ the other possibility is one $90$ gap. Let $A'$ consist just of the $d+\ell$ sites meeting mixed unit edges. All lie on the grid offset by $15$, with no adjacent positions since $F(30)=\sqrt2$. We do **not** assume any remaining $A$ site occupies the grid. For $b=10,11$ we have $|A'|\ge d\ge3$ and $n\le21,23$ respectively by (P5), since $t-2P\le0$. When $b=12$ we have $a=d\le6$ and $n\le10+3a-\epsilon$, so $a\ge3$.

## 5. Distinct labels

As in [2077, §3](https://github.com/blakestone-x/math/blob/4dd9b50bb1b3efded4c7411b03747d2cd7cd772b/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-centerless-2077/profile.md), every multiple of $30$ is realized as an inner difference, and every odd multiple of $15$ as a difference between the two grids, because $2b>12$ and $b+|A'|>12$. The exact squared lengths, in notation $(p,q)=p+q\sqrt3$, are

| Type | Minor angles | Squared lengths |
|:---|:---|:---|
| $BB$ | $30,60,90,120,150,180$ | $(1,0),(2,1),(4,2),(6,3),(7,4),(8,4)$ |
| $A'B$ | $15,45,75,105,135,165$ | $(1,0),(2,1),(5,2),(7,4),(10,5),(11,6)$ |
| $A'A'$ | $60,90,120,150,180$ | $(4,2),(8,4),(12,6),(14,8),(16,8)$ |

The first two lists give nine lengths. At least one of the last three entries of the third list occurs: otherwise all $A'$ angles have minor separation at most $90$, putting the points in a $90$ arc (look to either side of any pin), with room for only two nonadjacent positions. With at least five $A'$ sites there are at least two extra lengths: six have all gaps two grid steps, and five have either four gaps of two steps and one of four, or three gaps of two and two of three. The first arrangement has both four- and six-step differences, the second has four- and five-step differences by neighboring gaps.

All these labels are at most $2v$. Fix a $C$ site. On the full inner grid at least four positions lie at angles from $120$ to $240$ relative to this site. Each yields squared distance at least
$$
                          R^2+u^2+Ru>(2v)^2
$$
already at $R=1+2\sqrt3$. At most $12-b$ positions are missing, and a length occurs at most twice from this pin. For $b=10,11$ we obtain at least $11,12$ labels on at most $21,23$ sites, contradicting (P1).

For $b=12$, this gives two new lengths. If $a=3,4$, there are at least $12$ labels on at most $22$ sites. If $a=5$, there are at least $13$ labels on at most $25$ sites. Finally if $a=6$, then $A$ is a full hexagon and each $C$ site sees an $A$ site at minor angle at least $150$. Their distance is greater than $R+u$ since $v\cos30>u$. Such a label can receive only $AC$ and $CC$ pairs, at most $2a+c<n$ in total. It must be $D$; in particular $D$ occurs at least $c$ times. There are at least $14$ distinct labels, including that extra length above all $BC$ labels. Since $n\le28$, (P1) forces $n=28$, in which case $\binom{28}2-13\cdot29=1$ would allow just one diameter pair. But $c=28-18-\epsilon>1$. This is the final contradiction.

The companion diagnostic checks the scalar inequalities, population ledger, grid labels and non-grid gap count. It is not a finite search replacing the continuous argument.
