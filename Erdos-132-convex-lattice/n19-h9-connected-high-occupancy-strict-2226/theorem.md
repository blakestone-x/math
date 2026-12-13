# Connected strict-gap nonagons cannot have six nonvertex double contacts

Let a counterexample mean $19$ distinct planar sites with fewer than two distinct lengths each occurring on at most $19$ unordered pairs. Assume exactly nine distinct lengths and nine strict hull vertices, and that the diameter graph is **one nontrivial tree plus isolates**. Normalize the second-largest length to one and put
$$
 D=\text{diameter},\quad p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad m=\text{minimum length}.
$$

**Theorem.** Under the strict gap $m<w$, at most **five of the ten nonvertices** have two unit neighbors. In particular at most two nonvertices have no unit neighbor.

The double count here does not include a possibly doubly supported inactive hull vertex. This does not exclude every strict-gap connected tree, let alone every nineteen-point configuration.

The proof uses three palette obstructions: four equal occupied turns, a central split in three equal occupied turns, and alternating turns on two concentric circles. The small [word checker](verify.py) checks only the finite placement table; the geometric inequalities below are analytic.

## 1. Full-set inputs and turns

Use [2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md), including its §§1–2 for notation and the underlying references. We recall the needed conclusions.

* There are $a=8$ or $9$ active sites (diameter endpoints), all strict hull vertices. There are exactly seven centers: hull vertices with a unit contact to a nonvertex. All centers are active. Every inactive site lies within one of every site, has at most two unit partners, and all such partners are active. In particular inactive pairs are low, meaning strictly below one.
* Write $e$ for the number of unit hull pairs or marks and $e_A$ for the active-active marks. By [1421](../n19-h9-six-full-centers-strict-stars-excluded-1421/threshold.md) and 2218, $5\le e\le7$. If $t_0,j_0$ count the nonvertices with zero and two unit partners respectively, $j_0\ge3+t_0$. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md), the seven low lengths and one are a common palette
$$
       m=\lambda_1<\cdots<\lambda_7<\lambda_8=1,
              \qquad \lambda_{i+1}\le2\lambda_i ,
$$
because every length other than the diameter occurs on at least twenty pairs.
* Removing strictly intermediate diameter mates in each fan leaves an induced path $P_1,\ldots,P_r$ in path order, $7\le r\le a$, retaining all centers. The $a-r$ removed sites are leaves. We count original ranks throughout. In the retained cyclic hull order the odd indices increase and then the even indices increase, up to reversal. Write $o,f$ for the last odd and last even index respectively. The two ordinary gaps are $(o,2),(f,1)$; the seams are $(i-1,i+1)$ at internal indices $2\le i\le r-1$. The intersection of the unit disks centered at the retained letters has positive arcs in this order. Each nonvertex double occupies a different transition between consecutive arcs, and the two centers of those arcs are its unit supports.
* We have $D<1.20$, $\sigma<m<w<2\sigma/\sqrt3$. Write
$$
     \theta_i=\angle P_{i-1}P_iP_{i+1},\qquad
     z_i=P_{i-1}P_{i+1}=2D\sin(\theta_i/2)<1 .
$$
Here and below pair names may denote distances, and angles are in radians. All occupied seams have the same turn $\lambda\in(0,\pi/3)$. In this proof “selected” means occupied **by a nonvertex double**. At a selected seam the junction $X_i$ lies on the line from $P_i$ to the midpoint of $P_{i-1}P_{i+1}$, between them, at distance $m$ from $P_i$.

We will assume $j_0\ge6$. Necessarily $j_0\le7$ since the transitions have both supports among seven centers.

### Marks and the effect of a split

By the jump argument of [1867](../second-distance-occupancy-defect-1867/theorem.md) and [1964 §2](../diameter-matching-support-budget-1964/theorem.md), the original active marks can only be:

1. the two ordinary legs $P_oP_1,P_fP_2$;
2. one candidate per hinge $i=2,\ldots,r-2$, across the internal path edge $P_iP_{i+1}$.

Indeed a hinge is an unlike pair of consecutive single jumps, using the two nonshared ends in its three-edge subpath. If no leaf is inserted in either fan, its candidate is $P_{i-1}P_{i+2}$. A leaf inserted at a pivot splits its turn along the fan. For a hinge on its left use its first subturn; for one on its right use its last. This is because only the immediately adjacent fan edges participate in the unlike pair. Thus a split at $i$ can affect only hinges $i-1,i$ that exist. A retained chord of path difference four is never a hinge candidate, since the path is induced in a tree. Among ordinary legs only $P_2P_6$ at $r=7$ has difference four. In particular **all gap chords are low**: the ordinary gap differences are $5,5$ at $r=7$, $5,7$ at $r=8$, and $7,7$ at $r=9$, distinct from the corresponding ordinary-leg differences and from three.

For consecutive turns $x,y$ on a three-edge subpath, the squared length across its free ends is $D^2-F(x,y)$ where
$$
        F(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
$$
This is the hinge identity of [2180 §1](../three-components-one-hinge-2180/theorem.md), or follows by expanding the squared norm of the alternating sum of the three oriented diameter vectors. It applies to retained hinges and to the shortened subturns for actual candidates. In each case $F\ge p$, with equality for a mark. It is strictly increasing in either variable on $(0,\pi/3)^2$ since the derivative in $x$ has the sign of $\cos(x+y/2)$. We use also
$$
 x+y\ge2\arccos((1+1/D)/2),\qquad
 \sum_{i=2}^{r-1}\theta_i+\omega=\pi,\quad
                       \omega\ge2\arccos(1/D).                    \tag{1}
$$
For clarity, the oriented diameter list advances around the circle of directions in the jump order: each vector strictly exposes its head and its negative exposes its tail; at a shared head the vectors follow the order of the other ends on its short fan circle. The half-period reverses the vector, so the projective turns total $\pi$. After pruning they are the retained fan turns and one ordinary turn $\omega$. For the two outside diameters of a hinge orient through $x+y$ and exchange heads. The sum vector has length $2D\cos((x+y)/2)$ and the exchanged lengths have sum at most $D+1$. For the ordinary pair the exchanged legs are both at most one, giving (1).

## 2. Three applications of a local noninduced result

We use the **local claim** of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md), not its five-center conclusion. Read six cyclic letters $B,P,K,F,Q,O$ with $BF=PQ=KO=D$. Other diameters among them are allowed. When $BP,FQ,PK$ are selected low gap chords, neither $BQ$ nor $PF$ can be a mark. Indeed $D<6/5$, the palette is as required and the ten nonvertices supply ten further mutually low sites within one of the letters. The three actual doubles have exactly the indicated supports, since no third unit contact is possible.

Here are the readings, using indices in place of letters.

* **Triple.** Three consecutive selected turns give five consecutive retained letters. Take a sixth on the right, reversing the path if needed. Renumber these six $0,\ldots,5$. Use $(0,2,4,1,3,5)$. Thus the retained chord $03$ is low. So is $14$ since both squared lengths are $D^2-F(\lambda,\lambda)$. This conclusion concerns the retained chords even if a split changes the actual mark candidates.
* **Ordinary.** Suppose both ordinary transitions are selected and at least one turn in $\{2,3,r-2,r-1\}$ is selected. **Both ordinary legs are low.** For turn 3 read $(o,2,4,f,1,3)$ and for turn 2 read $(f,1,3,o,2,4)$. Reverse the path for the last two turns.
* **Terminal.** Suppose turns 2 and 3 and the ordinary transition $(f,1)$ are selected. In reverse cyclic order read $(3,1,f,4,2,o)$. Thus $P_1P_4$ is low. The reversed path supplies the other terminal test.

All readings use six distinct letters as $r\ge7$.

## 3. Equal-turn palettes

Several consecutive turns equal to $\lambda$ put their consecutive retained letters on one circle, with radius
$$
    R=\frac D{2\cos(\lambda/2)} .
$$
Indeed the forward path vectors have common length $D$ and rotate successively by $\pi+\lambda$ up to reflection. Their rotation center gives the circle. A selected pivot projects radially inward by $m$ since its two mates are symmetric about its radial line. Set
$$
 c=\cos(\lambda/2),\qquad y=2\sin(\lambda/2),\qquad z=Dy,\qquad
 L=D(1-y^2),\qquad W=(2-y^2)z .
$$
These are the active chords of path differences two, three and four respectively: $z=2R\sin\lambda$, $L=2R\cos(3\lambda/2)$ and $W=2R\sin2\lambda$. In any triple of consecutive selected turns, §2 gives $L<1$ and we have $W\le1$. Thus $\lambda<\pi/5$: otherwise $2\lambda$ lies between $\pi/2-\lambda/2$ and $\pi/2+\lambda/2$ since $\lambda<\pi/3$, giving $W\ge D$. In particular $y<.619$ and $z\le1/(2\cos\lambda)<.619$.

Write
$$
 t=1-m/R,\qquad B(q)=\sqrt{m^2+tq^2}.
$$
The projected-projected and projected-active chords corresponding to a chord $q$ are $tq$ and $B(q)$ by the cosine law. Here $t>1-4(1-1/D)/\sqrt3>.615$. We have
$$
 m<tz<B(z)<z.                                                   \tag{2}
$$
Indeed $p\le2z^2\cos\lambda=zW$, so $m/z<W/\sqrt3\le1/\sqrt3<t$ and $mR/z^2<2R\cos\lambda/\sqrt3\le D/\sqrt3<1$. The latter proves $B(z)<z$ and likewise $B(q)<q$ for $q\ge z$.

### 3.1. Four consecutive selected turns are impossible

Renumber the six letters $0,\ldots,5$ with projections at $1,2,3,4$. Now $W<1$ since $04,15$ cannot both be marks. We have the seven low lengths
$$
             m<tz<B(z)<z<tL<B(L)<L.                            \tag{3}
$$
The $z$ chords use positions $1,3$ and the $L$ chords use $1,4$, with neither, one or both projected as needed.

To prove $z<tL$, if $\lambda<\pi/7$ then $y<.446$ and $z/L=y/(1-y^2)<.557<t$. For $\lambda\ge\pi/7$, use $y>.445$ and
$$
 m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
          \le\frac{\sigma}{\sqrt{1-z^2/4}}<1.06\sigma,
$$
by the derivative in $D$ at fixed $z$. Since $W\le1$,
$$
 \frac mR<2.12(1-1/D)
    \le2.12(1-y)(1-y-y^2)
    <\frac{1-y-y^2}{1-y^2}=1-z/L .
$$
Here $1-y-y^2>0$ from $\lambda<\pi/5$, and $2.12(.555)(1-.445^2)<1$.

If $W>L$, then $W$ is an eighth low length. If $W<L$, the two lengths $B(W),W$ occur using positions $1,5$; also $z<B(W)<W$ since $W/z=2\cos\lambda>1.61$ and $t>.615$. As $B(W)<B(L)$ and (3) exhausts the palette, this forces $B(W)=tL,\ W=B(L)$. But $B(B(L))^2=t^2L^2+(1+t)m^2$.

Finally $W=L$ implies $\lambda=\pi/7$ by the sine formulas. The retained path has at least one further turn adjacent to this run. By (1),
$$
        3\lambda+2\arccos((1+1/D)/2)+2\arccos(1/D)\le\pi .
$$
This gives $D<1.16$ (at $1.16$ the two angles exceed $.373$ and $.531$). Therefore
$$
       \frac{tz}{m}=y(D/m-2c)>.445(7.25/1.06-2)>2,
$$
contradicting the palette ratio for the first two levels of (3).

### 3.2. A split in the middle of a triple

Suppose three consecutive turns are selected, a single leaf splits their middle turn, neither adjacent turn is split, and both actual hinges of this triple are marked. The two subturns must each be $\lambda/2$ by strict monotonicity of $F$, so
$$
         p=F(\lambda,\lambda/2),\qquad
               p/D^2=y^2(2c-1).                               \tag{4}
$$
The latter uses $\cos(3\lambda/4)/\cos(\lambda/4)=2c-1$. The inserted leaf gives the chord $q=2D\sin(\lambda/4)$ to either extreme mate, a nonleaf. Thus $q>w$ by [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md), and $q/z=1/(2\cos(\lambda/4))<.511<t$.

Renumber the five retained letters $0,\ldots,4$ with projections at $1,2,3$. We claim
$$
            m<q<tz<B(z)<z<B(L)<tD<L<1.                         \tag{5}
$$
Here positions $1,3$ give the $z$ levels; $1,4$ give $B(L),L$; and the two projections at $1,2$ give $tD$. These eight low lengths contradict the palette.

To check (5) put $v=m/D$. Projecting one end of a diameter to its occupied junction gives $1=m^2+tD^2$, whence by (4)
$$
                2cv-v^2=y^2(2c-1),\qquad t=1-2cv .
$$
Since $v<.193,\ c>.95$, we have $v<.60y^2$. Also $v>y^2/(2c)$: substituting the latter into $2cv-v^2$ gives $y^2-y^4/(4c^2)<y^2(2c-1)$ because $2c^2<1+c$. Both inputs are below $c$. Thus $t<1-y^2$.

Combining (4) and $W\le1$ gives $y^2((2-y^2)^2+2c-1)\le1$. Starting with $y^2<.384$ and $c>.95$ first gives $y^2<.286$ and then $y^2<.27$. Thus $t(1-y^2)^2>.615(.73)^2>y^2$, proving $B(L)>z$. Finally
$$
 t-(1-y^2)^2\ge y^2-y^4-v^2> y^2(1-1.36y^2),
$$
so $t(t-(1-y^2)^2)>v^2$ using $t>.615,\ v^2<.36y^4$. This gives $tD>B(L)$ and proves (5).

## 4. Alternating turns

Use a consecutive subpath of seven retained letters, locally numbered $1,\ldots,7$, with turns
$$
         \lambda,\rho,\lambda,\rho,\lambda,\qquad
    F(\lambda,\rho)=p ,
$$
and the three $\lambda$ positions selected. Suppose $r\ge8$ and either

* $\lambda>\rho$ and there is another retained turn at least $\rho$ outside the displayed five; or
* the subpath extends to nine letters $1,\ldots,9$ with seven turns $\lambda,\rho,\lambda,\rho,\lambda,\rho,\lambda$, the four $\lambda$ positions selected, and $P_2P_8<1$.

In the second case use the nine-letter description; the selected pivots are $2,4,6,8$. We show these alternatives are impossible.

Put $\delta=(\lambda+\rho)/2$. We have $6\delta<\pi$ from (1). The active vertices of even and odd local index lie on two concentric circles with the same angular step $2\delta$ and respective radii
$$
       A=\frac{z_\rho}{2\sin\delta},\qquad
       C=\frac{z_\lambda}{2\sin\delta},\qquad
       z_\nu=2D\sin(\nu/2).
$$
In fact the forward diameter vectors rotate after two steps by $2\delta$ up to reflection, so the plane rotation sending the first edge to the third sends every subsequent edge two steps on where defined. Its center and the two-step chords give the claimed radii. Since $D^2=A^2+C^2+2AC\cos\delta$ by addition of sines, each selected even pivot is radially opposite the midpoint of its two mates. Its junction is displaced radially inward by $m$.

In the first case the larger two-step chord $Z=z_\lambda$ has $Z(1+2\cos2\delta)=P_1P_7\le1$. In the second case $Z=\max(z_\lambda,z_\rho)$ satisfies the same inequality using $P_1P_7$ and $P_2P_8$. As $Z\ge2D\sin(\delta/2)$, we obtain
$$
       1\ge Z(1+2\cos2\delta)\ge D\sin(3\delta)/\cos(\delta/2).
$$
Thus $\delta<\pi/7$ since $3\delta<\pi/2$, and $Z<.446$. With $q=z_\rho$, the identity $p=2qz_\lambda\cos\delta$ gives
$$
 \frac m q <\frac{2z_\lambda\cos\delta}{\sqrt3}<.516,\qquad
 \frac mA<\frac2{\sqrt3}z_\lambda\sin(2\delta)<.41 .
$$
Here $\sin(2\pi/7)<.783$. In particular $s=1-m/A>.59$. For $G(q)=\sqrt{m^2+s q^2}$ we have $G(q)<q$. Indeed
$$
          \frac m q=\frac{2z_\lambda\cos\delta}
                           {2D\cos(\lambda/2)-m}<2\sin\delta
$$
by $p+m^2=2Dm\cos(\lambda/2)$, the occupied-seam identity; the last inequality reduces by sine subtraction to $q>m\sin\delta$. Equivalently $mA<q^2$.

The active positions $2,4,6$ and their three projections now give
$$
       m<sq<G(q)<q<sW_A<G(W_A)<W_A,\qquad W_A=2q\cos\delta ,
$$
using $2s\cos\delta>2(.59)(.90)>1$. The length $W_A$ is low since a path-difference-four chord cannot be a mark at $r\ge8$. In the first case $W_C=P_1P_5=2z_\lambda\cos\delta>W_A$ is an eighth low length. In the second case $P_2P_8=q(1+2\cos2\delta)>W_A$ is such a length by hypothesis and $\delta<\pi/7$. This proves the obstruction.

All scalar trigonometric comparisons above can be checked with $3.14159<\pi<3.14160$ and the alternating Taylor bounds through degrees five and seven for sine and four and six for cosine on $[0,1]$.

## 5. Why one of the obstructions is forced

For $r=7$ all seven retained letters are centers. For $r=8,9$ the seven centers form a single block in the cyclic order: if they form $b$ blocks, there are only $7-b$ eligible transitions, so six require $b=1$. In this case all six within-block transitions are selected. For $r=7$, seven selections or a missing ordinary gap give the four-run obstruction; a missing terminal seam also does.

Delete all four-run cases by §3.1. The remaining placements are given below, up to reversal of the path. In the $r=7$ rows the omitted list is the **missing seam index**; otherwise it is the **omitted center indices**. Each digit in the selected column denotes a pivot. This table is obtained just by deleting from the odd-then-even order the transitions touching an omitted center, or by omitting the one indicated seam at $r=7$.

| $r$ | omitted | selected seams | selected ordinary gaps |
|---:|:---|:---|---:|
| 7 | 3 | 2456 | 2 |
| 7 | 4 | 2356 | 2 |
| 8 | 3 | 3567 | 2 |
| 8 | 4 | 2467 | 2 |
| 9 | 2,4 | 24678 | 1 |
| 9 | 3,5 | 3578 | 2 |
| 9 | 4,6 | 2468 | 2 |

In every row with two selected ordinary gaps, §2 excludes both ordinary marks. If $a=8$ the inactive strict vertex contributes at most one mark in those rows: by [1867, Where marks can occur](../second-distance-occupancy-defect-1867/theorem.md), two active unit partners would have to be the opposite endpoints of an ordinary gap. This would occupy an ordinary transition already taken by a distinct nonvertex. Hence $e_A\ge4$ there, and always $e_A\ge5$ when $a=9$.

**Seven retained letters.** Only four hinges are available, so $a=8$ and all four actual candidates must be marked. There is one split. For omitted 3, the selected triple $4,5,6$ has both retained hinge chords low by §2. To change both candidates the split must be at 5, excluded by §3.2. For omitted 4, the first and last retained hinge chords are low by the two terminal tests of §2. A single split cannot change both.

**Eight retained letters.** There are five hinges. For omitted 3, both retained hinges in the triple $5,6,7$ are low. Without a split this leaves at most three marks, impossible. With a split $a=9$ and all five actual candidates are marked, requiring the central split excluded by §3.2.

For omitted 4, the last retained hinge at $6,7$ is low by the terminal test, so $F(\lambda,\lambda)>p$. Without a split, all four other hinges must be marked. With a split, all five actual candidates must be marked, requiring a split at 6 or 7. A split at 6 is impossible: $F(\lambda,\theta_5)=p$ from the hinge at $4,5$, so shortening the turn at 6 makes the next value strictly below $p$. Thus in either possible marking pattern the first four retained hinges are marked. By strict monotonicity $\theta_3=\theta_5=\rho<\lambda$ with $F(\lambda,\rho)=p$. The first seven letters satisfy the first alternative of §4, using turn 7 outside them.

**Nine retained letters.** No split is available.

* For omitted $2,4$, the triple $6,7,8$ loses both retained marks, so at least three of the first four hinges are marked even allowing two ordinary marks. Thus each of $\theta_3,\theta_5$ participates in a marked hinge with a $\lambda$ turn. They are equal to the same $\rho<\lambda$ since $F(\lambda,\lambda)>p$ by that triple. Apply §4 on letters $1,\ldots,7$ with an additional $\lambda$ outside.
* For omitted $3,5$, the last hinge is low by the terminal test. All five remaining hinges must be marked. Thus $\theta_4=\theta_6=\rho<\lambda$ as before. Apply §4 on letters $2,\ldots,8$ with turn 8 outside.
* For omitted $4,6$, at least five of six hinges are marked. Each of $\theta_3,\theta_5,\theta_7$ is in a marked hinge with a $\lambda$ turn; they equal the same $\rho$. This time no order between $\lambda,\rho$ is needed. The ordinary leg $P_2P_8$ is low, so the second alternative of §4 applies.

This exhausts the table, proving $j_0\le5$. Now $j_0\ge3+t_0$ proves the asserted bound on unsupported nonvertices. $\square$

## Reproduction

Run `python3 -B verify.py` with assertions and compare stdout to [replay.txt](replay.txt). The checker counts each labeled retained-path word once for each allowed $(r,a,j_0)$, before reversal, not every leaf placement or mark pattern. It checks the seven rows and the disjoint proof routes; the mark and inequality deductions are the hand arguments above. There are 41 such oriented words across the five $(r,a)$ choices, 22 dispatched by the four-run test. None of these counts asserts realizability.
