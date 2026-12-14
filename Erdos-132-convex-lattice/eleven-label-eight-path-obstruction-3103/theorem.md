# Eight vertices, one selected diameter fan, and eleven distance labels (3103)

**Abstract.** In a planar diameter forest, we obstruct an actual unit selection at any internal vertex of an eight-vertex diameter path using eleven allowed distance labels. The test combines a six-turn budget with a count of radial records, a graph of signed candidate sites and a simultaneous choice of the six span ranks. Under the stated size and palette hypotheses this gives two rare distances for any single diameter tree retaining at least eight vertices. No exclusion of cuts or restriction on the shortest distance is needed.

Let \(S\) contain \(n\) distinct planar sites. Normalize the greatest and second-greatest distinct distances to \(D_0>1\) and one. A realized length is **rare** if it occurs on at most \(n\) unordered pairs. Join sites at distance \(D_0\) in the diameter graph. A **selected eight-path** consists of eight distinct vertices \(P_0,\ldots,P_7\) joined successively by diameters and an actual diameter-isolate \(Y\) at unit distance from \(P_{j-1}\) and \(P_{j+1}\), for some \(1\le j\le6\). Write
\[
 U=P_j,\quad L=P_{j-1},\quad R=P_{j+1},\quad q=UY,\quad x=LR .
\]

**Theorem.** Suppose \(n\ge23\), the original diameter graph is a forest, and at most eleven distinct distances occur. Then \(S\) has two distinct rare distances if either

1. it contains a selected eight-path (other components allowed), or
2. apart from isolates the diameter graph is one tree, and the retained path has at least eight vertices. Retention suppresses only true leaves strictly intermediate in an original fan of diameter mates.

At \(n=23,24\) the palette bound is unnecessary under either condition. Both conclusions allow arbitrary unit pairs of isolates (cuts), omitted true leaves, unsupported isolates and minimum lengths. We do not conclude that a failure with several nontrivial components must have a selection on a long component.

The earlier local result [3011] for an eight-path with a separate nontrivial component and \(q\ge1/13\) needs no population bound. The present obstruction starts at 23 sites, with neither an exterior-edge condition nor a lower bound on \(q\). It uses the selected radial framework of [3054], not a reduction of eight vertices to a longer path. It does not settle shorter retained paths or unrestricted Erdős–Pach #132. No priority claim is made.

**Local eleven-label lemma.** Suppose \(n\ge23\), the diameter graph is a forest, and every realized positive distance belongs to a list of eleven increasing positive labels
\[
 \lambda_0<\cdots<\lambda_8<\lambda_9=1<\lambda_{10}=D_0,\qquad
 \lambda_8^2\ge 1-(D_0^2-1).
\]
Assume successive label ratios are at most two, the first at most \(1.932\), and
\[
 \lambda_i^2\le\max\{3.7321\lambda_{i-1}^2,\,
                4\lambda_{i-1}^2-\lambda_0^2\}
 \qquad(1\le i\le10).                                              \tag{1}
\]
Then no selected eight-path exists. Labels other than the top two may be unused. Neither the realized labels nor the auxiliary labels carry any multiplicity assumption in this lemma.

**Deduction of the theorem.** In a failure the diameter is rare and every other realized distance has more than \(n\) pairs. The third-distance deficit follows from [2199, §3][2199]. The ratios and (1) hold for the realized list by [1319], since \(2+\sqrt3<3.7321\) and \(\sqrt{2+\sqrt3}<1.932\). The path has at least four realized labels: in either row of four vertices there are three strictly increasing lengths below the diameter (§1). With exactly four, putting extra labels in the first gap still leaves the top three and the minimum fixed, and the same is true with more than four. Thus, if necessary, pad the first gap to obtain eleven labels. Each inserted ratio is at most the old first ratio; the right side of (1) increases in the predecessor, so the old first successor bounds the inserted labels as well.

Under 2, [3054, §1][3054] supplies an actual selection in any failure with a single original tree of retained order at least six, without using that paper's later eleven-vertex condition. The unit disk at \(Y\) covers the entire original fan at \(U\); its two tight mates bound the short covered arc and are precisely the retained neighbors. Consequently one can choose eight consecutive retained sites keeping that pivot internal. This gives 1. There is no use of a multiplicity estimate on a measured subset. The local lemma now gives a contradiction. For the assertion at 23 and 24 without a palette hypothesis, in a failure at least twelve lengths would require \(\binom n2\ge7+11(n+1)\), false at both orders. Here the seven original diameters are present independently of any rarity premise.

## 1. Turns, scale and chord ordering

Assume a selected eight-path under the local hypotheses. Its induced diameter graph on the eight vertices is precisely the path by acyclicity. Apply the elementary active polygon facts of [2265, §§1,3][2265] to this induced path, **before** any minimum or saturation argument. The cyclic order up to reflection is even indices increasing, then odd indices increasing. The alternating diameter vectors \(E_i=(-1)^i(P_{i+1}-P_i)\), \(0\le i\le6\), turn in a single sense through angles \(t_1,\ldots,t_6\in(0,\pi/3)\) of total less than \(\pi\). Every span \(P_{i-1}P_{i+1}=2D_0\sin(t_i/2)\) is less than one. Indeed the span is a side of the retained eight-vertex polygon, and there is an edge disjoint from that consecutive triple. A unit span and this disjoint diameter would force both diagonals of their quadrilateral to be diameters by strict diagonal sums. Together with the two incident diameters at the pivot this creates a cycle. Only the upper bound one on nonedges of the path is needed, not realization of one within the path.

Set
\[
 \rho^2=1-1/D_0,\qquad \tau=2\arcsin(\rho/2),\qquad
 \psi=2\arcsin(\rho/\sqrt2),\qquad
 \tau_0=\rho(1+\rho^2/24),\quad
 \gamma_0=2.828\rho(1+\rho^2/12).
\]
The difference \(E_0-E_6\) is a sum of two same-row closing vectors, of lengths at most one. Hence \(\sum t_i+2\psi\le\pi\). Ptolemy on each three-edge subpath gives the product of two adjacent spans at least \(D_0(D_0-1)\), as its first and last diameters cross and the outer chord is at most one. Therefore
\(\sin(t_i/2)\sin(t_{i+1}/2)\ge\sin^2(\tau/2)\), implying \(t_i t_{i+1}\ge\tau^2\) by concavity of \(\log\sin(e^v/2)\) (its derivative \(u\cot u\), \(u=e^v/2\), decreases). See also [2956, §1][2956].

The three disjoint pairs \(1,2;\ 3,4;\ 5,6\) cover all turns. In the pair of any fixed turn \(t\), its neighbor costs at least \(\tau^2/t\), and the other two pairs cost at least \(4\tau\). The lower cubic bounds for arcsine give \(\tau_0\le\tau\), \(\gamma_0\le2\psi\), so
\[
 \pi\ge\gamma_0+6\tau_0,\qquad
 \pi\ge\gamma_0+4\tau_0+t+\tau_0^2/t.                              \tag{2}
\]
The first inequality gives \(D_0<1.143\): at that endpoint \(\rho>.3537\), making the lower bound exceed \(22/7\).

The two unit circles on \(L,R\) force the near intersection
\[
 D_0^2=1+q^2+2q\sqrt{1-x^2/4}.
\]
The other intersection would have distance greater than one to \(U\), impossible for the isolate \(Y\). We claim \(q<2/13\). Otherwise, \(x\le.69\) gives \(D_0>1.143\) by substitution. For \(x>.69\), substitution of the upper span bound one gives \(\rho>.345\), and \(t_j>x/D_0>.603\). In the second inequality of (2) first lower \(\rho\) to .345; then lower \(t_j\) to .603, since \(t+\tau_0^2/t\) increases for \(t\ge.603\) at this substituted value. Even the reduced right side exceeds \(22/7\), a contradiction. The scalar comparisons are checked with rational arithmetic in [verify_scale.py](verify_scale.py).

Every path site has a diameter-disk witness at a mate, so the scan of [1899] applies. Rays to the other sites occur in strict polygon order and are acute relative to the chosen mate ray (apart from that ray itself). On either side, past the final diameter contact, distances to further path sites strictly decrease. Thus a same-row chord strictly increases when extended at either end; an odd-separation chord strictly decreases when its separation is increased by moving either endpoint outward by two places. Counting such extensions and shortenings gives the following possible **zero-based** ranks, including any padding:
\[
\begin{array}{c|rrrrrrr}
\text{separation}&1&2&3&4&5&6&7\\ \hline
\text{ranks}&10&0{:}7&1{:}9&1{:}8&0{:}8&2{:}9&0{:}7 .
\end{array}                                                       \tag{3}
\]
Indeed both rows have four vertices. For odd separation three one can always extend to five, but not always to seven: with lower endpoint odd, the extreme pair has indices \(1,6\). The cap for odd separation follows by shortening to a diameter.

## 2. Radial records and a finite initial cover

Scale by \(1/q\), with
\[
 M=1/q>6.5,\quad D=D_0/q,\quad X=x/q,\quad
 \ell_i=\lambda_i/q,\quad f=\sqrt{M^2-X^2/4},\quad H=f+1,\qquad
 p=D^2-M^2=1+2f .
\]
Then \(.86<D-M<1\), since \(D\ge M+f/M\), \(f\ge\sqrt3M/2\) and \(f<M\). Use the frame
\(U=(0,0),Y=(1,0),L=(H,X/2),R=(H,-X/2)\).
For each site \(T=(a,\pm z)\), \(z\ge0\), other than \(U,Y\), let \(r=UT,\ s=YT\), and let \(l\le g\) be its distances to \(L,R\). All lengths until further notice are scaled. We use
\[
\begin{aligned}
 0<r-s&\le1,\qquad 2a=1+(r-s)(r+s),\\
 4z^2&=((r+s)^2-1)(1-(r-s)^2),\\
 l^2,g^2&=D^2+r^2-2Ha\mp Xz .                                    \tag{4}
\end{aligned}
\]
Indeed both supports cannot be at \(D\), as the other radius-\(D\) intersection has pivot distance \(2H>D\). If \(g\le M\), then \(a\ge1+(r^2-1+Xz)/(2H)\) forces \(r>1\): for \(r<1\) it gives \(a>r\), while equality at \(r=1\) would give \(T=Y\). Thus \(a\ge1\). If \(g=D\), then \(2Xr\ge2Xz\ge p\), so \(r>\sqrt3/2\), and averaging the two squared support distances gives \(2a-1\ge(r^2-1/2)/H>0\). Hence \(r>s\) in both cases; the remaining relations follow by subtraction and the triangle inequality. These estimates include the two anchors \(L,R\) as sites.

Put \(e_i=\min\{k:\ell_k\ge\ell_i-1\}\). This weakly increasing word has \(e_0=0,\ e_i\le\min(i,9)\), the last restriction from \(D-M<1\). A record \((i,j)\) for \((r,s)\) needs \(e_i\le j<i\) and accounts for at most two sites by (4). At least 21 sites must be counted, so \(\sum(i-e_i)\ge11\). We adapt the prefix method of [2695], [2715] and [3054, §3][3054] to this wider scale.

For \(M\ge R_0\), where \(R_0\) is 26 or 6.5, use scaled upper bounds \(A_0=1\) and \(A_i=\min(c_i A_{i-1},1+A_{e_i})\), omitting the second expression at \(e_i=i\); \(c_1=1.932\), \(c_i=2\) otherwise. These follow since \(q\) occurs. Seed lower bounds \(C_i\) with zero through rank seven, then
\[
 R_0-1.19,\quad R_0,\quad R_0+.86 .
\]
In fact \(D_0<1+q\) gives \(\lambda_8>.817\) and \((1-\lambda_8)/q<(2+2/13)/(1+.817)<1.19\) by the deficit. In descending order replace \(C_{i-1}\) by its maximum with \(C_i/2\) and, if \(e_i<i\), replace \(C_{e_i}\) by its maximum with \(C_i-1\); finally take prefix maxima. Reject any inconsistent bounds. In addition to \(C_i\le\ell_i\), one has \(C_i/R_0\le\lambda_i\) for \(i\le9\). Indeed the top seed cannot raise \(C_9\) by halving; its other propagation uses \(\lambda_{e_{10}}\ge D_0-q>1-.14q\). The subsequent steps in the original scale subtract at most \(q\le1/R_0\) or halve.

For the prefix ending at rank \(i\) count the sites with \(U\)-rank at most \(i\), other than \(U,Y\). The empty prefix has bound zero. Use the least of the following available upper bounds.

* Add two per possible incoming record to the preceding prefix. Delete cells entirely in \(e_{10},\ldots,9\), even in the crossing counts below. All those labels exceed \(.8D\) and differ by less than .14 in scaled units, impossible by the high-gap test below.
* For a terminal block \(j,\ldots,i\) of \(k=i+1-j\ge2\) labels at least \(.8D\), take the prefix before \(j\), add two per possible record crossing from this block to that prefix and add \(\lfloor k^2/2\rfloor\) internally. A sufficient test is \(5C_j\ge4(R_0+1)\), by the original-scale bound and \(D_0<1+1/R_0\). To justify the internal term, (4) gives, when \(r\ge.8D\),
\[
 r-s\ge\frac{r^2-1/2}{2Hr}>.39 .
\]
Here \(H\le D\), \(D>7.36\), and the same lower bound for \(2a-1\) holds in both support cases. If a record is doubled then \(2z\le D\) and \(a\ge\sqrt{r^2-D^2/4}\), so \(r-s\ge\sqrt{39}/8-1/(1.6D)>.69\). View occupied records as edges of weight one or two between ranks. In a triangle a double can only be the longest gap, since \(.69+.39>1\). For a fixed doubled edge the combined weight to any other vertex from its two ends is thus at most two. Removing both ends costs at most \(2+2(k-2)\), giving the claimed bound by induction. If no double occurs use the simple graph count.
* If \(A_i<.85R_0\), the prefix sites lie strictly on the \(U\) side of the line \(LR\), since \(H\ge1+\sqrt3 M/2\). Their ordered pairs of distances to \(L,R\) are injective there. If \(K'\) labels satisfy \(A_k+A_i\ge R_0+.86\), there are at most \((K')^2-2\) such sites by the triangle inequality and the reserved pairs \((D,D)\), \((M,M)\) of \(U,Y\). Both labels occur in the overcount since every \(A_i\ge1\).

The grid for this precheck is \(1/1{,}024{,}000\), with exact first upper factor and lower halvings rounded down. Out of 41,990 words none can supply 21 sites at \(R_0=26\). At \(R_0=6.5\), 11,873 remain. Hence use the whole closed interval \(6.5\le M\le26\). The upper clipping of all labels to 27 is valid **after** exclusion of \(M\ge26\); it does not enter the precheck counts.

## 3. Predicting short chords from spans

Write \(z_i=2D\sin(t_i/2)\) for the six scaled spans, so \(z_j=X\). Ptolemy now gives \(z_i z_{i+1}\ge B=D(D-M)=Dp/(D+M)\). Let \(\nu,\xi\) denote the indices of \(1,X\) in the scaled label list. If \(X\le1\), then \(f>M-1/2\), hence \(p>2M\) and \(B>M\), impossible with an adjacent span below \(M\). Therefore
\[
                   \nu<\xi\le7                                             \tag{5}
\]
by (3).

From (2), put
\[
 \theta=22/7-\gamma_0-4\tau_0,\quad C=(\theta+\sqrt{\theta^2-4\tau_0^2})/2,
 \quad C_0=\min(C,22/21),\quad c=\tau_0^2/C_0 .
\]
We have \(\theta>2\tau_0\), and each turn lies strictly between \(c\) and \(C_0\) since it has an adjacent turn. Thus
\[
 Z_-:=D(c-c^3/24)<z_i<D(C_0-C_0^3/24+C_0^5/1920)=:Z_+
\]
by alternating Taylor bounds. Use any upper bound \(Z\) on the possible spans, here the largest rank endpoint among ranks 0 through 7 whose lower endpoint is below \(Z_+\), clipped down to \(Z_+\).

Reverse the path so \(j=1,2,3\), and write \(T_t=P_{j+t}\). The right offsets \(2,3,4\) always exist. In particular,
\[
 UT_2\ge B/X,\qquad UT_4\ge (2B/Z)c_2,\qquad c_2=\max(1/2,1-C^2/2).           \tag{6}
\]
The two directed chords from \(U\) to \(T_2\) to \(T_4\) each have length at least \(B/z_{j+2}\). The angle between their directions is \(t_{j+1}/2+t_{j+2}+t_{j+3}/2<\min(2C,2\pi/3)\), by the difference of two consecutive oriented diameter vectors. Project on their bisector.

### Branch starts

The diameter \(RT_2\) crosses \(UL\) properly, so \(T_2\) has positive ordinate. For \(r=UT_2\), its bearing from \(U\) is \(\pi/2-(t_j+t_{j+1})/2\), by subtracting the two radius-\(D\) vectors from \(R\). Thus
\[
 2a=\frac rD\left[X\cos(t_{j+1}/2)+r\cos(t_j/2)\right],\qquad
 z=r\cos((t_j+t_{j+1})/2).
\]
With \(c_1=1-C_0^2/8\), test
\[
\begin{aligned}
 1+r^2-r(r+X)/D &\le YT_2^2\le 1+r^2-c_1r(r+X)/D,\\
 D^2-2Xr &\le LT_2^2\le D^2-2c_2 Xr .                                 \tag{7}
\end{aligned}
\]
The second line uses \(RT_2^2-LT_2^2=2Xz\). Reflection across \(UY\) gives the same start test for \(T_{-2}\) without assuming any continuation on that branch.

In the first line use \(r\) clipped by the span range, \(B/X\) and \(r>.86\) (since \(B/X>D-M\)). For the lower bound use the lower endpoint, replace \(1/D\) by \(1/D_-\), \(X/D\) by \(\min(X_+/D_-,1)\); for the upper use the upper endpoint, \(1/D_+,X_-/D_+\) and a lower \(c_1\). This is safe by monotonicity: both bounding quadratics have derivative at least \(2(.859)(1-1/6.5)-1>0\) even at the down-rounded lower endpoint, since \(X_-\le D_+\). The second line is evaluated by direct interval products.

### Three- and four-edge predictions

A mask consists of the ranks whose squared label intervals intersect an allowed squared chord interval, restricted to (3). For a span of rank \(i\) with upper endpoint \(u_+\) after clipping, bound its turn by \(b_i=\min(C_0,(22/21)u_+/D_-)\), since \(v/(2\sin(v/2))\) increases up to \(\pi/3\) at \(v=\pi/3\).

For two consecutive spans \(u,v\) of ranks \(i,h\) and turns \(A,F\), require \(uv\ge B\). Their three-edge chord has squared length
\[
 D^2-2uv\cos((A+F)/2).
\]
Use cosine bounds \(\max(1/2,1-(b_i+b_h)^2/8)\) and one to form the mask \(\operatorname{tri}(i,h)\).

For three consecutive spans \(u,v,w\) of ranks \(i,h,k\) and turns \(A,F,G\), require both adjacent three-edge masks to be nonempty. Their four-edge chord has squared length
\[
 u^2+w^2+2uw\cos((A+2F+G)/2).
\]
The three turns left after deletion are either a pair and a singleton or three consecutive turns. Their total is at least \(2\tau_0+\min(c,.828\tau_0)\): for a consecutive triple with middle \(v'\) the lower bound is \(v'+2\tau^2/v'\ge2\sqrt2\tau\). Hence put
\[
 J=22/7-\gamma_0-2\tau_0-\min(c,.828\tau_0),\quad
 m=(\min(b_i+b_h+b_k,J)+b_h)/2 .
\]
Use lower cosine \(\max(-1/2,1-m^2/2)\) and the lower product \(uw\) if nonnegative, upper product otherwise. The upper squared chord is \((u_++w_+)^2\). Call the mask \(\operatorname{quad}(i,h,k)\). Both chord formulas follow by adding successive alternating diameter vectors; the four-edge formula is also the bisector calculation in (6).

## 4. Feasible sites in a box

We describe the rest of the [checker](opt.cpp). All tests are necessary; retaining spurious choices, including choices not jointly realizable, is harmless.

Four passes propagate weak order, successive ratios, the inequalities
\(\ell_i\le\ell_{e_i}+1\) and, when \(e_i>0\), \(\ell_i>\ell_{e_i-1}+1\), the identities for \(D^2,p\), the bounds on \(D-M\), \(\ell_8^2\ge M^2-p\) and (1). For the latter disjunction use the larger upper bound forward, the smaller lower bound backward. Restore order and require each lower endpoint to be strictly below the next upper endpoint. Strict tests may be weakened to closed tests during propagation.

### Radial slots and support contraction

Reserve \(U,Y,L,R\), leaving at least 19 other sites. Enumerate all records \(e_i\le j<i\le10\) except \((10,9)\), which consists exactly of \(L,R\). For \(r=\ell_i,s=\ell_j\), apply (4) with \(r-s\in[0,1]\), \(r+s\ge1\), \(0\le a\le r\), \(0\le z\le s\). Require masks for the shorter and longer support distances with \(l\le M,\ g\le D\). For nonmates \(i<10\) require either a possible diameter at the longer support or the possibility \(r\ge1,\ a\ge1,\ g\le M\).

Every \(U\)-mate is in the radius-\(M\) disk at \(Y\), hence on the short radius-\(D\) arc between \(L,R\). Other mates satisfy \(s<M,\ z\le X/2\); their mutual distances and distances to the anchors \(L,R\) are at most \(X\). Distances to \(L\) strictly increase along that arc, so at most \(\min\{2(10-e_{10}),\xi+2\}\) mates occur including both anchors, the first term from the radial record count.

For each absolute slot enumerate all possible pairs of support ranks \(u\le v\) from its two masks. Inverting (4) gives
\[
 a=\frac{D^2+r^2-(\ell_u^2+\ell_v^2)/2}{2H},\qquad
 z=\frac{\ell_v^2-\ell_u^2}{2X}.                                     \tag{8}
\]
When \(u=v\) use zero for the second numerator. Intersect with the prior coordinate intervals. Require interval overlap in both \(a^2+z^2=r^2\) and \((a-1)^2+z^2=s^2\), then intersect with the square roots for \(a=\sqrt{r^2-z^2}\) and \(z=\sqrt{r^2-a^2}\), using the pre-root intervals for both. Replace the coordinates by the interval hulls over all surviving choices and the masks by the unions of their ranks. Apply twice. Reject a record without surviving alternatives. A record has weight one, raised to two only if \(2z\) can hit a label both before and after this contraction, of rank at most \(\xi\) for mates. This is necessary because two distinct sites in the same record must be mirror images. Uncertain tangencies can be overcounted.

Require total remaining weight at least 19. Repeat the prefix count of §2, now including the reserved \((10,9)\) with weight two, using the contracted record weights also for crossings, and capping the last incoming row by the mate bound. Certify high blocks by the lower label at least .8 times the upper diameter. For a prefix whose upper radius \(r_+\) is below \(H_-\), use the injective support count with \(K'\) the number of labels having upper endpoint at least \(D_--r_+\). If \(2X_+r_+<p_-\), remove the diameter from these labels, because \(g=D\) would require \(2Xz\ge p\). Otherwise subtract the reserved \((D,D)\) from the square count. Subtract \((M,M)\) only when \(r_+\ge1\), guaranteeing that \(M\) was included by \(D-M<1\).

### The signed graph

Represent each slot by both signs of \(z\), with \(L,R\) masks in shorter/longer order at positive sign and swapped at negative sign. A single site on the axis may be assigned either sign. On these vertices construct a symmetric rank mask for squared separations
\[
        (a-a')^2+(\epsilon z-\epsilon' z')^2 .
\]
Leave the diagonal and the opposite signs of any undoubled record incompatible. Two mates admit ranks at most \(\xi\). If both slots are forced attached by diameters to the tree \(L,U,R\), their mutual distance cannot be \(D\) by acyclicity. Being a \(U\)-mate or having a singleton diameter mask at either support suffices for forced attachment.

Nonempty masks give the edges of a compatibility graph. All actual sites besides \(U,Y,L,R\) would yield a clique of size at least 19. Simultaneously remove vertices of current degree below 18 until stable. Greedily color in slot order using the lowest unused neighbor color. A proper coloring in fewer than 19 colors excludes such a clique; reaching a nineteenth color merely allows further tests. Among any three or five actual path slots, at least 16 or 14 surviving vertices, respectively, must be adjacent to all of them. These conditions use a lower bound on the original number of sites, not an equality \(n=23\).

## 5. One simultaneous path test

Ordinates alternate down each branch. The positive sign of \(T_2\) follows from the crossing above, \(T_{-2}\) is negative when present, and further branch edges cross both \(UL\) and \(UR\) properly. The following lists give offsets in **increasing** distance from \(U\) on each side:
\[
\begin{array}{c|l|l}
 j& z\text{ positive}& z\text{ negative}\\\hline
 1&2,4,6&5,3\\
 2&2,4&-2,5,3\\
 3&2,4,-3&-2,3 .
\end{array}                                                       \tag{9}
\]
For example on the positive side scan from \(UL\) past \(L\), along its row in decreasing index and then through the row of \(U\) toward \(U\). This is the reverse of the displayed positive list, and the scan of §1 applies also across the row transition. Use \(UR\) in the other direction for the negative list.

### Initial masks

Use the following masks of **ranks of distances to \(U\)** on the unsigned nonmate slots. The orientation of either branch start may be reflected for this preliminary step.

* A **raw start** is a possible \(T_2\) or \(T_{-2}\), with longer contact \(D\), rank at most 7, the span bounds, the first inequality in (6) and (7). Retain the record key as well. For a **continuing start** of rank \(i\) additionally require a span rank \(h\) with nonempty \(\operatorname{tri}(\xi,i),\operatorname{tri}(i,h),\operatorname{quad}(\xi,i,h)\). This is necessary on the right, using \(h\) the rank of \(RT_3\).
* A **plain** rank exceeds \(\nu\) and admits nondiameter contacts to both supports. By inducedness and (4) every optional path position except starts is plain. A **far** rank is plain with a possible longer support contact strictly above \(X\) and at most \(M\). The rank of \(UT_3\) is far since \(LT_3>X\); similarly for \(UT_{-3}\) when present. If \(T_5\) exists then \(LT_5>LT_3\), and \(UT_5<UT_3\); thus there must be at least two different far ranks.
* A **high** rank in 1 through 8 meets the second bound in (6). Require some plain high rank above some continuing start, by \(T_4,T_2\). Also require at least three ranks in the union of raw starts and plain ranks by (9), and at least one such rank below each proposed \(UT_{\pm3}\).

### Placement and chord constraints

The code indexes the offsets \(2,3,4,5,6,-2,-3\) by \(0,\ldots,6\). The three lists of five optional offsets to be tested, in assignment order, are
\[
 (2,3,4,5,6),\quad(2,3,4,5,-2),\quad(2,3,4,-2,-3).
\]
Enumerate degree-surviving signed vertices, respecting (9), the initial masks and the rank requirements (3) for all separations between the chosen sites and to the three anchors. Use the common-neighbor tests after three and after five assignments. A zero diagonal prevents reuse of a vertex.

For precision, here are the additional early tests. Write \(A=T_2,\ B'=T_3,\ C'=T_4,\ V=T_5,\ W=T_6\), omitting the last positions when absent. Denote the six successive span ranks starting at \(U\), as far as they occur, by
\[
 \xi,\ i=\operatorname{rank}(UA),\ h=\operatorname{rank}(RB'),\
 t=\operatorname{rank}(AC'),\ k=\operatorname{rank}(B'V),\
 b=\operatorname{rank}(C'W).
\]
Require the following mask hits whenever the named vertices are present:
\[
\begin{array}{c|l}
 \text{chord}&\text{prediction}\\\hline
 LA&\operatorname{tri}(\xi,i)\\
 UB'&\operatorname{tri}(i,h)\\
 LB'&\operatorname{quad}(\xi,i,h)\ \text{above rank }\xi\\
 RC'&\operatorname{tri}(h,t)\\
 UC'&\operatorname{quad}(i,h,t)\\
 AV&\operatorname{tri}(t,k)\\
 B'W&\operatorname{tri}(k,b).
\end{array}
\]
Require \(LA>LC'\), and when \(V\) exists, \(LV>LB'>X,\ RV>RB'\). These are strict comparisons in §1. For nonempty masks \(m,n\) as binary integers some rank in \(m\) exceeds some rank in \(n\) exactly when \(m\ge2(n\mathbin{\&}(-n))\), using the lowest set bit. When \(Z=T_{-2}\) exists with rank \(a\) at \(U\), require \(RZ\) to meet \(\operatorname{tri}(a,\xi)\) and \(ZA\) to meet \(\operatorname{quad}(a,\xi,i)\). If \(T_{-3}\) exists, apply the \(UB',LB'\) tests to the left after swapping \(L,R\), using \(Z\) in place of \(A\). This swaps the anchor masks, not the actual sites.

Finally order all eight vertices as the original path. For every pair intersect its anchor, radial or graph mask with (3); spans must also admit their span bounds. Apply two passes of the strict inequalities at each fixed endpoint when another endpoint is moved outward by two positions. A lower-valued mask retains only ranks below the largest available higher rank, and the higher mask only ranks above the least lower rank. Enumerate the six span ranks in order. Every consecutive pair must predict a three-edge rank in the corresponding chord mask, and every consecutive triple a four-edge rank there. Only one common span sequence is required; other choices need not be correlated. This is a relaxation of actual realizability. If all three assignments fail there is no selected path in the box.

## 6. Integer cover and reproduction

The independent labels are covered by closed intervals on the grid \(1/65{,}536\). Integer products and quotients are rounded outward. A squared interval crossing zero has lower bound zero. For a square root, the floating-point estimate is adjusted by integer square comparisons until the exact floor is obtained, with one grid unit added at the upper endpoint. In (8) lower quotients use the upper denominator and upper quotients the lower, valid for the required nonnegative numerators; a negative lower endpoint is harmless after nonnegative intersection, and a negative upper endpoint means the actual pair was impossible. The lower denominator \(X\) is at least one by (5) and propagated order.

Use lower bounds for \(\rho^2=(D-M)/D\) from both \(p/(D(D+M))\) and \(.86/(M+.86)\). Round \(\tau_0,\gamma_0,c\) down, \(\theta,C,C_0\) up. In the discriminant the square of the upper bound on \(\theta\) is rounded up, the subtracted square down. Round the lower and upper span polynomials outward using the lower \(c\) and upper \(C_0\), respectively, and round \(B\) down. Every interval-hit test is closed. The strict upper span inequality justifies excluding a rank with lower endpoint at least the upper span bound.

Use a 64-bit signed integer for fixed-point quantities, LP64 with 32-bit int, C++20 and assertions enabled. Before grid conversion the upper envelope is below \(990\) units of the precheck scale. In the search, all label endpoints are bounded by \(27\), \(H<28\), \(p<54\), \(D^2<730\), and all clipped position coordinates by 27. In (4) the sum is at most 54 and the clipped difference at most one. Raw products of the two squared factors therefore have one factor at most one. Even allowing bounds \(10^5\cdot65{,}536^2\) for unscaled arithmetic intermediates is conservative and below \(2^{63}\). The driver enables signed-overflow checking. There are at most 54 optional radial records, 108 signed slots, eleven rank bits and at most nineteen color bits. Unsigned subtraction for bit masks is modulo the word size.

For each surviving word begin with the §2 envelopes and \(6.5\le M\le26,\ D\le27,\ \ell_0\le1\). Enumerate every \(\nu=0,\ldots,8\) with one in the initial interval and every \(\xi=0,\ldots,9\); fix \(\ell_\nu=1\), then test (5). The surviving words represented at candidate displacement ranks \(0,\ldots,5\) number \(11873,7572,4692,2874,1599,650\), respectively, and none at 6 through 8. This gives 292,600 root boxes before (5). At each unrejected node split the widest label among ranks 0 through 9 having width more than one grid unit, with weights three for \(M\), two for \(X\), one otherwise. Both children contain the midpoint rounded down to the grid. The diameter is enclosed by its formula. Hitting depth 100 or having no splittable label counts as an **open** leaf, not a rejection.

The search state is independent between boxes. In particular, the four-edge table is filled for consecutive span pairs with both adjacent three-edge masks nonempty. Every access is guarded by those two tests, either immediately or by the preceding path choice. For the left start, symmetry of the three-edge table exchanges its arguments. The stored table is not read for inadmissible triples.

Run the following from a clean directory, with no old range files present:

    set -o pipefail
    sha256sum -c 3103.sha256
    python3 -IB verify_scale.py | diff -u scale.txt -
    g++ -std=c++20 -O3 -Wall -Wextra -fsanitize=signed-integer-overflow -fno-sanitize-recover=all opt.cpp -o p8
    ./p8 | diff -u replay.txt -

Alternatively run **python3 -IB run-ranges.py** and compare **combined.txt** with [replay.txt](replay.txt). This [driver](run-ranges.py) uses identical search code in 98 adjacent half-open ranges of zero-based root numbers. It validates the source digest and every range count; the first 97 ranges have 3,000 roots each and the last 1,600. Counts add and depths take the maximum. The optional third numeric argument in the C++ executable is a diagnostic stride only; the proof uses stride one throughout. The source's introductory pilot comment is retained to preserve byte identity with the first complete run.

The [range ledger](ranges.txt) covers all 292,600 roots. The maximum depth was 32 with 24,002,485 splits and **zero open leaves**. The terminal counts are
\[
 86{,}732+16{,}194{,}156+7{,}172{,}662+841{,}535
 =24{,}295{,}085
 =292{,}600+24{,}002{,}485
\]
for algebra, population, path and prefix rejections respectively. Thus all root boxes are excluded, proving the local lemma and hence the theorem.

[Exact source revisions and digests](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1899]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3011]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
