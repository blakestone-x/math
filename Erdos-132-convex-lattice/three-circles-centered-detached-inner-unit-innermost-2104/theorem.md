# The innermost unit circle at a $\sqrt3$ gap

**Theorem.** Let $n\ge19$ distinct points occupy three concentric circles of positive radii $r_1<r_2<r_3$, together with their common center. Let $m$ be their minimum distance. If
$$
                    r_1=m,\qquad r_2-r_1\ge\sqrt3\,m ,
$$
then two different positive lengths each occur on at most $n$ unordered pairs.

This handles the center tie deliberately excluded from [2093](https://github.com/blakestone-x/math/blob/3e653cd323f2aa4fe88fbbc4a44efe270b79b57a/Erdos-132-convex-lattice/three-circles-sqrt-three-inner-gap-2093/theorem.md). With that theorem the **inner** gap suffices for $n\ge19$ regardless of center selection. No outer-gap or unrestricted three-circle assertion is made here.

## 1. Setup and the two thresholds

Scale $m=1$. By [2060](https://github.com/blakestone-x/math/blob/0b841ed74c4ffaa71b74d3dd8f8eaae4a2f5404a/Erdos-132-convex-lattice/three-concentric-circles-detached-inner-2060/theorem.md) take
$$
 G=u-1\in[\sqrt3,2),\qquad u=r_2,\quad v=r_3>u,\quad\delta=v-u.
$$
The innermost set $C$ has radius one and size $c\le6$ by $60^\circ$ separation. The active sets $B,A$ have radii $u,v$ and sizes $b,a$, so $s=a+b=n-c-1\ge12$. The diameter is rare (multiplicity at most $n$) by the rotating support argument in 2060 §1 and exceeds two since the center is selected. Assume every realized label through two has at least $n+1$ pairs.

Use the notation
$$
 \theta_p(z)=2\arcsin(z/(2p)),\qquad \alpha=\theta_v(1),\quad\eta=\theta_u(1),\qquad
 L(w)^2=\delta^2+4uv\sin^2(w/2).
$$
Thus $L$ gives the mixed $AB$ length at minor angle $w$. Unless specified, “mixed” below refers to $AB$. A signed slot means a pin and one of the two angular directions. All tested active angles are strictly below $180^\circ$.

Let $E(z)$ count pairs at label $z$ within $A\cup B$, and $e_X(z)$ count those within one set $X$. Put $e=e_C(1)$, $g_A=a-e_A(1)$, $g_B=b-e_B(1)$ and let $Q$ count mixed unit pairs. Including the $c$ center contacts gives
$$
           E(1)\ge s+2-e,\qquad Q\ge g_A+g_B+2-e .                \tag{1}
$$
For each realized $1<z<\sqrt3$ we have
$$
 E(z)\ge s+c+2-e_C(z)>s,\qquad E(1)+E(z)\ge2s+4.               \tag{2}
$$
Indeed there is no radial interference below $\sqrt3$, and all $CC$ chords shorter than $\sqrt3$ use consecutive gaps, so $e+e_C(z)\le c$. On either active circle even the lengths up to and including $\sqrt3$ use consecutive gaps, since the two-step chord is at least $h=2\cos(\eta/2)>\sqrt3$. Thus their combined own count is at most $s$.

## 2. Eliminating every label in $(1,\sqrt3)$

Here is a paired-label argument that does not require $E(1)>s$. Suppose $1<y<\sqrt3$ occurs. By (2) the two mixed counts must total more than $s$; each separately is at most $2\min(a,b)\le s$ by circle intersection. Thus $Q>0$, $\delta\le1$, and write $L(\gamma)=1$, $L(\sigma)=y$, $0\le\gamma<\sigma$. Necessarily
$$
                            \sigma-\gamma\ge\alpha.             \tag{3}
$$
Otherwise each pin has at most two mixed contacts at these labels, one per sign; an alignment excludes all others at that pin. The same separation is necessary between any two such auxiliary mixed angles, by the separate bound $E(z)>s$ in (2). Consequently **there is just one** such $y$: all would lie below angle $\gamma+2\alpha$, since
$$
 L(\gamma+2\alpha)^2
 =1+(4u/v-u/v^3)(\cos\gamma+\cot\alpha\sin\gamma)>3 .
$$
Indeed $u/v>.73$, $u\ge1+\sqrt3$, and the last factor is $\sin(\alpha+\gamma)/\sin\alpha\ge1$ since $\gamma<\eta<22^\circ$.

We record two simple strict inequalities, also valid at $y=\sqrt3$ under (3):
$$
        \theta_u(y)<2\sigma,\qquad
        (2q\sin((\sigma-\gamma)/2))^2<y^2                       \tag{4}
$$
for either ordering $(p,q)$ of the active radii. For the first, $\sigma\le\theta_u(\sqrt3)<37^\circ$. When $y<1.3$, $2u\sin\sigma\ge2(u/v)\cos(\alpha/2)>1.3$. Otherwise
$$
 (2u\sin\sigma)^2
  =4(u/v)(y^2-\delta^2)(1-(y^2-\delta^2)/(4uv))
  >2.6(y^2-1)>y^2 .
$$
For the second, use $q/p<1.37$ and
$$
        y^2-1=
           (2p\sin((\sigma+\gamma)/2))(2q\sin((\sigma-\gamma)/2)).
                                                                    \tag{5}
$$
The square in (4) is at most $(q/p)(y^2-1)<y^2$.

A **double at $y$** is a sign with both an own and a mixed $y$ contact. There are at least $2(E(y)-s)>0$ such signs. For a double on radius $p$, the two targets have mixed length strictly less than $y$ by (4), hence length one. Therefore
$$
                            \theta_p(y)=\sigma+\gamma.
                                                                    \tag{6}
$$
In fact the other candidate $\sigma-\gamma$ would, by (5) with radii interchanged, give $(y^2-1)/y\ge(q/p)y$, impossible since $1-1/y^2\le2/3<q/p$. This also excludes $\gamma=0$ and puts all doubles on the same radius.

Pool $1,y$. Since twice their active count exceeds $4s$, some sign must have **three** contacts, hence both mixed contacts and one own contact at length $z\in\{1,y\}$. At this sign on radius $p$, the mixed targets on radius $q$ are at mutual distance one by (4) and uniqueness of $y$. Thus $\sigma-\gamma=\theta_q(1)$. The own target and the mixed $y$ target also have mixed length below $y$ by (4), so $\theta_p(z)=\sigma\pm\gamma$. The minus choice is excluded by (6) when $z=y$ and by $p\ne q$ when $z=1$. Consequently (5) gives
$$
                              y^2-1=z .
$$
If $z=1$, then $y=\sqrt2$ and (6) requires a ratio of radii $\sqrt2$, impossible. Thus
$$
            y=(1+\sqrt5)/2,\qquad
            \sigma-\gamma=\theta_q(1),\qquad
            \sigma+\gamma=\theta_p(y).                         \tag{7}
$$
All triples are doubles on the same radius $p$.

**If $p=v$.** Then $2\gamma=\theta_v(y)-\eta<2\alpha-\eta<\alpha$. No $A$ pin of a mixed unit pair has a second one, nor any own unit edge: such an edge gives a mixed angle $\alpha\pm\gamma$ strictly between $\gamma$ and $\sigma$. Thus $g_A\ge Q$. At the $B$ endpoint the own unit slot toward the mixed contact is also forbidden since $\gamma<\eta-\gamma<\sigma$. These missing signed slots are distinct, so $Q\le2g_B$ and (1) gives $g_B\le e-2$. On the other hand each double gives a mixed unit pair between its two targets, injectively: the own $y$ endpoint and mixed endpoint determine the sign and the pin by (6) and $\gamma>0$. Thus
$$
        2(c+2-e_C(y))\le 2(E(y)-s)\le Q\le 2(e-2),
$$
contrary to $e+e_C(y)\le c$.

**If $p=u$.** Charge each triple to the opposite-facing sign at the $A$ endpoint of its mixed unit edge. This is injective. Its only pooled occupant is that unit contact, as follows.

* A mixed $y$ target would have separation $\sigma-\gamma=\alpha<\eta$ from the existing $B$ target.
* An own $y$ target would give a mixed angle strictly between $\gamma$ and $\sigma$, since $2\gamma<\theta_v(y)<\sigma+\gamma$. The first inequality follows from
$$
  2v\sin\gamma=(v/u)y\cos(\alpha/2)-\cos(\theta_u(y)/2)
      <1.37y-.94<y .
$$
* An own unit target would give mixed angle $|\alpha-\gamma|<\sigma$, forcing $\alpha=2\gamma$. But then $v=1/(2\sin\gamma)$, $u/v=\cos\gamma-\sqrt3\sin\gamma$ by $L(\gamma)=1$ (the other root exceeds one), and (7) gives $y=4u\sin\gamma\cos\gamma=2(u/v)\cos\gamma$. Hence $\sin\gamma\ge y/12$ since $u<3$, contradicting $y\le2(1-\sqrt3 y/12)$.

The injected deficiencies pay all triples, so at most $4s$ incidences remain, contradicting (2). This proves the exclusion.

## 3. At most one innermost unit edge

First take $e\le1$. Then $Q>g_A+g_B$, so again $\delta\le1$ and $L(\gamma)=1$. On some radius $p$ the $Q$ mixed unit incidences exceed the number of missing own signed unit slots. Consequently a mixed unit and an own unit occur at a pin toward the same side, and also at a pin on opposite sides: assigning the mixed contact either to its own sign or to the opposite sign is injective. At $\gamma=0$ choose either sign. Write $q$ for the other radius. For $\lambda=\theta_p(1)$ the angle $|\lambda-\gamma|$ gives a mixed length at most $L(\eta)=\sqrt{1+v/u}<\sqrt3$. Thus it gives length one by §2 and $\lambda=2\gamma$. The opposite incidence realizes $L(3\gamma)$, with square $1+2(q/p)\cos\gamma$ by the difference-of-squares identity (5). This rules out $p=v$ by §2.

Hence $2\gamma=\eta$ and the unit peaks of 2093 §2 apply. Explicitly
$$
 \gamma<11^\circ,\quad u=1/(2\sin\gamma),\quad
 v/u=2\cos(60^\circ-\gamma),\qquad
 \sqrt3<Y=L(3\gamma)=2\cos(30^\circ-\gamma)<h=2\cos\gamma<2.
$$
Let $P$ count sites on $A$ with two mixed unit neighbors. Each $A$ site incident to a mixed unit has no own unit contact: toward it $\alpha-\gamma<\gamma$, and away from it $L(\alpha+\gamma)$ lies in $(1,\sqrt3)$ as in 2093 §2. No $B$ site has two mixed unit neighbors, since their chord $v/u$ is forbidden by §2. Thus $g_A\ge Q-P$, whence $b/2\ge P>g_B$ and $h$ is realized by consecutive $B$ unit gaps.

We use exactly the active signed-slot estimates [2093 §3, (3)–(4)](https://github.com/blakestone-x/math/blob/3e653cd323f2aa4fe88fbbc4a44efe270b79b57a/Erdos-132-convex-lattice/three-circles-sqrt-three-inner-gap-2093/theorem.md):
$$
                  E(Y)\le s-P,\qquad E(Y)+E(h)\le2s-2P .
$$
They need the peak angles, $\gamma<11^\circ$ and the absence of labels in $(1,\sqrt3)$, not the center assumption or the stronger population bound of that theorem. There are no $AC$ pairs below two since $v-u=(\sqrt3-\tan(\gamma/2))/2>\sqrt3-1$.

Here $c\le3$: at most one gap is $60^\circ$ and all others are at least $120^\circ$ by §2 (singletons are harmless). At $Y$ at most two $CC$ pairs occur, since three would require an equilateral triangle on the unit circle and $Y\ne\sqrt3$. If $G\ge Y$, $BC$ adds at most $c$ pairs at $Y$, radial only, so the total is at most $s-1+2+c=n$. If $G<Y$, [2093 §4, (5)](https://github.com/blakestone-x/math/blob/3e653cd323f2aa4fe88fbbc4a44efe270b79b57a/Erdos-132-convex-lattice/three-circles-sqrt-three-inner-gap-2093/theorem.md) gives at most two $BC$ pairs per $C$ pin over $Y,h$ together: two same-side targets would have squared separation at most $u(h^2-Y^2)=u-Y<1$. Thus the pooled count is at most $2s-2+2c+3<2(n+1)$. This excludes $e\le1$.

## 4. At least two innermost unit edges: paying for radial contact

Suppose $e\ge2$. The $C$ sites form a subset of a regular hexagon. Indeed the gaps are $60^\circ$ or at least $120^\circ$, and after two unit gaps at most $240^\circ$ remains. If two nonunit gaps occur they both have width $120^\circ$; if at most one, every gap is a multiple of $60^\circ$. In particular $y=\sqrt3$ occurs, either across consecutive unit gaps or as a $120^\circ$ gap. For $c\ge4$, two occurs as well by antipodes.

Let $r$ be the number of $BC$ pairs at $y$: zero unless $G=y$, when it counts aligned directions. At one and $y$ we have
$$
 E(1)\ge s+2-e,\qquad E(y)\ge s+c+2-e_C(y)-r\ge s+2-r .          \tag{8}
$$

**An angular obstruction at equality.** The combined active own count at $1,y$ is at most $s-r$. This only needs checking when $G=y$, so $u=1+\sqrt3$. The $r$ aligned sites divide the cyclic $B$ list into $r$ disjoint gap strings, each spanning a positive multiple of $60^\circ$ (a full turn for a single alignment). Each string loses at least one gap from the count: no sum of steps $\eta$ and $\theta_u(y)$ gives such a span. In degrees the strict brackets are
$$
          21.09<\eta<21.10,\qquad 36.96<\theta_u(y)<36.97 .
$$
At most seventeen steps fit. For $i,j\ge0$, $1\le i+j\le17$, the interval
$$
              (2109i+3696j,\ 2110i+3697j)
$$
contains none of $6000,12000,\ldots,36000$. This small integer check and rational sine brackets are reproduced in the checker below. The loss counts actual cyclic gaps, so no disjointness of their endpoints is required.

**There is a mixed unit pair.** Otherwise the own unit deficits sum to at most $e-2\le4$ by (1). By (8) and the preceding obstruction there are at least
$$
      (s+2-r)+(s-4)-(s-r)=s-2
$$
mixed $y$ pairs. Their angle $\sigma$ is positive, since an alignment gives at most $s/2$. If $2\sigma>\alpha$, each such pair at its $A$ endpoint forbids the signed own unit slot toward it: the intervening mixed separation $|\sigma-\alpha|$ yields length below $y$, impossible by §2 and the absence of mixed units. These are distinct slots, of which at most eight are missing, whereas $s-2\ge10$. If $2\sigma\le\alpha$, then $2\sigma<\eta$, so each $A$ site sees at most one such $B$ partner. This gives $a\ge s-2$ and $b\le2$, hence at most four mixed pairs. This contradiction applies even when $\delta>1$, without using any prior upper bound on $\delta$.

## 5. No radial contact at $\sqrt3$

Suppose first $r=0$. We have $Q>0$, $\delta\le1$ and $E(y)\ge s+2$ by (8), so both mixed angles $\gamma,\sigma$ at $1,y$ exist. Here we give the signed deficiency argument of [2060 §4](https://github.com/blakestone-x/math/blob/0b841ed74c4ffaa71b74d3dd8f8eaae4a2f5404a/Erdos-132-convex-lattice/three-concentric-circles-detached-inner-2060/theorem.md) with the adjusted range $u\ge1+\sqrt3$.

We still have $\theta_u(y)<2\sigma$ by the second, squared estimate in (4), which for $y=\sqrt3$ requires no (3). There are at least four doubles at $y$, all on the same radius $p$, and $\gamma>0$ by the proof of (6). Hence for the other radius $q$,
$$
  \theta_p(y)=\sigma+\gamma,\qquad 2q\sin((\sigma-\gamma)/2)=2/\sqrt3 .
                                                                    \tag{9}
$$
At $p$ a sign cannot have both mixed contacts, since the targets would give the forbidden chord $2/\sqrt3$. At $q$ a mixed $y$ on a sign forbids every own contact at $1,y$ on that sign. For an own $y$ it would be a double on the wrong circle; for an own unit the distance between the targets would be below $y$, requiring $\theta_q(1)=\sigma\pm\gamma$, whose $q$ chords are $(q/p)y$ and $2/\sqrt3$, both above one. Thus every pooled sign has at most two contacts.

Each double gives a sign with only one: take the sign at its mixed target pointing back to the pin. No own contact is possible, and a mixed unit back would fall strictly inside the own $y$ gap on $p$, at $\sigma-\gamma$ from its start. The assignment is injective since the receiving sign fixes the mixed $y$ pair. Thus
$$
      2s-2\le E(1)+E(y)\le 2s-\#\{\text{doubles}\}/2\le2s-2
$$
by (8). Equality forces exactly four doubles, $E(y)=s+2$, a $y$ occupant on every sign, and every sign on $p$ filled by one own and one mixed edge.

The entire circle $p$ is therefore tiled by consecutive own unit and $y$ gaps. Each $y$ gap has exactly one double: if its inward-facing signs had mixed contacts at the same label their two targets would give the forbidden chord in (9). Thus there are exactly four $y$ gaps. Each own unit gap has mixed $y$ on both inward signs. Its width is $\theta_p(1)=\sigma-\gamma$ by comparison with the mixed $y$ edge, as the plus width belongs to $y$. Hence $q/p=2/\sqrt3$ whenever such a gap occurs. Two consecutive unit gaps, including at wrap-around, would force two distinct $q$ targets at offsets $\pm\gamma$ from the common endpoint, with chord
$$
  2q\sin\gamma=
     \frac2{\sqrt3}\left(\sqrt3\sqrt{1-\frac1{4p^2}}-
                                \sqrt{1-\frac3{4p^2}}\right)<1
$$
since $p>\sqrt3$. Thus at most four unit gaps accompany the four $y$ gaps. But each gap is below $37^\circ$ by $p\ge1+\sqrt3$, impossible for a full turn.

## 6. Radial interference at $\sqrt3$

Now $r>0$, so $G=y=\sqrt3$ and $u=1+\sqrt3$. We still have $\delta\le1$ by §4. At $c=3$ there are two $C$ unit edges and one $C$ chord at $y$. Thus $E(1)\ge s$ and $E(y)\ge s+1$ by $r\le3$. The paired argument of §2 up to (7) is already impossible: there is no intervening mixed length by §2, (3) follows from $E(1)+E(y)>2s$, a double and a triple are forced, but $y^2-1=2$ is neither $1$ nor $y$. Hence $4\le c\le6$ and label two occurs.

First if $\delta\le 2-\sqrt3$, then $v\le3$, and all active sites have pairwise angular separation greater than $19^\circ$. For own pairs $6\sin(9.5^\circ)<1$, and for mixed pairs
$$
 L(19^\circ)^2\le (2-\sqrt3)^2+12(1+\sqrt3)\sin^2(9.5^\circ)<1 .
$$
All active pairs at one and $y$ span less than $37^\circ$, so each uses a consecutive gap in the **merged** order. But (8) gives $E(1)+E(y)\ge2s-8>s$. Thus $\delta>2-\sqrt3$, excluding $AC$ pairs even at two.

Over the closed interval $J=[\sqrt3,2]$ each active signed slot can hold at most one own contact and at most one mixed contact. For an own angle at radius $p$ the derivative is at most $1/(p\sqrt{1-1/p^2})$, giving width less than $1/p$. For the mixed angle the derivative in the label $z$ is
$$
      \frac{z}{\sqrt{uv}\sqrt{z^2-\delta^2}\sqrt{1-(z^2-\delta^2)/(4uv)}}
      \le\frac{\sqrt{3/2}}{u\sqrt{1-1/u^2}} .
$$
Multiplication by $2-\sqrt3$ gives less than $1/v$ since $v/u<1.37$. Thus active pairs in $J$ total at most $s+2\min(a,b)$. The $BC$ count there is at most $2b$: its maximum angle $\beta$ satisfies $4u\sin^2(\beta/2)=1$, so $30^\circ<\beta<60^\circ$ and a $B$ pin has at most one such target per sign. The own $CC$ count is at most $2c$. Therefore the total is at most $3s+2c<3(n+1)$. In particular **no** label in $(\sqrt3,2)$ occurs.

Every $BC$ pair at two now uses a missing signed unit slot on $C$. Indeed at its $C$ endpoint an own unit toward the $B$ ray would give another $BC$ pair at angle $60^\circ-\beta\in(0,\beta)$, a forbidden intermediate label. This charge is injective by the angle and sign. Together with $r\le c$ at $y$ we obtain
$$
   2s+2c+4\ \le\ 2s+ e_C(y)+e_C(2)+r+2(c-e).                    \tag{10}
$$
The hexagon counts are
$$
\begin{array}{c|c|c|c}
 c&e&e_C(y)+e_C(2)&e_C(y)+e_C(2)+c+2(c-e)\\\hline
 4&2&4&12\\
 4&3&3&9\\
 5&4&6&13\\
 6&6&9&15
\end{array}
$$
Only the first row can meet $2c+4$, and only in equality. Then $r=c$, and every $B$ sign has its own contact at $y$ or two because the active upper bound $2s$ must be attained. Every such chord uses a consecutive gap: an intervening site would require two subchords below two, necessarily from $1,y$. Two unit steps give $h\in(y,2)$, excluded, and even one step of each length already exceeds the angle for two by the own width bound on $J$. Consequently all consecutive $B$ gaps are strictly between $30^\circ$ and $60^\circ$ since $\theta_u(y)>30^\circ$ and $\theta_u(2)<60^\circ$. Two neighboring $C$ rays separated by $60^\circ$ both have aligned $B$ partners, yet no sum of these gaps is $60^\circ$. This is the last contradiction. $\square$

## Exact checks and scope

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The interval proof uses rational alternating bounds for Machin's formula and sine, and tests the complete integer table of angular obstructions in §4. It also checks scalar margins, all innermost hexagon subsets in §6, and the signed-slot and population implications. The computation is not a census of geometric configurations. For $G\ge2$ the already stronger short-label guarantee is precisely the cited theorem 2060; the new range proves the existence of a rare label at most $2m$, not necessarily strictly below $2m$.
