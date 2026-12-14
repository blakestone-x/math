# From cyclic profiles to shell concentration: two rare distances for \(n\ge10^{10}\)

**Theorem.** Every set of \(n\ge10^{10}\) distinct points in the Euclidean plane determines at least two different positive distances each realized by at most \(n\) unordered pairs.

This gives an explicit sufficient threshold below the \(10^{19}\) of [1996][b1996]. It does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132) at all orders; no optimality or historical priority is claimed.

**Outline.** We count common cyclic profiles on two separately convex classes as in [1995][b1995], charging noncircular loci in aggregate and retaining the distribution of congruence-class sizes. This finds a first circle. To grow a family of concentric circles, we count *single* equalities in a grid: nearby pairs of equalities give comparisons of two-anchor profiles. An ellipse coincidence is possible only at matched radii. This yields a population inequality for every short prefix of the shells. We finish using a weighted mixture of length distributions, treating arbitrary off-shell sites by a three-anchor version of the grid. The ingredients are related to [1997][b1997], [2466][b2466] and [2483][b2483], but we do not invoke any asymptotic concentration theorem. All terminating decimals are exact rationals.

## 1. Supported sites and ordered profiles

Assume a counterexample. Write \(L\) for the number of realized positive distances. By [2199][b2199] the diameter graph is a forest, hence its multiplicity is at most \(n\). All smaller positive distances have multiplicity greater than \(n\), giving
\[
           (L-1)(n+1)+1\le n(n-1)/2,\qquad L\le n/2.
\]
Normalize the largest two to \(D>1\) and one. Let \(A\) consist of all diameter endpoints, and \(B\) of all remaining sites with a unit neighbor. Their union \(U\) retains both largest lengths and every unit pair. By [Vesztergombi's second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6), also stated in [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5), there are at most \(3|U|/2\) unit pairs. Thus
\[
                             |U|>2n/3 .
\]
Choose one witness \(P_X\) at distance \(D\) for each \(X\in A\), at distance one for each \(X\in B\). The witness disk through \(X\) contains its entire class \(A\) or \(B\) and strictly exposes \(X\) there. These are two separately strictly convex classes; joint convexity is not assumed. All witnesses are retained as data when restricting the sets of pins or anchors.

For a pin \(X\in U\) call a target \(Y\in U\) unusable if any of the following holds:
\[
 X=Y,\quad XY\ge1,\quad P_XP_Y=D,\quad P_XY=D,\quad XP_Y=D. \tag{1}
\]
Here juxtaposition denotes distance. Use the cyclic order in each target class. As in [1995 §2][b1995], the usable targets split into at most two linear lists per class, one on either side of the ray \(XP_X\), with distances from \(X\) strictly monotone on each. To recall why, \(X\) and the usable targets of one class are strictly exposed in their union with \(P_X\) by their respective witness disks, using (1). In particular the disk at \(P_X\) through \(X\) contains those targets at distance at most one from \(P_X\), and the disk at \(P_Y\) contains both \(X\) and \(P_X\). The targets thus occur in angular order at \(X\), up to a cyclic starting point, within the open semicircle about \(XP_X\); none can be between \(X\) and \(P_X\). If targets \(Y,Z\) on one side are at increasing angular deviations and \(XZ\ge XY\), put \(X=0\) and denote the vectors of \(P_X,Y,Z,P_Y\) by \(p,y,z,w\). Then \(y=\alpha p+\beta z\) with positive coefficients, \(\beta<1\) by perpendicular projection and \(\alpha+\beta>1\) by exposure. Squared distance comparisons give
\[
  w\cdot p\ge0,\qquad w\cdot p>w\cdot y,\qquad w\cdot z\ge w\cdot y
\]
using \(|w-p|\le1\le|p|,\ |w-p|,|w-z|\le |w-y|\), and \(|p|>|y|\). This contradicts \(w\cdot y\ge(1-\beta)w\cdot p+\beta w\cdot z\).

Use all of \(U\) except classes of size less than three, leaving a set \(Z\) of \(u>.666n\) sites. Suppose no witness is assigned more than \(F\) sites in \(Z\). Then (1) costs at most \((4F+8)u\) ordered pairs from \(Z\). The first two tests cost at most \(6u\), by the forest bound and the same second-distance bound on this subset (if no diameter remains, a realized unit is the largest distance and has at most \(u\) pairs by the planar diameter bound). Orient the diameter forest with outdegree at most one. For \(f(T)\) the witness counts, the third test costs at most \(2\sum_{T\to W} f(T)f(W)\le2Fu\). Each of the last two costs at most \(u+Fu\) by the same orientation, replacing one count by a site indicator.

Form all cyclic consecutive ordered triples of the surviving classes, counterclockwise, \(u\) triples in all. For every pin in \(Z\), keep only triples of usable sites consecutive within one of its linear lists. Each unusable site costs at most three starts, plus at most eight starts per pin at list ends. At least \(\phi u^2\) occurrences remain for
\[
                     \phi=1-(12F+32)/u .
\]
Use this when positive. A profile gives the ordered ranks of the distances to the triple among the \(L\) lengths. Its span \(s\) is the largest minus smallest rank. Per pin the sum of retained spans is at most \(8L\) by telescoping on the lists, each rank gap used at most twice.

Let \(E\) count ordered pairs of retained occurrences with identical profiles, including self-pairs. Then
\[
                E/u^3\ \ge\ 3\phi^4 u^3/(512 L^3).              \tag{2}
\]
Indeed give each profile weight \((1-s/T)_+\) for \(T=16L/(\phi u)\); here \(x_+=\max(x,0)\). The retained weight is at least \(\phi u^2/2\). Profiles are strictly monotone, so the squared weights over distinct profiles sum to at most \(2L\int_0^T x(1-x/T)^2\,dx=LT^2/6\), using \(s-1\le x\) on \([s-1,s]\) for the number of intermediate choices. Cauchy–Schwarz gives (2).

## 2. Finding the first shell

Let \(H\) be the largest number of sites of \(U\) on any positive-radius circle. We prove
\[
                               H>.0018n.                       \tag{3}
\]
Suppose not. Then one can use \(F=2H\), by taking the two witness circles at each possible witness, so \(\phi>.935\), and (2) gives \(E/u^3>.01058\).

For two ordered triples of anchors \(a_i,b_i\) with equal profiles at pins \(x,y\), subtraction of squared distances gives \(y=T(x)=Kx+t\) with \(K\) invertible. Both triples are noncollinear with the same orientation; the two row differences of the \(b_i\) multiplied by \(K\) give the corresponding differences of the \(a_i\), so \(\det K>0\). The three polynomials
\[
                        |x-a_i|^2-|Kx+t-b_i|^2                  \tag{4}
\]
are identical by construction and vanish at all matched source pins. An identically zero polynomial implies ordered congruence by comparing quadratic terms and evaluating at the anchors. Conversely, ordered congruence gives this identity by uniqueness of the affine solution to the subtracted equations. For fixed triple the profile is injective in the pin.

**Noncongruent pairs.** First treat (4) with nonscalar quadratic part, applying the bundle idea from [1997, supplementary §§3–4][b1997b]. Pairs with at most \(4\sqrt u\) matches contribute at most \(4u^{5/2}\). For all others consider the family of all nonzero quadratic equations up to scale carrying at least \(4\sqrt u\) sites of \(Z\). Each has nonsingular homogeneous matrix: the real locus of a nonzero singular equation is contained in two lines or a point by diagonalization, hence carries at most eight sites, as each class is strictly convex. On a nonsingular conic no three sites are collinear. Five sites on it determine the equation up to scale: products of line equations pairing four sites isolate evaluation at the fifth, so the evaluation map on the six-dimensional space has rank five. Thus the family is finite; distinct members share at most four sites. For the number \(N\) of members and their total incidences \(J\) with \(Z\), Cauchy–Schwarz gives
\[
          J^2/u\le J+4N^2\le J+J^2/(4u),
          \qquad J\le4u/3,\qquad N\le\sqrt u/3.
\]

Fix representatives \(Q,Q'\) of the source and target equations for a remaining pair: (4) equals \(\lambda Q(x)\) for nonzero \(\lambda\), and \(Q'\) is proportional to \(Q\circ T^{-1}\). Both are in the family. If \(Q(x)=x^{\mathsf T}Vx+2w^{\mathsf T}x+q_0\), then
\[
             K^{\mathsf T}K=I-\lambda V,\qquad
             K^{\mathsf T}(b_i-t)=a_i+\lambda w.
\]
The quadratic part \(K^{-\mathsf T}VK^{-1}=(K^{-\mathsf T}K^{-1}-I)/\lambda\) of the transformed equation is also nonscalar.

For fixed source triple and \(Q,Q'\), there are at most eight maps \(T\). Indeed the homogeneous matrix of \(|x-a_1|^2-\lambda Q(x)\) has determinant zero, since this is \(|Kx+t-b_1|^2\). That determinant is cubic in \(\lambda\), with nonzero leading coefficient and vanishing constant, leaving at most two nonzero choices. For each choice all maps have the same linear Gram matrix, so any two differ on the output side by a direct isometry preserving \(Q'\) up to scale. Its rotation permutes the two perpendicular eigendirections, giving at most four angles. For fixed angle there is at most one translation part: a nonzero translation preserving the equation fixes its scale by the quadratic terms, and comparison of the linear and constant terms puts the translation vector with last coordinate zero in the kernel of the homogeneous matrix. This is impossible. Each map now fixes the target triple by the displayed linear identities and contributes at most the source conic's population. Thus the heavier nonscalar pairs cost at most \(8uJN\le(32/9)u^{5/2}\). The total nonscalar contribution is below \(8u^{5/2}\).

Partition the triples by ordered congruence, writing \(t\) for a class size and
\[
                      P=\sum t^2/u^2\in[0,1].
\]
For the remaining noncongruent pairs the scalar quadratic part gives only a circle, line, point or empty set. Their total contribution is at most \(\max(H,4)(1-P)u^2\).

**Congruent pairs.** Use the normalized frames of [1995 §4][b1995]. Within each class normalize the triples to the same template by direct isometries \(g_i\). These maps are distinct within each congruence class since the starts of triples are distinct. For \(z\in Z\) and triple \(k\) put
\[
                 N_{zk}=\#\{i\text{ in the class of }k: g_i z\in g_k Z\}.
\]
Matched profiles on congruent triples give the same normalized pin, so their count \(E_c\) is at most \(\sum N_{zk}\), whence \((E_c/u^3)^2\le\sum N_{zk}^2/u^4\).

A nonzero translation carries at most two sites of a strictly convex set into itself, as in [1989 §2][b1989]: for three such segments the outer two interpolate onto the middle line to give a segment of the same length inside the hull. The actual middle segment must be the entire hull section by extremality, making its endpoints proper convex combinations, impossible. Thus at most two maps in a class have the same angle; otherwise two triples from one convex class would be translates. In the second moment pairs \(i,j\) of equal angles therefore cost at most \(2u^3\), allowing every \(k,z\).

Fix a pair \(i,j\) of unequal angles in a class of size \(t\). Let \(w\) be the center of \(g_i g_j^{-1}\) and \(f_w\) the maximum multiplicity among \(g_k^{-1}w\) in that class. Any \(z\) counted for both indices gives a distinct input \(g_k^{-1}g_jz\) sent from \(Z\) into \(Z\) by \(g_k^{-1} g_i g_j^{-1}g_k\). Split these rotation domains according to **output** convex class. For a fixed output class, domains for distinct centers meet in at most two points, since the images on common inputs differ by a fixed nonzero translation. If \(W\) sums the domain sizes over \(k\) for that output class, Cauchy–Schwarz gives \(W^2/u\le f_w W+2t^2\). Thus both classes cost at most \(2u f_w+2\sqrt{2u}\,t\) for the pair.

Let \(r_{w,y}\) count indices \(k\) with \(g_k^{-1}w=y\). The number of ordered pairs giving center \(w\) is
\[
            E_w=\sum_y r_{w,y}(r_{w,y}-1),\qquad \sum_w E_w\le t^2,
\]
since translations other than the identity have no fixed point. Consider only the finitely many centers arising from pairs. Each fiber size is at most \(H\): inverse images of any fixed template anchor other than \(w\) lie on a positive-radius circle about \(y\) and are distinct since the sites at a fixed offset of cyclic triples never repeat. Two different fibers meet in at most one index, since two direct isometries agreeing on two distinct points coincide.

Charge only the **excess** \(J_w=\sum_y(r_{w,y}-\sqrt t)_+\). For the \(B_0\) fibers larger than \(\sqrt t\), let \(R\) be the total incidence count over all centers. Then \(R^2/t\le R+B_0^2\) by the intersection bound, so \(R\le t+B_0\sqrt t\). Thus \(\sum_w J_w\le t\). Since \(E_w\le t^{3/2}+H J_w\) and \((f_w-\sqrt t)_+\le\min(H,J_w)\),
\[
              \sum_w f_w E_w\le 2t^{5/2}+H^2t.
\]
Here the baseline \(\sqrt t\sum E_w\) costs at most \(t^{5/2}\); the excess costs at most \((t^{3/2}+H^2)\sum J_w\).

Summing over all classes and using \(\sum t^{5/2}\le\sqrt u\sum t^2\), \(\sum t^3\le u\sum t^2\), gives
\[
             (E_c/u^3)^2\le 2/u+2(H/u)^2+7P/\sqrt u,
\]
since \(4+2\sqrt2<7\). Put \(q=.0018/.666\). The combined upper bound is
\[
 \frac E{u^3}\le \frac8{81600}+q(1-P)+
      \sqrt{2q^2+\frac2{.666\cdot10^{10}}+\frac{7P}{81600}}<.01012. \tag{5}
\]
Indeed \(\sqrt u>81600\); the displayed function of \(P\) is concave and has positive derivative at 1, where the last bound holds. This contradicts (2) and proves (3).

## 3. A radial concentration inequality

Choose \(O\) at the center of a circle attaining \(H\). By [2483, common-center theorem][b2483], all circles carrying more than \(2+(162L^2)^{1/3}\) sites have a common center. This threshold is below \(\rho=.0016n\), since \(n^{1/3}\ge2154\). Thus every circle with another center has at most \(\rho\) sites. List all positive-radius circles about \(O\) meeting \(U\), called shells, in order of nonincreasing \(U\)-populations \(m_i\), extending the list of counts by zeros. The possible central site is separate. Put
\[
                     \nu_s=(m_1+\cdots+m_s)/n.
\]
Use a prefix of \(1\le s\le8\) shells as pins, \(v=\nu n\) in total, where \(\nu=\nu_s>.0018\). Put \(y=m_{s+1}/n\). Use as anchors all remaining sites of \(U\) except \(O\) and sites on the shells of radii \(D,1\), dropping any remaining class with less than three sites. Each of the two excluded shells costs at most \(yn\) if not already in the prefix. The anchor count \(u=\xi n\) satisfies
\[
                   \xi\ge .666-\nu-2y.                          \tag{6}
\]
We will only use this argument when \(\xi\ge .06\). No anchor has witness \(O\), and none is a diameter mate of \(O\).

We check usability even when many pins have the same witness. Let \(f(T),g(T)\) be the witness counts on the pins and anchors. For \(T\ne O\),
\[
                   f(T)\le4s,\qquad g(T)\le2\rho.
\]
The first follows by intersecting the two witness circles with the \(s\) pin shells; the second uses the common-center bound. We have \(g(O)=0\). For pins whose witness is not \(O\), the third, fourth and fifth tests of (1) cost at most \(2\rho v+4su,\ v+4su,\ u+2\rho v\), respectively, by the outdegree-one orientation as in §1. The fifth bound in fact applies to all pins.

For pins with witness \(O\), the fourth test is impossible by the choice of anchors. For the third test we claim
\[
                    \sum_{T:\,OT=D}g(T)\le4\rho
\]
when \(O\) is a site. At most two extreme mates of \(O\) in the diameter fan can occur as witnesses of the anchors. Any intermediate mate is a leaf by [2255 §2][b2255], so could witness only \(O\) among active sites. Nor can it witness any diameter isolate: a unit disk at that isolate contains both extreme mates, hence strictly contains the open short arc between them of the \(D\)-circle about \(O\). Indeed it clips that circle in a closed arc of width less than \(\pi\), since \(1<D\), while all the mates fit in a fan of width at most \(\pi/3\). This proves the claim, including the cases of at most two mates. If \(O\) is not a site there are no pins assigned to it.

Thus the unusable incidence count is at most \(8\rho v+(8s+8)n\), including at most \(6n\) from the first two tests. This is at most \(.013nv\), since \(72/v<.0002\). With \(\mathcal E\) the number of ordered pairs of usable pin-anchor incidences of equal distance, Cauchy–Schwarz and \(L\le n/2\) give
\[
              \mathcal E\ge(2u^2v^2/n)(1-.013/\xi)^2.           \tag{7}
\]

Use coordinates about \(O\). Call an equality \(|X-a|=|Y-b|\) between usable incidences **matched** if \(|X|=|Y|\) and \(|a|=|b|\), with pins \(X,Y\) and anchors \(a,b\). These cost at most \(2uvyn\): there are at most \(uyn\) choices for \(a,b\) with equal radius; fixing \(X\) leaves at most two \(Y\) by circle intersection since \(b\ne O\).

**Ordinary comparisons.** For an integer \(t\ge1\), divide the cyclic orders of the two anchor classes into at most \(t+2\) contiguous blocks of size at most \(u/t+1\), for instance using \(\lceil th/u\rceil\) nearly equal blocks for each nonempty class of size \(h\), omitting empty blocks. For any pin its at most four monotone lists from §1 cut along the blocks produce in total at most \(t+6\) pieces: after unusable sites are deleted the circular block count does not increase, then there are at most two additional cuts per class. For each ordered pin pair \(X,Y\), consider only ordinary (not matched) comparisons. In each pair of linear lists these form a monotone matching, possibly reversed. Each nonempty portion in a pair of block pieces is a visit. The number of visits for that pair of lists is at most the sum of their piece counts by monotonicity, so the total over all list pairs is at most \(8(t+6)\). For fixed pins the visits are disjoint, even if in the same block cell.

A visit with \(d\) solutions gives at least \(d(d-3)\) ordered pairs of solutions \((a,b),(a',b')\) with \(a,a'\) linearly independent and \(b,b'\) likewise. Indeed for each first solution skip itself and at most one other anchor on either side on the respective line through \(O\), by strict convexity within the class and injectivity in the matching.

Fix such an ordered pair of correspondences. There are at most \(4s^2\) possible pin pairs. To see this, for a given pin radius \(r\) the two squared distances to \(a,a'\) form an injectively parametrized nondegenerate ellipse
\[
                 (r^2+|a|^2-2a\cdot X,\ r^2+|a'|^2-2a'\cdot X).
\]
Compare with the ellipse for \(b,b'\) and the other pin radius \(r'\). Distinct ellipses meet at most four times: restriction of the second quadratic equation to the first parametrization gives a trigonometric polynomial of degree at most two. If identically zero the ellipses coincide. In that event the first-coordinate ranges give
\[
              r^2+|a|^2=r'^2+|b|^2,\qquad r|a|=r'|b|.
\]
Thus the unordered multisets \(\{r,|a|\},\{r',|b|\}\) agree. As in [2483 §2][b2483] this permits equality or exchange, but here the pin and anchor radii are disjoint. Thus \(r=r'\) and \(|a|=|b|\), contrary to the first comparison being ordinary.

In a block cell of sizes \(b_i,b_j\) and \(N\) visits, sum \((d-3)_+^2\) over visits. This is at most \(4s^2 b_i^2 b_j^2\) by the ordered-pair count for \(d\ge3\); a pin pair realizing the same ordered correspondences cannot repeat them in another visit. Hence the cell contributes at most \(3N+2s b_i b_j\sqrt N\). Summing by Cauchy–Schwarz, using \(\sum b_i^2\le u(u/t+1)\) and total visits at most \(8(t+6)v^2\), yields
\[
       \mathcal E\le 2uvyn+24(t+6)v^2+
                  2su(u/t+1)\sqrt{8(t+6)}\,v .                 \tag{8}
\]

Take \(t=\lceil t_0\rceil\), \(t_0=(\xi^2 n s/\nu)^{2/3}/4\). Here
\[
      t_0\ge20000,\qquad t+6\le1.00035t_0,\qquad t/u\le.032,
\]
by \(\xi\in[.06,1]\), \(\nu\in[.0018,1]\), \(s\le8\) and \(t_0/u=\xi^{1/3}(s/\nu)^{2/3}/(4n^{1/3})\). Upon division by \(2u^2v^2/n\), the last two terms in (8) cost
\[
   \frac{12(t+6)}{\xi^2 n}
       +\frac{\sqrt8 s(1+t/u)\sqrt{1+6/t}}{\nu\sqrt t}
   \le \frac9{n^{1/3}}\left(\frac{s}{\xi\nu}\right)^{2/3}
\]
since \(3\cdot1.00035+4\sqrt2\cdot1.032\sqrt{1.00035}<9\). Therefore (7) gives the required inequality
\[
 \boxed{\quad \frac y{\nu\xi}\ge B_s(\nu,\xi)
     :=(1-.013/\xi)^2-\frac9{2154}
             \left(\frac s{\nu\xi}\right)^{2/3} .\quad}           \tag{9}
\]
The right side increases in each population separately on the stated domain.

## 4. Consequences for the first eight shells

First \(\nu_1>.0018\). In each row below \(\nu_s>a\) implies \(\nu_{s+1}>b\). Otherwise \(y\le b-a\) and (6) gives \(\xi\ge c=.666-2b+a\); the strict lower bound on \(ac B_s(a,c)-(b-a)\) contradicts (9).

| \(s\) | \(a\) | \(b\) | lower bound |
|---:|---:|---:|---:|
| 1 | .0018 | .00245 | .00005 |
| 2 | .00245 | .0032 | .000029 |
| 3 | .0032 | .004 | .00011 |

Now use \(y\le\nu/s\) by ordering. If \(\nu_s\in[a,b]\), (6) gives \(\xi\ge c=.666-(1+2/s)b\), so (9) requires \(B_s(a,c)\le1/(sc)\). For each of the following intervals, the reverse strict inequality holds, with \(B_s(a,c)-1/(sc)>.004\). The first row uses all consecutive intervals between its listed breakpoints.

| \(s\) | breakpoints |
|---:|---|
| 4 | .004, .01, .05, .15, .20, .245 |
| 5 | .245, .30 |
| 6 | .30, .34 |
| 7 | .34, .37 |
| 8 | .37, .395 |

Thus \(\nu_4>.245,\nu_5>.30,\nu_6>.34,\nu_7>.37,\nu_8>.395\). In particular \(\nu_1>.06125\). All uses of (9) here and below have \(c\ge.06\). These scalar comparisons can be checked by isolating the positive fractional power and cubing.

If each of the first eight shells has at least \(.01n\) sites of \(U\), then
\[
             \sum_{i=1}^8\nu_i>2.01,                           \tag{10}
\]
since \(\nu_i\ge i\nu_4/4\) for \(i\le4\). Otherwise let \(k\) be the number of shells with this many sites of \(U\), so \(1\le k\le7\). We have
\[
                              \nu_k>.58.                       \tag{11}
\]
In fact for \(\nu_k\in[a,b]\) between consecutive breakpoints \(.06,.30,.50,.58\), we have \(y<.01\), whence \(\xi\ge c=.646-b\). But \(ac B_7(a,c)>.015\) in all three intervals, contradicting (9) at \(s=k\).

## 5. Weighted distributions for shell pairs

Take subsets of sites on \(k\) positive-radius shells around \(O\), sorted by chosen populations \(x_i n\) in nonincreasing order. Each tag \(ij\), \(1\le i\le j\le k\), gives a probability vector \(P_{ij}\) of distances between uniform independent samples from the respective subsets. Allow distance zero throughout and use the inner product \(\langle\ ,\ \rangle_n\) equal to \(n\) times the usual one. Every probability vector on these \(L+1\) labels has
\[
                    \|P\|_n^2\ge n/(L+1)>1.99.                \tag{12}
\]
For a single tag \(\|P_{ij}\|_n^2\le2/x_i\), since for each fixed point on shell \(j\) every label has at most two targets on shell \(i\).

For distinct tags with all \(x_i\ge.01\) we use
\[
       \langle P_{ij},P_{ld}\rangle_n\le
                   .0059 (x_ix_j x_l x_d)^{-1/3}+.00007.       \tag{13}
\]
Here are details with explicit constants, refining [1962 §1][b1962] and [1978 §1][b1978].

**Drawing bound.** Suppose \(b\) angular curves are tested against \(v\) angle pairs on a product of two circles. Each curve equates two nonconstant affine functions of the two respective unit vectors. Suppose any two curves meet in at most four points and at most four curves pass through any two distinct data points. The number of incidences is at most
\[
                       8(vb)^{2/3}+16v+17b.                    \tag{14}
\]
Cut the torus along seams missing the data. On each curve separately, cutting at the two critical angles of each functional costs at most eight incidences. In the resulting at most nine open rectangles the curve is empty or one monotone arc. Connect consecutive incident data on each arc. There are at least \(I-17b\) edges for \(I\) incidences, with multiplicity at most four. Distinct parent curves meet at most four times; pieces on a single curve have disjoint interiors. As in [1978 §1][b1978], resolve multiple crossings or tangencies locally by chords, using noncrossing spokes at data vertices, so there are at most \(2b^2\) crossings.

From each group of edges with the same two ends retain at most one: give each of its edges probability \(1/4\), leaving any excess probability for retaining none. Make these choices independently between groups. Then the expected size of the simple graph is a quarter of the original edge count and the expected crossings are at most \(2b^2/16\). For a simple graph drawn with \(C\) crossings the crossing bound recalled in [1962 §1][b1962] gives at most \(4v+(64v^2 C)^{1/3}\) edges. Taking expectations and using concavity yields (14).

For unequal radius multisets, fix the ordered shell indices \(i,j,l,d\). For this calculation write \(r_i\) for shell radii and \(m_i=x_i n\), and put \(v=m_i m_l,\ b=m_j m_d\). In angular coordinates \(u,-\alpha,w,-\beta\) respectively, equality is
\[
 \cos(w+\beta)=\lambda\cos(u+\alpha)+\mu,\qquad
 \lambda=\frac{r_i r_j}{r_l r_d}>0,\qquad
 \mu=\frac{r_l^2+r_d^2-r_i^2-r_j^2}{2r_l r_d}.
\]
Here \((\lambda,\mu)\ne(1,0)\). As in [1978 §1][b1978], split the first coordinate of the data \((u,w)\) into two half-open semicircles, and independently that of the shifts \((\alpha,\beta)\). Within any of the four subproblems two curves meet at most four times, and two points are on at most four curves. Indeed, for translated copies of \(\cos y=\lambda\cos x+\mu\), a shift difference \((a,b')\) with \(\sin b'\ne0\) gives \((\cos y,\sin y)\) as an affine function of \((\cos x,\sin x)\). On the unit circle the squared output norm minus one is trigonometric of degree at most two. An identity would force the linear part to have scalar Gram matrix and be orthogonal to the translation, by its second and first harmonics respectively. Since the first component is nonconstant this makes the translation zero and the linear part orthogonal, forcing the excluded \((1,0)\). Thus there are at most four solutions. For \(\sin b'=0\) subtraction with sign gives a linear trigonometric test in \(x\), with at most two roots and two second coordinates per root. The only identities are zero shift and simultaneous antipodes when \(\mu=0\), excluded by distinctness and splitting. The same test in reverse gives the dual bound.

For the four populations \(v_j,b_j\) in (14), \(\sum v_j b_j=vb,\ \sum v_j=2v,\ \sum b_j=2b\). By Hölder and \(8\sqrt[3]4<12.7\), the total is at most
\[
                          12.7(vb)^{2/3}+32v+34b .
\]
Multiplying this by \(n/(vb)\) gives (13), since \(12.7/2154<.0059\) and \(66/(.01^2 n)<.00007\).

**Mixture.** Give tag \(ij\) weight \(x_i\), normalizing by the total
\[
             S=\sum_{i\le j}x_i
               =\sum_{j=1}^k(x_1+\cdots+x_j).
\]
For \(K=\binom{k+1}2\) and \(x_i\ge\tau\ge.01\), the squared norm of this mixture is at most
\[
               \frac2S+.0059\left(\frac K{S\tau}\right)^{2/3}+.00007 .
                                                                  \tag{15}
\]
Indeed the diagonal contributes at most \(2/S\). For the products of distinct tags use (13), bounding the resulting sum by the full square via
\[
              \sum_{i\le j}x_i^{2/3}x_j^{-1/3}
                         \le\tau^{-1/3}K^{1/3} S^{2/3}.
\]

Each row gives (15) strictly below \(1.98\), contrary to (12).

| \(k\) | \(\tau\) | lower bound on \(S\) |
|---:|---:|---:|
| 8 | .01 | 2.01 |
| 4 through 7 | .01 | \(.58(k+1)/2\) |
| 3 | .02 | 1.16 |
| 3 | .01 | 1.42 |
| 2 | .02 | 1.125 |
| 2 | .01 | 1.48 |

In the case (10), take just the sites of \(U\) on the first eight shells, giving the first row. Under (11) for \(k\ge3\) also take the sites of \(U\) on those \(k\) shells. The bound \(S\ge(k+1)\nu_k/2\) follows from ordering. For \(k=3\) with \(x_3<.02\), use \(S\ge2.5(\nu_k-x_3)+x_3>1.42\).

There remain \(k=1,2\) under (11). Now enlarge the chosen subsets to **all** sites on these particular shells, and reorder the chosen shells by the enlarged populations. Denote their fractions by \(x\) in the one-shell case, \(x\ge y\) in the two-shell case. If \(k=2\) and \(x+y\ge.75\), the last two rows apply: use \(S=2x+y\ge1.125\) if \(y\ge.02\), and \(S>1.48\) otherwise.

## 6. A grid with exterior pins

We may assume \(x<.945\). Otherwise some closed semicircle supplies a chain of length \(u\ge.945n/2\), with no three collinear and every increasing triple having its outer chord strictly longest. Then \(17u\ge16L+31\), and [1957 Theorem A][b1957] gives the required two rare distances.

If \(x\ge.55\), use just that shell as the selected shell for this section. Let \(R\) consist of all noncentral sites off it. Write \(|R|=rn\), so \(r\ge.054\). If \(x<.55\), by (11) we have two selected shells,
\[
               .58<x+y<.75,\qquad y>.03,\qquad x>.29 .
\]
Take \(R\) to be all noncentral sites off **both**, so \(r\ge.249\). The tag \(1R\) denotes the distance from a uniform site of the \(x\)-shell to an independent uniform site of \(R\). It satisfies \(\|P_{1R}\|_n^2\le2/x\), since the pin in \(R\) is noncentral.

For a tag \(ij\) on the selected shell or shells, write \(a=x_i,b=x_j\) for the target and pin populations as fractions of \(n\), respectively. We prove for \(c\in\{.14,.4\}\)
\[
 \langle P_{ij},P_{1R}\rangle_n\le
 \frac1{100}\left(\frac{8.002(c+.000001)}{ax}
           +\frac{2.78}{(brc^2)^{1/3}}\right).                \tag{16}
\]
The pins in \(R\) need not be convexly positioned, nor in any bounded number of shells.

**Visits.** Use \(t=\lceil c n^{4/5}\rceil\) contiguous angular blocks of nearly equal sizes on each of the two target circles, as in the grid of [1992 §2][b1992]. Here \(t\ge8000\) and \(t\le(c+.000001)n^{4/5}<.03n\). For a fixed pin pair \(p\) on shell \(j\), \(q\in R\), split each target order into two arcs at the turning directions of the cosine giving the squared distance to the corresponding pin, assigning endpoints once. There are at most \(t+2\) resulting block pieces per circle across the two arcs. In each arc pair, solutions form a strictly monotone matching of the two orders, possibly reversed. Each matching visits at most the sum of the two numbers of block pieces in that arc pair. Thus this pin pair gives at most \(4t+8\) visits, disjoint as lists of paired targets as in §3.

**Three correspondences determine at most four pin pairs.** Let \(A_i,B_i\) be three matched targets in a visit (locally indexing the correspondences by \(i\)). The \(A_i\) are distinct and lie on a circle of radius \(A>0\) about \(O\), the \(B_i\) likewise with radius \(B>0\). With \(C>0\) the radius of the first pin shell, we need
\[
              |p-A_i|=|q-B_i|,\qquad |p|=C .
\]
As in (4), subtraction gives \(q=Kp+t'\) with \(K\) invertible; no orientation assumption is needed. The common polynomial of (4) on \(|p|=C\) gives at most four choices unless identically zero there. In the latter case its second and first harmonics give \(K^{\mathsf T}K=s^2 I\) for \(s>0\) and
\[
                         A_i=K^{\mathsf T}(B_i-t').
\]
The noncollinear triples have the same circumcenter \(O=0\), so this similarity has zero translation and \(t'=0,\ A=sB\). Constant terms now give \((s^2-1)(B^2-C^2)=0\). Thus \(|q|=C\) or \(|q|=A\), both impossible because \(q\) is off the selected shells. This proves the assertion even for repeated shell indices.

**Cell count.** Let a block cell have sizes \(d_1,d_2\) and \(N\) visits. Every visit with \(d\) solutions gives at least \((d-2)_+^3\) ordered triples of distinct solutions. Each triple is monotone in one of the two senses after sorting by the first block order. Thus, allowing at most four pin pairs and no duplicate visits for a fixed pin pair and triple, the total number of such ordered triples is at most
\[
       4\cdot 2\cdot 3!\binom{d_1}3\binom{d_2}3
                   \le \frac43(ax n^2/t^2)^3.
\]
For \(d_1\ge3\), \(6\binom{d_1}3\le(d_1-1)^3\le(an/t)^3\), and similarly for \(d_2\). Hölder therefore bounds comparisons in the cell by \(2N+(4/3)^{1/3}(ax n^2/t^2)N^{2/3}\). Sum over \(t^2\) cells using \(\sum N\le(4t+8)br n^2\le4.001tbr n^2\). The result is at most
\[
              8.002 tbr n^2 + 2.78\, ax (br)^{2/3}n^{10/3}t^{-2/3},
\]
since \((4/3)(4.001)^2<2.78^3\). Multiply by \(1/(axbr n^3)\), use \(n^{1/5}\ge100\) and the bounds on \(t\) to get (16).

**Final mixtures.** In the table the four entries \(a,b,x,r\) are lower bounds, and \(M\) is a strict upper bound in (16) for every selected ordinary tag in the row. Use all the listed tags plus \(1R\), with each tag weighted by its target fraction, and let \(S\) denote their total weight before normalization.

| range | ordinary tags | \(a,b,x,r\) | \(c\) | \(M\) | \(S\) at least |
|---|---|---|---:|---:|---:|
| \(x\ge.55\) | \(11\) | .55, .55, .55, .054 | .4 | .28 | 1.10 |
| \(x<.55,\ y\ge.22\) | \(11,12,22\) | .22, .22, .29, .249 | .14 | .46 | 1.16 |
| \(x<.55,\ .15\le y<.22\) | \(11,12,22\) | .15, .15, .36, .249 | .14 | .53 | 1.30 |
| \(x<.55,\ y<.15\) | \(11,12\) | .43, .03, .43, .249 | .4 | .45 | 1.29 |

The first row gives squared norm at most \(1/.55+.28/2<1.98\). For the middle rows \(S=3x+y\ge2(x+y)\); in the third row \(S=3(x+y)-2y>1.30\). In the fourth row \(S=3x>1.29\). In these last three rows the weight fraction of \(1R\) is at most \(1/3\), so the mixed products with it cost at most \(4M/9\). The diagonal costs at most \(2/S\). Between distinct ordinary tags use (13) with the product of four fractions bounded below by \(p_0=.22^4,.15^4,.43^2\cdot.03^2\), respectively. In each case
\[
                 2/S+4M/9+.0059\,p_0^{-1/3}+.00007<1.98.
\]
All four rows contradict (12). This proves the theorem. \(\square\)

**Reproduction.** Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). All numerical bounds are checked with exact rational comparisons. The small cyclic and matching controls are diagnostics, not sampling arguments for the theorem. [antecedents.sha256](antecedents.sha256) identifies the repository references below, with paths relative to the repository root at commit `68d307d31c0f8a2e2431eaa07c0f9f6067158c95`.

[b1957]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/sharp-chain-angular-rigidity-1957/theorem.md
[b1962]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/low-diameter-matching-linear-rarity-1962/theorem.md
[b1978]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md
[b1989]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md
[b1992]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md
[b1995]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/all-cyclic-frames-two-rare-cutoff-1995/theorem.md
[b1996]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/heavy-anchor-trim-two-rare-cutoff-1996/theorem.md
[b1997]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md
[b1997b]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md
[b2199]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[b2255]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[b2466]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md
[b2483]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
