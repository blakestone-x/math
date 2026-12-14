# An eleven-label obstruction on long diameter paths (3054)

**Abstract.** A single selection on eleven consecutive vertices of a diameter path is incompatible with the eleven-label gap conditions of a failure on at least 23 sites. We use monotone radial order on the two sides of the pivot to constrain a graph of signed circle intersections. In the one-tree case an order-free argument supplies a selection. The resulting two-rare-distance theorem needs no palette assumption at orders 23 and 24.

Let \(S\) consist of \(n\) distinct planar sites, with greatest two distinct distances \(D_0>1\) and one. A distance is **rare** if at most \(n\) unordered pairs realize it. A failure means fewer than two distinct rare lengths. The diameter graph joins pairs at distance \(D_0\). A site with a diameter mate is active, all others are isolates. In a diameter tree suppress only the true leaves strictly intermediate among mates in a fan; its retained path keeps the extreme mates. A **selection** is an actual isolate \(Y\) unit from two distinct diameter mates \(L,R\) of an active pivot \(U\); write \(q=UY\).

**Theorem.** Suppose \(n\ge23\), at most eleven distances occur, and the original diameter graph is one tree apart from isolates. If its retained path has at least eleven vertices, there are two distinct rare distances. Cuts (unit pairs of isolates), intermediate leaves, unsupported isolates and all minimum regimes are allowed.

**Corollary.** At \(n=23,24\) the same conclusion needs no bound on the number of distances. Indeed in a failure the diameter is rare and there are at least ten diameter pairs, so twelve or more distances would require
\[
                {n\choose 2}\ge10+11(n+1),
\]
false at both orders. This does not cover all shorter retained paths, other diameter graphs at these orders or unrestricted Erdős–Pach #132.

Here is the local part of the proof, independent of any multiplicity condition.

**Eleven-label lemma.** Suppose \(n\ge23\), the diameter graph is a forest, and there is a diameter path \(P_0,\ldots,P_{10}\) with an actual selection \(U=P_j,\ L=P_{j-1},\ R=P_{j+1},\ 1\le j\le9\). All actual lengths belong to an increasing list of eleven positive labels
\[
  \lambda_0<\cdots<\lambda_8<\lambda_9=1<\lambda_{10}=D_0,
 \qquad
  \lambda_8^2\ge1-(D_0^2-1).
\]
Assume each consecutive ratio is at most two, the first at most \(1.932\), and
\[
 \lambda_i^2\le\max\{3.7321\lambda_{i-1}^2,\,
               4\lambda_{i-1}^2-\lambda_0^2\}\qquad(1\le i\le10).       \tag{1}
\]
Then \(q>1/13\). Labels other than the top two may be unused. All positions and both endpoints of the excluded range \(1/26\le q\le1/13\) are covered, as is the smaller positive range.

## 1. Selections without a minimum or palette premise

Suppose the original diameter graph is one tree apart from isolates and the retained order \(r\) is at least six. We first prove that a failure **requires a selection**. This statement uses neither \(n\ge23\) nor a palette bound.

Use the original ledger of [2946, §1][2946], before its displacement and minimum estimates, and [2265, §§1–2][2265]. The retained path is induced. Each selecting disk covers the entire fan of the pivot; its two tight mates are the two actual extremes, so they are the retained neighbors. Write \(b\) for the number of selected pivots, \(u\) for suppressed leaves, \(i\) for isolates without unit partners. The diameter is rare. In a failure every nondiameter distance, in particular one, has multiplicity \(>n\).

With a cut, [2946, §1][2946] gives \(b\ge u+i+1\). In detail the occupied-jump identity of [1960] gives \(\mu(1)-n\le j_E-u-i\); each two-support isolate counted by \(j_E\) has no incident cut, so cannot occupy an ordinary junction. Its two unit pairs would both have to cross a cut separating their active endpoints. Thus \(j_E\le b\). This concerns the original cut graph, not one after deleting vertices.

Without a cut let \(e\) be the active unit count, \(J\) the number of two-support isolates. Then
\[
 \mu(1)=e+n-r-u-i+J,\qquad e\le r-1,\qquad J\le b+2.
\]
If \(b=0\), strict excess forces \(u=i=0,\ e=r-1,\ J=2\). The active tree is the bare path; all its three-step chords and both same-row closing legs are unit; both ordinary junctions occur, and all other isolates are singles. Compare the original unit count in [2949, §§2–3][2949]; we do not import a ten-label conclusion.

This is precisely the input **after saturation** in [2265, §3][2265]. Its earlier minimum assumption was used to deduce absence of selected seams; here that absence is the case being tested. For clarity, the remaining deduction is as follows. Strict monotonicity of the three-step formula in either turn makes the turns alternate, hence the two rows lie on concentric circular arcs. In even order the closing legs force equal radii and the active vertices are a regular \((r+1)\)-gon minus one vertex, covered by [2224]. In odd order \(r=2k+1,\ k\ge3\), use [2265, odd case §§1–4][2265odd] with those two unit legs and the actual ordinary junctions. Their mutual distance
\(H_0=2\sqrt{1-(D_0^2-1)/4}-1\)
is below one, so the third distance \(d\) satisfies \(d\ge H_0\). All active subunit distances are strictly below \(H_0\); this junction pair is the unique diameter of the common active unit disks' intersection. Thus at most one isolate pair can be at \(d\). Each of the two ordinary junctions has at most one active contact at \(d\), and the \(s\) singles have at most \(s+r-1\) such contacts by the missing-bonus argument there (internal supports on the two unequal radii cannot both have ties at \(d\)). The bound is \(1+2+s+r-1=n\). None of these saturated estimates assumes a lower bound on the original minimum. Both parities contradict failure, proving the assertion.

## 2. Reduction to the eleven-label lemma

Suppose the theorem fails. [3029, part 1][3029] already excludes at most ten distinct distances here. For exactly eleven, use the actual original labels. The deficit in the lemma follows from [2199]. The preceding length of every gap is rich, so [1319] gives (1) and both ratio bounds, since \(2+\sqrt3<3.7321\) and \(\sqrt{2+\sqrt3}<1.932\).

By §1 a selection exists. Choose **any** such selection. Take eleven consecutive retained vertices keeping its pivot internal, relabeling this window \(P_0,\ldots,P_{10}\). The two retained neighbors are its original supports. If \(1\le j\le6\) measure \(P_0,\ldots,P_7\) and \(P_9,P_{10}\); if \(7\le j\le9\) measure \(P_3,\ldots,P_{10}\) and \(P_0,P_1\). Include \(Y\) in either case. By inducedness the measured diameter forest is a bare eight-path and a disjoint edge, plus the isolate. Its top two lengths remain exactly \(D_0,1\) because actual support pairs remain.

If \(q\ge1/13\), [3011, local theorem and §1][3011] gives ten distinct distances greater than \(1/5\) and \(q<.09\). In the **original set**, there is a second distance below \(1/5\) besides \(q\): either its minimum is smaller, or \(q\) is the rich minimum and [1319] gives its successor below \(2q\). Thus at least twelve original distances occur, impossible. Only lengths, never multiplicity or rarity, were transferred from the measured subset. Consequently **all** actual selecting displacements in such a failure would be \(<1/13\). Applying the eleven-label lemma to even one of them will finish the theorem.

## 3. Radial contraction and a complete low-band count

For the rest of the proof assume the local hypotheses and \(q\le1/13\). We use the contraction and word method of [2399], [2695, §§1–2][2695] and [2715, §§1–2][2715], here with eleven labels, a population of at least 23 and no component-count requirement. Scale every length by \(1/q\):
\[
 \ell_i=\lambda_i/q,\quad M=1/q,\quad D=D_0/q,\quad X=LR/q,\quad
 f=\sqrt{M^2-X^2/4},\ H=1+f,\ p=D^2-M^2=1+2f.
\]
Here and below \(X\) means the scaled support separation. The forest ensures \(LR\) was not a diameter and \(X\le M\). The intersection of the two radius-\(M\) circles on the side away from the pivot has pivot distance \(>M\), impossible for an isolate. Thus in scaled coordinates
\[
 U=(0,0),\quad Y=(1,0),\quad L,R=(H,\pm X/2),\qquad
             .86<D-M<1.
\]
Indeed \(f\ge\sqrt3 M/2\), \(D\ge M+f/M\) and \(f<M\).

For a site \(T=(a,\pm z)\) other than \(U,Y\), write \(z\ge0,\ r=UT,\ s=YT\) in these coordinates and let \(l,g\) be the shorter and longer distances to \(L,R\). Then
\[
 r^2-s^2=2a-1,\qquad l^2,g^2=D^2+r^2-2Ha\mp Xz.
\]
The two support distances cannot both be \(D\), since the other intersection would have pivot distance \(2H>D\). If \(g\le M\), then \(a\ge1+(r^2-1+Xz)/(2H)\); this forces \(r>1\), because for \(r<1\) the lower bound exceeds \(r\), and \(r=1\) would give \(T=Y\). If \(g=D\) then \(2Xr\ge 2Xz\ge p\), whence \(r>\sqrt3/2\); averaging the two squared supports gives \(2a-1\ge(r^2-1/2)/H>0\). These estimates give
\[
 0<r-s\le1,\qquad a=\frac{1+(r-s)(r+s)}2,\qquad
 z^2=\frac{((r+s)^2-1)(1-(r-s)^2)}4.                         \tag{2}
\]
They include \(L,R\) themselves.

Define the word \(e_i=\min\{j:\ell_j\ge\ell_i-1\}\). It starts at zero, is nondecreasing, and \(e_i\le\min(i,9)\) since \(D-M<1\). A radial record \(r=\ell_i,\ s=\ell_j\) requires \(e_i\le j<i\). Each record has at most two sites, reflected in the axis \(UY\) if both occur. There are at least 21 sites beyond \(U,Y\), so \(\sum_i(i-e_i)\ge11\).

For a proposed lower bound \(M\ge R_0\) (\(R_0=26\) or 13) form upper bounds \(A_i\) on \(\ell_i\) starting at \(A_0=1\) since \(q\) is an actual length. Take the smaller of \(c_iA_{i-1}\), where \(c_1=1.932\) and the rest are two, and \(A_{e_i}+1\) when \(e_i<i\). All \(A_i\ge1\). Lower bounds \(C_i\) start at zero through rank seven and at
\[
                   R_0-1.14,\quad R_0,\quad R_0+.86
\]
on the last three ranks. Indeed \(D_0<1+q\) implies \(\lambda_8>.91\) and \((1-\lambda_8)/q<(2+q)/(1+\lambda_8)<1.14\). In descending order propagate \(C_i/2\) to \(C_{i-1}\) and \(C_i-1\) to \(C_{e_i}\) when \(e_i<i\), taking maxima, then take prefix maxima. These are lower bounds in scaled units. Also in original units \(C_i/R_0\le\lambda_i\) for \(i\le9\): the artificial last seed cannot raise \(C_9\) by halving and its other propagation is valid since \(\lambda_{e_{10}}\ge D_0-q>1-.14q\). Discard inconsistent envelopes.

For each prefix of ranks through \(i\), bound its number of records **with weights equal to occupied sites**. The following upper bounds use only preceding prefixes.

1. Add two per potential cell of row \(i\) to the previous cap. Put \(t=e_{10}\). Among labels \(t,\ldots,9\) the scaled gaps are \(<.14\), and all these labels exceed \(.8D\); no two record each other by the next argument. Delete these cells also in crossing counts.
2. For a terminal block \(j,\ldots,i\) of \(k\) high labels (at least \(.8D\)), add to the prefix before \(j\) at most two per potential record crossing to that earlier prefix, plus \(\lfloor k^2/2\rfloor\) internally. For any record with \(r\ge.8D\), the bounds giving (2) yield
\[
   r-s\ge (r^2-1/2)/(2Hr)>.39.
\]
For a double record \(2z\le D\) gives \(a/r\ge\sqrt{39}/8\), hence \(r-s\ge(2a-1)/(2r)\ge\sqrt{39}/8-1/(1.6D)>.72\). In any occupied triangle the two shorter label gaps sum to the longest gap, at most one; a double must be the long edge. Removing both endpoints of a double therefore costs at most \(2+2(k-2)\) in weight. Induct on \(k\), using the simple graph count if no double occurs. The coarse test \(5C_j\ge4(R_0+1)\) suffices since \(j\le9\) for any nonsingleton block tested and \(D_0<1+1/R_0\).
3. For \(A_i<.85R_0\), all sites of the prefix lie strictly on the \(U\) side of line \(LR\), since \(H>\sqrt3 M/2\). Ordered pairs of distances to \(L,R\) are injective there. If \(K'\) labels satisfy \(A_k+A_i\ge R_0+.86\), use cap \((K')^2-2\) by the triangle inequality; both \(D,M\) are eligible in this overcount and the ordered pairs \((D,D),(M,M)\) belong to \(U,Y\).

The checker evaluates all words using \(1/1{,}024{,}000\) units (the first factor \(1.932\) is exact; lower-bound halves round down). At \(R_0=26\) no word has sufficient capacity, proving \(q>1/26\). At \(R_0=13\) there are 525 surviving words out of 41,990. We use the entire closed range \(13\le M\le26\) below.

## 4. The ordered path within the signed slots

The path geometry supplying the new filters is stated explicitly. No assumption is made that its turns are equal, its switches marked, or \(q\) the minimum. Work entirely in scaled units. The eleven chosen path vertices **alone** have induced diameter path \(P_{11}\), since the original graph is a forest. Their own second greatest distance is \(\le M\). By the active order and strict seam argument of [2265, §1][2265] applied just to this path, their cyclic order up to reflection is the even indices increasing, then the odd indices increasing. Each seam span \(z_i=P_{i-1}P_{i+1}\), \(1\le i\le9\), is \(<M\).

All eleven vertices are visible at diameter scale by the disks about their mates. Apply the angular scan of [1899] from any one vertex using a mate ray. Every other ray makes an acute angle with it by the diameter bound; strict convexity orders rays in polygon order. On scanning **away** from the mate on either side, distances strictly decrease after the last diameter neighbor. Hence a chord within one row strictly increases when either endpoint is extended outward in that row. Indeed from a fixed endpoint the sites farther along that same row are met in reverse order when scanning from the opposite row's adjacent mate; the backward direction is identical. Across rows, increasing an odd index separation \(1,3,5,\dots\) with a fixed endpoint strictly decreases length, starting at a diameter. This follows by scanning past the corresponding adjacent mate along the opposite row.

In a row of \(m\) sites a chord spanning \(k\) row steps can be extended \(m-1-k\) times and has final rank at most 9, with ranks numbered from zero. Its own rank is thus at most \(9-(m-1-k)\). The even row has six sites and the odd row five. In particular the rank \(\xi\) of \(X=z_j\) is at most 6, and equality requires \(j\) even. Also \(X>1\). On every three-edge subpath Ptolemy gives
\[
 z_i z_{i+1}\ge D(D-M)=:B.                                      \tag{3}
\]
If \(X\le1\), then \(f>M-1/2,\ D^2>M^2+2M,\ D<M+1\), so \(B>M\), impossible since an adjacent span is \(<M\). Thus \(\xi>\nu\), the rank of the scaled displacement one.

Reverse indices if necessary so \(1\le j\le5\), and write \(T_k=P_{j+k}\) for positive and negative \(k\) in the window. The long branch to the right includes \(T_2,T_3,T_4,T_5\). The ray to \(T_2\) is on the positive-ordinate side beyond \(UL\): \(RT_2\) crosses \(UL\), and \(a>0\) by (2). Later signs alternate, since each edge crosses both \(UL,UR\). The left branch starts at \(T_{-2}\) with negative sign when present, by the reflected argument. Each sign has four of the eight path sites other than \(U,L,R\) (if the two optional branch lengths are odd their extra signs are opposite).

The cyclic order above gives the **increasing** list of \(U\)-radii on the positive side: right even offsets \(2,4,\ldots\), then left odd offsets in order of decreasing absolute value. Indeed the reverse list is met scanning away from \(UL\) past \(L\) in its row and then through the other row toward \(U\). On the negative side the increasing list consists of left even offsets in increasing absolute value, then right odd offsets in decreasing value. All comparisons are strict by [1899]. In particular
* \(T_2,T_4\) are the smallest and second-smallest positive radii;
* \(T_3,T_5\) are the largest and second-largest negative radii;
* \(LT_2>LT_4,\ LT_5>LT_3>X,\ RT_5>RT_3\) by the two chord monotonicities, and \(RT_3<M\) is a seam.

The only optional path sites that can have a diameter contact to \(L\) or \(R\) are the branch starts \(T_{\pm2}\). All eight have \(U\)-rank below 10.

### Turn and projection bounds

Use the nine successive turns \(t_i\in(0,\pi/3)\) of the alternating oriented diameter vectors, all in one sense by [2265, §3][2265] (the order argument before the unit three-step specialization). Thus \(z_i=2D\sin(t_i/2)<Dt_i\). Put
\[
 \rho^2=(D-M)/D=p/(D(D+M)).
\]
By (3) consecutive turn products exceed \(\rho^2\). The sum of the turns plus \(2\arccos(M/D)\) is at most \(\pi\) by the two closing legs: the difference of first and last oriented edges is the sum of the two row closings oriented appropriately, each at most \(M\). Here \(\arccos(M/D)\ge\sqrt2\,\rho\). A contiguous block of \(s\) turns costs at least \(2\sqrt{\lfloor s/2\rfloor\lceil s/2\rceil}\rho\) as in [2956, §1][2956]. For even \(s\) pair adjacent terms. For \(s=2h+1\), weight the adjacent products at positions \(2l-1,2l\) by \((h-l+1)/(h+1),l/(h+1)\), \(1\le l\le h\). Multiplying with those exponents gives exponent \(h/(h+1)\) at each odd term and one at each even term. Thus the two geometric means have product at least \(\rho^2\), which gives the sum bound by AM–GM.

Removing an odd turn leaves four adjacent pairs, so that turn is below \(\Theta_o=22/7-10.828\rho\). Removing turn 4 or 6 leaves blocks of size 3 and 5, so it is below \(22/7-10.555\rho\). For turn 2 or 8 the remaining singleton is at least \(\rho^2/t_i\) and the other block has size 7. Therefore
\[
 t_i+\rho^2/t_i<\theta:=22/7-9.756\rho .
\]
The decimals are strict lower roundings of \(8+2\sqrt2,\ 4\sqrt2+2\sqrt6,\ 2\sqrt{12}+2\sqrt2\), respectively. In any actual configuration \(\theta>0\) and the quadratic discriminant is positive. Every turn is strictly below
\[
 \Theta=\max\{22/7-10.555\rho,\ (\theta+\sqrt{\theta^2-4\rho^2})/2\}.
\]
In particular every span fits a rank below 9 of length \(<D\Theta\). Let \(Z_{\max}\) upper-bound these candidate span lengths. Since \(UT_2=z_{j+1}\), we have
\[
 UT_2\ge B/X,\qquad UT_4\ge
       \frac{2B}{Z_{\max}}\max\{1/2,\,1-\Theta^2/2\}.             \tag{4}
\]
Indeed both chords \(UT_2,T_2T_4\) have length at least \(B/z_{j+2}\) by (3). Their directed angle is \(t_{j+1}/2+t_{j+2}+t_{j+3}/2<\min(2\Theta,2\pi/3)\) by the bearings of differences of equal-length vectors. Project on the internal bisector of their directions.

If \(\xi=6\) or \(X\ge D\Theta_o\), then \(j\) is even. In that case \(j\le4\), and \(T_6\) is present as the third positive radius. Its \(U\)-rank is at most 7 by the six-site row; \(0<UT_6-UT_4\le T_4T_6\le Z_{\max}\) with \(T_4T_6<D\Theta\).

## 5. Population, compatibility and path tests

We detail the [checker](verify.js), adapted from the ten-label [2715 verifier][2715verify]. The proof does not invoke that ten-label theorem for eleven labels. There are at least **19 optional sites** besides \(U,Y,L,R\). We require a clique of this size in a graph of possible signed slots, and its eight optional path sites must survive in this same graph.

### Signed slots and prefix caps

At an interval box use four passes of weak order, the ratio bounds, the word inequalities and the metric bounds for \(M,D,X,p\) of §3, including \(\ell_8^2\ge M^2-p\). To propagate (1) forward take the larger of the two upper bounds; backward take the smaller lower bound given by the alternatives. Restore monotone endpoints and reject impossible strict ordering. Bounds not refreshed after a contraction remain valid outer bounds.

For records with \(r<D\), enumerate each \(e_i\le j<i\) with \(i\le9\), now using \(j\) as the second record index. Use \(0\le r-s\le1\), \(r+s\ge1\), \(0\le a\le r,\ 0\le z\le s\) in (2). Require label hits for \(l\le M,\ g\le D\) and allow either \(g=D\) or \(g\le M,\ r\ge1,\ a\ge1\). A hit means overlapping outward intervals; the squared-distance masks retain **all** possible ranks. In each sign the shorter support is on that sign's side, so the two masks are interchanged on reflection. A record may double only if \(2z\) can hit a label; an exact tangency represents at most one site, though we may keep both signs when undecided.

For \(r=D\), the disk at \(Y\) cuts the \(U\)-circle in the short arc from \(L\) to \(R\), including its endpoints. The record \((D,M)\) gives exactly these endpoints. Other mates have \(s<M,\ z\le X/2\); both support lengths and any distance between two mates are at most \(X\). Distances to \(L\) strictly increase on this arc, so the total number of mates including \(L,R\) is at most \(\xi+2\), also at most \(2(10-e_{10})\). Enumerate the other mates separately using (2) and ranks at most \(\xi\) for the supports and the possible double separation.

The quick population bound adds the mate cap to the other record weights (one or two). Tighten by the prefix recursion of §3 with these actual interval weight bounds, using at most two for crossing cells in the mate row. A high block is used when every length there is at least \(.8D\) throughout the box. For a prefix with radius upper bound \(r_+\) below the lower bound of \(H\), count eligible support labels by \(\ell_k+r_+\ge D\) with outward endpoints. Exclude \(D\) as a support when \(2Xr_+<p\) throughout the box, by the one-diameter inequality in §3. Otherwise remove the reserved pair \((D,D)\). Remove \((M,M)\) only if \(r_+\ge1\), which ensures \(M\) is also in the eligible overcount since \(D-M<1\). Neither population bound may fall below 21.

### Rank filters

In the signed nonmate records, the following masks collect possible **\(U\)-ranks**, using reflection to test both sides through the positive representatives:
* **near**: a possible branch start. It must have a diameter to the opposite support, \(U\)-rank at most 6, \(U\)-length \(<D\Theta\) and at least the first bound of (4).
* **plain**: the \(U\)-rank exceeds \(\nu\), and both support contacts can be nondiameters. This includes every optional path site except possibly branch starts, by §3.
* **far**: a plain possibility with the farther support rank strictly above \(\xi\) and at most 9. This includes the two distinct negative radii of \(T_3,T_5\).
* **high**: ranks whose upper bound meets the second lower bound in (4).

The union of near and plain must have at least four ranks. On the positive side we need three distinct plain high ranks larger than the least near rank, namely \(T_4\) and its two successors in increasing radius. The rank of \(T_4\) must additionally be at most 7 by row extension. When §4 forces \(T_6\), require an intervening larger plain rank at most 7 satisfying the difference test there and still another larger plain rank. These form the second-rank candidate mask for \(T_4\). Such masks are only necessary conditions; they may include mutually inconsistent alternatives.

### Compatibility graph and simultaneous four-site test

Vertices are the optional signed slots, not the four anchors. For distinct slots keep all labels that can realize their squared separation
\[
             (a-a')^2+(\varepsilon z-\varepsilon' z')^2,\quad
             \varepsilon,\varepsilon'\in\{-1,1\}.
\]
Reject two signs of a record if it cannot double. For two mates use labels at most \(X\). A slot with \(U\)-rank 10 or a support mask consisting of rank 10 only is forced attached by a diameter to the tree \(L-U-R\). Two such attached slots cannot have a diameter edge between them by acyclicity. Apart from these restrictions retain every label hit; any nonempty mask gives adjacency. Actual optional sites give distinct vertices of a clique of size at least 19. Repeatedly discard vertices of degree below 18; none from such a clique can be removed. The checker also uses a proper greedy coloring of the surviving graph: each color class is independent, so fewer than 19 colors is impossible.

Among surviving vertices require possibilities for \(T_2,T_3,T_4,T_5\) simultaneously (named P,Q,R,Z locally in the code, not to be confused with the anchor \(R\)). Their signs are \(+,-,+,-\). Require a diameter on the three consecutive edges, ranks below 9 on the two two-step edges, and a nondiameter on the three-step edge. Test the two specific bounds in (4), the upper span bound for \(UT_2\), its diameter at \(R\), and the second-rank mask for \(UT_4\). On the positive side require three larger plain high ranks above \(UT_2\), two larger plain ranks above \(UT_4\), and \(UT_2<UT_4\). On the negative side require three smaller ranks in the union for \(UT_3\), two smaller for \(UT_5\), and \(UT_3>UT_5\). These are precisely necessary directions from §4. Test the support comparisons of §4 by the two support masks, retaining the nondiameter options where required. In particular \(LT_2\) cannot have only rank zero because \(LT_2>LT_4\). The mask comparison asking whether some rank of one mask exceeds some rank of the other tests whether the former mask as a binary integer is at least twice the lowest set bit of the latter, for nonempty masks. No common choice of ranks on different edges is demanded beyond the stated tests.

## 6. Exact finite replay

For each surviving word enumerate every displacement rank \(\nu=0,\ldots,8\) whose initial envelope contains one, and **every** \(\xi=0,\ldots,9\), even those immediately rejected by \(\xi\le\nu\) or \(\xi>6\). Start from the envelopes in §3, \(M\in[13,26],D\in[13,27]\), fixing \(\ell_\nu=1\). There are 9,280 root boxes. With no conclusive rejection, split a widest independent label of width more than one grid unit, weighting \(M\) by three and \(X\) by two. Both children contain the common split point. \(D\) is enclosed by its formula, not independently bisected. Reaching depth 100 or having no splittable coordinate would be an **open** leaf, never an elimination.

The box grid is \(2^{-16}\). Products use safe integers with BigInt fallback for large fixed-point products. Directed quotients and square roots use integer-corrected starting values; upper square roots add one grid unit. Products of two scaled label endpoints after order restoration are at most \((27\cdot65536)^2\); unscaled larger factors used in fixed-point products have the guarded fallback. Squaring across zero uses lower bound zero. For (4) the checker bounds \(\rho^2\) below by the maximum of the rounded-down \(p/(D(D+M))\) and \(.86/(M+.86)\) bounds. It rounds the turn bounds upward, clamping the discriminant from below by zero for square-root evaluation. It forms \(Z_{\max}\) from upper endpoints of all ranks below 9 whose lower endpoint is below the upper span cap. It uses \(B=Dp/(D+M)\) rounded down. For the even-pivot implication the test is triggered only by \(\xi=6\) or a certified comparison of a lower \(X\) with an upper \(D\Theta_o\) (including a nonpositive upper \(\Theta_o\)). Thus the tests include all boundary possibilities allowed by the necessary inequalities.

Run `sha256sum -c 3054.sha256` and `node verify.js | diff -u replay.txt -` under Node 20 or later. The [transcript](replay.txt) has 932,969 splits, maximum depth 32, and zero open leaves. The final leaf counts sum to \(1{,}843+695{,}964+217{,}348+27{,}094=942{,}249=9{,}280+932{,}969\). There is no sampled word class, depth-based rejection or skipped tail. This proves the lemma and hence the theorem.

[Source versions and SHA-256 digests](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1899]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2265odd]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/odd.md
[2399]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-selected-seam-contraction-2399/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2715verify]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/verify.js
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3011]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[3029]: https://github.com/blakestone-x/math/blob/1f9f6c861171671022c611f8028186d8a83f47e5/Erdos-132-convex-lattice/induced-single-tree-windows-3029/theorem.md
