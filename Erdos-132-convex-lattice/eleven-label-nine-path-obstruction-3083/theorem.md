# A selected nine-path and the eleven-label obstruction (3083)

**Abstract.** In a diameter forest, an actual selection on a nine-vertex path obstructs the eleven-label gap conditions of a failure of Erdős–Pach #132 on at least 23 sites. The argument combines the sharp diameter ratio on odd paths with predicted short chords, signed circle intersections and a simultaneous test for the two branches of a central pivot. It gives a one-tree theorem with neither a cut nor a minimum restriction.

Let \(S\) be \(n\) distinct planar sites, with greatest two distinct distances \(D_0>1\) and one. A distance is **rare** when at most \(n\) unordered pairs realize it. The diameter graph joins sites at distance \(D_0\). A **selected nine-path** consists of nine distinct vertices \(P_0,\ldots,P_8\) joined consecutively by diameter edges and an actual diameter-isolate \(Y\) unit from both \(P_{j-1}\) and \(P_{j+1}\) for some \(1\le j\le7\). Write
\[
 U=P_j,\quad L=P_{j-1},\quad R=P_{j+1},\qquad q=UY,\quad x=LR .
\]

**Theorem.** Suppose \(n\ge23\), at most eleven distances occur, and the original diameter graph is a forest. There are two distinct rare lengths under either condition:

1. There is a selected nine-path. Other components are allowed.
2. Apart from isolates there is one tree, and the retained path has at least nine vertices. Retention suppresses only actual true leaves strictly intermediate among mates in a fan. No selection hypothesis is needed in this case.

At \(n=23,24\) the palette bound is unnecessary under either condition. Otherwise the diameter would be the only rare distance and at least twelve lengths would require
\(\binom n2\ge8+11(n+1)\), false at both orders. All cuts (unit pairs of isolates), omitted leaf counts and minimum regimes are included. This extends beyond the strict-minimum no-cut order-23 conclusion [3064]. It does not settle shorter retained paths or all diameter graphs at these orders.

**Local lemma.** Suppose \(n\ge23\), the diameter graph is a forest, and all actual lengths belong to eleven increasing positive labels \(\lambda_0<\cdots<\lambda_{10}\) with
\[
 \lambda_9=1,\qquad\lambda_{10}=D_0,\qquad
 \lambda_8^2\ge 1-(D_0^2-1),\qquad
 \lambda_i^2\le\max\{3.7321\lambda_{i-1}^2,4\lambda_{i-1}^2-\lambda_0^2\}
 \quad(1\le i\le10).                                              \tag{1}
\]
Assume successive ratios are at most two, with first ratio at most 1.932. Then no selected nine-path exists. Unused labels are allowed, with no multiplicity premise on any label.

**Deduction.** In a failure the actual third-greatest distance satisfies the deficit condition by [2199]. Every nondiameter length is rich (multiplicity \(>n\)), so [1319] gives the ratio and squared-step bounds. If necessary insert labels inside the first low gap to reach eleven. There are at least five actual lengths from the diameter and four increasing chords in the five-site row (§1). Thus insertion leaves the actual minimum and top three fixed. Inside the gap all new ratios are at most the old first ratio, and (1) is preserved since its right side is increasing in the predecessor. No inserted length is assumed rich or even realized.

In case 2, [3054, §1][3054] gives an actual selected pivot with its two original extreme mates as supports, using no order, palette, minimum or no-cut premise beyond its stated retained order at least six in the one-tree geometry. Choose nine consecutive retained vertices keeping that pivot internal. This gives case 1. The lemma contradicts failure. All counts and rank inequalities concern the original population, not a hypothetical failure on a measured subset.

## 1. The sharp scale and seven turns

Assume the local hypotheses and such a path. Its diameter graph on the nine named vertices is an induced path by acyclicity, so all nonedges are at most one. In particular [3055] and its [exact brackets][3055replay] ([checker][3055verify]) give
\[
                       D_0<1.11381473 .
\]
This does not require the original second distance to occur on that path.

By [2265, §§1,3][2265], using the induced path alone before any saturation assumption, the cyclic order up to reflection consists of the even indices increasing and then the odd indices increasing. The seven seam spans \(|P_{i-1}P_{i+1}|\) are strictly below one. The alternating oriented diameters \((-1)^i(P_{i+1}-P_i)\) turn in one sense through \(t_1,\ldots,t_7\in(0,\pi/3)\) with sum below \(\pi\), giving spans \(2D_0\sin(t_i/2)\). Put
\[
 \rho^2=1-1/D_0,\quad \tau=2\arcsin(\rho/2),\quad
 \psi=2\arcsin(\rho/\sqrt2).
\]
The difference between the first and last oriented diameters is a sum of two nondiameter closing chords, giving \(\sum t_i+2\psi\le\pi\). Ptolemy on any three-edge subpath gives the product of adjoining spans at least \(D_0(D_0-1)\), so
\(\sin(t_i/2)\sin(t_{i+1}/2)\ge\sin^2(\tau/2)\).
By [2956, §1][2956], using concavity of \(\log\sin(e^v/2)\) and weighted AM–GM,
\[
 t_i t_{i+1}\ge\tau^2,\qquad
 \sum_{\text{block of }s\text{ turns}} t_i\ge
         2\sqrt{\lfloor s/2\rfloor\lceil s/2\rceil}\,\tau.             \tag{2}
\]
A block here is contiguous. The full seven-turn coefficient exceeds 6.928.

Define \(\tau_0=\rho(1+\rho^2/24)\le\tau\) and
\(\gamma_0=2.828\rho(1+\rho^2/12)\le2\psi\) by the lower cubic bound for arcsine. On deleting a turn \(t\) in an odd position the others form three disjoint adjacent pairs. At position 4 the two remaining blocks of length three cost at least \(4\sqrt2\,\tau\). At position 2 or 6 there is a singleton of cost at least \(\tau^2/t\) and a block of five costing \(2\sqrt6\,\tau\). Thus
\[
 \pi\ge\gamma_0+\min\{5.656\tau_0+t,\ 4.898\tau_0+t+\tau_0^2/t\}.
                                                                    \tag{3}
\]

The near unit-circle intersection gives
\(D_0^2=1+q^2+2q\sqrt{1-x^2/4}\);
the other intersection would have pivot distance greater than one. We claim \(q<2/17\). Otherwise the sharp upper bound on \(D_0\) forces \(x>.53\). In each row of the table, substitute the upper span endpoint and \(q=2/17\) to lower-bound \(D_0\), hence \(\rho\); use \(t_j>x/1.114\) for the lower turn bound. The last two columns are strict lower bounds on the alternatives in (3), including \(\gamma_0\).

|Span range|Lower \(\rho\)|Lower \(t_j\)|First|Second|
|---|---:|---:|---:|---:|
|.53 to .60|.318|.475|3.188|3.160|
|.60 to .75|.314|.538|3.216|3.162|
|.75 to 1|.306|.673|3.282|3.189|

One may first decrease \(\rho\) to its displayed lower bound and then decrease \(t_j\); after the first change the lower turn is larger than the substituted \(\tau_0\), so \(t_j+\tau_0^2/t_j\) increases on the whole relevant range. Both columns exceed \(22/7\), a contradiction. All comparisons are rational after isolating and squaring positive terms; see [verify_scale.py](verify_scale.py).

For later rank bounds, apply the scan of [1899] to these visible vertices at diameter scale, as in [3054, §4][3054]. Every vertex has a disk witness at its diameter mate. Other rays at an endpoint are acute relative to a mate ray and occur in strict polygon order. Scanning away from a mate after the last diameter contact gives strictly decreasing distances. Hence a chord in one row strictly increases when either endpoint extends outward in the row. Across rows, increasing an odd separation with one endpoint fixed strictly decreases distance. The even row has five vertices, the odd row four. A chord spanning \(k\) row steps in a row of size \(m\) extends \(m-1-k\) times with final rank at most 9, and can be shortened \(k-1\) times; its rank lies in \([k-1,10-m+k]\). A cross-row chord of odd separation \(d\) extends to separation 7 and shortens to a diameter. Thus its rank lies in \([(7-d)/2,10-(d-1)/2]\). All rank bounds allow unused labels.

## 2. Radial count, including the expanded band

Scale by \(1/q\) and put
\[
 M=1/q,\quad D=D_0/q,\quad X=x/q,\quad \ell_i=\lambda_i/q,\quad
 f=\sqrt{M^2-X^2/4},\quad H=f+1,\quad p=1+2f=D^2-M^2 .
\]
We have \(M>8.5,\ .86<D-M<1\), and can take
\(U=(0,0),Y=(1,0),L,R=(H,\pm X/2)\).
For any site \(T=(a,\pm z)\) other than \(U,Y\), write \(z\ge0,\ r=UT,\ s=YT\) in scaled units, and let \(l,g\) be its shorter and longer support distances to \(L,R\). Then
\[
 \begin{aligned}
  0<r-s&\le1,\qquad 2a=1+(r-s)(r+s),\\
  4z^2&=((r+s)^2-1)(1-(r-s)^2),\\
  l^2,g^2&=D^2+r^2-2Ha\mp Xz .                                  \tag{4}
 \end{aligned}
\]
Indeed both support distances cannot be \(D\) since the second intersection has distance \(2H>D\) to \(U\). If \(g\le M\), then \(a\ge1+(r^2-1+Xz)/(2H)\) forces \(r>1\) (otherwise \(a>r\) for \(r<1\) or \(T=Y\) at equality). If \(g=D\) then \(2Xr\ge2Xz\ge p\), giving \(r>\sqrt3/2\), and \(2a-1\ge(r^2-1/2)/H>0\). Thus \(r>s\) and (4) follows.

Use the complete radial word count of [3054, §3][3054], with **\(R_0=8.5\)** instead of 13 for the second pass. We specify the checks for this wider range. Define \(e_i=\min\{k:\ell_k\ge\ell_i-1\}\). Enumerate all nondecreasing words with \(e_0=0,\ e_i\le\min(i,9)\); the last restriction follows from \(D-M<1\). A record of ranks \((i,k)\) for \((r,s)\) needs \(e_i\le k<i\), and at most two sites occupy it by (4). Thus \(\sum(i-e_i)\ge11\) is necessary for the at least 21 sites besides \(U,Y\).

For \(M\ge R_0,\ R_0=26\) or 8.5, use upper envelopes \(A_0=1\) and
\(A_i=\min(c_i A_{i-1},1+A_{e_i})\), omitting the second option for \(e_i=i\), with \(c_1=1.932\) and \(c_i=2\) thereafter. These bound \(\ell_i\) because \(q\) occurs. Seed lower envelopes \(C_0,\ldots,C_7\) at zero and the last three at \(R_0-1.14,R_0,R_0+.86\). In fact \(\lambda_8>.866\) by (1) and \(D_0<1+q\), so \((1-\lambda_8)/q<(2+2/17)/1.866<1.14\). Descend using maxima with \(C_i/2\) at \(i-1\) and \(C_i-1\) at \(e_i<i\), then take prefix maxima. These are lower bounds in scaled units and \(C_i/R_0\le\lambda_i\) also holds in original units for \(i\le9\): the artificial last seed cannot raise \(C_9\) by halving and \(\lambda_{e_{10}}\ge D_0-q>1-.14q\). Reject inconsistent bounds.

For each prefix of \(U\)-ranks, apply these upper counts on the number of sites beyond \(U,Y\), as in [2695, §2][2695], [2715, §2][2715] and [3054, §3][3054]:

* Add two per potential incoming cell to the preceding cap. Cells entirely within \(e_{10},\ldots,9\) are omitted, also in crossing counts: those labels exceed \(.8D\) but differ by less than .14 in scaled units.
* For any high terminal block of \(k\) labels at least \(.8D\), use the preceding prefix plus two per possible crossing cell and \(\lfloor k^2/2\rfloor\) internally. The coarse test at its first index \(j\) is \(5C_j\ge4(R_0+1)\). In fact \(r\ge.8D\) gives \(r-s\ge(r^2-1/2)/(2Hr)>.39\); a doubled record gives \(2z\le D\), hence \(r-s\ge\sqrt{39}/8-1/(1.6D)>.71\) even at this scale. An occupied triangle can therefore have a double only as its long edge, since the two shorter gaps add to a gap of at most one. Removing endpoints of a double costs at most \(2+2(k-2)\) in weight, giving the cap by induction, or use the simple graph count if no double occurs.
* For \(A_i<.85R_0\), all prefix sites lie on the \(U\) side of line \(LR\), with injective ordered support pairs. If \(K'\) labels satisfy \(A_k+A_i\ge R_0+.86\), use \((K')^2-2\) by the triangle inequality: \((D,D)\) and \((M,M)\) are included in the overcount but reserved for \(U,Y\).

The integer envelopes use the grid \(1/1{,}024{,}000\); the first upper factor is exact and lower halvings round down. None of the 41,990 words can supply 21 sites at \(R_0=26\). At \(R_0=8.5\), 5,455 remain. We retain the entire closed interval \(8.5\le M\le26\).

## 3. Turning a sequence of span ranks into chord ranks

Let \(z_i\) be the scaled span at \(P_i\); thus \(z_i=2D\sin(t_i/2)\). Put \(B=D(D-M)=Dp/(D+M)\); by Ptolemy \(z_i z_{i+1}\ge B\). Write \(\nu,\xi\) for the ranks of one and \(X=z_j\) in the scaled list. If \(X\le1\), then \(f>M-1/2,\ D^2>M^2+2M,\ D<M+1\) imply \(B>M\), impossible since an adjacent span is below \(M\). By §1
\[
                   \nu<\xi\le7,\qquad
                   \xi=7\ \Longrightarrow\ j\ \text{even}.           \tag{5}
\]
The last implication uses the five-site even row for the span at an odd pivot.

For the angular estimates put
\[
 \theta=22/7-\gamma_0-4.898\tau_0,\qquad
 C=\max\{22/7-\gamma_0-5.656\tau_0,\,
             (\theta+\sqrt{\theta^2-4\tau_0^2})/2\}.
\]
By (2) with all seven turns, \(\theta>2\tau_0\). From (3), every turn is below \(C\). Taking \(C_0=\min(C,22/21)\) and \(c=\tau_0^2/C_0\), each turn is strictly between \(c\) and \(C_0\), since every turn has a neighbor. Alternating Taylor bounds then give
\[
          Z_-:=D(c-c^3/24)<z_i<
          D(C_0-C_0^3/24+C_0^5/1920)=:Z_+ .
\]
Let \(Z\) upper-bound eligible spans by the largest upper label endpoint below rank 9 with lower endpoint below \(Z_+\), clipped down to \(Z_+\).

Reverse if needed so \(1\le j\le4\), and write \(T_k=P_{j+k}\). Then \(T_2,T_3,T_4\) are present even in the central case \(j=4\). Besides the global span bounds we use
\[
 UT_2\ge B/X,\quad
 UT_4\ge(2B/Z)\max\{1/2,1-C^2/2\}.                               \tag{6}
\]
Indeed the two directed chords \(U\) to \(T_2\) to \(T_4\) are each at least \(B/z_{j+2}\) long. Their directional gap is \(t_{j+1}/2+t_{j+2}+t_{j+3}/2<\min(2C,2\pi/3)\) by the bearings of differences of consecutive equal-length vectors. Project onto the bisector. The reflected estimates apply to the left branch when its offsets exist.

### Predicting contacts at a branch start

In the frame of (4), the point \(T_2\) is on the positive-ordinate side and is a diameter from \(R\). Indeed \(RT_2\) crosses \(UL\) properly and \(a>0\) by (4). Write \(r=UT_2\), so \(r=2D\sin(t_{j+1}/2)\). The direction of \(UT_2\) has bearing \(\pi/2-(t_j+t_{j+1})/2\), by subtracting the two vectors of length \(D\) from \(R\) to \(T_2,U\). Therefore
\[
 2a=\frac rD\big[X\cos(t_{j+1}/2)+r\cos(t_j/2)\big],
 \quad z=r\cos((t_j+t_{j+1})/2).
\]
With \(c_1=1-C_0^2/8,\ c_2=\max(1/2,1-C^2/2)\), a proposed start must allow
\[
 \begin{aligned}
 1+r^2-r(r+X)/D&\le YT_2^2\le1+r^2-c_1 r(r+X)/D,\\
 D^2-2Xr&\le LT_2^2\le D^2-2c_2 Xr .                         \tag{7}
 \end{aligned}
\]
Here the second line uses \(RT_2^2-LT_2^2=2Xz\). These estimates also test a left-hand start after reflection. No continuation is assumed when testing just that start.

For outward evaluation of the first line, let \(r_-,r_+\) be endpoints clipped by (6), the span bounds and \(r>.86\), the latter following from \(B/X>D-M\). For a lower bound use \(r_-\), replace \(1/D\) by \(1/D_-\) and \(X/D\) by \(\min(X_+/D_-,1)\). For the upper bound use \(r_+,1/D_+,X_-/D_+\) and a lower \(c_1\). This is safe by monotonicity in \(r\): even at the rounded lower endpoint \(r\ge.859\), the derivative of either bounding quadratic is at least \(2(.859)(1-1/8.5)-1>0\) in a physical box, since \(D_-\ge8.5\). The second-line tests are direct interval products.

### Predicted chord masks

Take all span ranks at most 7 intersecting the span range. For a span \(u\) of rank \(i\), use an upper turn bound \(b_i\) given by the smaller of \(C_0\) and \((22/21)u_+/D_-\), since \(t/(2\sin(t/2))\) increases to \(\pi/3\) at \(t=\pi/3\). A mask retains all ranks whose squared intervals meet the stated range.

For two consecutive spans \(u,v\) of ranks \(i,h\) and turns \(A,F\), require \(uv\ge B\). The squared three-edge chord is
\[
                    D^2-2uv\cos((A+F)/2).
\]
Use the cosine range from \(\max(1/2,1-(b_i+b_h)^2/8)\) to one and the rank range 2 through 9 from §1. Call the mask \(\operatorname{tri}(i,h)\).

For three consecutive spans \(u,v,w\) of ranks \(i,h,k\) and turns \(A,F,G\), require both adjacent three-edge masks to be nonempty. The squared four-edge chord is
\[
                u^2+w^2+2uw\cos((A+2F+G)/2).
\]
Deleting this triple leaves either four turns pairable adjacently or a singleton and a block of three. Since \(c\le\tau_0\), an upper bound on \(A+F+G\) is
\(J=22/7-\gamma_0-2.828\tau_0-c\).
Use \(m=(\min(b_i+b_h+b_k,J)+b_h)/2\) to bound the cosine below by \(\max(-1/2,1-m^2/2)\). Use the upper product of \(u,w\) for a negative lower cosine, the lower product otherwise, and \((u_++w_+)^2\) for an upper squared chord. By §1 its rank is between 1 and 8. Call this mask \(\operatorname{quad}(i,h,k)\). These masks constrain possible label sequences but need not enforce correlations between different chords.

## 4. Two coordinate reconstructions and a compatibility graph

The [checker](verify.js) adapts the [3054 interval core][3054verify]. Here are the box tests and the additional support-pair contraction. Every test is necessary, and no use is made of realizing a prescribed multiplicity in the local lemma.

### Signed radial slots

Use four passes of order, the bounds on ratios and (1) propagated both ways, the word inequalities, \(D^2=M^2+p,\ .86<D-M<1\) and \(\ell_8^2\ge M^2-p\). For the disjunction in (1), use the larger upper bound forward and the smaller lower bound backward. Restore ordered endpoints; require each rank's lower endpoint to be strictly below the next upper endpoint.

Each nonmate record \(r=\ell_i,\ s=\ell_k,\ e_i\le k<i\le9\) gives at most one site per sign by (4). Intersect \(r-s\) with \([0,1]\), \(r+s\) with \([1,\infty)\), \(a\) with \([0,r]\) and \(z\) with \([0,s]\). Require possible ranks of \(l\le M,\ g\le D\) and allow either \(g=D\) or \(g\le M,\ r\ge1,\ a\ge1\). An interval hit means closed overlap. Save masks of all ranks hitting each squared support distance; the two masks swap on reversal of ordinate. Allow both signs of a cell together only if \(2z\) can hit a label. Tangencies permit a single actual site, but uncertain signs or doubled status may be kept as extra options.

All \(U\)-mates lie in the radius-\(M\) disk at \(Y\), hence on the short radius-\(D\) arc from \(L\) to \(R\). The record \((D,M)\) gives just those two anchors. Other mates have \(s<M,\ z\le X/2\), with both support distances and all mutual distances at most \(X\). Distances to \(L\) strictly increase from zero to \(X\) along the arc. Thus there are at most \(\min(2(10-e_{10}),\xi+2)\) mates including the anchors. Enumerate the other mates with (4), requiring support and double separations to have rank at most \(\xi\).

Require population at least 21 counting mates and the possible nonmate record weights one or two. Tighten the prefix count of §2 using these weights, with at most two per mate crossing cell and high blocks certified by label lower endpoints at least .8 times the diameter upper endpoint. For a prefix with upper radius \(r_+\) below the lower endpoint for \(H\), count eligible support labels by \(\ell_k+r_+\ge D\) with outward endpoints. Exclude \(D\) if \(2Xr_+<p\) throughout, since a diameter contact would require \(2Xz\ge p\); otherwise subtract the reserved pair \((D,D)\). Subtract \((M,M)\) only if \(r_+\ge1\), which guarantees inclusion of \(M\) in the overcount since \(D-M<1\).

### Support-pair contraction

For each absolute slot, enumerate **every** pair of possible support ranks \(u\le v\) from the shorter and longer masks. The same coordinates as (4) must satisfy
\[
 a=\frac{D^2+r^2-(\ell_u^2+\ell_v^2)/2}{2H},\qquad
 z=\frac{\ell_v^2-\ell_u^2}{2X}.                                  \tag{8}
\]
The second numerator is exactly zero when \(u=v\). Intersect these bounds with the previous coordinate intervals, and require
\[
          a^2+z^2=r^2,\qquad (a-1)^2+z^2=s^2
\]
by interval overlap. Intersect again with
\(a=\sqrt{r^2-z^2},\ z=\sqrt{r^2-a^2}\)
using the prior intervals for both square roots. For each coordinate take the interval hull of all surviving alternatives; for each support retain the union of their ranks. A slot with no alternative is discarded. Apply this contraction twice; masks and hulls need not encode correlations across passes. Double status is retested on the final \(2z\) interval in addition to the initial test. Reflection exchanges the supports, so no sign is removed by solving just for nonnegative \(z\). The special case of an actual zero ordinate is allowed throughout. The new total optional capacity (one or two per surviving record) must be at least 19.

### The optional-site graph

Except for \(U,Y,L,R\) at least 19 distinct actual sites remain. For these optional sites form a graph of signed slots. Connect two slots if a squared label hits
\[
           (a-a')^2+(\varepsilon z-\varepsilon' z')^2
\]
for their signs. Save all such label possibilities, subject to the following restrictions. The two signs of one record must be allowed to double. Two \(U\)-mates can only use ranks at most \(\xi\). If both slots are forced attached by a diameter to \(L,U,R\), their mutual distance cannot be \(D\) by acyclicity. Being a \(U\)-mate or having a singleton diameter mask at either support suffices for forced attachment. The actual optional sites would form a clique of size at least 19. Remove vertices with current degree less than 18 repeatedly. A proper greedy coloring of the remaining graph also bounds its clique size from above, so reject fewer than 19 colors.

## 5. One-sided and two-sided path tests

Among the six path sites besides \(U,L,R\) the ordinate signs alternate on each branch: \(T_2\) starts positive, \(T_{-2}\) negative if present, and later branch edges cross both anchored diameters. Since the optional branch lengths add to six, there are exactly three of each sign. The **increasing** list of positive \(U\)-radii consists of right even offsets in increasing order, then left odd offsets in decreasing absolute value. Its reverse is encountered scanning from \(UL\) past \(L\) in the row of \(L\) and then through the row of \(U\) toward \(U\); apply §1. The increasing negative list is left even offsets increasing in absolute value followed by right odd offsets decreasing. In particular \(T_2,T_4\) give the smallest two positive radii, \(T_3\) the largest negative one. Only \(T_{\pm2}\) among the six can be a diameter from either support.

Build masks of candidate **\(U\)-ranks** on the signed nonmates before (8), allowing reflection:
* **Raw near**: a possible branch start with diameter at the opposite support, rank at most 7, span bounds, first bound of (6), and (7). Keep also its rank-pair key.
* **Plain**: rank above \(\nu\) with possible nondiameter contacts to both supports; this includes every optional path site except branch starts by (4). **Far** is a plain possibility whose longer support rank can be above \(\xi\) and at most 9.
* **High**: ranks meeting the second lower bound in (6).
* **Near**: those raw near ranks \(i\) admitting a continuation rank \(h\) with \(\operatorname{tri}(\xi,i),\operatorname{tri}(i,h),\operatorname{quad}(\xi,i,h)\) all nonempty. This is necessary for \(T_2\), since \(h\) can be the rank of \(RT_3\).

Require at least three ranks in the union of **raw near** and plain, and at least two plain high ranks above the least near rank. The former deliberately permits a short left branch ending at \(T_{-2}\) without any continuation. The latter follows from \(T_4\) and its larger positive successor. \(T_4\) is also restricted to rank at most 8. At least one far rank occurs since \(LT_3>X\).

### Common three-site branch

Among degree-surviving slots require a triple \(P,Q,C'\) representing \(T_2,T_3,T_4\) (P,Q,R in the loop). The signs are \(+,-,+\) and the consecutive edges are diameters; \(PC'\) is a span. Require the start key and near rank of \(P\), the second-position rank conditions of \(C'\), both (6) bounds and the above strict rank order. Thus above \(UP\) there must be two plain high ranks and above \(UC'\) one plain rank. Below \(UQ\) there must be two ranks in the raw-near or plain union.

Use \(RP=D,\ LP>LC',\ LQ>X,\ RQ<M,\ RC'\le M\) from the induced path, §1 and the span bounds. To test whether some rank in one mask is above some rank in another nonempty mask, compare the first mask as a binary integer to twice the lowest set bit of the second. The first must be at least that large. For \(i=\operatorname{rank}(UP)\), require an admissible choice of span ranks \(h=\operatorname{rank}(RQ),\ t=\operatorname{rank}(PC')\) so that
\[
 \begin{array}{c|c}
 \text{length}&\text{required mask}\\ \hline
 LP&\operatorname{tri}(\xi,i)\\
 UQ&\operatorname{tri}(i,h)\\
 LQ&\operatorname{quad}(\xi,i,h)\text{ at a rank above }\xi\\
 RC'&\operatorname{tri}(h,t)\\
 UC'&\operatorname{quad}(i,h,t).
 \end{array}
\]
Indeed the four consecutive spans at \(U,R,P,Q\) are \(X,UP,RQ,PC'\). A contact to an anchor is tested by intersection with its support mask, a \(U\)-radius by its fixed rank. Unrelated mask choices need not agree across different tests.

### Noncentral pivot

If \(1\le j\le3\), the same branch extends through \(V=T_5\) with negative sign. Thus \(C'V\) is a diameter, \(QV\) a span and \(PV\) a nondiameter. \(UV\) is the second-largest negative radius, so it is strictly below \(UQ\) with at least one smaller rank in the union. Require \(LV>LQ>X,\ RV>RQ\), testing nondiameter choices for the contacts to \(V\); there must be at least two far ranks, from \(Q,V\). For \(\xi=7\) we know \(j\) is even, so the five-site row of \(U\) gives \(\operatorname{rank}(UP)\le6,\ \operatorname{rank}(UC')\le7\).

### Central pivot

If \(j=4\), **neither** side extends to offset five. Test two triples as above, both with the stricter five-site row bounds on \(UP,UC'\). Enumerate the left triple after reflection across the axis \(UY\), which exchanges \(L,R\). This is a symmetry of the candidate graph and its iterative degree test, **not** an assumption of symmetry of the actual sites. Each retained record contributes a consecutive pair of opposite-sign vertices with swapped support masks, so toggling the low bit of its zero-based vertex index restores the actual left sign. Independent triple choices, including identical triples before this reflection, are allowed.

Require each triple's middle \(U\)-radius to exceed the other triple's last radius by the signed order. Require graph hits on **all nine** pairings between the right triple and the restored left triple. Their path separations are \(4,5,6,7,8\); the respective rank caps used are \(7,8,9,7,9\). They follow from §1: separation four here joins the two even offsets of size two in the five-site row, the odd separations are bounded by shortening to a diameter, and six and eight are nondiameters. The diagonal graph mask is empty, so this also checks distinctness across branches. Only the failure of both the noncentral and central alternatives rejects a box on this path test.

## 6. Reproduction

The independent label intervals are bisected on the \(2^{-16}\) grid of [3054, §6][3054]. Integer products are exact with guarded BigInt fallback for large fixed-point products. Directed quotients and square roots are integer-corrected, with one grid unit added for upper roots. A square interval crossing zero has lower bound zero. In (8), lower quotients use an upper denominator, upper quotients a lower denominator. This suffices for the required nonnegative numerators: a negative lower numerator endpoint is harmless after intersecting with the nonnegative coordinate, and a negative upper endpoint would make the branch impossible. The denominator \(X\) has positive lower endpoint by (5) and the fixed displacement rank.

Use lower bounds for \(\rho^2\) from both \(p/(D(D+M))\) and \(.86/(M+.86)\). Round \(\tau_0,\gamma_0\) down and \(\theta,C,C_0\) up. Clamping a discriminant to zero for root evaluation is safe since an actual one is positive. Use the lower \(c\) and upper \(C_0\) to evaluate the lower and upper sine bounds respectively, and round \(B\) down. The span upper inequality is strict. Chord predictions use closed interval overlap with every admissible squared rank.

For each surviving word start with the §2 envelopes clipped to \(M\in[8.5,26]\), \(D\in[8.5,27]\), \(\ell_0\le1\). Enumerate every \(\nu=0,\ldots,8\) whose initial interval contains one, and **all** \(\xi=0,\ldots,9\), testing (5) explicitly. Fix \(\ell_\nu=1\). Split the widest independent label having width greater than one grid unit, with weights three for \(M\), two for \(X\), one otherwise. Both children contain the common endpoint. \(D\) is enclosed by its formula. Reaching depth 100 or having no splittable label would give an open leaf, not a rejection.


The full run reached all 109,310 roots over 5,455 surviving words, used 2,004,928 recursive splits, and finished with maximum depth 29 and zero open boxes. The machine-readable ledger "shards.json" records every disjoint root range. The first 30,000 roots independently match the prefix counts printed by the unmodified verifier: 70,809 splits at 10,000, 201,258 at 20,000, and 463,744 at 30,000, all with zero open.

Reproduce from the exact files below. The original executable check and its output are preserved. For the unmodified checker:

    sha256sum -c 3083.sha256
    set -o pipefail
    python3 -IB verify_scale.py | diff -u scale.txt -
    node verify.js | sed '/^root /d' | diff -u replay.txt -

For a restartable check, put only "verify.js", "run_shards.py", and "replay.txt" in a fresh directory and run:

    python3 -IB run_shards.py
    diff -u replay.txt assembled.txt

The shard driver checks the immutable source digest before writing an instrumented version. Its sole changes are root indexing/filtering, per-range accounting and reporting. The original root generator scans its entire range each time; the selected root has fresh search inputs, and its counters do not influence any test. An exact previously completed shard can be resumed in place, but an independent replay should start without earlier shard receipts. "shards.json" documents the completed replay, not a substitute for running it. Node v24.24.0 was used. No unrestricted 23- or 24-point result is claimed.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1899]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3054verify]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/verify.js
[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
[3055replay]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/replay.txt
[3055verify]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/verify.py
[3064]: https://github.com/blakestone-x/math/blob/8ca104bd8ca49bfa0a7a82a8f4ee5e539bc247ae/Erdos-132-convex-lattice/n23-r9-strict-no-cut-3064/theorem.md
