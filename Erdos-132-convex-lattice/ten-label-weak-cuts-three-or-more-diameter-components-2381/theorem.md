# Ten distances with cuts: three or more diameter components

Let $S$ consist of $n\ge21$ distinct planar sites. Normalize the two largest distinct distances to $D>1$ and one. A **cut** is a unit pair of diameter isolates; call lengths below one low. Let $h$ count the diameter components with at least one edge, and let $m$ be the shortest distance. Write $\mu(D)$ for the number of unordered diameter pairs.

**Theorem.** Suppose $h\ge3$, a cut exists, and
$$
            m\ge w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
If the total number of distances is at most ten, there are two distinct realized distances each on at most $n$ unordered pairs. One can impose, instead of the label cap,
$$
                      \binom n2-\mu(D)<10(n+1)
$$
as a sufficient condition on the number of nondiameter pairs. In particular at $n=21,22$ no palette condition is needed.

The new step is a local obstruction at a doubly selected, unmarked jump. It completes the single-edge runs left by [2371](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-weak-cuts-single-edge-runs-and-unmarked-jumps-2371/theorem.md). We make no claim for two components, absence of cuts, or a smaller minimum.

## 1. The eight-site obstruction

Consider the common palette
$$
     0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,\qquad
                      \lambda_{j+1}\le2\lambda_j \quad(1\le j\le8).       \tag{1}
$$
Unused ranks are permitted. Write $p=D^2-1$.

**Local lemma.** Among $n\ge21$ sites with lengths in (1) including $D$, for $0<p\le.102$ and $m\ge w$, the following pattern is impossible. Eight distinct sites $W,N,R,S,X,Y,Z,T$ satisfy
$$
             WR=NS=D,\qquad WX=NX=RY=SY=RZ=WT=ZT=1,                     \tag{2}
$$
all nineteen other pairs among them low. Require $W,N,R,S$ in strict convex order, up to reflection, and $Z$ on the side of $WR$ opposite $N$. No restriction on auxiliary contacts is needed beyond the palette and minimum separation.

We use the local hypotheses only until §4.

### Orientation and exchange of rows

By reflection put $W,N,R,S$ in counterclockwise order. Then $W,R,Z$ is positively oriented. In fact the signs on the other side of $WR$ follow from (2), even though we do not require $Z,T$ to be hull sites. Put $z=WZ$, $d=p/z$ (a local quotient, not a distance rank) and
$$
                         F(t)=\sqrt{1-t^2/4}.
$$
Using the oriented unit vector $e$ from $W$ to $Z$ and its positive quarter-turn $Je$ as basis, with origin $W$, we have
$$
              R=((z+d)/2,-F(z-d)),\qquad T=(z/2,-F(z)).
$$
The first coordinates follow by subtracting squared distances. For $T$ the opposite sign would give
$$
                RT^2=2-z^2/2+zd/2+2F(z)F(z-d)>1 .
$$
Moreover $W,R,T$ is negatively oriented, since
$$
              (z+d)^2 F(z)^2-z^2 F(z-d)^2=d(2z+d-z^3)>0 .
$$
These facts also apply with the signs reversed by reflection. In particular if instead we know $T$ is strictly on the same side of $WR$ as $N$, then $Z$ is on the opposite side: apply this calculation with $W,R$ exchanged and $Z,T$ exchanged. We can make the simultaneous exchanges $W\leftrightarrow R,\ N\leftrightarrow S,\ X\leftrightarrow Y,\ Z\leftrightarrow T$ freely; the first four still have positive cyclic order, and $W,R,Z$ still have positive orientation.

## 2. Coordinates and boxes

Put $x=WN$, $y=RS$ and
$$
                 a=(D^2-NR^2)/x,\qquad b=(D^2-WS^2)/x .
$$
Both are strictly above $p/x$. Exchange rows so $a\ge b$, since after exchange the ordered pair becomes $(bx/y,ax/y)$. Use the parameters
$$
       \ell=(a+b)/2,\quad k=(a-b)/(a+b),\quad t=p/(xb);
       \qquad a=\ell(1+k),\ b=\ell(1-k),\ p=txb .
$$
Here $0\le k<1$ and $0<t<1$. Orient the $x$-axis along $WN$, still with origin $W$. Then
$$
 \begin{aligned}
      N&=(x,0), &R&=(u,H), &S&=(x-v,K),\\
      u&=(x+a)/2, & H&=\sqrt{D^2-u^2},\\
      v&=(x+b)/2, & K&=\sqrt{D^2-v^2}.
 \end{aligned}
$$
The heights are positive by convex order. Rationalizing $K-H$ gives
$$
       \omega=\frac{k(x+\ell)}{H+K},\qquad
       S-R=\ell(-1,\omega),\qquad L=\sqrt{1+\omega^2},\qquad y=\ell L .
$$
Hence $0<\ell\le1$ and $D^2<2$. With $f=F(x)$ and $g=F(y)$ the two unit junctions are
$$
           X=(x/2,f),\qquad Y=((x+\ell k)/2-\omega g/L,(H+K)/2-g/L).
$$
Each lies toward the opposite actives: for $X$, the distance of $R$ to the midpoint of $WN$ is at least $D-x/2>x/2$, so the other sign gives $RX^2> x^2/4+f^2=1$. Use $W$ opposite $RS$ for $Y$.

One can clip $H+K$ to $[1/2,3]$. Indeed if $\ell\le1/2$, then $v\le3/4$ gives $K>1/2$. Otherwise, using $XY<1$ in the vertical coordinate and $g/L=g\ell/y$ gives
$$
                 H+K>2(f+g/L-1)>2(3\sqrt3/4-1)>1/2 .
$$

The nine base low squares are
$$
        x^2,\ y^2,\ 1-x(a-tb),\ 1-xb(1-t),\
               RX^2,\ SX^2,\ WY^2,\ NY^2,\ XY^2 .
$$
The exchanged parameters are exactly
$$
       r_0=bx/y=(1-k)x/L,\qquad r_1=ax/y=(1+k)x/L .
$$
Write $C=S-R$, $E_2=C/y$ and
$$
       h_j=\sqrt{D^2-(y+r_j)^2/4}\quad(j=0,1),\qquad
       \Delta(c,r,h)=\frac{r(2c+r)/4-p}{F(c)+h}.
$$
For $h^2=D^2-(c+r)^2/4$ this last expression equals $F(c)-h$. Thus
$$
 \begin{aligned}
      U=X-R&=(-a/2,\Delta(x,a,H)),\\
          Y&=-(r_0/2)E_2+\Delta(y,r_0,h_0)JE_2 .
 \end{aligned}
$$
The second equality is the first one applied after exchange. Evaluate $RX^2,SX^2,WY^2,NY^2$ by $r^2/4+\Delta(c,r,h)^2$ on tuples $(x,a,H),(x,b,K),(y,r_0,h_0),(y,r_1,h_1)$ respectively. Use $XY^2=1-p-2U\cdot Y$ by $WX=RY=1$.

At the fifth parameter $z$ the previous coordinates in the $e,Je$ frame give, in the $WN$ frame,
$$
 \begin{aligned}
 e&=\big((z+d)R/2+F(z-d)JR\big)/D^2,\qquad Z=ze,\\
 A&=\frac{d-2z}{4(F(z)+F(z-d))},\qquad E=T-R=d(-e/2-AJe).
 \end{aligned}
$$
Here $F(z-d)-F(z)=-d A$. Thus $RT^2=d^2(1/4+A^2)$ and $0<d<2$. Add $z^2, RT^2$ and the eight squared distances from $Z,T$ to $N,S,X,Y$. To limit cancellation, besides the direct differences $Z-N,C-E,U-E,Y-Z$ for $ZN,ST,XT,YZ$, use
$$
 \begin{aligned}
       TN^2&=1-p-2E\cdot N-x(a-tb),& SZ^2&=1-p-2C\cdot Z-xb(1-t),\\
       XZ^2&=1-p-2U\cdot Z, & YT^2&=1-p-2E\cdot Y .
 \end{aligned}
$$
These follow by expanding with $WT=RZ=WX=RY=1$ and the slots for $NR^2,WS^2$.

## 3. Two exhaustive charts

[verify.cpp](verify.cpp) uses closed boxes and one common search in $z$. For the first chart start from $[1/256,1]\times[0,1]^3$ in $x,\ell,k,t$. The first lower endpoint follows from (1). Bisect in all four parameters, but leave the child with **all four upper halves** for the second chart. Continue the remaining children through depth fourteen, counting the initial split.

In the omitted child, $x,\ell,k,t$ are all at least $1/2$, so $b\le1/2$, $a\ge 3b$ and $u\ge5/8$. Consequently $0<H<1$ since $D^2\le1.102$. To avoid cancelling close quantities at small heights, use $H$ itself in the second chart. Start from
$$
       (x,H,b,t)\in[1/2,1]\times[0,1]\times[0,1/2]\times[1/2,1] .
$$
Recover $p=txb$, $u=\sqrt{D^2-H^2}$, $a=2u-x$ and $\ell=(a+b)/2$. Retain $u\in[5/8,2]$, $a\ge3b$, $\ell\in[1/2,1]$. Now evaluate $C=(-\ell,K-H)$, $y=|C|$, $r_0=bx/y,r_1=ax/y$ directly. The two heights $h_0,h_1$ from $RS$ have a second evaluation by determinants,
$$
       h_0=(\ell H+(K-H)u)/y,\qquad
       h_1=(\ell H+(K-H)(u-x))/y ,
$$
using the points $W,N$ in that order. Intersect both evaluations. Subdivide unresolved boxes in all four variables through depth ten. Both charts keep $y\in[1/256,1]$ and $p\le.102$.

### Rank tests

All nineteen low slots are squared lengths. Clip them to $[\max(1/65536,\underline{w^2}),1]$ where the underline denotes a lower enclosure on that box. Empty intersections reject. Use the following tests, adapting the rank and capacity methods of [2341](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md) and [2359](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md).

* Sort the intervals by upper endpoint. For each not reached by the last stab $q$, append a stab at the current upper endpoint $s$ if it is the first, otherwise at $\min(4q,s)$, repeating until reached. Reject if this takes more than eight stabs or if after $j$ stabs the last satisfies $4^{9-j}q<1$. Indeed each $j$-th stab dominates $\lambda_j^2$ by induction: whenever a new stab is needed, all earlier true ranks would miss the current interval below, so the next true rank is at most $s$ and, after the first, at most four times the previous stab. This also proves the final comparison with one.
* From the sorted intervals greedily take disjoint intervals with strict gaps. More than eight is impossible; fewer than eight gives no additional test. With exactly eight we have enclosures for all low squared ranks; append one and $D^2$. For each additional site try all $10^2$ ordered choices of the ranks of its squared distances $l,r$ to $W,R$ and both signs in
$$
             \xi=(l-r+D^2)/(2D),\qquad
             P=\xi R/D \ \pm\sqrt{l-\xi^2}\, JR/D .
$$
Discard a strictly negative upper bound for the radicand. Require the six remaining squared contacts to meet one of the ten rank enclosures each. Fewer than thirteen surviving choices rejects. Indeed each fixed pair and sign gives at most one true site, even counting tangency twice, and at least thirteen sites remain.

Apply stabbing to the nine base slots throughout. From depth four on, for each primary box passing this test start $z$ in $[1/256,1]$. At each local node apply the extra ten slots and repeat stabbing on the combined list. Bisect surviving $z$ intervals to the same depth as the current primary box. There apply the two-circle capacity test when that depth is at least six. A possible $z$ interval retains the primary box, so the local search may stop on its first survival. Reject a primary box by extension only if the local search discharges the entire $z$ interval.

The endpoint scale is $2^{-34}$. Addition and subtraction are exact, with magnitudes guarded below $2^{61}$ integer units. Products use four exact signed 128-bit endpoint products and outward shifts; positive reciprocals use integer division with one extra upper unit. Square-root seeds are corrected by integer squares, with one upper unit added. Clipping lower bounds on squares or roots at zero is safe on real configurations. Denominators are bounded away from zero by the displayed domains and $F(x),F(y),F(z)\ge\sqrt3/2$. All initial widths have at least 26 binary factors in endpoint units; all children share bisection endpoints. Run with assertions:

    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify | diff -u replay.txt -

Both [replay](replay.txt) rows have zero open boxes, proving the local lemma.

## 4. Passage from the original set

Suppose the two rare distances do not exist. By [1960](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 the cut implies the diameter graph is a forest, so the diameter is rare. Every other distance occurs at least $n+1$ times. The stated pair-budget hypothesis therefore implies at most ten distances; at orders 21 and 22 the bound follows already from $\mu(D)\ge3$, since $210-3<220$ and $231-3<230$.

Let $f$ denote the number of single-edge components. For $f=0$ use [2356](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md), and for $f=1$ use [2367](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-weak-cuts-one-edge-and-multiedge-trees-2367/theorem.md) since there are at least two multiedge trees. For $f\ge2$, by [2371](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-weak-cuts-single-edge-runs-and-unmarked-jumps-2371/theorem.md) the original set satisfies (1) after padding, $h\ge4$, $p<.102$, and has a vacant jump of type $B_2$ between two single-edge components. At one of these edges the other face has type $F_1,C^+$ or $V$. We recall the exact contacts to justify applying the local lemma, not just the name of a facing jump.

Read that central edge as $(W,R)$ and the other single edge as $(N,S)$ in the lifted order of [1960](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), reversing the reading if necessary. By reflection make $W,N,R,S$ positive. Both ordinary sides $WN,RS$ and both crossed legs $WS,NR$ are low. The two selections $X,Y$ respectively have exactly the unit supports $W,N$ and $R,S$ and **all other contacts low**, as in [2371](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/ten-label-weak-cuts-single-edge-runs-and-unmarked-jumps-2371/theorem.md) §1. We need $Z,T$ from the other jump at $(W,R)$:

* For $C^+$ take the nearest actual cut pair of this preceding jump in the two rows, in that order. This is a last-last pair by the order of the cut cells. Both facing arms are present, giving $RZ=WT=ZT=1$. Its other contacts to the four actives are low by the arm rule of [1960](https://github.com/blakestone-x/math/blob/4d37ec7cf03cf41062cce2240c67f6d1f985e8b3/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md): any far arms go to the preceding component, distinct from that of $N,S$. In the strict hull $W,N,T,R,S,Z$ are positively ordered, so $Z$ is opposite $N$ across $WR$.
* For $F_1$ or $V$ take the preceding actual diameter $(U,V')$. The order $W,N,V',R,S,U$ is positive on the strict hull. The sides $WU,RV'$ are low, and the preceding component is nonadjacent to that of $N,S$ since $h\ge4$. Thus the latter pair has only low contacts with $U,V'$ by the active mark rule. Exactly one side is selected; the crossed leg to the selected side's **remote** endpoint is marked, by fullness for $F_1$ and by the facing definition for $V$. If the selected side is $WU$, take $Z=U$ and $T$ its selection, so $RZ=WT=ZT=1$, with $Z$ opposite $N$ across $WR$. If the selected side is $RV'$, take $T=V'$ and $Z$ the selection, giving the same units. Now $T$ lies on the side of $N$ across $WR$, which forces $Z$ opposite by §1. In both cases the selection has no further high contacts. This is only a substitution of measured sites, not an additional cut.

These are distinct sites: the earlier selections have different support pairs, and noncut selections are neither cut endpoints nor active. The remaining $n-8\ge13$ sites need no further verification of contact types. Thus (2) and all nineteen low contacts hold, contradicting the local lemma. $\square$
