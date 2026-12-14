# A large supported circle from a rich second distance and at most half as many lengths

**Theorem.** Let \(S\) be a set of \(n\ge10^7\) distinct points in the Euclidean plane with \(L\le n/2\) distinct positive distances. Suppose the second-largest distance is realized by more than \(n\) unordered pairs. Then some positive-radius circle contains **more than \(0.013n\)** sites incident to a largest or second-largest pair.

No multiplicities at ranks three and below are required. In particular, if \(S\) failed the two-rare-distances conclusion of [Erdős–Pach #132](https://www.erdosproblems.com/132), both hypotheses would hold: the diameter is rare and then every smaller distance occurs more than \(n\) times, so \((L-1)(n+1)+1\le n(n-1)/2\). Here a distance is rare if it occurs on at least one and at most \(n\) unordered pairs. The theorem supplies a **starting circle**, not an unrestricted rarity conclusion at \(10^7\).

**Method.** We use the cyclic profiles and transition argument in [2710 §§1–2][b2710] and the normalized frames in [2703 §2][b2703]. Three ingredients are important at this scale. A large witness fan forces many supported sites that can be deleted with little or no cost to the unit count. The square mass of the edge lengths both controls frame errors and discounts unequal edges. Finally we count heavy circle centers on the same bisector by charging all except one by their actual populations, not the global maximum. The witness deletion idea came from the parallel radial-concentration investigation; its full argument is included here. All terminating decimals are rational constants.

## 1. Witness fans and the loss budget

Normalize the two largest distances to \(D>1\) and one. Let \(A\) be all diameter endpoints, \(B\) the other sites with a unit neighbor, and \(U=A\cup B\). Write \(H\) for the largest number of sites of \(U\) on a positive-radius circle. Suppose for contradiction that \(H\le.013n\).

On any subset of \(m\) sites the number of unit pairs is at most \(3m/2\). If present, one is either the second-largest distance, to which [Vesztergombi's bound](https://doi.org/10.1016/0012-365X(87)90027-6) applies (also [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5)), or the diameter. To recall the latter bound, a planar diameter occurs at most \(m\) times. For a noncollinear set with \(v\) hull vertices, the ordered pair of strict maximizing and minimizing sites of a linear projection is constant on each of at most \(2v\) direction intervals cut out by outward normals of hull edges and their negatives. Each ordered diameter pair realizes such a strict pair at its own direction, by projection of its length, so there are at most \(2v\) ordered diameters. The collinear and empty cases are direct. Since all unit pairs are in \(U\), we have \(|U|>2n/3\).

Choose for every \(X\in A\) a diameter mate \(P_X\), and for every \(X\in B\) a unit neighbor \(P_X\). Use these witnesses unchanged. Remove from \(U\) any class of size less than three to form \(Z\) of size \(u\); this loses at most two sites. Put
\[
                     x=u/n,\qquad x_0=.666,\qquad x>x_0 .
\]
Let \(f_A(T), f_B(T)\) count assignments to \(T\) from \(Z\) in each class. Define
\[
       e_A(T)=(f_A(T)-4)_+,\quad e_B(T)=(f_B(T)-2)_+,\qquad
       E_A=\sum_T e_A(T),\quad E_B=\sum_T e_B(T).
\]
Here \(w_+=\max(w,0)\). We claim
\[
                  E_A+E_B/3 < |U|-2n/3\le u-x_0 n.               \tag{1}
\]

To see this, order each assigned fan around its witness. Each \(A\)-fan is on a \(D\)-circle with all mutual distances at most \(D\), and each \(B\)-fan is on a unit circle with all mutual distances at most one. Each therefore fits on an arc of angular width at most \(\pi/3\): relative to any one member the angles lie within \(\pm\pi/3\), and even the two extreme angles there differ by at most \(\pi/3\). A closed disk of radius at most the circle radius and with a different center, containing two such members, strictly contains the open arc between them. Indeed its intersection with the circle is a closed arc shorter than a semicircle, with strict containment off the arc endpoints.

An assigned \(B\)-site strictly between the extremes has no unit neighbor except \(T\), since the unit disk of any other site contains both extremes. An assigned \(A\)-site with at least two assigned predecessors and at least two assigned successors has **no** unit neighbor. For any site \(V\ne T\), at most one fan site can be a diameter mate of \(V\): the two possible intersections of equal \(D\)-circles about \(T,V\) are separated by \(\sqrt{4D^2-|T-V|^2}>D\). So a predecessor and a successor both lie in the unit disk about \(V\), putting the inner site strictly inside it. The witness \(T\) itself is at distance \(D\).

These designated sites are disjoint across fans because assignment is single-valued. Deleting them from \(U\) loses at most \(E_B\) unit pairs. Applying the subset bound to the remainder gives
\[
                    n<E_B+\tfrac32(|U|-E_A-E_B).
\]
This proves (1), since \(|U|\le u+2\) and \(n\ge10^7\).

### Counting exclusions

For \(X,Y\in Z\), call anchor \(Y\) unusable at pin \(X\) under any of the tests of [2710, (1)][b2710]:
\[
\begin{array}{ll}
 X=Y\text{ or } |X-Y|\ge1;\\
 |P_X-P_Y|=D &\text{and at least one of }X,Y\text{ belongs to }B;\\
 |P_X-Y|=D &\text{and }X\in B;\\
 |X-P_Y|=D &\text{and }Y\in B.
\end{array}                                                       \tag{2}
\]
Write \(T\sim V\) for a diameter pair among the original sites, and \(d_T\) for the diameter degree. Then \(d_T\le H\), \(\sum d_T\le2u\) (all diameter endpoints are retained if there are at least three, and otherwise there is only one diameter). The first row of (2) costs at most \(6u\) ordered pairs by the diameter and unit bounds on \(Z\).

Among the full diameter neighbors of \(V\), only the two extremes of their arc can witness \(B\)-sites. An intermediate one cannot, by applying the open-arc observation to the unit disk of the proposed \(B\)-site, which contains the extremes. Likewise every intermediate one is a diameter leaf, using the diameter disk of any site other than \(V\). Thus the intermediate ones together can receive at most one assignment from \(A\), namely from \(V\). In particular
\[
 \sum_{T\sim V} f_B(T)\le\min\{2H,\ 4+\sum_{T\sim V}e_B(T)\},
 \qquad
 \sum_{T\sim V} f_A(T)\le9+\sum_{T\sim V}e_A(T).
\]
These upper bounds also cover empty and singleton neighborhoods. It follows by interchanging sums that
\[
 \sum_V f_B(V)\sum_{T\sim V}f_A(T)\le9u+2HE_A,\qquad
 \sum_V f_B(V)\sum_{T\sim V}f_B(T)\le4u+2HE_B.
\]
The second row of (2) costs at most twice the first sum plus the second sum. The last two rows together cost at most \(2\sum_T f_B(T)d_T\le8u+2HE_B\). Combining all rows, the unusable count is at most
\[
             36u+4H(E_A+E_B)\le36u+12H(u-x_0 n).               \tag{3}
\]

## 2. The lower collision moment

Each remaining class is strictly convex, since the witness disk through a site contains that entire class and its tangent there strictly exposes the site. Use all \(u\) directed counterclockwise cyclic edges of these classes, including wrap edges. By the monotone-list lemma in [2710 §1][b2710], at each pin the usable anchors of a class split into at most two linear lists, intervals in the induced cyclic order, one strictly increasing and one strictly decreasing in distance. An edge retained in forward order inside one such list sees the pin strictly on its left. This geometric lemma requires only the witness choices and (2): its proof uses no size threshold, forest assumption, or rarity at lower ranks.

Retain a cyclic edge at a pin if both endpoints are usable and consecutive within one list in forward order. Each unusable site costs at most two starts, and list ends cost at most four more per pin. By (3) at least \(\phi u^2\) occurrences remain, where
\[
            \phi=1-\frac{76}u-\frac{24H(u-x_0n)}{u^2}.
\]
An occurrence has the ordered profile of its two distance ranks among the \(L\) lengths. Its absolute rank difference \(j\) is positive; per pin these differences sum to at most \(4L\) by telescoping. Weight profiles by \((8-j)_+\). Their total occurrence weight is at least \(8\phi u^2-4Lu\); the sum of squared weights over distinct profiles is at most \(2L\sum_{j=1}^7(8-j)^2=280L\).

For the number \(E\) of ordered pairs of equal retained profiles, including self-pairs, this gives
\[
            E/u^3\ge\frac{x}{140}(8\phi-2/x)^2>.1187.           \tag{4}
\]
Indeed
\[
   \sqrt x(8\phi-2/x)\ \ge\
   F(x)=\sqrt x\left(7.9999-\frac2x-2.496\frac{x-x_0}{x^2}\right)
\]
by \(608/u<.0001\) and \(H\le.013n\). This lower bound is positive and increasing for \(x\ge x_0\):
\[
           2x^{5/2} F'(x)=7.9999x^2+4.496x-3\cdot2.496 x_0>0
\]
already at \(x_0\). Thus the occurrence lower bound is positive, and Cauchy–Schwarz with \(L\le n/2\) gives (4) since \(F(x_0)^2/140>.1187\).

## 3. Carrying the edge-length distribution through the upper bound

Partition the directed edges by length, writing \(t\) for class size and putting
\[
                         P=\sum_t t^2/u^2 .
\]
All such sums count each class, including equal-sized classes separately. The fraction of ordered edge pairs of unequal lengths is \(1-P\).

### Congruent pairs

The equal-edge part \(E_c\) satisfies
\[
               E_c/u^3\le\sqrt{2/u+2(H/u)^2+7P/\sqrt u}.        \tag{5}
\]
For clarity we record the estimate retaining class sizes in the frame proof of [2710 §2][b2710]. In each length class use direct isometries \(g_i\) taking its directed edges to the same template. Ordered distances determine the image of a matched pin since it is on a specified side. Each angle occurs at most twice in the class by strict convexity of each of the two polygons, and the maps are distinct as their starting vertices differ. For \(z\in Z\) and edge \(k\) let \(N_{zk}\) count \(i\) in its length class with \(g_i z\in g_k Z\). Then
\[
                 (E_c/u^3)^2\le \sum_{z,k}N_{zk}^2/u^4 .
\]
In the numerator, pairs of indices \(i,j\) of equal angle cost at most \(2u^3\).

For unequal angles let \(w\) be the center of \(g_i g_j^{-1}\). For this length class write \(r_{w,y}=\#\{k:g_k^{-1}w=y\}\), \(f_w=\max_y r_{w,y}\), and \(E_w=\sum_y r_{w,y}(r_{w,y}-1)\). The last number counts the ordered distinct pairs with center \(w\). For this fixed \(i,j\), summing over \(z,k\) costs at most \(2u f_w+2\sqrt{2u}\,t\): as \(k\) varies, inputs \(g_k^{-1}g_j z\) in \(Z\) are sent into \(Z\) by rotations of the same angle about \(g_k^{-1}w\). Split by output polygon. Domains of distinct centers for one output polygon intersect in at most two points, since their outputs differ by a fixed nonzero translation, and such a translation matches at most two sites of a strictly convex set ([2703 §2][b2703]). Hence the total domain size \(W\) over \(k\) for each polygon satisfies \(W^2/u\le f_w W+2t^2\) by Cauchy–Schwarz on the inputs. This gives the stated cost.

Each fiber has size at most \(H\), using the distinct inverse images of one template endpoint different from \(w\), lying on a circle about \(y\). Distinct fibers of size at least two, over all \(w,y\) of this class, share at most one index, since two direct isometries agreeing at two points coincide. Therefore \(J_w=\sum_y(r_{w,y}-\sqrt t)_+\) satisfies \(\sum_w J_w\le t\): the fibers above \(\sqrt t\), numbering \(b\) with total size \(R\), obey \(R^2/t\le R+b^2\), hence \(R\le t+b\sqrt t\). Since \(\sum E_w\le t^2\), \(E_w\le t^{3/2}+H J_w\) by splitting each individual fiber at \(\sqrt t\), and \((f_w-\sqrt t)_+\le\min(J_w,H)\), we get
\[
                         \sum f_w E_w\le 2t^{5/2}+H^2 t .
\]
Thus the unequal-angle cost before dividing by \(u^4\) is at most
\[
           \sum_t (4u t^{5/2}+2uH^2t+2\sqrt{2u}\,t^3).
\]
Use \(t\le u,\ \sum t=u,\ \sum t^2=Pu^2\), and \(4+2\sqrt2<7\) to get (5).

### Unequal lengths and next matches

Use a lag scale \(T=120\) and a heavy threshold \(\alpha\sqrt u\) with \(\alpha=13/5\). We detail the accounting from [2710 §2][b2710], since the constants and the last two charges change.

For fixed pins \(X,Y\) each pair of linear lists gives an increasing partial matching of edge starts whose ordered profiles agree but whose edges differ in length. Only lists of the same monotonicity can match; there are at most eight list pairs, each list paired at most twice. Charge a match to the next such match of this list pair with weight \((1-(j+k)/T)_+\), where \(j,k\) are forward gaps of starts in the full respective cycles. The loss for last matches and these weights, after normalization by \(u^3\), is at most
\[
                                  8/u+4/T.                    \tag{6}
\]
Indeed along any one matching the gaps telescope, the linear list spans in cyclic steps sum to at most \(u\) on either side before allowing the two uses, and there are \(u^2\) ordered choices of pins.

Fix the two initial edges and gaps. The two matches give corresponding anchors \(a\mapsto b\) satisfying \(|X-a|^2=|Y-b|^2\). The two successive edges share an endpoint on one side if and only if they do on the other: the only possible repeated position is the second anchor and the next start, and ranks are strictly monotone within each list. The first three distinct correspondences, on each side noncollinear and in cyclic order, give \(Y=KX+t'\) with \(\det K>0\), by subtracting squared equations (the two ordered triples have the same orientation). Thus each source pin gives at most one target pin.

When more than four pin pairs occur, three of the source pins are noncollinear because a line meets each strictly convex class in at most two sites. Hence the polynomial
\[
                       |z-a|^2-|Kz+t'-b|^2                      \tag{7}
\]
is the same for all correspondences: differences are affine and vanish on those pins. Its linear terms give a single affine map on anchors, with linear part \(K^{-\mathsf T}\). The polynomial is nonzero, since an identity would give a direct isometry carrying the initial edge to the other.

As a result, for fixed initial edges, gaps with more than four pin pairs form a partial bijection. A shared endpoint gives \(j=k=1\). Otherwise, if the source edge lines intersect, the affine parameter of their intersection on the first edge is preserved on the target side. This fixes the intersection of target edge lines. It is exterior to the target polygon because the two disjoint edges are supporting faces; the two extreme rays from this exterior point fix the two supporting lines. Thus knowing the first determines the second. For parallel lines the other parallel supporting edge is likewise unique. The inverse argument fixes \(j\) from \(k\).

Over unrestricted positive gaps the weights sum to at most \(T^2/6\), by integration of the decreasing tent over the nonnegative quadrant, using lower unit squares. On a partial bijection they sum to at most \(T/4\): each is at most the average of \((1-2j/T)_+\) and \((1-2k/T)_+\) by convexity, and each gap on either side is used once at most. Consequently transitions with at most four pin pairs, then those with more than four but at most \(\alpha\sqrt u\), together cost at most
\[
                (1-P)\left(\frac{2T^2}{3u}
                    +\frac{\alpha T}{4\sqrt u}\right)           \tag{8}
\]
after normalization. The initial edges admit just \((1-P)u^2\) choices.

## 4. Heavy transitions

For every remaining transition the zero set of (7) carries more than \(\alpha\sqrt u\) sites of \(Z\), as does its image under \(z\mapsto Kz+t'\). All such conics have nonsingular homogeneous matrices: a nonzero singular equation has real locus contained in two lines or a point, insufficient even for nine sites. No three points of one conic are collinear. Five such points determine the equation up to scale, as products of two lines pairing four points isolate the fifth evaluation in the six-dimensional space of quadratic polynomials. In particular the family is finite and distinct members have at most four sites in common.

For any such family of \(N\) members and total incidence count \(J\) with pairwise intersections at most \(p\) sites, Cauchy–Schwarz gives
\[
 J^2/u\le J+pN^2,\qquad
 N\le b_p\sqrt u,\quad J\le\alpha b_p u,
 \qquad b_p=\frac{\alpha}{\alpha^2-p}.                          \tag{9}
\]
Indeed use \(N\le J/(\alpha\sqrt u)\); below \(p=4\) or \(2\).

### Nonscalar part

For fixed initial source edge and fixed source and target conics \(Q,Q'\) with nonscalar quadratic parts there are at most **four** maps \(Kz+t'\). Fix a polynomial representative of \(Q\). Expression (7) is \(\lambda Q\) with \(\lambda\ne0\). The determinant of the homogeneous matrix of \(|z-a|^2-\lambda Q(z)\) vanishes, as it represents \(|Kz+t'-b|^2\). This cubic in \(\lambda\) has nonzero leading coefficient by nonsingularity and has a root zero, giving at most two possible nonzero values. For either, \(K^{\mathsf T}K=I-\lambda V\) is fixed, where \(V\) is the quadratic part of \(Q\). The quadratic part of the image is also nonscalar, since
\[
 K^{-\mathsf T} V K^{-1}=(K^{-\mathsf T}K^{-1}-I)/\lambda .
\]
Two maps for the same \(\lambda\) differ on the output side by a direct isometry preserving \(Q'\) up to scale. Its homogeneous matrix has determinant one. Taking determinants in the congruence of the invertible conic matrix shows the real scale has cube one and is therefore one. A rotation preserving the nonscalar symmetric quadratic matrix must fix each eigenline, allowing just \(I,-I\). For each rotation the translation is unique: a nonzero translation fixing the polynomial would put its displacement with last coordinate zero in the kernel of the homogeneous matrix, by comparing linear and constant coefficients.

The linear terms of (7) fix the target edge for each map and \(\lambda\). For each source pin on \(Q\) there is now at most one current match, irrespective of the successor, since the pin pair and initial edges fix the list pair and match. The total nonscalar cost is at most \(4uJN\), hence after normalization at most
\[
                              4\alpha b_4^2/\sqrt u .           \tag{10}
\]

### Scalar part: a primary center on each bisector

Now \(K=sR\) with a direct rotation \(R\), \(s>0,\ s\ne1\): equal scale would preserve edge lengths. The rich loci are circles, with centers \(c,c'=Kc+t'\) and radii \(r,sr\) respectively. Comparing the linear and constant harmonics in (7) on \(|z-c|=r\) gives
\[
             a-c=K^{\mathsf T}(b-c'),\qquad
             |a-c|^2-|b-c'|^2=(s^2-1)r^2 .
\]
Hence \(|b-c'|=r,\ |a-c|=sr\). In particular the two centers are on the respective perpendicular bisectors. For fixed initial edges and centers, the radii and the direct similarity are determined by these identities: the first endpoints give \(r,s\) and the rotation between nonzero vectors, and the centers give the translation.

Let \(\mathcal C\) consist of centers of circles containing more than \(\alpha\sqrt u\) sites of \(Z\). For each \(c\in\mathcal C\) let \(h_c\) be the largest population in \(Z\) of any one circle centered there. Choose one realizing circle per center. Using \(N=|\mathcal C|\) and \(J=\sum_c h_c\) for **this** family, (9) holds with \(p=2\).

For an edge \(i\), let \(\mathcal C_i\) be the centers in \(\mathcal C\) on its perpendicular bisector. If nonempty, choose a primary center of largest \(h_c\), breaking ties arbitrarily, and call the rest secondary. Any two centers occur together at most four times: their line fixes the unoriented edge direction, and each strictly convex polygon has at most two parallel edges. Thus
\[
 \sum_i|\mathcal C_i|\le u+4\binom N2\le u+2N^2,\qquad
 B:=\sum_i\sum_{\text{secondary }c\in\mathcal C_i} h_c
 \le 4\sum_{\{c,d\}\subseteq\mathcal C}\min(h_c,h_d)\le2NJ .
\]
For the first bound use \(j\le1+\binom j2\); for the second, each secondary population is the minimum in its pair with that edge's primary, and \(\min(h_c,h_d)\le(h_c+h_d)/2\).

For fixed initial edges \(i,j\) and centers \(c\in\mathcal C_i,\ d\in\mathcal C_j\), the number of current matches charged here is at most \(\min(h_c,h_d)\), by the determined similarity, even if other circles share a center. Primary–primary choices cost at most \(H(1-P)u^2\). Secondary on the first side and primary on the second cost at most \(Bu\); all choices secondary on the second side cost at most \(B(u+2N^2)\). This accounts for both-secondary choices once. Since the last two costs together are at most \(4NJ(u+N^2)\), the normalized scalar cost is at most
\[
                (1-P)H/u+\frac{4\alpha b_2^2(1+b_2^2)}{\sqrt u}. \tag{11}
\]

## 5. Boundary constants

Combine (5), (6), (8), (10) and (11). Put
\[
 U_0=6660000,\quad R_0=2580,\quad q=.013/.666 .
\]
We have \(u\ge U_0>R_0^2,\ H/u\le q\). With \(T=120,\ \alpha=13/5\), the following rational inequalities hold:
\[
\begin{aligned}
 2/U_0+2q^2&<.0277^2,
 & 7/R_0&<2\cdot.0277\cdot.0512,\\
 q+2T^2/(3U_0)+\alpha T/(4R_0)&<.0512,\\
 8/U_0+4/T+
   \big(4\alpha b_4^2+4\alpha b_2^2(1+b_2^2)\big)/R_0&<.0385 .
\end{aligned}
\]
The first row permits the affine upper bound \(.0277+.0512P\) on the square root in (5), by squaring. It follows that
\[
         E/u^3 < .0277+.0512P+.0512(1-P)+.0385=.1174,
\]
contrary to (4). This proves the theorem.

**Reproduction.** Run `python3 -IB verify.py` and compare with [the recorded output](replay.txt). The verifier checks rational inequalities and finite controls, not the planar theorem by enumeration. The [antecedent hashes](antecedents.sha256) refer to a common repository revision.

[b2703]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/shell-collision-cutoff-2703/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
