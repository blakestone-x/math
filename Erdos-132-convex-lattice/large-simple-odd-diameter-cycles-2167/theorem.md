# The minimum as a rare witness on large simple odd diameter cycles

Let $S$ be a finite set of $n$ distinct planar points. Suppose the **whole** diameter graph consists of one simple odd cycle of length $h\ge13$ and isolated vertices. In particular there are no diameter edges attached to the cycle. There is no bound on the number of compatible isolates. Scale the three largest distinct distances to $D>1>d$ in decreasing order. Write $m$ for the minimum distance and $\mu$ for multiplicity on unordered pairs.

**Theorem.** If $\mu(1)>n$ and $\mu(d)>n$, then $\mu(m)\le n$.

Thus there are two different rare distances, meaning realized on at most $n$ pairs each: the diameter and one of $1,d,m$. We do not assert that a fixed further rank works, or treat attached trees or shorter cycles here.

The argument uses the strict-level exclusion of [2151](../irregular-odd-cycle-strict-level-obstruction-2151/theorem.md), including its interval certificate. The rest of this proof is analytic. The main steps are a payment for missing joins by isolated single supports and spare junctions, and a bound on the number of expensive minimum-distance hexagons by the turning of a single convex hull.

## 1. The two long-distance ledgers

Assume both strict inequalities in the theorem. Use the diameter traversal $T_i$ and **cyclic** subscripts modulo $h$ as in [2107](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md). The mates of $T_i$ are $T_{i-1},T_{i+1}$; these form a consecutive pair in active polygon order, and each consecutive pair arises once this way. Put
$$
 \theta_i=\angle T_{i-1}T_iT_{i+1},\quad
 \ell_i=|T_{i-1}T_{i+2}|,\quad p=D^2-1,\quad
 \sigma=D-1,\quad\delta=1-d^2.
$$
A join $\ell_i$ links angle indices $i,i+1$. Write $k$ for the number of missing joins ($\ell_i<1$) and $e$ for the number of short joins ($\ell_i<d$). By 2107,
$$
 D^2-\ell_i^2=F(\theta_i,\theta_{i+1}),\qquad
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2).
$$
The angles are in $(0,\pi/3)$; $F$ increases strictly in each argument.

Let $A$ be the $h$ active sites (diameter endpoints), $B$ the isolates with a unit partner and $I$ the remaining isolates. Use [2095](../simple-odd-diameter-cycle-structure-2095/theorem.md): all isolate-isolate pairs are strictly below $d$. Each $B$ site is supported at one or two active centers of the intersection of unit disks about $A$. There is a single open arc $C_i^\circ$ at each center $T_i$. A site in this arc is a **single**. A site with two supports is a selected junction $X_i$, supported by the mates of $T_i$. Here selection means the geometric junction is an actual site. Write $s_i$ for the number of singles on this arc, $t=\sum s_i$, $w=|\{i:s_i=1\}|$ and $j$ for the number of selected junctions.

By the same result the sites in $I$ have zero, one or two $d$-partners, all active. With two partners they are consecutive in polygon order. Denote these three classes by $I_0,I_1,I_2$ and their sizes by $a,b,c$ respectively. Write $Y=I_1\cup I_2$. In particular,
$$
                    n=h+j+t+a+b+c .
$$

Let $v_i$ be the number of mixed $d$-contacts on the closed unit arc at $T_i$ with the two flanks $T_{i-2},T_{i+2}$, less $s_i$. Each flank pays at most once by 2107. Write
$$
 \mathcal R=\{i:v_i=2\},\quad r=|\mathcal R|,\quad
 L=\sum_i(1-v_i)_+,\quad q=\mu(1)-n .
$$
The exact ledgers of 2107 give
$$
       q=j-k-a-b-c\ge1,\qquad
       r\ge L+e+2a+b+q+1.                              \tag{1}
$$
Indeed the right-hand inequality uses $\mu(d)-n=r-L-e-2a-b-q\ge1$. In particular $\mathcal R$ is nonempty. For $i\in\mathcal R$ both joins incident to $i$ are unit, both $X_{i-1},X_{i+1}$ are selected and the two opposite endpoint distances equal $d$. By 2151
$$
    \theta_{i-1}=\theta_i=\theta_{i+1}=\theta,\qquad
                     2\cos\theta-1=1/D.               \tag{2}
$$
Reserve the $r$ **distinct** indices $i+1$ for $i\in\mathcal R$. They all have angle $\theta$ and selected junctions. Set $z=j-r\ge0$.

### Missing joins

We will use
$$
                         k\le e+2L+w+z .                \tag{3}
$$
Discard the $e$ short joins. Of the missing joins at $d$, discard those incident to $v_i\le0$: there are at most $2L$ since each such index costs at least one in $L$. The remaining joins form a subgraph of the cyclic angle word. Every nonisolated vertex $i$ in this subgraph has $v_i=1$, since a value two requires two unit joins. Thus $s_i\le1$.

Suppose $s_i=0$ at such a vertex. A missing left join gives opposite endpoint distance $|T_{i-2}X_{i+1}|<d$, and a missing right join gives $|T_{i+2}X_{i-1}|<d$, by 2107 §3. Here the formulas concern geometric positions whether or not selected. Consequently exactly one join at this vertex is missing. If it is the right join $\ell_i=d$, the other flank can pay only via the **actual** selected $X_{i+1}$ with $|T_{i-2}X_{i+1}|=d$. Moreover $\theta_{i+1}\ne\theta$. Otherwise $F(\theta_i,\theta)=p+\delta>F(\theta,\theta)=p$, so $\theta_i>\theta$, and $\ell_{i-1}=1$ then gives $\theta_{i-1}<\theta$. The strict comparison of 2107 §3 would give
$$
 |T_{i-2}X_{i+1}|=\Phi(\theta,\theta_{i-1})
                         <\Phi(\theta,\theta)=d .
$$
The left-join case is the reflection. Thus a zero-single vertex is an end of a path and certifies an unreserved selected junction **indexed by the adjacent vertex of that same path**.

In each nontrivial path component, pay one per vertex having one single. If both ends have zero singles this leaves one edge unpaid, paid by the unreserved junction from just one of the two ends. This works also for a one-edge path. Distinct components have disjoint vertex sets even across the cyclic seam, so the additional junctions are distinct. A cycle component, if present, has one single at each vertex and needs no extra payment. The counts $w,z$ refer to different resources: an open-arc single and a selected junction are different sites even when indexed by the same vertex. This proves (3).

## 2. Scale and aligned junctions

Set $x=\theta/2$, $\gamma=\cos x$, $A_0=\sqrt{1-D^2\sin^2 x}$ and
$$
 M=D\gamma-A_0=\frac p{D\gamma+A_0}.
$$
For a selected $X_i$, the distance $T_iX_i$ equals the same expression with $x$ replaced by $\theta_i/2$. Indeed the common support chord has half-length $D\sin(\theta_i/2)$, and the two points are on the same side of it (opposite heights would sum to more than $D$). This expression increases strictly with $\theta_i$ and exceeds $\sigma$. A reserved junction gives $m\le M$.

By 2095 §1 and (2), $\theta\le\pi/h\le\pi/13<.242$, hence
$$
  D<1.062,\quad d>2-D>.938,\quad \gamma>.991,\quad
  A_0>.991,\qquad \sigma<M<\sigma/.991<.063.           \tag{4}
$$
For example, at $.242$ use the cosine polynomial through its negative sixth-degree term as a lower bound, and $D^2\sin^2x=D\sigma/4$.

At a value-two arc, formula (4) of 2107 gives
$$
   \delta=2M\cos(3x)-M^2,\qquad
   \delta=p(1-2M\gamma/D).                              \tag{5}
$$
Indeed the angle $\psi$ there satisfies $\cos\psi=(D+1)/(2D)=\cos\theta$, using the spacing $2D\sin x$. For the second identity subtract from $p=2D\gamma M-M^2$ and use $\cos(3x)=\gamma/D$.

Put $s=\delta/m$. Since $\sin^2x=\sigma/(4D)$, we have $x^2\le\tan^2 x=\sigma/(4D-\sigma)<\sigma/4$. Therefore
$$
 \delta\ge M(2-9x^2-M)> M(2-13M/4)\ge m(2-13m/4).
$$
The last quadratic increases on $[0,.063]$. In particular
$$
          s>2-13m/4>1.795,\qquad
          D-d=\sigma+\delta/(1+d)>1.88m.                 \tag{6}
$$

If $m\ge\sigma$, a selected $X_i$ with $\theta_i\le\theta$ **excludes** an $I_2$ site with those same two centers as $d$-partners. In fact put $A_i'=\sqrt{1-D^2\sin^2(\theta_i/2)}\ge A_0$. The two junctions would have heights $A_i'$ and $\sqrt{(A_i')^2-\delta}$ over the same chord. They must be on the same side, since the second height exceeds $.9$ by (4) and their mutual separation is below $d$. By (4)–(5),
$$
 \delta<\sigma(2+\sigma)(1-1.8\sigma)
        <\sigma(2-2.6\sigma)<\sigma(2A_i'-\sigma).
$$
For the last inequality use $A_i'\ge A_0\ge 1-D\sigma/4$. Thus the difference of heights is strictly less than $\sigma$, impossible. Each $I_2$ site has one of the $h$ consecutive center pairs, and there is at most one such site per pair: the two $d$-circle intersections are separated by at least $\sqrt{4d^2-D^2}>D$. Applying the exclusion to the reserved indices yields
$$
                   c\le h-r\qquad(m\ge\sigma).           \tag{7}
$$

## 3. Unit supports at minimum edges

We call a pair at distance $m$ a minimum edge. By 2095 there is no such edge within $A$. A minimum neighbor of $T_i$ is inactive, so is at most one from both mates and strictly above $d$ from both by (6); hence it is exactly $X_i$. Let $E_A$ count minimum edges touching $A$. Their $B$ ends are distinct, and each has $\theta_i\le\theta$ by $m\le M$. Thus
$$
                   E_A\le j,\qquad E_A=0\ \text{if }m<\sigma .
                                                               \tag{8}
$$

### A spare diameter and a cap

For any two active centers $P,T$ there exists a diameter whose endpoints are within one of both. Delete the two centers and their diameter neighbors from the cycle, at most six vertices. More than $\lfloor h/2\rfloor$ vertices remain because $h\ge13$, so they are not independent. An edge among them works.

We use the local cap of [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md): if $1\le PT\le D<5/4$ and $J$ is a common unit-circle intersection, the three closed unit disks at $P,T,J$ have intersection of diameter at most one. This cap fact has no component hypothesis. Two consequences follow.

* No site in $B$ has two unit supports separated by at least one: use that site as $J$ and the spare diameter.
* For $X\in I$, **no** two active centers $P,T$ with both $XP,XT\in[1-m,d]$ can have $PT\ge1$. Indeed write $P,T=(\mp H/2,0)$ with $H=PT$, $X=(u,v)$ with $v\ge0$, and $J=(0,G)$ with $G=\sqrt{1-H^2/4}$. By (6),
$$
 |u|\le\frac{d^2-(1-m)^2}{2H}<\frac98 m^2<.071m,\qquad
       \sqrt{(1-m)^2-H^2/4}\le v\le G.
$$
Use the nearer center for the lower bound, the farther for the upper. The lower radical is greater than $.77$ and $G>.84$ by (4). Thus $G-v\le2m/(.77+.84)<1.25m$ and $JX<1.26m<D-d$. Both endpoints of a spare diameter are within $d$ of $X$ and within one of $P,T$. Contract them about $J$ by the factor $1/\max(1,d+JX)$. They remain in the unit disks at $P,T$, now also in that at $J$, yet their separation exceeds one. This contradicts the cap.

### Mixed edges and inheritance

Each $B$ site has at most one minimum neighbor in $I$. Indeed the ray to any such neighbor makes cosine at least $(s+m)/2>\sqrt3/2$ with the ray to a fixed unit support. Two such neighbors would be closer than $m$.

Conversely, let $X\in I$ and $Z=X+mu\in B$ with $|u|=1$. For a unit support $P$ of $Z$, put $R=XP$, $v_P=(X-P)/R$. We have $1-m\le R\le d$ and
$$
 u\cdot v_P=\frac{1-R^2-m^2}{2mR}
          \ge\frac{s-m}{2d}
          >\frac{2-17m/4}{2\sqrt{1-2m+13m^2/4}}>.91.    \tag{9}
$$
The last comparison after squaring uses
$(2-17m/4)^2-1.82^2(1-2m+13m^2/4)\ge .6876-10.3752m>0$.

Every active $T$ with $XT\in[1-m,d]$ must be a unit support of $Z$. Otherwise $ZT\le d$ and $v_T=(X-T)/XT$ satisfies
$$
 u\cdot v_T\le\frac{d^2-(1-m)^2-m^2}{2m(1-m)}
                  <\frac{5m}{8(1-m)}<.043 .
$$
For the first inequality, $(d^2-R^2-m^2)/(2mR)$ decreases in positive $R$ as $d>m$; evaluate it at $R=1-m$. Resolving parallel and perpendicular to $u$ gives
$v_P\cdot v_T<.043+\sqrt{1-.91^2}<.46$. Consequently
$$
 PT^2>1.08(1-m)^2>d^2
$$
by $d^2<(1-m)^2+9m^2/4$. Thus $PT\ge1$, contradicting the second cap consequence.

In particular every $d$-partner of $X$ is inherited, and all minimum neighbors of $X$ in $B$ share the support $P$: apply the preceding assertion to each neighbor. By (9) their rays lie within $30^\circ$ of $v_P$, so there is at most one, **including when $X\in I_0$**. Denote the number of minimum edges between $B$ and $I_2$ by $E_2$. Then
$$
             E_2\le c,\qquad E_A+E_2\le j.               \tag{10}
$$
Indeed their $B$ ends are distinct selected junctions by inheritance. If $m\ge\sigma$ these cannot be used by $E_A$ by the aligned-junction exclusion of §2; otherwise use (8).

### Edges within $B$

A minimum edge $ZZ'$ in $B$ has identical singleton support sets at its two ends. Here is the local argument, as in [2140 §3](../separated-diameter-hinges-rare-distance-2140/theorem.md), with the spare diameter in place of spare components. If the support sets are incomparable, choose centers $P,T$ supporting only $Z$ and only $Z'$ respectively among these two. On the oriented line from $Z$ to $Z'$ their projections measured from $Z$ are at least $(s+m)/2$ and at most $m-(s+m)/2$, respectively. This gives $PT\ge s>D$.

For a strict inclusion let $P$ support only $Z$ and $T$ support both. Then $\angle PZZ'<\pi/6$ by the same projection and $\angle TZZ'=\arccos(m/2)$. Hence
$$
 PT^2>2-\sqrt3m/2-\sqrt{1-m^2/4}\ge1-\sqrt3m/2>d^2.
$$
This contradicts the first cap consequence. Equal support sets of size two are impossible since the two unit-circle intersections have separation at least $\sqrt{4-D^2}>D$.

On any one single-support circle a site has at most two neighbors at a prescribed chord length. Each of the $w$ singletons counted in (3) has no such neighbor at all. This proves
$$
                    E(B,B)\le t-w,                        \tag{11}
$$
where $E$ counts unordered minimum edges. No junction was charged in (11).

## 4. Deep pins and the hull-turn reserve

We prove two further bounds:
$$
              E(Y,Y)\le b+c,\qquad E_0\le 4a+3,            \tag{12}
$$
where $E_0$ counts **all unordered minimum edges with at least one endpoint in $I_0$**, counting an internal $I_0$ edge once.

### Every minimum edge within $Y$ is a hull side

At $Z\in Y$ choose an active $d$-partner $P$. The entire set $I$ is in the closed disk at $P$ of radius $d$. The unit normal $N_Z=(Z-P)/d$ therefore strictly exposes $Z$ on $\operatorname{conv} I$.

Suppose $Z,L'\in Y$ are at distance $m$ and $I$ has points on both sides of their line. Orient $ZL'$ horizontally to the right. Take arguments $\alpha,\beta$ for $N_Z,N_{L'}$ in $(90^\circ,270^\circ)$ and $(-90^\circ,90^\circ)$ respectively, possible by strict exposure. For any point of $I$ above the line, let $u,v$ be its triangle's angles at $Z,L'$. The base has minimum length, so $u+v\ge120^\circ$. Strict exposure gives
$$
                  u<\alpha-90^\circ,\qquad v<90^\circ-\beta .
$$
Thus $\alpha-\beta>120^\circ$. A point below the line similarly gives $360^\circ-(\alpha-\beta)>120^\circ$. The normals are therefore separated by more than $120^\circ$. Their witnessing centers would be at distance greater than $\sqrt3 d-m>D$, impossible.

Thus $ZL'$ lies on a supporting line. Both ends are strictly exposed, so it is a side when the hull has interior. This gives the first bound of (12) by degree at most two. In the collinear case only the at most two extreme points can be in $Y$, which also suffices.

### At most three supported neighbors

For $X\in I_0$ the minimum neighbors outside $I_0$ belong to $B\cup Y$ by (6). For each choose a witnessing center $P$ at distance one in the $B$ case or $d$ in the $Y$ case. Let $R=XP$ and $v_P=(X-P)/R$. Then
$$
                       .875<d-m\le R\le d.
$$
These witness directions fit in an open interval of width $80^\circ$: any pair separated by at least $80^\circ$ would have centers separated by at least $2(.875)\sin40^\circ>D$ (use $\cos80^\circ=\sin10^\circ<.175$). Unwrap about one direction and apply the pairwise bound to the extremes. Rotate to put all witness arguments in $(-40^\circ,40^\circ)$.

At a neighbor $Z=X+mu$ with $|u|=1$ we have $ZP^2=R^2+m^2+2mR\,u\cdot v_P$. For $Z\in Y$ this gives $u\cdot v_P\ge-m/(2R)>-.036>\cos94^\circ$, while (9) applies to $B$. Thus $Y$ arguments lift to $(-134^\circ,134^\circ)$ and $B$ arguments to $(-70^\circ,70^\circ)$. Their differences from every witness argument have magnitude below $180^\circ$. The minimum-neighbor rays have mutual separation at least $60^\circ$.

Each $Y$ neighbor is farthest from its witness among all the minimum neighbors in $I$, hence its argument is nearest to that witness direction among these arguments. Ties are allowed. For any three $Y$ arguments $y_1<y_2<y_3$ with corresponding witness arguments $\lambda_j$ this gives
$$
 \lambda_1\le(y_1+y_2)/2,\qquad
 \lambda_3\ge(y_2+y_3)/2,\qquad y_3-y_1<160^\circ .
$$
Four such neighbors are impossible: take the two extremes and one intermediate argument. Nor can a $B$ neighbor fit among three. It cannot be between their extremes, and beyond $y_3$ its witness argument would exceed $y_3+30^\circ$ by (9), while $\lambda_1\le y_3-90^\circ$. Reflect at the other end. Since at most one $B$ neighbor exists by §3, there are at most three neighbors in $B\cup Y$ in total.

### Only six costly pins

Write $k_X$ for the total minimum degree of a deep pin $X\in I_0$, and $j_X$ for the number of minimum neighbors outside $I_0$. Charge it $(k_X+j_X)/2$: one for each outgoing edge and one half for each internal edge. This is at most four if $k_X\le5$. Angular separation gives $k_X\le6$.

At degree six the neighbors form a regular hexagon, adjacent vertices themselves at distance $m$. No vertex is in $B$: the two adjacent vertices would have to be in $B$ as well, since the central pin already uses the only minimum neighbor in $I$ allowed for a $B$ site. This contradicts the bound of one $B$ neighbor at the pin. Thus $j_X\le3$ counts only $Y$ neighbors. The sole charge above four is $9/2$ when there are three. Their angular span is below $160^\circ$, so these are three **consecutive** hexagon vertices.

Call the middle of those three vertices $Z$. It lies on the hull of the same set $I$ for every costly pin. Its two incident hexagon edges among the three are hull sides by the first part of this section. The hull has interior, since it contains the hexagon. The interior angle at $Z$ is therefore $120^\circ$, giving exterior turn $60^\circ$. Distinct costly pins cannot use the same $Z$: its two hull neighbors are fixed, and the three noncollinear vertices determine their circumcenter $X$ uniquely. Total hull turn is $360^\circ$, so at most six pins cost the extra half. This proves (12), without a bound on the number of deep sites or on other isolates.

## 5. Combining the payments

All minimum edges are now accounted for. Those between $B$ and $I_1$ number at most $b$ by §3. By (8), (10), (11) and (12),
$$
\begin{aligned}
 \mu(m)&\le E_A+(t-w)+b+E_2+(b+c)+4a+3,\\
 \mu(m)-n&\le E_A+E_2-j-h+3a+b-w+3.                    \tag{13}
\end{aligned}
$$

If $m<\sigma$, then $E_A=0$ and $E_2\le c$. By (1),
$$
 3a+b+c=(j-k-q)+2a\le j-k-q+r-L-e-b-q-1 .
$$
Thus (13) is at most $r-h-k-L-e-b-2q+2-w\le0$.

If $m\ge\sigma$, use $E_A+E_2\le j$. Subtract $a+b=j-k-q-c$ from the upper bound on $2a+b$ in (1), obtaining
$$
                    a\le k+c-z-L-e-1 .
$$
Hence by (1), (7) and (3),
$$
 \begin{aligned}
  3a+b &\le r+c+k-z-2L-2e-q-2\\
       &\le h+w-e-q-2 .
 \end{aligned}
$$
Now (13) is at most $1-e-q\le0$. In this count the reserve of $r$ indices excludes $I_2$ sites, the remaining $z$ indices enter (3), and the $w$ open-arc singletons there are exactly paid for by (11). The mixed-edge inequality (10) uses only disjointness, not an additional deduction for any of those resources.

Therefore $\mu(m)\le n$ in both cases. By (4), $m<d$, and the diameter occurs on $h\le n$ pairs. This proves the theorem. $\square$
