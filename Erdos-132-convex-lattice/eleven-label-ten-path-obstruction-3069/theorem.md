# Eleven allowed distances and a selected ten-vertex diameter path (3069)

**Abstract.** A selected ten-path is impossible on 23 or more sites with eleven allowed distances satisfying the gap constraints of a failure of Erdős–Pach #132. The proof uses eight turns, the strict radial order on either side of a pivot, and two reconstructions of the same coordinates from four anchor distances. The resulting one-tree theorem covers cuts and every minimum regime. No large-displacement window is assumed.

Let \(S\) be \(n\) distinct planar sites with largest two distinct distances \(D_0>1\) and one. A distance is **rare** when at most \(n\) unordered pairs realize it. The diameter graph joins pairs at distance \(D_0\); a diameter-isolate has no such partner. A selected ten-path consists of ten distinct vertices \(P_0,\ldots,P_9\) joined consecutively by diameter edges, and an actual diameter-isolate \(Y\) unit from \(P_{j-1}\) and \(P_{j+1}\) for some \(1\le j\le8\). Set
\[
       U=P_j,\quad L=P_{j-1},\quad R=P_{j+1},
       \quad q=UY,\quad x=LR.
\]

**Theorem.** Suppose \(n\ge23\), at most eleven distinct distances occur, and the diameter graph is a forest. There are two distinct rare lengths in either of the following cases:

1. There is a selected ten-path, with any number of components.
2. The original diameter graph is one tree apart from isolates, and its retained path has at least ten vertices. Here retention suppresses only true leaves strictly intermediate among a pivot's diameter mates.

At \(n=23,24\) neither conclusion needs a bound on the number of distances. Indeed the diameter is rare, and in a failure twelve or more distances would require
\(\binom n2\ge9+11(n+1)\), false at both orders. This includes all original cuts (unit pairs of diameter-isolates), intermediate leaf counts and minimum regimes. In particular it extends [3054] from eleven to ten retained vertices and includes the order-23 strict-minimum no-cut result [3060] by a different argument. It does not settle shorter retained paths or the whole conjecture.

**Local lemma.** Suppose \(n\ge23\), the diameter graph is a forest and all actual lengths belong to eleven strictly increasing positive labels \(\lambda_0,\ldots,\lambda_{10}\), with
\[
 \lambda_9=1,\quad \lambda_{10}=D_0,\quad
 \lambda_8^2\ge1-(D_0^2-1),\qquad
 \lambda_i^2\le \max\{3.7321\lambda_{i-1}^2,\,
                     4\lambda_{i-1}^2-\lambda_0^2\}\quad(1\le i\le10).
                                                                    \tag{1}
\]
Assume successive ratios are at most two, with the first at most \(1.932\). Then there is no selected ten-path. Labels may be unused; there is no richness hypothesis in the lemma.

**Deduction of the theorem.** In a failure every nondiameter rank is rich. By [2199] the third-greatest distance has the stated squared deficit, and by [1319] all preceding-to-successor jumps satisfy (1) and the ratio assumptions. If fewer than eleven lengths occur, insert distinct labels strictly inside the first gap to make eleven. The path has at least five lengths: four strictly increasing same-row chords from one end and the diameter, as in §1. Thus insertion leaves the actual top three and the actual minimum unchanged. The right side of (1) increases with the predecessor; the first coarse ratio remains valid as well. We have not attributed any multiplicity to an inserted label.

In case 2, [3054, §1][3054] proves the necessity of a selection at retained order at least six without a palette or minimum hypothesis, including cuts. Its two supports are exactly the retained neighbors. Choose ten consecutive retained sites keeping the selected pivot internal; this gives case 1. The local lemma now contradicts failure in both cases. This uses only original ranks and sites, never a transferred multiplicity on a measured subset.

## 1. Geometric scale on the actual ten-path

We now assume the local hypotheses and a selected ten-path. The induced graph on its ten vertices is the bare path by acyclicity. In this paragraph all lengths other than angles are in the original normalization. By [2265, §§1 and 3][2265], using the path alone before any minimum or saturation assumption, its order on the strict convex hull is the even indices increasing and then the odd indices increasing up to reflection. Its own second distance is at most one. The eight spans \(P_{i-1}P_{i+1}\) are strictly less than one. The alternating oriented diameter vectors
\((-1)^i(P_{i+1}-P_i)\)
turn in one sense through angles \(t_i\in(0,\pi/3)\), \(1\le i\le8\), with sum below \(\pi\). Each span has length \(2D_0\sin(t_i/2)\).

Put
\[
 \rho^2=1-1/D_0,\quad \tau=2\arcsin(\rho/2),\quad
 \psi=2\arcsin(\rho/\sqrt2).
\]
Then
\[
 \sum t_i+2\psi\le\pi,\qquad t_i t_{i+1}\ge\tau^2.                  \tag{2}
\]
Indeed the difference of first and last oriented diameters is a sum of two nondiameter row closings of length at most one each. Its length is \(2D_0\sin(\sum t_i/2)\). Ptolemy on any three-edge subpath gives the product of the two adjoining spans at least \(D_0(D_0-1)\). Thus \(\sin(t_i/2)\sin(t_{i+1}/2)\ge\sin^2(\tau/2)\), and concavity of \(\log\sin(e^v/2)\) gives (2) as in [2956, §1][2956].

Pairing turns \(1|2,3|4,5|6,7|8\), one obtains
\((8+2\sqrt2)\rho\le\pi\), hence \(\rho<.291,\ D_0<1.093\).
The near unit-circle intersection gives
\[
             D_0^2=1+q^2+2q\sqrt{1-x^2/4}.                      \tag{3}
\]
The other intersection is more than one from \(U\), impossible for an isolate. If \(q\ge.1\), then \(D_0^2>1.1832,\ D_0>1.087,\ \rho>.282\). The six turns outside the pair containing \(t_j\) already cost \(6\tau\) or more, so
\[
    t_j<22/7-8.828\cdot .282<.654,\qquad x<D_0t_j<.715.
\]
Now (3) gives \(D_0^2>1.01+.2\cdot .933>1.093^2\), impossible. Thus **\(q<1/10\)** at every position.

For chord order use [1899] as in [3054, §4][3054]. Every active vertex is visible at diameter scale by a disk about a mate. At each path vertex, rays to all other path sites are acute relative to a mate ray and occur in the polygon order. Scanning away from a mate on either side after the last diameter contact gives strictly decreasing distances. Consequently chords in one row increase strictly upon extending either endpoint outward within the row. Across rows an increase in odd path separation with one endpoint fixed strictly decreases length. Both rows here contain five sites. A same-row chord spanning \(k\) row steps extends \(4-k\) times and finishes at rank at most 9. Its rank is therefore at most \(5+k\), including with virtual labels.

## 2. Radial count, including the expanded band

Scale by \(1/q\) and put
\[
 M=1/q,\quad D=D_0/q,\quad X=x/q,\quad \ell_i=\lambda_i/q,\quad
 f=\sqrt{M^2-X^2/4},\quad H=f+1,\quad p=1+2f=D^2-M^2 .
\]
We have \(M>10,\ .86<D-M<1\), and can take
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

Use the complete radial word count of [3054, §3][3054], with **\(R_0=10\)** instead of 13 for the second pass. We specify the checks for this wider range. Define \(e_i=\min\{k:\ell_k\ge\ell_i-1\}\). Enumerate all nondecreasing words with \(e_0=0,\ e_i\le\min(i,9)\); the last restriction follows from \(D-M<1\). A record of ranks \((i,k)\) for \((r,s)\) needs \(e_i\le k<i\), and at most two sites occupy it by (4). Thus \(\sum(i-e_i)\ge11\) is necessary for the at least 21 sites besides \(U,Y\).

For \(M\ge R_0,\ R_0=26\) or 10, use upper envelopes \(A_0=1\) and
\(A_i=\min(c_i A_{i-1},1+A_{e_i})\), omitting the second option for \(e_i=i\), with \(c_1=1.932\) and \(c_i=2\) thereafter. These bound \(\ell_i\) because \(q\) occurs. Seed lower envelopes \(C_0,\ldots,C_7\) at zero and the last three at \(R_0-1.14,R_0,R_0+.86\). In fact \(\lambda_8^2>1-.21=.79\) by (1) and \(D_0<1+q\), so \((1-\lambda_8)/q<2.1/1.88<1.14\). Descend using maxima with \(C_i/2\) at \(i-1\) and \(C_i-1\) at \(e_i<i\), then take prefix maxima. These are lower bounds in scaled units and \(C_i/R_0\le\lambda_i\) also holds in original units for \(i\le9\): the artificial last seed cannot raise \(C_9\) by halving and \(\lambda_{e_{10}}\ge D_0-q>1-.14q\). Reject inconsistent bounds.

For each prefix of \(U\)-ranks, apply these upper counts on the number of sites beyond \(U,Y\), as in [2695, §2][2695], [2715, §2][2715] and [3054, §3][3054]:

* Add two per potential incoming cell to the preceding cap. Cells entirely within \(e_{10},\ldots,9\) are omitted, also in crossing counts: those labels exceed \(.8D\) but differ by less than .14 in scaled units.
* For any high terminal block of \(k\) labels at least \(.8D\), use the preceding prefix plus two per possible crossing cell and \(\lfloor k^2/2\rfloor\) internally. The coarse test at its first index \(j\) is \(5C_j\ge4(R_0+1)\). In fact \(r\ge.8D\) gives \(r-s\ge(r^2-1/2)/(2Hr)>.39\); a doubled record gives \(2z\le D\), hence \(r-s\ge\sqrt{39}/8-1/(1.6D)>.71\) even at this scale. An occupied triangle can therefore have a double only as its long edge, since the two shorter gaps add to a gap of at most one. Removing endpoints of a double costs at most \(2+2(k-2)\) in weight, giving the cap by induction, or use the simple graph count if no double occurs.
* For \(A_i<.85R_0\), all prefix sites lie on the \(U\) side of line \(LR\), with injective ordered support pairs. If \(K'\) labels satisfy \(A_k+A_i\ge R_0+.86\), use \((K')^2-2\) by the triangle inequality: \((D,D)\) and \((M,M)\) are included in the overcount but reserved for \(U,Y\).

The integer envelopes use the grid \(1/1{,}024{,}000\); the first upper factor is exact and lower halvings round down. None of the 41,990 words can supply 21 sites at \(R_0=26\). At \(R_0=10\), 2,211 remain. We retain the entire closed interval \(10\le M\le26\).

## 3. Path constraints for the wider band

Write \(z_i\) for a **scaled** seam span, \(B=D(D-M)=Dp/(D+M)\); Ptolemy gives \(z_i z_{i+1}\ge B\). Let \(\nu,\xi\) be the ranks of one and \(X\) in the scaled list. If \(X\le1\), then \(f>M-1/2,\ D^2>M^2+2M,\ D<M+1\) give \(B>M\), contradicting the adjacent product since \(z_{j\pm1}<M\) for an available neighbor. By §1,
\[
                       \nu<\xi\le6 .                               \tag{5}
\]

Use the lower bounds
\[
  \tau_0=\rho(1+\rho^2/24),\qquad
  \gamma_0=2.828\rho(1+\rho^2/12)
\]
for \(\tau,2\psi\) by \(\arcsin v\ge v+v^3/6\). In the fixed disjoint pairing in §1, each turn \(t\) satisfies
\(t+\tau_0^2/t<\theta:=22/7-\gamma_0-6\tau_0\).
Hence \(\theta>2\tau_0\), and with
\[
   C=\tfrac12(\theta+\sqrt{\theta^2-4\tau_0^2}),\qquad
   C_0=\min(C,22/21),\qquad c=\tau_0^2/C_0
\]
all turns lie strictly between \(c\) and \(C_0\), using also \(t<\pi/3\). By the alternating sine bounds, every span satisfies
\[
   D(c-c^3/24)<z_i<D(C_0-C_0^3/24+C_0^5/1920)=:Z_+ .
\]
Let \(Z\) upper-bound eligible spans, using the largest possible upper endpoint below rank 9 clipped to \(Z_+\).

Reverse the path to make \(1\le j\le4\). Write \(T_k=P_{j+k}\). The long branch includes \(T_2,T_3,T_4,T_5\) even at \(j=4\). In addition to the span bounds,
\[
 UT_2\ge B/X,\qquad
 UT_4\ge (2B/Z)\max\{1/2,1-C^2/2\}.                              \tag{6}
\]
The two directed chords from \(U\) to \(T_2\) and then to \(T_4\) have lengths at least \(B/z_{j+2}\). Their direction gap is \(t_{j+1}/2+t_{j+2}+t_{j+3}/2<\min(2C,2\pi/3)\), from differences of successive equal-length vectors. Projection onto the internal bisector gives the second estimate.

Among the seven optional path vertices besides \(U,L,R\), the signs of their ordinates alternate on each branch. Indeed \(RT_2\) crosses \(UL\) properly, so \(T_2\) lies beyond ray \(UL\) at positive ordinate since \(a>0\); subsequent edges cross both \(UL,UR\). The left branch starts at negative ordinate for \(T_{-2}\) if present. One sign has four sites and the other three, since the two optional branch lengths sum to seven. By the cyclic order and [1899] the positive \(U\)-radii in **increasing** order are the right even offsets increasing and then the left odd offsets in decreasing absolute value. The reverse list is met on scanning away from \(UL\), first in the row of \(L\) and then toward \(U\) through its own row. The negative list is the left even offsets increasing in absolute value followed by the right odd offsets decreasing. Thus \(T_2,T_4\) are the smallest two positive radii; \(T_3,T_5\) the largest two negative ones. In particular there is at least one larger positive radius than \(UT_4\) and one smaller negative radius than \(UT_5\), **not necessarily two**. From §1,
\[
      LT_2>LT_4,\qquad LT_5>LT_3>X,\qquad RT_5>RT_3,\qquad RT_3<M.
                                                                    \tag{7}
\]
Only a branch start \(T_{\pm2}\) among the seven can have a diameter contact at either support by the induced path property.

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
using the prior intervals for both square roots. For each coordinate take the interval hull of all surviving alternatives; for each support retain the union of their ranks. A slot with no alternative is discarded. Apply this contraction twice; masks and hulls need not encode correlations across passes. Double status is retested on the final \(2z\) interval in addition to the initial test. Reflection exchanges the supports, so no sign is removed by solving just for nonnegative \(z\). The special case of an actual zero ordinate is allowed throughout.

### Simultaneous path conditions

Except for \(U,Y,L,R\) at least 19 distinct actual sites remain. For these optional sites form a graph of signed slots. Connect two slots if a squared label hits
\[
           (a-a')^2+(\varepsilon z-\varepsilon' z')^2
\]
for their signs. Save all such label possibilities, subject to the following restrictions. The two signs of one record must be allowed to double. Two \(U\)-mates can only use ranks at most \(\xi\). If both slots are forced attached by a diameter to \(L,U,R\), their mutual distance cannot be \(D\) by acyclicity. Being a \(U\)-mate or having a singleton diameter mask at either support suffices for forced attachment. The actual optional sites would form a clique of size at least 19. Remove vertices with current degree less than 18 repeatedly. A proper greedy coloring of the remaining graph also bounds its clique size from above, so reject fewer than 19 colors.

For the path, build these masks of possible \(U\)-ranks of nonmates (before (8), which only weakens the pruning). Through reflection the positive representatives test both orientations.
* **Near**: a possible branch start, with a diameter to the opposite support, rank at most 6, length below \(Z_+\) and meeting the span lower bound and the first bound in (6).
* **Plain**: rank above \(\nu\) and possible nondiameter contacts to both supports. All optional path sites except branch starts are plain by (4).
* **Far**: plain with a possible longer support rank above \(\xi\) but below 10. This includes \(T_3,T_5\) by (7).
* **High**: rank whose upper endpoint meets the second bound in (6).

The union of near and plain has at least four ranks. There must be at least two far ranks and two distinct plain high ranks above the least near rank. The latter include \(T_4\) and a larger positive radius. For \(UT_4\) also require rank at most 7 from §1. No extra sixth-offset or odd-position constraint from the eleven-path is imposed.

On slots surviving (8) and the degree test, seek possibilities for \(T_2,T_3,T_4,T_5\) (P,Q,R,Z in the loop, with the loop variable R distinct from the anchor). Require signs \(+,-,+,-\), a diameter on all consecutive edges, rank below 9 on both two-step chords and a nondiameter on the three-step chord. Test (6), possible support contacts including \(RT_2=D\), and (7). Here a mask contains a rank above some rank of another nonempty mask precisely if its binary integer is at least twice the other's lowest set bit. In particular \(LT_2\) cannot have rank zero only. Require increasing positive and decreasing negative radii on these four slots. For \(UT_2\) require two larger plain high ranks, for \(UT_4\) one larger plain rank. For \(UT_3\) require two smaller ranks in the union of near and plain, for \(UT_5\) one smaller. By §3 these conditions hold in both allocations of the side with only three optional sites. The checker may retain globally inconsistent alternatives; it never requires additional marks or a second selecting isolate.

## 5. Exhaustion

The independent labels are bisected on the \(2^{-16}\) grid of [3054, §6][3054]. The integer endpoint arithmetic uses directed products, with BigInt fallback when needed. Quotient and square-root starting estimates are integer-corrected; upper roots add one grid unit. In (8) lower quotients use the upper denominator and upper quotients the lower denominator, with positive denominators. This is valid for the required nonnegative numerators: if a numerator's lower endpoint is negative it is harmless after intersection with a nonnegative coordinate, and if its upper endpoint is negative the branch is impossible. A square interval crossing zero starts at zero.

In §3 the checker bounds \(\rho^2\) below using both \(p/(D(D+M))\) and \(.86/(M+.86)\). It rounds \(\tau_0,\gamma_0\) down and \(\theta,C,C_0\) up, clamping the discriminant to zero for root evaluation if necessary. It uses the lower \(c\) and upper \(C_0\) directly in the chord polynomials (equivalently bound the sine at these two arguments by its Taylor polynomials). It uses \(B=Dp/(D+M)\) rounded down. The span upper inequality is strict, so equality at an outward upper cap cannot provide a span.

For each surviving word start with the §2 envelopes clipped to \(M\in[10,26]\), \(D\in[10,27]\) and \(\ell_0\le1\). Enumerate all \(\nu=0,\ldots,8\) whose initial interval contains one, and **all** \(\xi=0,\ldots,9\), testing (5) explicitly. Fix \(\ell_\nu=1\). Bisect the widest splittable independent label (width more than one grid unit), with weights three for \(M\), two for \(X\), one otherwise. Both children include the shared endpoint. Enclose \(D\) by its formula. Depth 100 or no splittable label would be an open leaf, not a rejection.

Run `sha256sum -c 3069.sha256` and `node verify.js | diff -u replay.txt -` under Node 20 or later. The [complete replay](replay.txt) covers 43,060 root boxes and 1,026,053 splits with maximum depth 39 and **zero open leaves**. The terminal counts reconcile:
\[
  10{,}442+717{,}144+306{,}067+35{,}460
      =1{,}069{,}113=43{,}060+1{,}026{,}053 .
\]
This proves the local lemma and the theorem. The calculation is a complete branch-and-bound check, not an estimate of how likely a path is.

[Immutable source versions and SHA-256 digests](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1899]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3054verify]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/verify.js
[3060]: https://github.com/blakestone-x/math/blob/2cccb86feccfceadd7f72528ca595bde3c5ccf0a/Erdos-132-convex-lattice/n23-r10-strict-no-cut-3060/theorem.md
