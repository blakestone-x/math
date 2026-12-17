# A sharp Hölder threshold for thin products on curves with variable metric tensions

## Abstract

On a compact curve we prove quadratic support, exact thin products
and Lipschitz pressure comparison for every finite metric of
\(C^{1,1}\) tensions. The ratios may vary independently and
triangle equalities need not persist in a neighborhood. Near a
limiting cut the nearby jumps form shortest walks for the metric
frozen at the cut. For two different walks we retain their common
labels, collapse all other intervals, and compare with doubling
the same intervals. The centered comparison bounds the triangle
slack and therefore its derivative at the displaced cut. The
conclusion is sharp in the Hölder scale: for every \(0<\alpha<1\)
there is a positive \(C^{1,\alpha}\) price for two labels for
which products fail on arbitrarily thin fibers.

## 1. Setting and results

Let \(B\) be a connected compact smooth Riemannian curve,
possibly with boundary, with \(dm=\rho\,dV_B\) for smooth
\(\rho>0\). Take \(r\ge2\) labels and let \(\sigma_{ab}(z)\)
form a metric at each \(z\in B\), of class \(C^{1,1}\) up to the
boundary, with minimum off-diagonal price \(\sigma_0>0\). This
means each price has Lipschitz first derivative in smooth local
coordinates. Partitions are considered up to null sets. Count
each interior reduced interface once, with cost
\(\rho(z)\sigma_{ab}(z)\) per jump; the endpoints are free.
Denote the resulting perimeter by \(P\), the vector of label
volumes by \(v=(m(E_a))_a\), and the minimum at \(v=x\) by
\(I(x)\). Put \(d(\mathcal E,\mathcal F)=m\{\mathcal E\ne\mathcal F\}\).
Fix a compact subset \(K\) of
\(\{x_a>0,\ \sum_a x_a=m(B)\}\).

**Theorem 1.** At every \(x\in K\), for every reference
partition \(\mathcal W\), there is a uniformly bounded zero-sum
vector \(p\) such that
\[
 P(\mathcal F)\ge I(x)+p\cdot(v(\mathcal F)-x)
                       -C d(\mathcal F,\mathcal W)^2
                      \qquad\text{for every }\mathcal F.          \tag{1}
\]
The constants depend only on the fixed base data and \(K\).

For positive volumes each minimizing partition \(\mathcal E\)
has a unique zero-sum pressure vector \(\Pi_{\mathcal E}\)
with \(\delta P=\Pi_{\mathcal E}\cdot\delta v\) for interior
flows. For two minimizers \(\mathcal E,\mathcal F\) at
possibly different volumes in \(K\), writing
\(z=v(\mathcal F)-v(\mathcal E)\), one has
\[
 \begin{split}
 |\Pi_{\mathcal F}-\Pi_{\mathcal E}|&\le C d(\mathcal E,\mathcal F),\\
 |P(\mathcal F)-P(\mathcal E)-\Pi_{\mathcal E}\cdot z|
                              &\le C d(\mathcal E,\mathcal F)|z|.
 \end{split}                                                       \tag{2}
\]

**Theorem 2.** Let \(Y\) be any connected compact
positive-dimensional smooth Riemannian manifold, possibly
with smooth boundary, with probability \(d\lambda=\tau\,dV_Y\)
of positive \(C^2\) density and relative weighted Cheeger
constant \(h\). Use volume \(dm\otimes d\lambda\) with smooth
metric \(G=g_B\oplus H_{b,s}\), \(0<H_{b,s}\le L^2g_Y\)
vertically. Take the reference unit conormal \(N=(N_B,N_Y)\)
in \(g_B\oplus g_Y\), with
\(d\mu=\rho\tau\sigma_{ab}\,dA_{\rm ref}\) on relative
interfaces. If \(h/L\) is sufficiently large in terms of the
fixed base data and \(K\), for all competitors at volumes
\(x\in K\)
\[
 \begin{split}
 P_G&=\int\sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,d\mu\\
    &\ge I(x)+c\left[\int_Y(\sqrt{1+g^2}-1)\,d\lambda+\nu^\perp(Y)\right],
    \qquad c>0,\\
 &\hspace{10mm}\pi_{Y\#}(|N_Y|_{H^{-1}}\mu)
             =g\lambda+\nu^\perp,\qquad\nu^\perp\perp\lambda .
 \end{split}                                                       \tag{3}
\]
Exactly the products of base minimizers with \(Y\) minimize.
For ordinary volume and tension-weighted area in
\(g_B+\epsilon^2 f^2g_Y\), \(f>0\) smooth, this uses base
density \(f^{\dim Y}\) after dividing both volumes and costs
by \(\epsilon^{\dim Y}|Y|\), for sufficiently small \(\epsilon\).

**Sharpness.** For every \(0<\alpha<1\), neither (1) nor the
exact-product conclusion holds in general for \(C^{1,\alpha}\)
tensions, even for one interface on a compact interval with
constant density. No necessity of \(C^{1,1}\) for any
particular system of prices is claimed.

## 2. Jumps, limits and the penalized family

Orient \(B\) and take the volume coordinate \(s\) with
\(dm=ds\) on an interval or modulo total length on a circle.
Write
\[
                         c_{ab}(s)=\rho(s)\sigma_{ab}(s)
\]
for the cost of a jump, still a metric with Lipschitz first
derivatives. Uniformly bounded cost implies uniformly finitely
many jumps by positivity, using the one-dimensional BV structure
of finite-perimeter partitions. A bounded-cost sequence has a
subsequence converging in measure by fixing its ordered label
lists and taking limits of cut positions. On a circle one can
first take limits of the finitely many positions modulo the
length, then choose the origin off all limit positions. Vanishing
intervals in the interior are removed by the triangle inequality,
and jumps tending to a free endpoint can be dropped. Hence
perimeter is lower semicontinuous. Single consecutive intervals
for each nonempty label give a uniform trial bound even for zero
volumes. These observations prove compactness for bounded costs
and existence of base minima.

The graph of adjacent labels of any partition at positive
volumes is connected by traversal of the curve. Choose jumps
corresponding to a spanning tree. Moving a jump between left
\(a\) and right \(b\) by \(t\) adds \(t(\mathbf e_a-\mathbf e_b)\)
to the volumes. The resulting incidence matrix is an isomorphism
onto the zero-sum space. Such motions can be realized by smooth
interior flows equal to translations near the cuts. This proves
the existence and uniqueness of the normalized pressure at a
minimizer: every vector of cut motions in the kernel of the
volume map preserves the volumes exactly for small times and
hence annihilates the cost derivative. In particular
\(\Pi_a-\Pi_b=c_{ab}'(s)\) at each oriented jump. This bounds
pressures uniformly by traversing any spanning tree.

For use with families, a single smooth diffeomorphism of times
\(O(|a|)\) can correct a small mean-volume error \(a\) whenever
the mean indicators are near a fixed positive-volume partition
in \(L^1\). Indeed the volume derivatives for the preceding
fields are integrals of the derivatives of the volume Jacobian
against those indicators; invertibility persists and the
second time derivatives are uniformly bounded. Use the inverse
function theorem. Common motions multiply raw disagreement
and cost by at most \(1+C|a|\), by volume Jacobians and
Lipschitz positive jump prices. These estimates hold uniformly
near compact positive-volume families by finitely many choices
of fields. Applying them to the compact closure of bounded-cost
minimizers in a compact positive neighborhood of \(K\) gives
continuity of \(I\) there, and by boundedness elsewhere
\[
                  I(v)\ge I(x)-C|v-x|,\qquad x\in K.             \tag{4}
\]

We will prove that for \(k\le r\) partitions with positive
weights \(\lambda_i\) summing to one and \(\lambda_1\) largest,
\[
 \begin{gathered}
 I(x)\le\sum_i\lambda_i P_i+A_0D,\qquad x=\sum_i\lambda_i v_i\in K,
 \qquad(P_i,v_i)=(P,v)(\mathcal E_i),\\
 d_i=d(\mathcal E_i,\mathcal E_1),\qquad
 D=\sum_i\lambda_i d_i^2,\qquad \bar d=\sum_i\lambda_i d_i
 \end{gathered}                                                     \tag{5}
\]
for a uniform \(A_0\). Otherwise take \(A\to\infty\), and at
the violating weights and mean minimize
\(\mathcal J=\sum_i\lambda_i P_i+A D<I(x)\).
At each stage every weight is positive, so compactness and
lower semicontinuity give a minimum. By (4) and
\(|v_i-x|\le C(d_i+\bar d)\),
\[
       AD\le C\bar d,\qquad \bar d\le C/A,\qquad P_1\le I(x)+C/A,
\]
the last using \(\lambda_1\ge1/r\). After extraction the mean
volumes tend to \(x_*\in K\) and the anchor \(\mathcal E_1\)
and mean indicators tend in measure to a minimizing partition
\(\mathcal E_*\) there.

For arbitrary replacements with small weighted sum of raw
displacements \(e_i\),
\(\mathcal J'\ge\mathcal J-C\sum_i\lambda_i e_i\): when the
new objective is smaller it is bounded and the common
correction above restores the mean at this cost, including
the penalty. Replace a nonanchor by the anchor to get
\(P_i+A d_i^2\le P_1+C d_i\); the displacement carries weight
\(\lambda_i\). With the lower bounds of (4) this gives
\[
                 \max_i d_i\le C/A,\qquad
                 \max_i |P_i-I(x)|\le C/A .                      \tag{6}
\]
Thus every member converges to \(\mathcal E_*\) with convergence
of cost, even for weights tending to zero.

## 3. Shortest walks in a frozen metric

Choose disjoint interior intervals about the jumps of
\(\mathcal E_*\), called cut neighborhoods. These have fixed
margins from the free endpoints, if any. After extraction the
number of members and each list of jumps and labels can be
fixed. By (6), each limiting jump from \(a\) to \(b\) at
\(s_*\) has in member \(i\) a walk
\[
             a=j_0,j_1,\ldots,j_M=b,\qquad
             s_{i,1}<\cdots<s_{i,M},\qquad s_{i,l}\to s_* .
\]
There are no other jumps at late stages, and the walk is
shortest for \(c(s_*)\). Indeed at each coalescence the lower
semicontinuity argument of §2 costs at most the sum of the
limiting jump prices. Equality of the total forces equality
at each coalescence, excluding any extra loop, any additional
jump at an endpoint, and any nonshortest walk. On a shortest
walk there are no repeated labels, and the numbers
\(c_{a,j_l}(s_*)\) increase strictly, by the triangle inequality
on both subwalks and positivity.

This is the only frozen-metric assertion needed. In particular
there need not be a single order for all intermediate labels.
For any two walks in a cut neighborhood their **shared**
labels occur in the same order, since their distances from
\(a\) at \(s_*\) strictly increase on both walks. Labels that
are not shared may even have the same frozen distance as a
label on the other walk. Nothing requires that a shortest walk
at \(s_*\) remain shortest at a nearby position.

Moving all jumps of a member in one cut neighborhood by the
same \(t\) preserves intermediate lengths and transfers exactly
\(t\) from \(b\) to \(a\). Choose once and for all a sublist of
the limiting jumps forming a spanning tree. The product of
these common shifts is an exact linear correction, with fixed
incidence isomorphism denoted by \(M_0\); all the actual cuts
stay well inside their neighborhoods for sufficiently small
shifts. Write \(L_i\) for the vector over the chosen neighborhoods
of derivatives of such shifts:
\[
                         L_{i,e}=\sum_{l=1}^M
                                     c'_{j_{l-1},j_l}(s_{i,l}).
\]
The cost remainders are uniformly quadratic by the Lipschitz
first derivatives and bounded walk lengths.

## 4. A centered comparison for the slack

Fix a member \(i\ne1\), a chosen cut neighborhood and the
walks of members \(i,1\) there. For each of \(p=i,1\) in
turn do the following comparison, changing member \(p\)
first. Call a label unshared if it is on this walk but not
on the other walk **in this neighborhood**. The total width
\(w\) of unshared intervals here satisfies \(w\le d_i\),
by actual disagreement. All such intervals are internal to
the walk. Keep the first cut fixed and in the minus test
set every unshared width to zero, in the plus test double
those widths. Leave every other internal width unchanged.
Before any mean correction the positions in the two tests
are the originals plus or minus the sums of preceding
unshared widths. Each change is at most \(d_i\). The upper
endpoint label \(b\) loses or gains the total extra width;
the lower endpoint \(a\) is unchanged.

The two mean-volume changes are therefore exact opposites,
of norm at most \(C\lambda_p d_i\). Correct each by a
simultaneous shift vector in the fixed tree neighborhoods,
the **same vector for every member**, using \(M_0^{-1}\).
These two vectors are exact opposites of size at most
\(C\lambda_p d_i\). They are added also to the changed
walk when its neighborhood is used. The motions preserve the
ordering, with equality at the collapsed positions permitted,
and all core margins hold by (6). Removing zero-width
intervals after translation changes no volume. In particular
each comparison is an admissible family at the original mean.
The construction also works when all the internal intervals
of a walk disappear, or when no change is needed.

For the moment keep paying for every virtual jump in the minus
test, including coincident ones. For each original cut the
two final positions are symmetric around its old position.
The sum of the two virtual weighted perimeter changes is at
most \(C\lambda_p d_i^2\), by the uniform Lipschitz first
derivatives, the \(O(d_i)\) motions in member \(p\) and the
\(O(\lambda_p d_i)\) motions elsewhere.

For each pair of consecutive shared labels \(j,k\), let
\(j=j_0',j_1',\ldots,j_l'=k\) be the portion of this walk
between them. Set
\[
       S_{p,jk}(u)=\sum_{\nu=1}^l c_{j'_{\nu-1},j'_\nu}(u)
                                         -c_{jk}(u)\ \ge0 .
\]
This is nonnegative at **every** position, including when
the walk is not shortest there. Let \(\xi_{p,jk}\) be the
common final position of the jumps on this portion in the
minus test, including the mean correction. If \(l=1\) this
means its one position and \(S_{p,jk}=0\). Actual perimeter
in the minus test saves, relative to the virtual sum, exactly
\[
                 \lambda_p\sum_{j,k} S_{p,jk}(\xi_{p,jk}).
\]
There is no other collapsed interval, since shared internal
labels have positive width in the given member. The plus
test uses only actual jumps.

To account for the penalty, each member \(s\) in either test
has displacement at most
\(C d_i(\mathbf1_{\{s=p\}}+\lambda_p)\), by summing the
individual cut motions; for an ordered list, labels are
unchanged off the intervals swept by the cuts, including
when some positions coalesce. Hence the change in \(d_s\)
in absolute value is at most
\[
                C d_i(\mathbf1_{\{s=p\}}+
                                 \mathbf1_{\{p=1\}}+\lambda_p).
\]
Expanding the square shows that either test increases the
penalty by at most
\[
                      C A\lambda_p(d_i^2+\bar d\, d_i).
\]
Indeed for \(p=i\) the one exceptional distance starts at
\(d_i\); for \(p=1\) use \(\lambda_1\ge1/r\). These estimates
are uniform for arbitrarily rare \(i\). Adding the two
minimality comparisons and dividing by \(\lambda_p\) proves
\[
          \sum_{j,k} S_{p,jk}(\xi_{p,jk})
                         \le C(1+A)(d_i^2+\bar d\,d_i).          \tag{7}
\]

All slacks have uniformly Lipschitz derivative and are
nonnegative. At the limiting interior position \(s_*\)
they vanish, by shortestness of the subwalk, so their
derivatives vanish there too. For clarity, take a single
\(K_1\ge1\) bounding their derivative Lipschitz constants.
At any of the positions \(\xi=\xi_{p,jk}\) and for late stages
the test point \(\xi-S'(\xi)/K_1\) is in the coordinate
interval: \(\xi\to s_*\), and the step is at most
\(|\xi-s_*|\). We may use a full interior chart around the
cut, regardless of which side the correcting shift uses.
Nonnegativity and Taylor's upper bound evaluated at the test
point give
\[
                            |S'(\xi)|^2\le 2K_1 S(\xi).          \tag{8}
\]
No derivative bound at a one-sided zero on a free endpoint
is used: such jumps were excluded by convergence of costs.
All constants need only hold along this extracted finite list.

## 5. Comparison of the common-shift derivatives

For member \(p\), replace in \(L_{p,e}\) the arguments on
each subwalk by \(\xi_{p,jk}\). By the motion bound this
changes the result by \(O(d_i)\). The exact identity for the
resulting sum is
\[
      L_{p,e}=\sum_{j,k} c'_{jk}(\xi_{p,jk})
                 +\sum_{j,k} S'_{p,jk}(\xi_{p,jk})+O(d_i).
\]
The shared lists of the two walks agree in order. Their first
cut positions differ by at most \(d_i\), since within the
neighborhood they end the initial intervals of label \(a\),
never revisited. Each shared internal width differs by at most
\(d_i\), since it is the measure of that label in this same
neighborhood. After removal of all unshared widths and the
possibly different corrections in the two comparisons, this
gives \(|\xi_{i,jk}-\xi_{1,jk}|\le C d_i\) for every shared
pair. Thus the **first** sums differ by \(O(d_i)\). For the
second sums use (7), (8) and the finite number of subwalks.
Summing over the tree and averaging over \(i\) gives
\[
 \begin{split}
 |L_i-L_1|^2&\le C(1+A)(d_i^2+\bar d\,d_i),\\
 \sum_i\lambda_i |L_i-L_1|^2&\le C'(1+A)D
 \end{split}                                                       \tag{9}
\]
using \(\bar d^2\le D\).

Now repair **each original member separately** to volumes \(x\)
by shifting all its jumps in each tree neighborhood by the
corresponding entry of \(t_i=M_0^{-1}(x-v_i)\). These shifts
are \(O(1/A)\), with
\(\sum_i\lambda_i t_i=0\) and
\(\sum_i\lambda_i|t_i|^2\le CD\). Thus
\[
 \begin{split}
 I(x)&\le\sum_i\lambda_i
            (P_i+(L_i-L_1)\cdot t_i+C|t_i|^2)\\
     &\le\sum_i\lambda_i P_i+C'(1+\sqrt{1+A})D .
 \end{split}
\]
This contradicts strict violation for large \(A\); with \(D=0\)
there was no violation in the first place. Extraction-dependent
constants suffice because each hypothetical violating sequence
would admit this extraction. This proves (5).

For any fixed \(\mathcal W\), the triangle inequality and
\(\lambda_1\ge1/r\) give
\(D\le2(1+r)\sum_i\lambda_i d(\mathcal E_i,\mathcal W)^2\).
Hence every finite weighted average of
\(P+C d(\cdot,\mathcal W)^2\) at the tested mean is at least
\(I(x)\): at fixed mean and partitions the objective is
linear in the weights and an extreme minimizing choice has
at most \(r\) positive entries, since the volume equations
already fix their sum. The infimum of these averages over
all finite mixtures at any given mean is convex in the mean,
nonnegative and uniformly bounded on the closed simplex.
At \(x\in K\) a supporting slope is uniformly bounded by
testing on a fixed relative ball and may be normalized to sum
zero. The support extends to the boundary by segments. Testing
a single partition gives (1).

## 6. Pressures and fibers

For (2) it suffices by (4) and bounded pressures to prove
the estimates along every sequence of minimizing pairs
\(\mathcal E,\mathcal F\) with \(d=d(\mathcal E,\mathcal F)\to0\)
after extraction: if a uniform bound failed, take a sequence
of diverging ratios for the failed inequality. Both partitions
tend to the same minimizer with convergence of cost, by compactness
and continuity. For these two walks use exactly the same shared
sublists of §3 and the centered comparison of §4, now applied
to each partition as a **single** minimizer. There is no
penalty. For each of the two comparisons restore the changed
partition's own volume vector using opposite common-shift
vectors of size \(O(d)\) on its own tree neighborhoods. All
actual widths, including zero widths in the minus test,
behave exactly as in §4. The virtual centered cost is \(O(d^2)\)
and hence every collapsed slack is \(O(d^2)\), by minimality.
Equation (8) and the shared-position comparison now give
\(|L_{\mathcal E}-L_{\mathcal F}|\le C d\). These derivatives
are the pressure differences on the same oriented tree, so
the first part of (2) follows.

Transfer \(z\) on \(\mathcal E\) using \(M_0^{-1}z\) and
\(-z\) on \(\mathcal F\) using its negative. The respective
cost changes are \(\Pi_{\mathcal E}\cdot z+O(|z|^2)\) and
\(-\Pi_{\mathcal F}\cdot z+O(|z|^2)\). Comparing with the
opposite minima and using \(|z|\le C d\) gives the second
part of (2).

For (3) apply the fiber comparison [W, §5]. Its slicing and
Cheeger estimates use only the reference metric and positive
price bounds, not differentiability of the prices. In the
notation there let \(H_*=\sigma_0h/L\),
\(\Phi(t)=\sqrt{1+t^2}-1\), and let \(\mathcal R\) denote the
bracket in (3). For independent slices at \(s,t\) with law
\(\lambda\), [W, (18)] gives
\(\mathbb E\Phi(d(\mathcal E_s,\mathcal E_t))
\le20\mathcal R/(H_*-1)\) when \(H_*\ge4\).
By [W, (16)] and (1) one obtains at least the mean of the
right side of (1) plus \(\mathcal R/M\), where \(M\ge1\)
bounds that right side above, since
\(\sqrt{M^2+g^2}-M\ge\Phi(g)/M\).
The linear volume term cancels for each reference. Then
average over an independent slice as reference and use
\(d^2\le C\Phi(d)\) on the bounded range. For large \(H_*\)
this yields (3). Products attain the minimum, and zero
vertical variation forces constant labels on almost every
fiber by connectedness, as claimed.

## 7. Sharpness already for one cut

Take \([0,1]\) with ordinary metric and measure, two equal
volumes and
\[
                \sigma(x)=1-\epsilon|x-1/2|^{1+\alpha},
              \qquad 0<\epsilon<1/4,\qquad 0<\alpha<1 .
\]
This is a positive \(C^{1,\alpha}\) price. Every partition
with at least two cuts costs more than one, and one cut at
the midpoint costs one, the base minimum. Use this one-cut
partition as reference. The cuts at \(1/2\pm t\) have
disagreements \(t\), opposite volume errors and the same
cost \(1-\epsilon t^{1+\alpha}\). Averaging the two instances
of (1) contradicts that bound as \(t\downarrow0\).

Take any fixed smooth connected positive-dimensional compact
fiber with ordinary metric and normalized Riemannian volume
and use an ordinary product metric. For a nonzero smooth
mean-zero function \(\psi\) on the fiber, the graph
\(x=1/2+t\psi(s)\) lies inside the interval for small \(t\)
and gives the two volumes exactly. Its normalized cost is
\[
  \int_Y(1-\epsilon t^{1+\alpha}|\psi|^{1+\alpha})
                       \sqrt{1+t^2|\nabla\psi|^2}\,d\lambda
  \le 1-\epsilon t^{1+\alpha}\int|\psi|^{1+\alpha}\,d\lambda
                           +\tfrac12 t^2\int|\nabla\psi|^2\,d\lambda<1
\]
for sufficiently small positive \(t\). This applies at every
fixed thin scale, allowing \(t\) to depend on that scale.
For instance shrinking a fixed circle gives unbounded
Cheeger constants while every base product costs at least one.
The counterexample concerns loss of regularity, not failure
of a metric triangle inequality.

## Sources and scope

* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md),
  for the finite-family framework and the fiber comparison.
* Compare [Branching wetting in thin products: ideal intervals
  and a pressure criterion](https://github.com/blakestone-x/math/blob/f3eaba66a5bddd3f16814e18717d263c8bb9deb4/Square-Partitions/branching-ideal-wetting-thin-products-3505/theorem.md).
  Neither its interval structure nor persistence of ties is
  needed on a curve in the present argument.

A December 17, 2026 literature check included one-dimensional
weighted clusters, cylinders with density and metric tensions.
The result concerns compact positive volume lists on a fixed
compact base, not uniformity to zero mass or a higher-dimensional
arbitrary-metric theorem. No priority or outside review claim
is made.
