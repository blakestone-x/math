# A third-rank witness for every nonregular simple diameter pentagon

Let $S$ be $n\ge5$ distinct planar points whose **whole** diameter graph consists of a simple five-cycle and isolated vertices. Assume the five active vertices do not form a regular pentagon. Normalize the three largest distinct lengths to $D>1>d$ in decreasing order. Write $\mu$ for multiplicity on unordered pairs.

**Theorem.** If $\mu(1)>n$, then
$$
                            \mu(d)\le\min(n,15).
$$
Consequently the diameter and at least one of the next two lengths are rare, meaning realized on at most $n$ pairs each.

The proof is analytic, including at small orders. We use local geometry from [2170](../irregular-five-diameter-cycle-rarity-2170/theorem.md), **not** its $n\ge19$ conclusion or its finite classifications. There is no restriction on the compatible isolated sites. The regular case and diameter leaves are not included.

## 1. Equal sides and occupied junctions

Use the diameter traversal $T_i$ with subscripts modulo five. The active polygon is strictly convex and the diameter edges are precisely its diagonals. As in 2170 §1 write
$$
 \theta_i=\angle T_{i-1}T_iT_{i+1},\qquad
 z_i=T_{i-1}T_{i+1}=2D\sin(\theta_i/2)\le1 ,
$$
using pair names for lengths. The five $z_i$ are the polygon sides. We have $D<\sqrt3$, $0<\theta_i<\pi/3$, and
$$
 D^2-z_{i-2}^2=F(\theta_i,\theta_{i+1}),\qquad
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2).              \tag{1}
$$
The function is symmetric and strictly increasing in each variable on this angle range.

In fact **no three sides can have the same length**. Three equal angles can be indexed as $0,1,2$ or $0,1,3$ up to rotation and reflection. In the first case (1) gives the same value on angle pairs $(2,3),(3,4),(4,0)$, forcing $\theta_2=\theta_4$ and $\theta_3=\theta_0$. In the second it gives the same value on $(0,1),(2,3),(3,4)$, forcing $\theta_2=\theta_0$ and $\theta_4=\theta_0$. Both give regularity by equal sides and diagonals. Hence a subunit side exists, the third length is defined, and the active-active contributions at 1 and at $d$ are at most two each.

Let $A$ be the active sites, $K$ the intersection of the closed unit disks centered at $A$. All isolates are in $K$. There are no unit pairs between isolates by the odd-cycle lens argument of 2170 §2. For each $T=T_i$ its two mates $U=T_{i-1},V=T_{i+1}$ support a junction $X_T$ of $K$ on their perpendicular bisector toward $T$. The five junctions are distinct and have exactly those two tight centers. Every other point of $K$ has at most one tight center. These facts are the geometric construction of 2170 §3, before imposing selection: the inequalities there use only $D<\sqrt3$, sides at most one, and the disk count of [1937 §1](../no-unit-cut-third-rank-1937/theorem.md). In particular
$$
 \begin{aligned}
  TX_T&=w(\alpha):=D\cos\alpha-\sqrt{1-D^2\sin^2\alpha}
      =\frac{D^2-1}{D\cos\alpha+\sqrt{1-D^2\sin^2\alpha}},
        &&\alpha=\theta_i/2,\\
  D-1&<w(\alpha)<1 .
 \end{aligned}
$$
This function increases strictly. Also $X_T$ is strictly closer than $T$ to every point of $K$ and to both polygon neighbors of $T$.

Let $e$ count the unit sides, $j$ the junctions selected as actual sites, $s$ the isolates with exactly one unit partner (singles), and $i$ the number with none. Thus
$$
 n=5+j+s+i,\qquad \mu(1)=e+2j+s,\qquad
                      6+i\le e+j,\quad e\le2,\quad j\le5. \tag{2}
$$
So $e\ge1$ and at most one of the five junctions is absent. In particular $e=1$ forces $j=5$, $i=0$; for $e=2$ we have $j\ge4$, $i\le1$, and $i=1$ forces $j=5$.

We claim
$$
                         \operatorname{diam}K<d,\qquad d>2-D.    \tag{3}
$$
Indeed a unit side $TW$ has at least one endpoint, say $T$, with $X_T$ selected. Then $WX_T<1$ is realized, so $WX_T\le d$. The side-ray comparison of 2170 §3 gives
$1-d^2<(D^2-1-(D-1)^3)/D=1-(2-D)^2$.
For mates $T,U$ the junction comparison there gives $X_TX_U<2-D$, independently of selection. For polygon neighbors $T,R$, at least one of their junctions, say $X_R$, is selected. Thus $X_TX_R<TX_R<TR\le1$, with the middle distance realized and at most $d$. The diameter of $K$ is attained among its geometric junctions by 1937 §2, so (3) follows. In particular **no** isolate-isolate pair contributes at $d$.

A further elementary bound from 1937 §1 is that there are at most ten $d$-pairs from $A$ to singles and selected junctions together. Indeed at each active center the site rays lie in an open semicircle about a diameter ray. Of three such targets at $d$ a middle one would have a unit witness different from the center, and one extreme target would then be strictly farther than one from this witness, impossible for an isolate. The strict comparison uses that the witness ray is also in that semicircle.

## 2. One unit side

If $e=1$, all junctions are selected. From $X_T$ to the active polygon the only possible $d$-pairs are to $T$ or to a polygon neighbor $W$ with $TW=1$, by the strict comparison above. The latter type contributes at most two pairs in total. Of the five $TX_T$, the largest occurs just once by strict increase of $w$ and the unique longest side. Since all five are realized and below one, at most one contributes at $d$.

Each single can contribute at most four $d$-pairs. With the ten-pair bound and the at most two active sides at $d$, this gives
$$
             \mu(d)\le2+\min(10,3+4s)\le\min(12,10+s).
$$
For the last inequality use $s=0,1$ directly and $10+s\ge12$ otherwise. Here $n=10+s$.

## 3. Two unit sides: the exact shape and a radius barrier

Assume $e=2$. The maximal angle indices cannot be $0,2$ up to symmetry. Indeed (1) would give $F(\theta_2,\theta_3)=F(\theta_4,\theta_0)=D^2-1$, so $\theta_3=\theta_4<\theta_2$ and $F(\theta_3,\theta_4)<D^2-1$, impossible. Thus the two indices are consecutive in diameter traversal; take them to be $0,1$. The unit sides are $T_0T_2$ and $T_1T_4$. In particular **each joins vertices with unequal apex angles**.

Write $u=z_3$. Equation (1) with $i=0$ gives $u^2=D^2-2+1/D^2$, so $u=D-1/D$. With $T_2,T_4=(\mp u/2,0)$ the remaining sites have the form
$$
 T_3=(0,H),\qquad T_0,T_1=(\mp D/2,y),\qquad
 H=\tfrac12\sqrt{3D^2+2-D^{-2}},\quad y=\sqrt{1-1/(4D^2)} .
$$
Indeed $T_0$ has distances $1,D$ to $T_2,T_4$, and $T_1$ the reverse. All heights have the same sign since $T_2T_4$ is a polygon side. In particular the nonunit side $T_0T_3$ has squared length $D^2/4+(H-y)^2$.

Set $t=\sqrt{4D^2-1}$ and $R_0=D^2/t$. We have
$$
                                  d>R_0 .                       \tag{4}
$$
For $D\le5/4$, $R_0$ is increasing in $D$ and is below $.69$ at $5/4$, whereas $d>2-D\ge.75$. For $D\ge5/4$ we have $H-y>D/(2t)$: at $5/4$ the three quantities $H,y,D/(2t)$ are respectively above $1.22$, below $.92$ and below $.28$. The difference increases since
$H'=(3D+D^{-3})/(4H)>3/4$ and $y'=1/(4D^3y)<.29$, while $D/(2t)$ decreases. Hence $T_0T_3^2>D^2/4+D^2/(4t^2)=R_0^2$, proving (4).

A triple of consecutive vertices in diameter traversal has circumradius
$$
              \frac{D^2}{\sqrt{4D^2-z_i^2}}\le R_0
$$
for its middle index $i$. No site can see those three vertices at distance $d$. Any four indices of a five-cycle include three consecutive ones. Thus the possibly present unsupported isolate has at most three $d$-partners.

## 4. Two unit sides: the two supported counts

### At most two pairs from junctions in total

For every junction,
$$
  TX_T\le (t-\sqrt3)/2 < (t^2+1)/(4t)=R_0
$$
because $t<\sqrt{11}<2\sqrt3$. Hence a mixed $d$-pair from a junction must correspond to a unit side $TW$ as in §2.

For a unit side the common diameter mate of $T,W$ is on the farther of the two diagonal rays at $T$ measured from $TW$. This follows from the polygon order: for instance at $T_i$ the rays in order up to reversal go to
$$
          T_{i+2},\quad T_{i-1},\quad T_{i+1},\quad T_{i-2}.
$$
The angle from the side to that farther ray is $\psi=\arccos(1/(2D))$. The bisector ray to $X_T$ therefore gives
$$
              WX_T^2=1+w(\alpha)^2-2w(\alpha)\cos(\psi-\alpha).
$$
This is strictly decreasing in $\alpha$ on the allowed range. In fact $w'/w=D\sin\alpha/\sqrt{1-D^2\sin^2\alpha}\le1/\sqrt3$. With $v=\psi-\alpha\in(0,\pi/2)$ the derivative divided by $2w$ is
$$
                (w'/w)(w-\cos v)-\sin v<0,
$$
since $w<1$ and $1-\cos v<\sin v$. The two endpoint angles differ, so $WX_T$ and $TX_W$ differ. At most one contributes at $d$, whether both junctions are selected or not. This proves the total bound of two.

### At most two pairs per single

At a support $T=T_i$ write $U=T_{i-1},V=T_{i+1},P=T_{i-2},Q=T_{i+2}$. The part of the unit circle about $T$ in $K$ runs strictly between the diagonal rays $TU,TV$. To check this, every other disk imposes a short closed arc, so their nonempty intersection on the circle is connected. Its endpoints are $X_U,X_V$: these are distinct transverse contacts with the disks at $P,Q$ respectively. The first lies strictly inside triangle $UTP$, the second strictly inside $VTQ$, by construction on the perpendicular bisectors. In the ray order $Q,U,V,P$ at $T$, the first ray $TX_U$ precedes $TX_V$ since $PX_U=1>PX_V$. This proves the strict wedge assertion.

For a single $X$ at $T$ one of $\angle XTU,\angle XTV$ is at most $\theta_i/2$. Thus
$$
     \min(XU^2,XV^2)\le D^2+1-2D\cos(\theta_i/2)
                           \le D^2+1-t<R_0^2 .
$$
For the last strict comparison, $16t^2(R_0^2-D^2-1+t)=-3t^4+16t^3-18t^2+1$. This polynomial has derivative $-12t(t-1)(t-3)$, and is positive at both $\sqrt3$ and $\sqrt{11}$, the endpoints of the containing interval.

The support $T$ itself is at one, and at least one of $U,V$ is strictly below $d$. The remaining three candidates are $P,Q$ and one of $U,V$, which form three consecutive vertices in diameter traversal since $P,Q$ are consecutive there. By (4) they cannot all be at $d$. This proves the single-site bound.

### Conclusion

For $e=2$ the preceding bounds and (3) yield
$$
           \mu(d)\le2+3i+\min(10,2+2s)
                       \le\min(12+3i,\,8+3i+s).
$$
The last step uses $\min(10,2+2s)\le6+s$. If $i=0$ then $n\ge9+s$; if $i=1$ then $n=11+s$. In both cases the bound is at most $\min(n,15)$. Together with §2 this proves the theorem. $\square$
