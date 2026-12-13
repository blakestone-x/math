# Eleven distances with cuts: three or more diameter components

Let $n\ge23$ distinct planar sites have largest two distances $D>1$ and one after scaling. Write $m$ for the least distance between distinct sites. A **cut** is a unit pair both of whose endpoints are isolates in the diameter graph. A distance is rare if it occurs on at most $n$ unordered pairs.

**Theorem.** Suppose there is a cut, the diameter graph has at least three components containing an edge, and
$$
                  m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
If there are at most eleven distinct distances, two distinct distances are rare. The same conclusion holds in place of the distance cap if
$$
                  \binom n2-\mu(D)<11(n+1),
$$
where $\mu(D)$ counts diameter pairs. In particular no distance cap is required at $n=23,24$.

The new step is an obstruction at the unmarked jump of [2417][m2417]. The four short sides need only be among the first four actual lengths; their order, ties and the positions of the auxiliary sites are unrestricted except as stated below. This is a result on the indicated weak-gap branch with cuts, not on two components, the no-cut case, or a general resolution of Erdős #132.

## 1. The eight-site lemma

Let $p=D^2-1$. For this lemma suppose $0<p\le.069$ and the set uses exactly these eleven distances:
$$
\begin{gathered}
 m=\lambda_1<\cdots<\lambda_9<\lambda_{10}=1<\lambda_{11}=D,
 \qquad m\ge w,\qquad \lambda_9^2>1-p,\\
 \lambda_2^2\le3.733\,\lambda_1^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2\quad(2\le j\le9).
\end{gathered}                                                      \tag{1}
$$
Call a pair low if its length is less than one.

**Lemma.** Among $n\ge23$ such sites the following pattern is impossible. Eight distinct sites $W,N,R,S,X,Y,Z,T$ have
$$
         WR=NS=D,\qquad WX=NX=RY=SY=RZ=WT=ZT=1                         \tag{2}
$$
and all nineteen other pairs among them low. In addition,
$$
                       \max(WN,RS,WZ,RT)\le\lambda_4.                 \tag{3}
$$
The sites $W,N,R,S$ are in strict convex order up to reflection, and $Z$ is strictly across the line $WR$ from $N$. Each of the other $n-8$ sites is within unit distance of each of $W,R,N,S$ and low to both $X,Y$. No further upper-rank restriction to $Z,T$ is imposed.

The chart below derives from [2381 §§1–2][m2381], with the larger actual palette in (1). We use one chart including the high-parameter corner. All lengths in the proof are unsigned; differences of position vectors denote vectors.

## 2. The signed chart

Reflect so $W,N,R,S$ are positively ordered. Put
$$
  F(s)=\sqrt{1-s^2/4},\qquad x=WN,\quad y=RS,\quad z=WZ,\quad d=p/z.
$$
Write $J$ for positive quarter-turn. Then $W,R,Z$ is positive. In the frame with origin $W$ and orthonormal basis $e,Je$ where $e$ points to $Z$, (2) gives
$$
        R=((z+d)/2,-F(z-d)),\qquad T=(z/2,-F(z)).
$$
Here $0<d\le p/w=w+\sqrt3<2$. The first coordinates follow by subtracting squares. The other sign for $T$ would give
$$
        RT^2=2-z^2/2+zd/2+2F(z)F(z-d)>1.
$$
In particular $W,R,T$ is negative, since
$$
        (z+d)^2F(z)^2-z^2F(z-d)^2=d(2z+d-z^3)>0.
$$
Conversely if this last orientation is known, use the same calculation starting at $R$ with $T$ in place of $Z$ to recover the orientation at $Z$. Thus all hypotheses survive simultaneous exchange
$$
        W\leftrightarrow R,\quad N\leftrightarrow S,\quad
        X\leftrightarrow Y,\quad Z\leftrightarrow T .
$$

Define
$$
 \begin{aligned}
 a&=(D^2-NR^2)/x,\qquad b=(D^2-WS^2)/x,\\
 \ell&=(a+b)/2,\qquad k=(a-b)/(a+b),\qquad t=p/(xb).
 \end{aligned}
$$
Both $a,b>p/x$. The exchange sends $(a,b)$ to $(bx/y,ax/y)$, so assume $a\ge b$, including equality. Then $0\le k<1$, $0<t<1$ and
$$
                 a=\ell(1+k),\quad b=\ell(1-k),\quad p=txb .
$$

Use coordinates $W=(0,0), N=(x,0)$. By projection and convex order,
$$
 \begin{aligned}
 u&=(x+a)/2,& H&=\sqrt{D^2-u^2},& R&=(u,H),\\
 v&=(x+b)/2,& K&=\sqrt{D^2-v^2},& S&=(x-v,K).
 \end{aligned}
$$
Rationalize $K-H=(u^2-v^2)/(H+K)$. Set
$$
 \omega=\frac{k(x+\ell)}{H+K},\qquad L=\sqrt{1+\omega^2},\qquad
 C=S-R=\ell(-1,\omega),\qquad y=\ell L,\qquad E=C/y .
$$
This gives $0<\ell\le y<1$. For $f=F(x), g=F(y)$ the unit junctions are
$$
 X=(x/2,f),\qquad Y=(R+S)/2+gJE .
$$
Indeed the distance of $R$ to the midpoint of $WN$ is at least $D-x/2>x/2$, so the negative sign for $X$ gives $RX^2>x^2/4+f^2=1$. Apply the same argument with $W$ opposite $RS$ to fix the sign at $Y$. Also $1/2<H+K<3$: if $\ell\le1/2$ then $v\le3/4$, so $K>1/2$. Otherwise the vertical component of $X-Y$ and $XY<1$ give
$$
     H+K>2(f+g/L-1)>2(3\sqrt3/4-1)>1/2
$$
since $1/L=\ell/y>1/2$. The upper bound follows from $D^2\le1.069$.

### The nineteen low squared contacts

For the exchange of rows write
$$
 r_0=bx/y=(1-k)x/L,\qquad r_1=ax/y=(1+k)x/L,\qquad
 h_j=\sqrt{D^2-(y+r_j)^2/4}\quad(j=0,1).
$$
Define
$$
 \Delta(c,r,h)=\frac{r(2c+r)/4-p}{F(c)+h},\qquad
 A(c,r,h)=r^2/4+\Delta(c,r,h)^2 .
$$
For $h^2=D^2-(c+r)^2/4$ we have $\Delta=F(c)-h$, including either sign. Consequently
$$
 U=X-R=(-a/2,\Delta(x,a,H)),\qquad
 Y=-(r_0/2)E+\Delta(y,r_0,h_0)JE .
$$
The second vector identity is the first applied after exchange. The initial nine squares are
$$
 \begin{array}{c|l}
 WN,\ RS & x^2,\ y^2\\
 NR,\ WS & 1-x(a-tb),\ 1-xb(1-t)\\
 RX,\ SX & A(x,a,H),\ A(x,b,K)\\
 WY,\ NY & A(y,r_0,h_0),\ A(y,r_1,h_1)\\
 XY & 1-p-2U\cdot Y .
 \end{array}                                                        \tag{4}
$$
The last uses $WX=RY=1$.

For the remaining ten use the frame at $WZ$ from the beginning of this section. In the current coordinates it gives
$$
 e=\frac{(z+d)R/2+F(z-d)JR}{D^2},\qquad Z=ze,\qquad
 B=\frac{d-2z}{4(F(z)+F(z-d))},\qquad V=T-R=d(-e/2-BJe),
$$
since $F(z-d)-F(z)=-dB$. Then
$$
 \begin{array}{c|l}
 WZ,\ RT & z^2,\ d^2(1/4+B^2)\\
 NZ,\ NT & |Z-N|^2,\ 1-xa-2V\cdot N\\
 SZ,\ ST & 1-xb-2C\cdot Z,\ |C-V|^2\\
 XZ,\ XT & 1-p-2U\cdot Z,\ |U-V|^2\\
 YZ,\ YT & |Y-Z|^2,\ 1-p-2Y\cdot V .
 \end{array}                                                        \tag{5}
$$
For instance $NT^2=NR^2-p-2V\cdot N$ uses $WT=1$, and $SZ^2=WS^2-p-2C\cdot Z$ uses $RZ=1$. The last two rows use these unit lengths together with $WX=RY=1$.


## 3. Reproducible certificate of the lemma

Use [verify.cpp](verify.cpp) with signed 128-bit integers and assertions enabled:

    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify > actual.txt
    diff -u replay.txt actual.txt

**Domains.** Equation (1) gives $\lambda_1\ge1/512$. Bisect all four primary coordinates $(x,\ell,k,t)$ simultaneously on $[1/512,1]\times[0,1]^3$ starting at depth zero. Keep $p\le.069$, nonnegative squared heights, $1/2\le H+K\le3$, $1/512\le y\le1$. Take the nine slots (4) and **one further interval** $[1-\overline p,1]$, with $\overline p$ the upper endpoint of the box evaluation of $p$. This last interval represents the true $\lambda_9^2$ in (1); it need not be different from the ranks covering any other slots. Clip squared low slots to $[\eta,1]$, where $\eta$ is the maximum of $1/262144$ and a lower endpoint for $w^2$. Empty intersections reject.

Apply the ordered rank test below. For a primary box passing it at depth at least four, start the local coordinate $z$ on $[1/512,1]$, imposing $0\le d\le2$. At each local node add (5), clipped as above, to all ten initial slots, applying the ordered rank test again. Bisect surviving $z$ intervals to the same depth as the current primary box. At local terminal depth use the auxiliary tests from primary depth seven. **One** surviving local interval retains the primary box for further subdivision; reject by extension only if all intervals fail. Any primary box still retained at depth ten counts as open.

**Ordered rank test.** As in [2417 §4][m2417], sort slots by increasing upper endpoint. Take the first upper endpoint as the first stab. For each subsequent slot with lower endpoint above the last stab, advance to the lesser of its upper endpoint and four times the last stab, except that the multiplier producing stab two is $3733/1000$, rounded upward on the grid. Repeat until reaching the slot.

Each stab $c_j$ dominates $\lambda_j^2$. Indeed, if an advance is required, all earlier true ranks fall strictly below the current slot. Since it contains a true rank, the next true rank cannot exceed its upper endpoint, and the multiplier bound follows from (1). This also holds if an intermediate stab does not reach the current slot. Thus reject if more than nine stabs are needed, or if the last at index $j$ has $4^{9-j}c_j<1-\overline p$. When a fourth stab is made on (4), require that it reach both lower endpoints for $x^2,y^2$. In the combined test also require that it reach the lower endpoints for $WZ^2,RT^2$. This uses exactly (3); ties cause no problem. For the additional spatial tests below we can omit this extra fourth-stab check.

**Auxiliary capacity.** The following tests specialize the capacity methods of [2411 §5][m2411] to the eight anchors, using at least fifteen further sites. Greedily take a disjoint sublist of the twenty intervals in earliest-ending order, advancing only with a strict gap. If there are $q$ entries they need $q$ different low ranks, so $q>9$ rejects. Entry $j$ numbered from zero has rank at most $10-q+j$. Thus by (1) a lower bound $m_0^2$ on $m^2$ is the maximum of $\eta$ and these lower endpoints divided by $4^{9-q+j}$, rounded down.

* If $q=9$ these intervals enclose the actual nine squared low ranks in order. Append $1,D^2$. Try all $10^2$ ordered pairs of squared ranks $l,r$ from the first ten for distances to $W,R$, respectively. With $e_0=R/D$, a further site must occur at one of
$$
           \xi e_0\ \pm\sqrt{l-\xi^2}\,Je_0,\qquad
                \xi=(l-r+D^2)/(2D).
$$
  Discard strictly negative upper radicands. For the six remaining anchor contacts require intersection with at least one allowed squared rank: the first ten for $N,S$, the first nine for $X,Y$, and all eleven for $Z,T$. Reject if fewer than fifteen choices remain. Indeed for fixed true ranks each pair and sign gives at most one site. Tangencies counted twice or choices representing an anchor only relax this bound.
* If $q<9$, use a spatial cover from primary depth eight (nine if $q\le6$). Start with $[-2,2]^2$, enough since $W=0$ and $D<2$. On each square reject a squared contact disjoint from $[m_0^2,D^2]$, or strictly above one when the upper rank budget is at most ten. Retest the stabs with all additional contacts forced low, namely the two to $X,Y$ and any others that cannot meet one or $D^2$. For these added intervals clip to $[1/262144,1]$; a smaller lower bound only relaxes the test.

  A surviving square of diagonal strictly below $m_0$ may merge into a previous rectangle only if the bounding rectangle still has diagonal strictly below $m_0$. If unmerged and its side is below $m_0/16$, start a rectangle; otherwise bisect both coordinates. Thus each rectangle covers at most one true further site. Reject only on a completed cover with fewer than fifteen rectangles. Reaching fifteen or exceeding 3,000 visits defers, never excludes.

**Arithmetic and output.** Use closed shared endpoints in every split. The integer grid unit is $2^{-34}$. Endpoint magnitudes guarded below $2^{61}$ grid units permit exact sums, differences and signed 128-bit four-extrema products, rounded outward by C++20 shifts. Reciprocals use integer division with one extra upper unit. Every divisor is positive: $D\ge1$, $L\ge1$, $H+K\ge1/2$, $z\ge1/512$, and denominators involving sums of radicals include an $F$ of a length at most one. Integer squares correct both sides of root seeds before adding one upper unit. Negative lower endpoints of squares or root arguments may be clipped at zero for real configurations. The initial primary and local widths have at least 25 factors of two in grid units; spatial bisections are checked.

The [replay](replay.txt) counts primary leaves by open, bounds, initial stabbing and failed extension, then local nodes, auxiliary tests after the disjoint-slot check and spatial visits. Zero open boxes prove the lemma. The identical output was obtained with the additional flags `-fsanitize=undefined -fno-sanitize-recover=all`.

## 4. Passage from a counterexample

Suppose two distinct rare distances do not exist. By [1960 §§1–2][m1960] the cut implies that the diameter graph is a forest, so its diameter is rare. Each nondiameter length must occur at least $n+1$ times. Hence the alternative pair budget implies at most eleven distances. At $n=23,24$ three of the components give $\mu(D)\ge3$, so the counts of nondiameter pairs are at most $250<264$ and $273<275$ respectively. At most ten distances is impossible by [2381, theorem][m2381], which assumes $n\ge21$, a cut, at least three nontrivial diameter components and the same weak minimum bound. We therefore have exactly eleven.

Apply [2417 §§1–2,5–6][m2417] on the **original** set. Its (2) gives (1) above, including the ninth-rank slot, and its (4) gives $p<.069$ by six actual diameter edges and an actual cut. We use no two-cut bound. In particular we have four or five single-edge components, one nonstar of order at least five and five or six nontrivial components in all. The count uses at most eighteen active and cut endpoints in total: after the $2f$ endpoints of the $f$ single edges, at least five in the nonstar and at least two distinct cut endpoints, at most $18-2f-5-2\le3$ are left. No assumption that the nonstar is a path is needed.

Read the unmarked doubly selected vacant jump there as $(W,R)\to(N,S)$ between actual single edges, reversing if needed to put the specified predecessor on the left. Reflect to give $W,N,R,S$ positive order. The two noncut selections $X,Y$ have precisely the unit supports $W,N$ and $R,S$ respectively. The two sides and both crossed legs $WN,RS,NR,WS$ are low. Recall the previous pair in [2417 §5][m2417]:

* For $C^+$ take the last-last cut $ZT$ on the preceding shores. Its two facing arms give $RZ=WT=1$, with $Z$ opposite $N$ across $WR$.
* For $F_1,A_2$ or a facing $A_1$ let the preceding terminal diameter be $U,V'$ in the rows of $W,R$. Either $WU$ is selected with $RU=1$, or $RV'$ is selected with $WV'=1$. Take $Z=U$, $T$ its indicated selection in the first case, or $T=V'$, $Z$ its selection in the second. Both give $RZ=WT=ZT=1$. In the first case $W,R,Z$ is positively oriented; in the second $W,R,T$ is negatively oriented, giving the required sign at $Z$ by §2.

These are the actual eight distinct sites of [2417 §5][m2417], including across the cyclic wrap when the rows interchange. No selection is required to be a hull vertex. Apart from (2) their contacts are low: a selection has only its own unit supports; arms to a previous block do not reach $N,S$; the two exterior blocks are nonadjacent and the previous same-row side is low. The four single-edge endpoints have no further diameter contacts. The other sites are low to $X,Y$; a further crossed mark to an unlisted active, or a diameter to an unlisted partner at $Z$ or $T$, is allowed by the auxiliary tests.

Finally the two open arc populations $M_-,M_+$ of the active and cut endpoints at $WR$ in [2417, (3)][m2417] are each at least six with sum at least thirteen. By [2417, (10)][m2417] the ranks of $WN,RS$ are at most $11-\max(M_-,M_+)\le4$, and those of $WZ,RT$ are at most $10-M_+,10-M_-$ respectively, also at most four. This includes the shortened measured lengths when a selection replaces an active in the preceding pair. Thus (3) holds. The lemma is a contradiction, proving the theorem. $\square$
[m1960]: https://github.com/blakestone-x/math/blob/41efddf44ae63a4454e61b9c1e8b42006801c07d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2381]: https://github.com/blakestone-x/math/blob/41efddf44ae63a4454e61b9c1e8b42006801c07d/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[m2411]: https://github.com/blakestone-x/math/blob/41efddf44ae63a4454e61b9c1e8b42006801c07d/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-zero-faces-2411/theorem.md
[m2417]: https://github.com/blakestone-x/math/blob/41efddf44ae63a4454e61b9c1e8b42006801c07d/Erdos-132-convex-lattice/eleven-label-weak-cuts-rank-chains-and-unmarked-jump-2417/theorem.md
