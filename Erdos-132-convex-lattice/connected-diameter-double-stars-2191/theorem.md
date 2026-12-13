# A connected diameter double star at every order

Let $S$ be a set of $n\ge5$ distinct planar sites. Suppose the **whole** diameter graph apart from isolated vertices consists of one double star: the edge $QT$, a nonempty list of pendant neighbors at $Q$, and a nonempty list at $T$. No restriction is placed on the isolates.

**Theorem.** At least two distinct distances occur on at most $n$ unordered pairs each. For $n\ge19$, if the second-largest distance occurs more than $n$ times, the third-largest occurs at most $n$ times, and **at most $n-1$ times if there are at least five diameter endpoints**.

The four-endpoint case is [1994](https://github.com/blakestone-x/math/blob/f010c0da4a9ba8e4e69f534fce03e923b6728673/Erdos-132-convex-lattice/diameter-path-four-endpoints-1994/theorem.md). We treat genuine branching. The [double-star pruning lemma](../pruning-diameter-double-stars-2164/theorem.md) assumes at least two nontrivial components and is not used. In particular, we must allow two mates of one pivot to be at the second distance.

## 1. Two fans

Scale the largest two distinct distances to $D>1$ and one. Write $\mu$ for unordered multiplicity and pair names for lengths. There are $4+k$ active sites (diameter endpoints), $k\ge1$, and $3+k$ diameters, so assume $\mu(1)>n$. Take $Q=(0,0)$ and $T=(D,0)$. All pendants lie on the same side of $QT$: any two at opposite pivots have crossing diameter edges. Indeed diameter endpoints are strictly exposed by the disk at a mate, and disjoint diameters cross by the strict diagonal-sum inequality. Write the two pendant lists as
$$
 P(u)=D(\cos u,\sin u),\qquad R(v)=D(1-\cos v,\sin v),
$$
after reflection as needed. All angles lie in $(0,2A]$, $A=\arcsin(1/(2D))<\pi/6$, since $TP(u),QR(v)\le1$. Let $P=P(\alpha)$ and $R=R(\beta)$ be the maximal-angle pendants. Call $P,Q,T,R$ the **core**. The other $k$ active sites are called inner leaves.

Within each group of mates of one pivot only the extreme chord $PT$ or $RQ$ can be unit. All shorter chords are strictly subunit, so the third distinct distance $d$ exists. Between the two pendant lists
$$
 D^2-P(u)R(v)^2=F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2)\ge p=D^2-1.
$$
This increases strictly in either angle, since $\cos(u+v/2),\cos(v+u/2)>0$. Only the minimum-angle pair can be unit. Also $p<2$ from the two sine bounds, hence $D<\sqrt3$.

Write $F_0$ for the isolates. No inner leaf has a unit partner in $F_0$. Indeed the leaf lies on the open short arc of diameter mates between the two extreme mates. All other site rays at the pivot lie in the same open semicircle about a diameter ray by the diameter disk. Thus distance to any isolate on that arc is strictly below the larger endpoint distance, at most one.

### A fan junction

Use coordinates $P=(-x/2,0),T=(x/2,0),Q=(0,H)$ where $x=PT$,
$$
 H=\sqrt{D^2-x^2/4},\quad a=\sqrt{1-x^2/4},\quad J=(0,a),\quad w=QJ=H-a=p/(H+a).
$$
The point $J$ is in the intersection $K$ of the four unit disks at the core, tight just at $P,T$. Indeed $w<1$ by $D<\sqrt3$, $a\ge\sqrt3/2$. For $R=(r,s)$, $TR=D$ and $PR\le1$ give $2xr\le-p$, hence
$$
 s^2=H^2+xr-r^2\le H^2-p/2-p^2/(4x^2)<(H+a)^2/4
$$
since $H+a>x$. Thus $RJ<RQ\le1$. The other unit intersection for $P,T$ has distance $H+a>1$ from $Q$. Use $J'$ for the reflected construction for $R,Q$.

For an inner leaf $L=(l,v)$ of $Q$ one has $|l|<x/2$, $v<0$. Every $Z=(z,y)$ in the unit lens at $P,T$ has $z^2+y^2\le a^2-x|z|$, and hence
$$
 ZL^2-JL^2\le-x|z|-2lz-2v(y-a)\le0,
$$
with equality only at $J$. Moreover
$$
 JL^2-\max(PL^2,TL^2)=1-x^2/2-x|l|-2av>1-x^2\ge0.
$$
Every other same-fan mate lies between $P,T$ on that short arc and is no farther from $L$ than their farther endpoint. Consequently if $J$ is selected in $F_0$, then $JL\le d$, the leaf has **at most one** isolate partner at $d$, and no same-fan partner at $d$.

## 2. No unit pair among isolates

Write $i$ for the number of isolates without a unit partner, $j$ for the sum of $(\text{unit degree}-1)$ over the other isolates, and $e$ for the active unit count. Since only the core supports isolates, the disk count of [1937, §1](https://github.com/blakestone-x/math/blob/f010c0da4a9ba8e4e69f534fce03e923b6728673/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/theorem.md) on those four centers gives $j\le4$. Richness requires
$$
                  e+j\ge5+k+i,\qquad e\le3,
$$
so $k+i\le2$.

For $k=1,i=0$, at most $6-e$ active pairs have length $d$. At most ten meet both classes, by the two-supported-target bound of 1937 §1 at each active pin. Inside $F_0$ at most $8-j$ pairs have length $d$: by 1937 §2 the endpoints must be extreme on their unit support circles, of which only four occur; take their union and use the planar diameter bound, since all isolate pairs have length at most $d$. This totals at most $24-e-j\le18$.

Otherwise $k+i=2$, $e=3$ and $j=4$. Both $J,J'$ are selected: if either were absent, adjoining it to the isolate list in $K$ would violate the four-center disk count. Also at most four $d$-pairs occur within $F_0$ by the saturated case of 1937 §2 on the core: all multiple contacts of $K$ are selected, and any diameter of $K$ has both endpoints among them. The four core pins cost at most eight pairs to unit-supported isolates and $4i$ to the others. The inner leaves cost at most $k$ pairs to all isolates by the lens inequality. Among active sites, $PT,RQ$ are unit and there are no same-fan $d$-pairs. In the matrix of pendant-to-pendant distances the upper left entry is unit (order both lists by increasing angle). By strict decrease along rows and columns only its immediate right and lower neighbors can equal $d$, at most $k$ entries. Thus
$$
                     \mu(d)\le4+8+4i+2k\le18 .
$$

## 3. A unit cut

Suppose some isolates form a unit pair, called a cut. In the [cut ledger, 1960](https://github.com/blakestone-x/math/blob/f010c0da4a9ba8e4e69f534fce03e923b6728673/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), $s=b=q=1$, $u=k$: the diameter cells run along one row and then one column, all steps except the first on each leg repeating the same step. Write $g$ for the number of cut components on their endpoints, $i$ for unsupported isolates, $j$ for double-supported isolates outside the cuts and $f$ for the sum of unused active and outer slots. The ledger gives
$$
          1\le\mu(1)-n=j+1-g-i-k-f,\qquad j\le2 .
$$
Thus $k=g=1$, $i=f=0$, $j=2$. All four outer marks and the sole active corner are unit. By swapping pivots take the inner leaf to be $L=P(\tau)$ with $0<\tau<\alpha$. The active corner is $LR$, since $PT,RQ$ cannot cross the cut, which separates the two color classes of the active tree. The two double supports must be the pairs $P,T$ and $Q,R$: both support edges must cross a fixed cut, and no isolate has a unit edge to $L$. Thus $J,J'$ are selected. Deleting $L$ loses exactly one unit pair and at most one $d$-pair by §1.

### The unused far corner cannot be spent at the third distance

We prove $PR<LJ\le d$. Write $S_0=(\tau+\beta)/2$ and $B=\arcsin(D/2)$. Since $LR=1$,
$$
 p=F(\tau,\beta),\qquad S_0\le(A+B)/2 .
$$
For the inequality, $B>A$ settles $S_0\le A$. Otherwise at fixed sum $2S_0$ the product of the two half-angle sines is minimized at an extreme split $(2A,2S_0-2A)$ by the cosine difference identity. Thus
$$
 p\ge F(2A,2S_0-2A)=2D(\sin(2S_0-A)-\sin A).
$$
As $0<2S_0-A\le3A<\pi/2$ this gives $2S_0-A\le B$.

Set $H_0=\sqrt{D^2-1/4}$ and $a_0=\sqrt3/2$. We have
$$
 H_0-\frac1{H_0+a_0}>
 \frac14\left(\frac1{2H_0}+\frac D{\sqrt{4-D^2}}\right)
 =\frac{\tan A+\tan B}4\ge\frac{\tan S_0}2 .
$$
Indeed at $D=1$ the first two expressions agree. The derivative of the first exceeds one; that of the second is below $(4-D^2)^{-3/2}<1$ on $1<D<\sqrt3$. The last comparison uses increasing convexity. Consequently
$$
 \frac{\cos(S_0+\alpha/2)}{\cos S_0}
 \ge\frac{H_0-\frac12\tan S_0}{D}>
 \frac1{D(H_0+a_0)}\ge\frac{4D\sin^2(\tau/2)}{H+a}.
$$
Now $QJ$ bisects the angle $TQP$ and $PJ=1$. Direct subtraction gives
$$
 \begin{aligned}
 1-LJ^2&=4Dw\sin(\tau/2)\sin((\alpha-\tau)/2),\\
 1-PR^2&=F(\alpha,\beta)-F(\tau,\beta)\\
 &=8D^2\sin(\beta/2)\cos(S_0+\alpha/2)\sin((\alpha-\tau)/2).
 \end{aligned}
$$
Using $w=F(\tau,\beta)/(H+a)$ in the first line, the strict cosine comparison gives $1-LJ^2<1-PR^2$ as claimed.

### Transfer to the bare path, including the boundary order

Take $n\ge19$ and write $n'=n-1$ for the order after deleting $L$. If $d$ disappears then $\mu(d)\le1$. Otherwise $D,1,d$ remain the first three distinct distances and the second is still rich. The retained path has the same isolates and cut lists; no unit link to an isolate was deleted. In particular all four outer slots stay filled (the active gaps containing cuts are $PR$ and $QT$ in the retained path; the inner leaf was on the $PT$ side of the core). In [1994, §§1–6](https://github.com/blakestone-x/math/blob/f010c0da4a9ba8e4e69f534fce03e923b6728673/Erdos-132-convex-lattice/diameter-path-four-endpoints-1994/theorem.md) notation we now have $g=1$, $i=0$, $j=2$, $k_A=1$, $k_C=0$ and $m=0$.

We use the **counts** of §6, not an extension of the stated theorem to arbitrary eighteen-site sets. If both cut lists have size at least two, let $c$ be their total size and $S_1$ the number of single-supported isolates outside them. The turns and end charges cost at most $c-1$; the only missing mark $PR$ contributes **zero** by the preceding comparison. The four arc rows including junctions cost at most $4+S_1+j$ by (10); nothing remains among singles and junctions. Thus the retained count is at most
$$
                   c-1+4+S_1+j=n'-1 .
$$
If one list is a singleton, the last paragraph of §6 with $i=0$ gives at most $16\le n'-1$. These estimates use only the cut branch of §§1–4 and 6: the numerical threshold $19$ in the final cut estimates there is needed only for $i=1$; the no-cut estimate there is not invoked. Restoring $L$ adds at most one $d$-pair, giving $\mu(d)\le n-1$.

## 4. Smaller orders

We use the classification inputs, including the preprint classification, exactly as specified in the [1937 finite bridge](https://github.com/blakestone-x/math/blob/f010c0da4a9ba8e4e69f534fce03e923b6728673/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md), without independently revalidating them. The adaptation to more endpoints is as follows. The argument through order sixteen uses only that at least two pairs are diameters: if there were no other rare distance, the total number of distinct distances would be at most $1+\lfloor(n-3)/2\rfloor$, and the listed classifications and spectra exclude this. At orders seventeen and eighteen delete **both pivots** $Q,T$ instead of deleting two of four endpoints. No diameter remains; the residual $n-2$ sites determine at most seven distances, hence exactly seven by the cited classifications. They exhaust the original nondiameter lengths, so the lattice circle-count and regular-fifteen extension exclusions in the bridge apply unchanged, with exactly two sites to restore.

This is a connected double-star theorem, not an unrestricted forest result or a resolution of the full planar conjecture. No claim of priority, formal verification or external peer review is made.
