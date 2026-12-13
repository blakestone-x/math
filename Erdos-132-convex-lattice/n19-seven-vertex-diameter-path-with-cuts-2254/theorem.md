# A seven-vertex diameter path with a unit cut at nineteen points

**Theorem.** Let $S$ be nineteen distinct planar points whose entire diameter graph, apart from isolates, is a path $P_1,\dots,P_7$ of six edges. Normalize the second-largest distance to one and suppose **at least one** unit pair has both ends among the diameter isolates. Then two distinct positive distances each occur on at most nineteen unordered pairs.

This has no hull-size assumption. It treats the original seven-vertex path, not a path obtained by removing extra leaves. A path without such a cut is not included.

Suppose the assertion fails. Write $D>1$ for the diameter, $m$ for the shortest distance, $\mu$ for unordered multiplicity, and
$$
 p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad w^2+\sqrt3w=p.
$$
There are exactly nine lengths by [1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md). Only $D$, with six pairs, is rare. Thus there are seven low lengths (strictly below one), and each successive ratio up through one is below two by [1319](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md).

We will use local geometry and length comparisons from [2249](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md), not its theorem about a different graph. All sites, separations and multiplicities below belong to $S$.

## 1. The five turns and the contact count

The seven $P_l$ are active. The other twelve sites are inactive, each at distance at most one from every site. A cut is a unit pair between inactive sites. As in [1960](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), write $C$ for the cut endpoints, $E$ for other inactive sites with a unit partner, $I$ for the inactive sites without a unit partner, and $B=C\cup E$. Write $i=|I|,\ b=|B|=12-i$. Let $g$ be the number of components of the cut graph on $C$.

The cut ledger has one nontrivial diameter component, one occupied jump, one component of at least two edges and no straight-step defect. Its four active slots are the chords $P_lP_{l+3}$ ($1\le l\le4$). Let $k_A$ be the number of these that are not unit and $k_C$ the missing outer cut contacts of that ledger. If $j$ sites of $E$ have two active unit partners, then
$$
 \mu(1)-19=j+1-g-i-k_A-k_C,\qquad
       5\ge j\ge g+i+k_A+k_C,\quad g\ge1.                     \tag{1}
$$

In cyclic order up to reflection the active sites and cut endpoints read
$$
 P_1,P_3,P_5,P_7,\ [X],\ P_2,P_4,P_6,\ [Y],
$$
with the cut endpoints in the two lists. Indeed every cut crosses every diameter, and the two-chain order in 1960 lists the diameter cells in path order up to reversal. Chords between indices of the same parity are low by the strict half-lens comparison in 1960 §1. Use
$$
 \theta_l=\angle P_{l-1}P_lP_{l+1},\qquad
 z_l=P_{l-1}P_{l+1}=2D\sin(\theta_l/2),\qquad 2\le l\le6 ,
$$
writing pair names also for lengths. Each turn lies in $(0,\pi/3)$.

Orient successive diameter vectors from odd to even and insert any one cut from $X$ to $Y$ between the last and the negative of the first vector. The order advances through $\pi$ as in 2249 §1: the starts and ends are in the same respective orders on the two convex chains, so all earlier-later determinants before the final reversal are positive, also at shared ends. Each terminal turn to the cut is at least $\gamma=\arccos((3-D^2)/(2D))$ by exchanging heads, since the two exchanged lengths are at most one. Here $D\le2$ by comparison through an inactive site.

For two consecutive path turns $x,y$ the squared three-edge chord is $D^2-F(x,y)$, where
$$
 p\le F(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
$$
Equality is exactly an active mark (a unit chord). This is the alternating-vector identity of 2249 (3), strictly increasing in either turn. We have $xy\ge\tau^2$, with $\tau=\arccos((1+1/D)/2)$. In fact $F(x,y)\le F(\sqrt{xy},\sqrt{xy})$ by AM–GM for the cosine and concavity of $\log\sin u$ in $\log u$ for the sines ($u\cot u$ decreases). Also $F(\tau,\tau)=p$. The product
$(\theta_2+\theta_4+\theta_6)(\theta_3+\theta_5)$
has four terms each at least $\tau^2$ and two others whose product is at least $\tau^4$. Therefore
$$
 2\sqrt6\,\tau + 2\gamma\le \pi,\qquad D<1.14,\qquad p<.30 .
$$
Both angles increase with $D$, and at $1.14$ exceed $.352,.728$, respectively (use $\cos u\ge1-u^2/2+u^4/24-u^6/720$).

Each of the $j$ double sites is at a different seam $P_{l-1}P_{l+1}$, for $2\le l\le6$. Indeed the unit disks centered at the actives each have a positive arc on their common intersection by 2249 §1: the midpoint of two inactive sites gives interior, and for a disk at $U$ the witness uses just its mate $P$ and at most one further mate of $P$. If the latter exists the fraction $\sigma/D$ shift of $P$ toward it is strict at all remaining centers other than $U$, since $1-\sigma/D+\sigma^2<1$. Thus the boundary arcs occur in cyclic center order, and a double has consecutive supports. They are on the same side of a cut since both unit segments cross it. There is one feasible circle intersection for the pair. Call the corresponding pivot $l$ selected and the site $X_l$; it lies on the internal bisector with
$$
        P_lX_l=f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}
                 \in(\sigma,w).
$$
Hence $m<w<.16$. Theorem 1 and §1 of [2106](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) apply since $D<5/4$ and the forest has no leaves sharing a mate. All active separations exceed $w$, each active site has at most one minimum neighbor and $i=0$ is impossible. Thus $1\le i\le4$.

## 2. Minimum budget and the short level

Use the two boundary estimates proved in 2249 §2. They apply because each $B$ site has a unit support (including an inactive one), all inactive sites are within one of every site, and $D+3m<1.62<\sqrt3$. In brief the chosen outward support normals strictly expose those sites against the inactive set; at mutual separations at most $3m$ the normals fit an open $120^\circ$ arc. Thus minimum pairs in $B$ join consecutive vertices in convex order. Each $I$ site has at most three minimum neighbors in $B$, with those attaining three independent in the minimum graph on $I$. These two local facts use no particular active count. Here a full boundary cycle is impossible: a cut between its vertices would require at least seven edges on **each** arc since $6m<1$, whereas $b\le11$. Thus $B$ contributes at most $b-1$ internal minimum pairs.

For $m<\sigma$ no minimum pair meets an active site, by comparison through a diameter mate. If $i\le3$ and there are $e$ internal minimum pairs in $I$, at least $\max(0,e-1)$ of its sites fall short of three contacts in $B$: they cover the edges, and the only case with three edges is a triangle. Thus
$$
 \mu(m)\le b-1+3i+e-\max(0,e-1)\le12+2i\le18.
$$
For $i=4$, (1) requires $j=5,g=1,k_A=k_C=0$. Apply the **local claim** of [1838](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) with the six cyclic letters
$$
          (B',P,K,F,Q,O)=(P_1,P_3,P_5,P_2,P_4,P_6).
$$
The three required diameters are $P_1P_2,P_3P_4,P_5P_6$, and extra diameters are allowed. The three low support pairs $B'P,FQ,PK$ are the exact supports among those six of $X_2,X_3,X_4$ respectively. Take the five actual doubles, all four sites of $I$, and any one cut endpoint. These ten distinct sites are mutually low since only the last can belong to a cut, and all are within one of every letter. We have $D<6/5$ and the required seven low lengths with successive ratios through one below two. The local claim forbids the mark $B'Q=P_1P_4$, a contradiction. No nine-hull assumption enters that local claim.

Now $\sigma\le m<w<2\sigma/\sqrt3$. There is only one length at most $w$. As in 2249 §3, edges at most $w$ on the twelve inactive sites form a planar straight-line graph since $w<\sqrt2m$; with at least $b$ strict hull vertices it has at most $3\cdot12-3-b=21+i$ edges. At each active site the rays to inactive neighbors within $w$ are less than $30^\circ$ from a fixed diameter mate ray. Three such neighbors would give a pair with squared separation at most $(w-m)^2+4w^2\sin^2(15^\circ)<m^2$. Including these active incidences gives at most $21+i+14\le39$ pairs, fewer than the forty required for two low lengths.

Every selected shift $f(z_l)$ therefore equals $m>\sigma$, including exclusion of $m=\sigma$. The selected turns have a common value $x$ by strict monotonicity of $f$. At **any** internal pivot an inactive minimum neighbor must be within $x/2$ of both mate rays, since $2Dm\cos(x/2)=p+m^2$. Equality of the turn to $x$ then forces unit contact with both mates. We will also use the following local consequences of 2249 §3: such a minimum neighbor cannot be a cut endpoint, any of its supports must be a mate, and it cannot simultaneously be at minimum distance from another active sharing a mate with this pivot. These facts use $m<w$, $m-\sigma<(1-\sqrt3/2)m$, the two mates of the pivot and absence of a four-cycle. In particular an **unselected** pivot with a minimum neighbor has turn strictly smaller than $x$.

If $i=1$, the actual count for seven actives is
$$
                20\le\mu(m)\le7+(11-1)+3=20 .
$$
Thus **every** active then has a minimum neighbor, regardless of $g$.

## 3. Five-turn reduction

We use two local four-turn tests from 2249 §5, with the six consecutive vertices of the test numbered locally $1,\ldots,6$. In both, $0<y<x<\pi/3$, $F(x,y)=p$, turns of value $x$ at pivots 2 and 4 are selected, $D<1.154$, $m<.175$, $2Dm\cos(x/2)=p+m^2$ and $P_1P_5<1$. These numerical and same-side conditions hold for every window here.

1. The word $(x,y,x,x)$ is impossible by 2249 §5.1. The eight low lengths there use only the six path vertices and their two specified projections.
2. The word $(x,y,x,y)$ is impossible if one of its two $y$ pivots has a minimum neighbor supported at just one mate. Indeed the alternating circle calculation in 2249 §5.2 gives seven distinct low lengths through $L=\sqrt{1-cp}$ there. For the additional neighbor, the length to the other mate has square $1-4Dm\sin((x-y)/2)\sin(y/2)$, strictly between $L^2$ and one by the last comparison there. In our applications with $i=1$ both $y$ pivots have minimum neighbors; these are distinct by the shared-mate test in §2. At least one is supported, necessarily at just one mate since neither pivot is selected.

We now show it suffices to consider **all four hinges marked** with $j\ge3$. Here a hinge is a consecutive pair of turns. By (1), $2\le j\le5$ and $k_A\le j-2$.

* If $j=2$, all hinges are marked and $i=1$. The turns alternate because $F$ is symmetric and strictly increasing in either argument. The three unselected turns must be smaller than $x$, so the list is $(y,x,y,x,y)$. Apply test 2 to the last four turns.
* If $j=3$ and $k_A=1$, then $i=1$. Both unselected turns are smaller than $x$. Since some such turn touches an $x$, $F(x,x)>p$, hence there is at most one consecutive $xx$. With none, the list is $(x,y,x,z,x)$, whose hinges occur in equal pairs, impossible for one missing mark. Thus there is exactly one $xx$, and all other hinges are marked. The two smaller turns cannot be adjacent: they would be between two $x$'s, hence equal to one another by the outer marks, contradicting strict increase at their common hinge. They are therefore equal by their marks against $x$. Up to reversal the lists are $(x,y,x,x,y)$ and $(y,x,y,x,x)$, each excluded by test 1.
* If $j=4$, there is a single unselected turn $y$. If terminal, three $xx$ hinges force $F(x,x)=p$ as $k_A\le2$. Then $y\ge x$. Strict inequality forces $k_A=1$ but need not force $i=1$. In this terminal case the four consecutive selected $x$ turns themselves already give the contradiction of 2249 §5.2, equal-turn case, in their six-site window: there are adjacent projections and both parity projections at pivots 2 and 4, with all three window hinges marked. If $y$ is internal, two hinges have each type $xx,xy$, so at least one type is marked. A larger $y$ would give $k_A=2$, hence $i=1$, contrary to §2. A smaller $y$ forces $F(x,y)=p$, and a window $(x,y,x,x)$ exists up to reversal whichever internal index is missing. Apply test 1. Equality of the turns leaves all hinges marked.
* If $j=5$, identical hinges cannot all be unmarked as $k_A\le3$.

## 4. Alternation and the extra chord

All four marks force an alternating list
$$
                          (x,y,x,y,x)                       \tag{2}
$$
since $j\ge3$ selected turns have the common value $x$. Here either the turns are all equal, or exactly the three pivots $2,4,6$ are selected. We allow $y>x$. Put
$$
 t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\qquad
 a_0=2D\sin(x/2),\qquad b_0=2D\sin(y/2),\qquad
 c=1-2ms/b_0,\quad Q(z)=\sqrt{m^2+cz^2},\quad W=2b_0 r .
$$
In this paragraph $a_0,b_0$ are chords, not site counts. From the marked alternating path,
$$
       p=2a_0b_0r,\qquad 2a_0r=P_1P_5<1,\qquad W=P_2P_6<1.
$$
The middle and last equalities follow by summing the paired equal-turn step vectors. As $4t+x<\pi$, $r>.70$. In either order of $a_0,b_0$ we have
$$
    s\le(a_0+b_0)/(2D)<\frac{1/(2r)+p}{2\sqrt{1+p}} .
$$
Indeed the larger chord is below $1/(2r)$ and their product is $p/(2r)$; their sum increases with the larger at fixed product. Thus the scalar bounds of 2249 §5 through $Q(z)<z$ still hold without $y\le x$: the right side increases with $p<1/3$, giving successively $s<.455$, $r>.89$, $s<.39$, $r>.92$. In particular $a_0<.544$ and
$$
 \frac{m}{b_0}=\frac{2a_0r}{D\cos(x/2)+\sqrt{1-a_0^2/4}}<.53,
 \quad c>.58,\quad c b_0>m,\quad m<2b_0s .
$$
The last inequality uses $a_0r=2D\cos(x/2)s-b_0$ and $ms<b_0$. Consequently $Q(z)<z$ for $z\ge b_0$, and $2rc>1$ gives the ordered list
$$
               m<c b_0<Q(b_0)<b_0<cW<Q(W)<W<1 .           \tag{3}
$$

The even sites lie on a circle of radius $b_0/(2s)$ with steps of angle $2t$ about its center $O$, and the odd sites are equidistant from $O$. Each selected even pivot projects to $X_l$ by the same dilation of factor $c$ about $O$. These are the circle formulas of 2249 §5.2: the diameter vectors advance by $2t$ every two steps, so the bisector through $P_6$ of $P_5P_7$ is the next rotation of the bisector through $P_4$ of $P_3P_5$, with the same inward orientation. Nothing in these identities requires $x\ge y$.

If $2,4,6$ are all selected, every entry of (3) occurs: after $m$ the pairs are
$$
       X_2X_4,\ X_2P_4,\ P_2P_4,\ X_2X_6,\ X_2P_6,\ P_2P_6 .
$$
For $x\ge y$, $W^2\le2pr<.60$, whereas $X_2P_5^2=1-cp>.70$ is still strictly below one. The identity follows by subtracting $X_2P_3^2=1$ and using the odd radii. This supplies an eighth low length.

For $x<y$, $m<p<a_0<b_0$ since $W<1$ and $p=a_0W$. The chord $a_0$ must equal $Q(b_0)$ or $c b_0$ in (3). In the former case
$$
        (2ra_0)^2-Q(W)^2=(4r^2-1)m^2>0 ,
$$
putting $2ra_0$ strictly between $Q(W)$ and $W$. In the latter case $s<b_0/D$ by $t<y$, so $c>1-2m/D>.68$. Since $a_0^2=cp/(2r)<.164$ and $m<p/\sqrt{4-a_0^2}$,
$$
       (a_0/m)^2>\frac{(4-a_0^2)c}{2rp}>
                      \frac{3.83\cdot.68}{.60}>4 .
$$
But $a_0=c b_0$ would be the second shortest length, contrary to the gap bound above the rich minimum.

It remains to allow $x=y$ without all of $2,4,6$ selected. The sites are then on one circle of radius $D/(2\cos(x/2))$, with each selected projection at dilation $c$ by 2249 §5.2. Among at least three selected indices in $2,\ldots,6$, some two are adjacent (the only independent triple would be $2,4,6$), and some two have the same parity. The adjacent pair of projections gives $cD$. The same-parity pair of projections supplies either $cb_0$ or $cW$, according to index difference two or four. All of $Q(b_0),Q(W),L=\sqrt{1-cp}$ occur: there is a selected index other than 4, from which path differences two, four and three are available among $1,\ldots,7$, giving these mixed lengths. For the last use the unit hinge and a diameter at that pivot. Thus we have six entries of (3) (omitting at most one of $cb_0,cW$), and
$$
       W<cD<L<1,
$$
since $W^2\le2pr<.60$, $cD=(1-m^2)/D>\sqrt{2/3}$ and $L^2-c^2D^2=(1+c)(1-cD^2)=(1+c)m^2$. These are again eight different low lengths. This exhausts (2) and proves the theorem. $\square$

All finite inputs above are cited only in their displayed scopes. The proof is not an exclusion of the remaining nineteen-point diameter trees or a proof of the unrestricted conjecture.

## Diagnostic

The optional [checker](verify.py) rechecks the scalar margins and independently tabulates the weak orders of all five turn values, the selected and marked masks, and $i$. It allows any selection among equal turns, imposes only necessary consequences of (1), the $i=1$ match requirement and coordinatewise strict increase of $F$ on sorted pairs, and checks that each record reaches one of the stated word tests. This diagnostic is not needed for the analytic case split. Run with assertions enabled:

    python3 -B verify.py | diff -u replay.txt -
