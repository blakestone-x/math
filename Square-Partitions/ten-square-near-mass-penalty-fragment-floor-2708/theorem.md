# Quantitative mass sensitivity and small-fragment floors for ten-square minima (2708)

For the unit square \(Q\), write \(I(A)\) for the infimum of the total internal interface length, counted once with no wall length, of BV partitions with ten positive label areas \(A=(A_i)\) summing to one. Put \(a=1/10\) and define
\[
       d(A,B)=\tfrac12\sum_i |A_i-B_i|,\qquad \tau=.0007 .
\]
The positive mass tube \(d(A,(a,\ldots,a))\le\tau\) is closed and convex.

**Theorem.** On this entire tube, \(I\) is Lipschitz with constant \(14.07\) in \(d\), and every constrained minimizer in the tube has pressure oscillation \(<14.07\). Consequently the penalized objective \(L+14.1\,d(A,(a,\ldots,a))\) has exactly the equal-area global minimizers as its minimizers within the tube.

Every geometric chamber \(C\) of an equal-area global minimizer, with area \(u\) and \(j\ge1\) distinct neighboring labels on positive-length internal edges, satisfies
\[
               u>\min\left(\tau,\frac{\pi\beta_C}{14.1^2j^2}\right),
 \quad
 \beta_C=4\text{ if interior},\quad
 \beta_C=2\text{ if it contacts just one side},\quad
 \beta_C=1\text{ otherwise}.
\]
In particular all chambers have area \(>.000195\), those with one wall have area \(>.000390\), and interior chambers have area \(>.0007\). Here “interior” means no wall trace, not an assumed connected label. This explicitly excludes tiny fragments but does not rule out larger fragments, classify the minimizing topology or compute its perimeter.

A related mass-penalty/reassignment approach for nine regions appears in the public [2514 nine-cell reduction][nine]. The result below uses a near-equal **pressure criterion for every mass vector in its tube**, not connectedness of all labels, a previously classified list of topologies, or an externally peer-reviewed prior-art claim.

## 1. Prefix bounds at slightly unequal masses

Use [2673][reg] for existence, continuity of \(I\) in the positive simplex, regular representative, first-order volume corrections, and stationary pressures with convention \(dL=\sum_i p_i\,dA_i\). Consider a fixed-mass minimizer in our tube whose perimeter is at most \(4.24\). Here every label and every chamber has area \(\le a_+=.1007\), and each label has area at least \(a_-=.0993\). The relative perimeter of any label of area \(A_i\) is at least \(\sqrt{\pi A_i}>.558\) by [2599][cut] (all \(A_i\) lie below \(1/\pi\)). A whole label's relative perimeter \(\lambda_i\) is the sum of its geometric chamber perimeters, since its distinct chambers share no interfaces of positive length. Also \(\sum_i\lambda_i=2L\le8.48\).

We apply the corner account of [2543][span] with cap \(a_+\), taking prices \(t=0\) and \(t=3/5\). The argument at these unequal masses, including chambers with opposite-side contacts, is recalled here. For a chamber \(F\) of area \(u\), positive wall trace length \(w\), set \(E_t=P(F;Q)+tw\) and
\[
 C_t=2\sqrt{\pi/2+\arcsin t+t\sqrt{1-t^2}},\qquad
 B_t=2\sqrt{\pi/4+\arcsin t+t\sqrt{1-t^2}+t^2},\qquad
 D_t=C_t-B_t .
\]
The unit disk clipped at support value \(t\) in one or two adjacent wall normals has area \(C_t^2/4\) or \(B_t^2/4\). For \(E_t\), apply planar anisotropic isoperimetry with these bodies to the set extended by zero: the support is at most one on the internal interface and at most \(t\) on the contacted walls. Thus for one wall \(E_t\ge C_t\sqrt u\) and for two adjacent walls \(E_t\ge B_t\sqrt u\); with no wall the full disk is stronger. For \(t=0\) the same bounds are the familiar single-side/double-side reflections. The planar inequality and constants are the ones in [2543][span].

If \(F\) touches opposite sides, its open connected representative has full projection across the corresponding coordinate. In the plane its variation in the perpendicular slicing direction is at least two, since almost every perpendicular slice is nonempty and bounded, hence its ordinary plane perimeter is at least two. At \(t=3/5\), \(E_t\) is at least \(t\) times that perimeter after extension by zero, so \(E_t\ge1.2>C_t\sqrt{a_+}\). At \(t=0\), in the same perpendicular slices the relative directional variation is at least one whenever the slice is not full up to one-dimensional null sets; the measure of full slices is at most \(u\). Thus \(P(F;Q)\ge1-u>C_0\sqrt{a_+}\). This handles also chambers with three or four contacted sides, rather than importing the exact-area opposite-wall exclusion into an unequal-area argument.

For any chamber with just two adjacent wall contacts choose a proper interior crosscut joining their open intervals. The crosscuts of such chambers at one corner are disjoint and ordered from that corner; all earlier chambers are on the corner side of a later cut by Jordan separation. Fix one such chamber \(F\), fill the region \(O\) on that corner side, and put \(U=F\cup O,\ B=O\setminus F\). Up to length-zero exceptional vertices, the two relative perimeters satisfy \(P(F;Q)=P(U;Q)+P(B;Q)\) since the cut is wholly inside \(F\). Also \(w(U)=w(F)+w(B)\). A constant diagonal unit-vector flux bound gives \(P(B;Q)\ge w(B)/\sqrt2\) because only the two selected adjacent walls contribute. Hence \(E_t(F)\ge E_t(U)\) for both these prices. If any selected earlier chambers have total area \(s_0\), then this is at least \(B_t\sqrt{u+s_0}\) by the clipped-disk bound.

Compare \(E_t\) with \(G_t(u)=B_t\sqrt u+D_tu/\sqrt{a_+}\). Only chambers with two adjacent walls can have a positive deficit. At each corner select just the positive deficits. For \(s_0\le a_+\) the increase \(B_t(\sqrt{u+s_0}-\sqrt u)\) is at least \(B_t s_0/((1+\sqrt2)\sqrt{a_+})\ge D_t s_0/\sqrt{a_+}\) for both chosen prices. For \(s_0\ge a_+\) the increase at \(a_+\) already precludes positive deficit. Thus the successive deficits are at most \(D_t(u_j-\sum_{i<j}u_i)/\sqrt{a_+}\). Their sum is at most \(D_t\sqrt{a_+}\): every \(u_i\) except the last is deducted at least once from later terms. Summing the four deficits is valid for any selected set of chambers. Because \(G_t(u)\ge C_tu/\sqrt{a_+}\), any \(s\) selected labels have relative perimeter sum at least
\[
       C_t\frac{s\,a-.0007}{\sqrt{a_+}}-4D_t\sqrt{a_+}-4t .              \tag{1}
\]
Indeed their total area is at least \(s\,a-.0007\), and their traces have total length at most four. No interface width or chamber count has entered (1).

Use the lower constants \(C_0>2.506,C_{3/5}>3.282\), the upper constants \(D_0<.735,D_{3/5}<.271\) and \(\sqrt{a_+}<.318\). With the individual floor \(.558\), (1) gives valid lower bounds for the sums of the \(s=0,\ldots,9\) smallest perimeters:
\[
          0,\ .558,\ 1.116,\ 1.674,\ 2.232,\ 2.999,\ 3.787,\
          4.575,\ 5.504,\ 6.536.
\]
The rational checker documents each comparison. Increasing the largest perimeter alone if necessary to make total \(8.48\) preserves all these lower partial sums. The increasing vector
\[
                    (.558,.558,.558,.558,.767,.788,.788,.929,1.032,1.944)
\]
therefore majorizes the resulting list. In particular
\[
            \lambda_{\min}>.558,\quad \lambda_{\max}\le1.944,\quad
            \sum_i\lambda_i^2\le8.782834 .                                \tag{2}
\]

## 2. Uniform unequal-mass pressure oscillation

The gradient-rectangle identity of [2671][gradient] applies to regular minimizers at unequal \(A_i\) and regroups its geometric pieces by label. Center \(q_i=p_i-\bar p\) with \(\bar p=\sum_i A_i p_i\). Since \(X+Y=L\) and \(XY\le L^2/4\), completing its square as in [2687 v2][count], but with the actual \(A_i\) weights, gives
\[
       \sum_i A_i\left(q_i-\frac{\lambda_i-2LA_i}{4A_i}\right)^2
           \le \sum_i \frac{\lambda_i^2}{16 A_i}.
\]
This even drops the nonnegative triple contribution and needs no lower bound on triple count. Cauchy on a pair of residuals yields
\[
 p_i-p_j \ \le\ \tfrac14\left(\frac{\lambda_i}{A_i}-\frac{\lambda_j}{A_j}\right)
        +\sqrt{\left(\frac1{A_i}+\frac1{A_j}\right)
                     \sum_\ell\frac{\lambda_\ell^2}{16A_\ell}} .
\]
Insert (2) and \(A_i\in[a_-,a_+]\). The strict rational squared comparison is
\[
  \tfrac14\left(\frac{1.944}{.0993}-\frac{.558}{.1007}\right)
                      +\sqrt{\frac{2}{.0993}\frac{8.782834}{16\cdot .0993}}
       <14.07 .                                                          \tag{3}
\]
In particular (3) is valid for **every** fixed-mass minimizer in the tube at perimeter at most \(4.24\), without needing any of the connectedness or exact-mass conclusions for the ten-square topology.

## 3. Going from pressure multipliers to mass sensitivity

Given two mass vectors \(A,B\) in the tube and fixed starting \(t\), consider the linear path \(A_t=(1-t)A+tB\). At any \(t<1\) where \(I(A_t)\le4.24\), take a minimizing partition at \(A_t\). The full-rank area flows at interior interfaces from [2673][reg] supply a smooth family from this partition with mass vector **exactly** \(A_t+h(B-A)\) for small \(h\). Precisely, the finite composition of volume-correction fields has surjective derivative onto the sum-zero area space; choose a full-rank subfamily and use its inverse function theorem. Its derivative of perimeter is \(\sum_i p_i(B_i-A_i)\). By (3), this is at most \(14.07\,d(A,B)\). The actual value \(I\) at the perturbed area is at most the perimeter of this competitor. Hence the upper right Dini derivative of \(t\mapsto I(A_t)\) is bounded by \(14.07\,d(A,B)\) wherever \(I(A_t)\le4.24\). No differentiability or uniqueness of minimizers for the value function is assumed.

For a continuous scalar function, such an upper right derivative bound \(M\) on an interval gives \(f(v)-f(u)\le M(v-u)\). One elementary proof subtracts \((M+\epsilon)t\); if the result increased, its minimum between the two sample times would occur somewhere before the endpoint, with nonnegative upper right derivative, a contradiction. Then let \(\epsilon\) decrease to zero. Continuity of the value function is provided by [2673][reg].

First start at the equal mass point and end at any mass vector in the tube. The rational competitor in [2543][span] gives equal-mass value \(<4.23\). Were the path's value to attain \(4.24\), at its first attainment we could integrate the derivative bound up to that point, obtaining a contradiction from \(14.07\tau<.01\). Thus **every** value in the tube is below \(4.24\). For any two points their segment is in the tube, and we can now apply the derivative bound along it in both directions. This proves the \(14.07\)-Lipschitz comparison and (3) throughout.

For any partition of tube masses \(A\), its perimeter is at least \(I(A)\ge I(a,\ldots,a)-14.07\,e\), where \(e=d(A,(a,\ldots,a))\). Adding \(14.1e\) gives at least \(I(a,\ldots,a)+.03e\). The minimizing labels for this penalized objective are therefore exact and their partitions minimize the original problem. No artificial classification constraint enters this conclusion.

## 4. Explicit cost of an individual fragment

Let \(C\) be a chamber of an equal-area minimizer, with area \(u\le\tau\). Each of its internal interfaces goes to a different label from its own; its perimeter is the sum of the interface lengths to its \(j\) distinct neighboring labels. Choose a neighbor receiving the largest of these lengths and relabel all of \(C\) to it. This changes the excess/deficit by exactly \(u\), keeping the mass vector in the tube, and saves at least \(P(C;Q)/j\) internal length. Other length can only decrease on relabeling. From Section 3 the perimeter saving is at most \(14.07u\). On the other hand isoperimetry gives
\[
                         P(C;Q)\ge\sqrt{\pi\beta_C u}.
\]
For no wall trace or just one, this is the plane or reflected half-plane inequality; otherwise use the square relative profile [2599][cut]. The square-root branch is the smallest branch for such small \(u\). Comparing the two estimates and using \(14.07<14.1\) yields \(u>\pi\beta_C/(14.1^2j^2)\) whenever \(u\le\tau\). When \(u>\tau\) the stated minimum comparison is automatic. Since \(j\le9\), the three displayed absolute floors follow. This argument also covers a chamber that happens to be its label's only piece, since its area is then \(a>\tau\).

There is also a useful simultaneous form. Choose any collection of chambers of total area \(z\le\tau\), and group them into blocks by positive-length interface adjacency among the chosen chambers. Every block contacts a retained chamber: otherwise the full face adjacency graph would have a disconnected component, which is impossible on the connected square (the union of such a group would have zero relative perimeter). Let \(I_B\) be the total length of the interfaces internal to a block \(B\), and \(s_{Bj}\) its length of contact with retained chambers of label \(j\). Relabel every block to a maximizing retained label. Distinct blocks have no shared interface arc. The operation deletes at least \(\sum_B(I_B+\max_j s_{Bj})\) length, without additional perimeter on unchanged pieces. Its error is at most \(z\), so
\[
                  \sum_B(I_B+\max_j s_{Bj})\le14.07\,z .
\]
If \(k_B\) is the number of contacting retained labels, each summand is at least \(\sum_{F\subset B}P(F;Q)/\max(2,k_B)\): the latter perimeter sum equals \(2I_B+\sum_j s_{Bj}\). Thus the same estimate can exclude small collections with greater certified deletion savings; no assumption about connectedness of the retained labels is needed.

The calculation is a quantitative obstruction to very small fragments only. It does not claim the tube contains all potential modified competitors after larger finite reassignments, any structure of minimizers at medium-sized mass errors, or that fragmented labels have been eliminated.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[span]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[gradient]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[count]: https://github.com/blakestone-x/math/blob/614efed68997b2c738e212abdee188a6379c511f/Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/4805195a6c5d23d3804c48d107439721de6e43d3/Square-Partitions/nine-equal-area-square-repeated-label-reduction-2514/theorem.md
