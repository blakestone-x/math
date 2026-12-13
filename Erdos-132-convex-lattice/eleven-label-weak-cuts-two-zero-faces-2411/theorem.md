# A single diameter edge cannot lie between two zero-cost jumps

Let $n\ge23$ distinct planar sites realize **exactly eleven distances**. Normalize the largest two to $D>1$ and one. Suppose the diameter graph has $h\ge3$ nontrivial components, at least one **cut** (a unit pair of diameter isolates) exists, and the minimum separation satisfies
$$
                 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
A length is rare if it occurs on at most $n$ unordered pairs. Write $r=\mu(1)-n$ for the excess number of unit pairs over $n$, $i$ for the number of isolates without a unit partner, and $f$ for the number of single-edge components. All these counts, including the component orders, use the original set. Write $N_5$ for the number of order-five trees, $N_6$ for the number of trees on at least six vertices, $B$ for the number of nonstars on at least five vertices. Include a single edge as a star.

**Theorem.** If there are not two distinct rare lengths, then
$$
             2\left(r+i+B+\sum_{\rm stars\ A}\max(0,|A|-3)\right)\le f,
       \qquad 2(r+i+N_5+N_6)\le f.                              \tag{1}
$$
Moreover at least $2(r+i)$ **distinct** single-edge components meet a positive-cost jump to another single edge and meet **no** positive-cost jump to a multiedge component. Here and below a jump is between successive components in the cyclic diameter word, with its original cost defined in §1.

In particular there are two distinct rare lengths if $f\le3$, or if no two single edges are consecutive. Indeed a counterexample requires $r\ge1$ and $B\ge1$ by [2389][m2389]. These two rarity conclusions also hold with **at most** eleven distances by [2381][m2381] for the smaller palettes, hence without a palette hypothesis at $n=23,24$. For those orders a counterexample has a rare diameter by [1960][m1960], and at most $\binom n2-3<11(n+1)$ nondiameter pairs for lengths occurring at least $n+1$ times each.

This doubles the debit in [2400][m2400] by proving an eight-site obstruction on the two sides of each single edge. The proof does not establish the general case with longer runs of single edges, nor a result for two components, no cuts or $m<w$.

## 1. The five cases

Suppose there are not two distinct rare lengths. We use [2389 §1][m2389] and [2400 §§2–4][m2400]. The diameter graph is a forest, and
$$
 \begin{gathered}
  p=D^2-1\in(0,.159),\qquad
  m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1<\lambda_{11}=D,
             \qquad d^2>1-p,\\
  \lambda_2^2\le3.733\lambda_1^2,\qquad
  \lambda_{a+1}^2\le4\lambda_a^2\quad (2\le a\le9).
 \end{gathered}                                                     \tag{2}
$$
These are actual distances, in particular at both shortest ranks. Write **low** for below one. By the bound in 2400, $f\ge r+i+N_5+N_6\ge2$.

Here are the original-word rules used, from [1960 §§1–2][m1960] and the selection argument in 2389. Diameter endpoints (actives) and cut endpoints are strictly exposed. The diameter cells in their lifted order advance one coordinate per step within each tree block and both at a jump; the rows exchange at the wrap. At a cut one can open this order into two forward chains. Pairs of actives in the same chain are low. One can reverse the reading and simultaneously exchange the two row names as needed.

* A vacant jump has no cut joining its two gaps. At a jump $(W,R)\to(N,S)$ the two crossed marks are $WS,NR$ when unit. All active units across blocks are such marks at vacancies. A noncut isolate with two unit partners selects precisely one side of a vacancy (here $WN$ or $RS$), at most once per side, and is low to **every** other site. This uses the weak inequality including $m=w$.
* At an occupied jump, the two cut endpoint lists are ordered in their respective gaps. Their first-first and last-last pairs are cuts. The four possible arms are units joining the first site on either list to the opposite starting active, or the last to the opposite ending active. A singleton list can use both.
* The cost is $D_J=1-j_J+b_J$ for a vacancy with $j_J$ selections and $b_J$ absent marks, or $D_J=\ell_J+g_J-1$ with $\ell_J$ missing arms and $g_J$ components of the cut graph in an occupied jump. Only a full double (two marks and two selections) is negative, of cost $-1$.

**Local claim.** Both incident jumps at a single edge cannot have cost zero.

Indeed, a zero is of exactly these types:

| Type | Marks or arms | Selections or cut components |
| :-- | :-- | :-- |
| $A$ | one mark | both sides selected |
| $F$ | both marks | one side selected |
| $C$ | all four arms | one connected cut graph |

Let the single edge be $WR$. Its right face means the following jump, its left face the preceding jump; the designation may be reversed. Here is the complete list under reversal and row exchange. It uses eight distinct sites per row. We state all the pair requirements in §2, explain the angular restriction in §3 and prove infeasibility by the certificate in §§4–5.

| Mode | Right | Left | Two additional sites beyond $W,R,N,S,Z,T$ |
| :-- | :-- | :-- | :-- |
| 0 | $A$ | any zero | active $O$, selection $Y$; $N$ itself a selection |
| 1 | $F$ | $F$ | $X$ on $WN$, $P$ on $RT$ |
| 2 | $F$ | $F$ | $X$ on $WN$, $P$ on $WZ$ |
| 3 | $F$ | $C$ | $X$ on $WN$, extra $P$ on either left shore |
| 4 | $C$ | $C$ | extra $O$ on the right, extra $P$ on either left shore |

## 2. Literal readings at the single edge

The six basic sites in every case have
$$
            WR=D,\qquad RN=WS=RZ=WT=1.                             \tag{3}
$$
The right pair $N,S$ and left pair $Z,T$ are each at distance $D$ or one as specified below. The other eight pairs are low.

**Modes 1–4.** At an $F$ take the neighboring diameter cell, so $NS=D$ on the right or $ZT=D$ on the left. At a $C$ take the nearest actual cut, first-first $NS$ on the right or last-last $ZT$ on the left. The convex order is $W,N,T,R,S,Z$; reflect to make it positive. This is just the two forward orders about the single edge. If the opening passes through an occupied face, the preceding pair is in the exchanged rows and has the same places in that cyclic order.

At a right $F$ use simultaneous row exchange so its selection $X$ has $WX=NX=1$; the left $F$ then has the two choices in the table, covering both relative sides without assuming independent row exchanges. Selections are low to all sites other than their named partners.

At each $C$ at least one site of the actual near pair has **a further unit partner**, not the other site or its arm to $WR$. If the cut graph has another edge, connectedness gives a further cut incident to the near pair. If there is just one edge its two far arms are present. At the right $C$ exchange rows so this gives $SO=1$, with $O$ following $N$ on its shore, possibly the destination active of that shore. At the left $C$ either $TP=1$ with $P$ before $Z$, or $ZP=1$ with $P$ before $T$, likewise allowing the active. Both are tested. Thus $W,N,O,S$ is positive, while $W,Z,P,T$ or $R,T,P,Z$ respectively is negative.

Every other pair from either extra partner to the eight sites is low. On its own side $O$ has $NO<1$ and $WO,RO<1$: a later cut endpoint cannot use a starting arm, while a destination active has no cross mark at an occupied jump. No unit between a cut endpoint and the active on its own shore is allowed. The corresponding argument holds on the left. For cross-contacts, cuts can join only the two shores of a single occupied jump. An arm at such a jump can reach the central block or its own exterior block only. This also handles a shore consisting of one cut endpoint with both its arms present.

**Mode 0.** Take the actual succeeding diameter $OS$ with $WS=1$, $RO<1$, using row exchange. There are two selections, $N$ on $RS$ and $Y$ on $WO$. This gives (3) on the right with $NS=1$. On the left take the actual cut pair for a $C$. At a preceding vacancy let the actual diameter be $U,V$ (in the rows of $W,R$ respectively). If $RU=1$ and $WU$ is selected take $Z=U$, $T$ that selection. Otherwise $WV=1$ and $RV$ is selected; take $T=V$, $Z$ that selection. This exhausts $F$ and $A$, and always gives $RZ=WT=ZT=1$. The selected site in this helper is not assigned any cut or hull role. All other pairs involving $O,Y$ are low except $OS=D$, $WY=OY=1$.

**Outer active contacts in all modes.** Each exterior active used above is at the near terminal cell of its own block. The exterior blocks are different and share no jump when $h\ge4$. At $h=3$ they consist of another single edge and a nonstar, since $f\ge2$ and $B\ge1$. Reading the nonstar inward from the measured end, its first and last cells are $(P_0,Q_0)$ and $(P_u,Q_v)$ with $u,v\ge1$; otherwise every diameter would have a common pivot. Any unit across the third jump between the exterior blocks must use $P_u$ or $Q_v$ (and is impossible if that jump is occupied). Neither is $P_0$ or $Q_0$, even with the row exchange. Hence there are no further upper contacts between the measured sites. The two exterior blocks, separate cut lists and disjoint selection roles also show distinctness. No unmeasured diameter partner is suppressed.

**Auxiliaries.** At least fifteen more sites exist. Their distances to $W,R$ are at most one, since the component is precisely $WR$. In mode 0 their contacts to $N,Y$ are low, in modes 1–2 those to $X,P$ are low, in mode 3 those to $X$ are low. In modes 3–4 we also use at most unit distance to the actual cut endpoints $Z,T$, and in mode 4 to $N,S$. No further upper-rank restriction is imposed; even a helper in mode 0 may be tested against all eleven ranks on the left.

## 3. Aperture at actual cuts (modes 3–4)

Choose four disjoint diameters including $WR$, and also $NS$ in mode 3. Use two in one nonstar, one in each of two other blocks. Indeed if $NS$ belongs to that nonstar its remote terminal cell is disjoint from $NS$ since both coordinates advance. If not, take two disjoint cells in another nonstar and use $WR,NS$ as the other two. Add $ZT$ and, in mode 4, $NS$ as actual cuts.

These chords pairwise cross in their interiors by [1960 §1][m1960]. Their projective directions are distinct and follow their endpoints around the hull: in a half-period, orient from the first ends to the second ends; the endpoint order $a,b,a',b'$ gives positive determinant of $a'-a,b'-b$, including after advancing the starting end and reversing a chord at the wrap. On the two sides of $WR$ the immediate chosen chords are $NS,ZT$: no chosen active endpoint lies between $W$ and its nearest chosen ends $N,Z$ in the two boundary gaps. With $W,N,T,R,S,Z$ positive, $S-N$ is counterclockwise and $T-Z$ clockwise from $R-W$. If $\Theta$ is the sum of these two projective gaps, then $0<\Theta<\pi$ and
$$
                (S-N)\cdot(T-Z)=NS\cdot ZT\cos\Theta .
$$
In such expressions $S-N$ is a vector, $NS$ an unsigned length.

Write
$$
  \chi=\arccos((2-p)/(2D)),\qquad
  \psi=\arccos(1/D),\qquad \tau=\arccos((1+1/D)/2).
$$
As in [2334 §1][m2334], exchange the heads of two oriented chords making the chosen gap. The sum of their vectors is unchanged. For a cut and a diameter the exchanged lengths are at most one, giving gap at least $\chi$ by squaring the norm. For two diameters in distinct components this gives gap at least $2\psi$, since the norm is $2D$ times the cosine of the half-gap. At most one diameter pair is in the same component, and at most one of its two exchanged lengths can be $D$ by acyclicity, giving gap at least $2\tau$.

* Mode 3: the remaining three gaps total at least $\chi+2\psi+2\tau$. Therefore $(S-N)\cdot(T-Z)\ge-D\cos(\chi+2\psi+2\tau)$.
* Mode 4: the remaining four gaps total at least $2\chi+2\psi+2\tau$. Thus $(S-N)\cdot(T-Z)\ge1-2\cos^2(\chi+\psi+\tau)$. Also $\Theta\ge2\chi$, so $2\chi+\psi+\tau\le\pi/2$. This implies $p<.130$: at $p=.130$ one has $D>1.063$ and $\chi>.495,\ \psi>.345,\ \tau>.243$. For these three comparisons use $1-u^2/2+u^4/24-u^6/720\le\cos u$ at the rational arguments, each lower bound exceeding the required cosine already at $D=1.063$ with numerator $1.87$ in the first. Their weighted sum exceeds $11/7$ and all angles increase with $D$.

The tests evaluate the cosines by angle addition and the nonnegative square roots for the individual sines. They use no trigonometric rounding. No argument here treats a selection as a crossing chord.

## 4. Signed coordinates and low measurements

Set $W=0$, $R=(D,0)$, with $J$ the positive quarter-turn, and put
$$
 L(v)=\sqrt{1-v^2/4},\qquad
 x=WN,\quad y=RS,\quad z=WZ,\quad t=RT,\qquad a=p/x,\quad b=p/z.
$$
Every low length is at least $1/512$ by (2), and $p/m\le p/w=w+\sqrt3<2$. The right and left signs give
$$
 \begin{aligned}
 e&=((x+a)/2,-L(x-a))/D,& N&=xe,\\
 e'&=((z+b)/2,L(z-b))/D,& Z&=ze'.
 \end{aligned}
$$
For the actual near pairs these signs follow from hull order. For either helper pair at a vacancy they follow as in [2389 §1][m2389]: if $N$ is below $WR$, in the $e,Je$ frame the unit conditions put $R=((x+a)/2,L(x-a))$ and $S=(x/2,L(x))$. The opposite sign for $S$ gives $RS^2=2-x^2/2+xa/2+2L(x)L(x-a)>1$. The determinant of $R,S$ is positive since $(x+a)^2L(x)^2-x^2L(x-a)^2=a(2x+a-x^3)>0$. Simultaneous row exchange gives the converse, and reflection gives the left signs. At least one member of each such pair is a hull active.

Write $C=S-R$, $E=T-R$, and define
$$
 K=a\left(-e/2+\frac{a-2x}{4(L(x)+L(x-a))}Je\right),\qquad
 K'=b\left(-e'/2-\frac{b-2z}{4(L(z)+L(z-b))}Je'\right).
$$
For $NS=1$ take $C=K$ by the preceding coordinates and rationalization. For $NS=D$ take $C=-ae$, $y=a$: in the same frame $S=((x-a)/2,L(x-a))$ by the swapped distance equations and convex order. The left formulas are $E=K'$ if $ZT=1$, $E=-be'$, $t=b$ otherwise. The eight common low squares are
$$
  x^2,\quad y^2,\quad z^2,\quad t^2,\quad |Z-N|^2,\quad
  1-p-2E\cdot N,\quad 1-p-2C\cdot Z,\quad |C-E|^2.                 \tag{4}
$$
The dot products give $NT^2,SZ^2$ by (3).

### Mode 0

For the actual $W,O,R,S$ in positive order, put $\alpha=\arccos(y/2)$. The unit junction $N$ at $RS$ is on the same side of $RS$ as $W$; the other junction misses the unit disk about $W$, since the midpoint of $RS$ is at distance at least $D-y/2>y/2$ from $W$. As in the measured substitution of [2371 §3][m2371],
$$
 \cos\angle WRS=(p+y^2)/(2Dy)>y/2,\quad
 \cos\angle WSR=(y^2-p)/(2y)<y/2,\quad
 \cos\angle RSO=(y^2+D^2-RO^2)/(2Dy)>y/2.
$$
Indeed $p>(D-1)y^2$. Thus $SN$ is between $SW,SR$, and $SO$ between $SN,SR$. Hence $u=WO$ satisfies
$u^2>(D-1)^2+D x^2$ by $\angle WSO>\angle WSN$, in particular $u>x$.

Set $\nu=p/u$, $j=(u^2-p)/2$, $k=\sqrt{u^2-j^2}$. Since $W,O,S$ and $W,N,S$ are positive,
$$
 O=jS-kJS,\qquad N=(x^2/2)S-xL(x)JS,\qquad
 e_2=O/u=((u-\nu)/2)S-L(u-\nu)JS .
$$
Now $Y$ is on the side of $WO$ containing $S$ by the same midpoint test, using $SO=D$. In the $e_2,Je_2$ frame $S=((u-\nu)/2,L(u-\nu))$, $Y=(u/2,L(u))$. Thus
$$
       H=Y-S=\nu\left(e_2/2+\frac{\nu-2u}{4(L(u)+L(u-\nu))}Je_2\right).
$$
The verifier takes five squares at $O$ and five at $Y$:
$$
\begin{array}{c|l}
 WO,NO,RO,TO,ZO & u^2,\ (j-x^2/2)^2+(k-xL(x))^2,\ D^2+p+2C\cdot O,\
                         1+p+2(C-E)\cdot O,\ |Z-O|^2\\
 RY,SY,NY,ZY,TY & |C+H|^2,\ |H|^2,\ 1-2H\cdot N,\
                  1-p-2(C+H)\cdot Z,\ |C+H-E|^2 .
\end{array}
$$
Here $|O|^2-2S\cdot O=p$, and $|Y|=|S|=1$.

### Modes 1–3: a selected fully marked side

Take $X=R+K$ at $WN$; in the $e,Je$ frame this is $(x/2,L(x))$, with the other sign impossible by $RX<1$. Add
$$
         |K|^2,\quad 1-p-2K\cdot Z,\quad |K-E|^2
$$
for $RX=SX,XZ,XT$. In modes 1–2 add four slots at $P$. In mode 2 take $G=K'$, $P=R+G$ by reflection. In mode 1 take
$$
           G=P=z\left(e'/2-\frac{2t-z}{4(L(t)+L(z-t))}Je'\right).
$$
Indeed in the reflected frame $e',-Je'$, $R,T$ have first coordinates $(z+t)/2,(z-t)/2$ and common second coordinate $L(z-t)$; the junction on $RT$ has coordinates $(z/2,L(z-t)-L(t))$ because $WP<1$. The slots are
$$
\begin{array}{c|llll}
1 & WP^2=ZP^2=|G|^2 & SP^2=1-p-2C\cdot G & NP^2=|G-N|^2 & XP^2=1-p-2K\cdot G\\
2 & RP^2=TP^2=|G|^2 & SP^2=|G-C|^2 & NP^2=1-p-2G\cdot N & XP^2=|K-G|^2 .
\end{array}
$$

### Modes 3–4: an additional actual partner at each cut

Define
$$
 A(v,s)=2L(v)L(s)+vs/2,\quad H(v,s)=vL(s)+sL(v),\quad
 U(v,s)=1-2vs(L(v)L(s)-vs/4).
$$
For a right cut put $q=NO$. In the positive frame $N=(0,0)$, $S=(1,0)$ (used just here), the cyclic order and distances give
$$
  W=(x^2/2,xL(x)),\quad R=(1-y^2/2,-yL(y)),\quad O=(q^2/2,-qL(q)).
$$
Consequently $p=xyA(x,y)$, $u=WO=H(x,q)$, $RO^2=U(y,q)$ by expansion. For a left cut use the reflected identity $p=ztA(z,t)$. Starting with $b=p/z$ the verifier gets
$$
 t=|K'|=b\sqrt{1/4+\left(\frac{b-2z}{4(L(z)+L(z-b))}\right)^2}.
$$
It intersects $E=K'$ with $t(-(t+p/t)/2,-L(t-p/t))/D$ using $p/t=zA(z,t)$; this is the projection from $R$ with $WT=1$. Similarly in mode 4 intersect $C=K$ with $y(-(y+p/y)/2,L(y-p/y))/D$ using $p/y=xA(x,y)$.

In the original frame in mode 4 take
$$
 O=(u^2/2)S-uL(u)JS=N+(q^2/2)(S-N)-qL(q)J(S-N).
$$
Add five low slots for $WO,NO,RO,TO,ZO$:
$$
 u^2,\quad q^2,\quad U(y,q)=D^2+2C\cdot O,\quad
 1+2(C-E)\cdot O,\quad |O-Z|^2.
$$

On the left write $(W_0,R_0,Z_0,T_0,N_0,S_0)=(W,R,Z,T,N,S)$ if $PT=1$, or $(R,W,T,Z,S,N)$ if $PZ=1$. Set $z_0=W_0Z_0$, $t_0=R_0T_0$, $s=Z_0P$, $v=H(z_0,s)$, $B_0=T_0-W_0$. Reflection of the right-cut calculation gives
$$
 \begin{aligned}
  P_*&=P-W_0=(v^2/2)B_0+vL(v)JB_0,\\
  P&=Z_0+(s^2/2)(T_0-Z_0)+sL(s)J(T_0-Z_0).
 \end{aligned}
$$
Add six slots for $W_0P,Z_0P,R_0P,S_0P,N_0P$ and the contact to the right extra:
$$
 \begin{gathered}
 v^2,\quad s^2,\quad U(t_0,s)=D^2+2(T_0-R_0)\cdot P_*,\\
 1+2(T_0-S_0)\cdot P_*,\quad |P-N_0|^2,\quad
                |P-X|^2\text{ or }|P-O|^2.
 \end{gathered}
$$
The fourth slot uses $PT_0=W_0T_0=W_0S_0=1$. Similarly use $|P-X|^2=1+2(T-X)\cdot P$ when $W_0=W$. Intersecting any of these expressions with direct squared differences or intersecting both coordinate readings retains the true distances.

## 5. Interval certificate

Use [verify.cpp](verify.cpp) with C++20, signed 128-bit support and assertions enabled. Each mode runs independently.

    g++ -std=c++20 -O3 verify.cpp -o verify
    for i in 0 1 2 3 4; do ./verify "$i" || exit 1; done > actual.txt
    diff -u replay.txt actual.txt

Here is the full exclusion procedure. The computations adapt the rank and auxiliary tests of [2400 §1][m2400] and the common missing-rank bins of [2359 §3][m2359] to (2). No ten-distance conclusion is imported for a configuration with eleven distances.

**Boxes.** Use $I=[1/512,1]$. Bisect all three primary coordinates simultaneously, from depth zero on closed intervals with shared endpoints.

* Mode 0 uses $(u_0,v_0,q_0)\in I^2\times[0,2]$, with $(x,z)=(u_0,u_0v_0)$ or the reversal and $p=u_0v_0q_0$. This covers both orders since $v_0$ is the ratio of smaller to larger and $q_0=p/\min(x,z)$. Use $a,b$ directly as $v_0q_0,q_0$ in the corresponding order.
* Modes 1–3 use $(x,y,z)\in I^3$, $p=xy$; mode 4 uses $(x,z,y)\in I^3$, $p=xyA(x,y)$. For a left $F$ use $t=p/z\le1$.
* Use $p\le.159$ or the mode 4 cap $.130$, and the dot bounds from §3 where specified. The code relaxes strict inequalities to closed bounds. Intersect the low squared slots with $[\eta,1]$ where $\eta=\max(1/262144,\underline{w^2})$. Include $[1-\overline p,1]$ as one more low slot for $d^2$.
* Starting at depth four in mode 0 bisect $u$ on $[\underline{x},1]$, in mode 3 bisect $s$ on $[\lfloor\sqrt\eta\rfloor_{\rm grid},1]$, and in mode 4 bisect first $q$, then $s$ on this latter interval. The two left readings are alternatives. Each local subdivision stops at width at most that of the primary $x$ interval (or one grid unit); any surviving local branch defers the primary box to further subdivision. Test the ranks after the initial measurements and after the local additions. In mode 0 the two groups of five are tested together.
* Primary depth caps are 16 for modes 0–2, 14 for modes 3–4. Every unresolved terminal box counts as open.

**Low slots.** Sort by increasing upper endpoint. Place the first stab at the first upper endpoint. Whenever the most recent stab is below the current lower endpoint, advance to the lesser of the current upper endpoint and four times the previous stab, except multiply by $3733/1000$ rounded upward for the second stab. Repeat until reaching that slot. Inductively stab $j$ dominates the true squared rank $\lambda_j^2$: if another stab is necessary all earlier ranks are too small for this slot, so the next rank is bounded by its upper endpoint and the specified multiple from (2). This includes intermediate stabs. Reject more than nine stabs, or a final one $c$ of index $j$ with $4^{9-j}c<1-\overline p$.

**Fifteen auxiliaries.** At each local terminal box with all eight anchors (modes 0,3,4), or from primary depth nine (modes 1,2), require room for fifteen auxiliaries. Mode 0 may also use this at local depth at least nine and primary depth at least ten. From the sorted slots take a strictly disjoint sublist greedily in earliest-ending order. If its size is $k$ it needs $k$ distinct low ranks. Entry $j$ numbered from zero has rank at most $10-k+j$. Thus use the maximum of $\eta$ and these $k$ lower endpoints divided by the corresponding $4^{9-k+j}$, rounded down, as a lower bound $m_0^2$ for $m^2$.

* When $k=9$ the nine intervals enclose the actual squared low ranks in order. Append $1,D^2$. Test all $10^2$ ordered rank pairs $l,b'$ to $W,R$ from the first ten, with both signs at
$$
    \xi=(l-b'+D^2)/(2D),\qquad (\xi,\pm\sqrt{l-\xi^2}).
$$
  Discard strictly negative upper radicands. Test every remaining contact for overlap with an allowed rank interval as in §2. For the fixed true palette a pair and sign gives at most one point; count both even at tangency. Fewer than fifteen choices rejects. From primary depth ten, if the first test leaves enough choices, bisect the squared **ninth low rank** to four levels (or stop when only one grid unit wide). Recount from scratch on each subinterval, using that **same subinterval for all candidates**, including contacts to $W,R$. Keep if any branch leaves fifteen. This matters in particular for mode 2 near $p=.13215$: incompatible choices of this rank need not coexist in a single branch.
* For $k<9$ from primary depth eight (nine if $k\le6$), bisect both coordinates on $[-2,2]^2$, containing every site. On each square test each contact against $[m_0^2,D^2]$ and the upper restrictions of §2. Add to the low slots all contacts required low and those unable to meet either upper rank, then retest the stabs. A surviving square of diagonal strictly below $m_0$ can merge into a previous rectangle only if the enclosing rectangle still has diagonal strictly below $m_0$. Otherwise start a new rectangle if its side is below $m_0/16$, or continue subdivision. Thus one rectangle holds at most one auxiliary. A completed cover with fewer than fifteen rectangles rejects. Reaching fifteen or exceeding 3,000 visits defers.
* If this cover defers, with $k\ge6$ and depth at least twelve repeat it recording surviving squares and rectangle IDs. Exceeding 3,000 visits, exceeding 1,000 records or reaching 64 rectangles defers. For each forced low slot not meeting the $k$ intervals, record which closed bins $[j/16,(j+1)/16]$, $0\le j<16$, it meets. The test may omit a contact meeting either high interval if it is not restricted to the low ranks. Try every nondecreasing tuple of $9-k$ bin indices with repeats. For the **same tuple across all auxiliaries**, keep squares for which each recorded mask meets it. Reject only if every tuple gives fewer than fifteen distinct surviving rectangle IDs. Indeed choose a true squared rank per disjoint interval and take bins for all remaining low ranks. Every true auxiliary survives for this tuple and needs a different ID.

**Outward arithmetic.** Endpoints are integers in units $2^{-34}$. Checked magnitudes below $2^{61}$ units allow exact sums, differences and signed 128-bit four-extrema products, rounded outward by C++20 shifts. Positive reciprocals use integer division with an extra upper unit. All variable divisors are strictly positive: primary length boxes used in divisors start above zero, $D\ge1$, and sums of radicals in denominators include an $L(v)$ for $0\le v\le1$. Integer square comparisons correct the root seeds in both directions, enlarging the upper bound by one unit. Negative lower endpoints of squares and roots may be clipped to zero for real solutions. Primary widths have a factor $2^{25}$ in grid units, local and common-rank splits share an integer midpoint, and spatial splits are checked. The [replay](replay.txt) counts primary leaves by open, bounds, initial stabbing and failed extension, then local node counts, calls to the auxiliary test after the disjoint-slot check, and accumulated final-pass cover visits. The same replay was obtained with `-fsanitize=undefined -fno-sanitize-recover=undefined` added. All five modes have zero open, proving the local claim.

## 6. Disjoint credits, including the wrap

Write $b_*$ for the number of defective internal positions (a repeated single-step type or a switch missing its unit mark), $L_2$ for the number of full doubles and $P_+$ for the sum of positive jump costs. The original identity is
$$
                   r=f-i-b_*+L_2-P_+ .
$$
As in [2400 §4][m2400], give two credits per internal defect, and at each positive jump of cost $D_J$ give **a separate stack of $D_J$** to each of its two incident blocks. For each end of a full double spend one credit: from its nearest defect at a nonstar, from the opposite jump's stack of that block at a star. The first is available by [2400 §2][m2400], with at most two charges per defect since a block has just two ends. At the star the opposite jump is a completely unmarked, unselected vacancy (cost three), or occupied with both facing arms missing (cost at least two), by [2400 §3][m2400]. So each positive face always retains at least one credit. The wrap exchanges row labels but preserves the two different blocks and their disjoint stacks; no spending at the remote end can spend a second credit of the same stack. This leaves $2(f-i-r)$.

Each nonstar of order at least five can now reserve two credits from its own defects and faces, exactly as in [2400 §4][m2400]. With at least one full double it has at least two defects by the two-terminal rule there, spending at most two out of four. With none, either both faces are positive or a zero end forces at least one defect by [2389 §4][m2389]. Stars keep both credits for every repeat, numbering $\max(0,|A|-3)$ repeats per star.

Every single edge has a positive face: at a full double the other face is positive, and otherwise the local claim excludes two zeros. Reserve one retained credit on one such face per single edge. These reservations use distinct stacks even when two adjacent single edges select the same jump. They **replace**, not augment, the spare credit for a single edge opposite a full double in 2400. Hence the remaining total before reservations satisfies
$$
       2(f-i-r)\ge 2B+2\sum_{\rm stars\ A}\max(0,|A|-3)+f .
$$
This proves (1) since all trees on at least five vertices are covered.

Finally discard the nonstar and star-repeat reservations and start again after the full-double spending. Of the $f$ single edges, let $t$ have no positive jump to a multiedge block. Each of these $t$ edges reserves one credit at its own positive face, necessarily toward a single edge. Each of the other $f-t$ edges chooses **just one** positive jump to a multiedge block and reserves one credit on each of its two faces. None of these last jumps can be chosen by two single edges, and none joins two single edges. This needs $2(f-t)+t$ distinct credits, so $t\ge2(r+i)$, as claimed. $\square$

[m1960]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2334]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md
[m2359]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md
[m2371]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/ten-label-weak-cuts-single-edge-runs-and-unmarked-jumps-2371/theorem.md
[m2381]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[m2389]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-single-edge-deficit-2389/theorem.md
[m2400]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
