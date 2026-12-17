# Branching wetting in thin products: ideal intervals and a pressure criterion

## Abstract

Suppose the labels on shortest wetting routes form the ideals of
a finite poset, with distances obtained by charging the events on
which two ideals differ. Multiple incompatible orders of wetting
are now allowed. We prove a local sheet theorem and an exact
product theorem for weighted isoperimetric clusters. For bases
of dimension one or two the product theorem has no pressure
hypothesis; in all dimensions we give a sufficient condition of
strict supermodularity of the base pressures on the branching
intervals used for repair. On surfaces, in particular, the
result covers every majority-closed family of binary labels with
arbitrary smooth positive coordinate prices, including the entire
Hamming cube of any dimension.

Weighted two-coordinate comparators permit variation of one sheet
even under order constraints. Incomparable sheets may cross,
so averaging heights need not preserve the mean label volumes.
On surfaces we avoid this averaging by a first variation estimate.
In higher dimensions the pressure criterion makes the linear cost
of repairing the lost volumes nonpositive. We exhibit unique
minimizers whose ordered contacts alone do not suffice.

## 1. Base problem and local intervals

We use the compact setting of [W, T]. Let \(B\) be a connected
compact smooth Riemannian manifold of dimension \(n\ge1\),
possibly with smooth boundary. Fix \(dm=\rho\,dV_B\),
\(\rho>0\) smooth, and \(r\ge2\) labels with symmetric \(C^2\)
tensions \(\sigma_{ab}\) forming a metric at each base point.
These assumptions hold up to the boundary. Denote the positive
minimum and finite maximum of all off-diagonal tensions by
\(\sigma_0,\sigma_1\). On finite-perimeter labeled partitions,
identified up to null sets, minimize
\[
 P(\mathcal E)=\sum_{a<b}\int_{\Sigma_{ab}}\rho\sigma_{ab}\,dA_B,
 \qquad v(\mathcal E)=(m(E_a))_a,
 \qquad I(x)=\min_{v=x}P .
\]
Here \(\Sigma_{ab}\) are the interior reduced interfaces; there is
no wall charge. Fix a compact subset \(K\) of the positive volume
simplex \(\{x_c>0,\ \sum_c x_c=m(B)\}\).

Call \(o\in\operatorname{int}B\) an **ideal contact point for
\(a,b\)** if the following metric conditions hold. Put
\[
 T=\{c:\sigma_{ac}(o)+\sigma_{cb}(o)=\sigma_{ab}(o)\}.
\]

1. Identify \(T\) bijectively with the ideals of a finite poset
   of events \(J\), taking \(a=\varnothing,\ b=J\). An ideal
   is a subset containing all predecessors of every event it
   contains. On a neighborhood of \(o\), for positive \(C^2\)
   prices \(h_j\), require
   \[
          \sigma_{S,S'}(y)=\sum_{j\in S\triangle S'} h_j(y)
                         \qquad(S,S'\in T).                      \tag{1}
   \]
2. There is a probability law on retractions \(\pi\) of all
   labels onto \(T\), fixing each member of \(T\), independent
   of spatial position, such that on this neighborhood
   \[
   \mathbb E\,\sigma_{\pi c,\pi d}(y)\le \sigma_{cd}(y)
                     -\eta\,\mathbf1_{\{|\{c,d\}\cap T|=1,\ c\ne d\}}
                                                              \tag{2}
   \]
   for some \(\eta>0\). Thus a strict saving is required across
   the cut, not between two outside labels.

The identification and law may depend on the pair and point.
The interval persists locally by (1) and continuity. Every event
can be added alone to the ideal of its strict predecessors; hence
\(\sigma_0\le h_j\le\sigma_1\). Ordered contacts in [T] satisfy
these hypotheses with a chain of events by [T, §3].

For a base minimizer at positive volumes let \(\Pi\) be its
zero-sum vector of volume multipliers, with sign
\[
                           \delta P=\Pi\cdot\delta v             \tag{3}
\]
along smooth interior flows. Indeed the volume derivative spans
the zero-sum subspace by [W, §2.1]: a covector annihilating
it makes the corresponding piecewise constant function have
zero weak derivative, hence be constant. Any field with zero
volume derivative has zero perimeter derivative by correcting
the \(O(t^2)\) volume error with the spanning fields at
\(O(t^2)\) cost and using both signs of \(t\). This gives (3),
including uniqueness with the stated normalization.

In dimensions \(n\ge3\) call an ideal contact point **usable**
for this minimizer if for some such representation every
elementary diamond satisfies
\[
 \Pi_S+\Pi_{S\cup\{j,k\}}>
           \Pi_{S\cup\{j\}}+\Pi_{S\cup\{k\}}.                   \tag{4}
\]
Here \(j,k\) are distinct events outside the ideal \(S\), each
individually eligible to be added; they are incomparable. The
subscripts denote actual labels. Condition (4) is vacuous on a
chain. In dimensions \(n\le2\) call every ideal contact point
usable, **without** testing (4).

**Theorem 1 (exact products).** For every base minimizer at
volumes in \(K\), join labels \(a,b\) if a positive-area portion
of \(\Sigma_{ab}\) consists of usable points. Suppose each of
these graphs is connected. Then all conclusions of [T, Theorem
1] hold. In particular, for \(x\in K\) and every reference
partition \(\mathcal W\) there is a uniformly bounded zero-sum
vector \(p\) such that for every partition \(\mathcal F\)
\[
 P(\mathcal F)\ge I(x)+p\cdot(v(\mathcal F)-x)
                     -C d(\mathcal F,\mathcal W)^2,\qquad
 d(\mathcal F,\mathcal W)=m\{\mathcal F\ne\mathcal W\}.          \tag{5}
\]
The constants depend only on the fixed base data and \(K\).

Explicitly, take a connected compact smooth Riemannian
factor \(Y\) of positive dimension, possibly with smooth
boundary, with probability \(d\lambda=\tau\,dV_Y\) of
positive \(C^2\) density and weighted relative Cheeger constant
\(h\). Use \(dm\otimes d\lambda\) with smooth metric
\(G=g_B\oplus H_{x,y}\), \(0<H_{x,y}\le L^2g_Y\) vertically.
Write \(N=(N_B,N_Y)\) for the unit conormal in the reference
product metric and \(d\mu=\rho\tau\sigma_{ab}\,dA_{\rm ref}\)
on the relative interfaces. If \(h/L\) is sufficiently large
depending only on the fixed base data and \(K\), at volumes
\(x\in K\) we have for some \(c>0\)
\[
 \begin{split}
 P_G&=\int\sqrt{|N_B|^2+|N_Y|_{H^{-1}}^2}\,d\mu\\
 &\ge I(x)+c\left[\int_Y(\sqrt{1+g^2}-1)\,d\lambda+\nu^s(Y)\right],
 \qquad
 \pi_{Y\#}(|N_Y|_{H^{-1}}\mu)=g\lambda+\nu^s,\quad\nu^s\perp\lambda .
 \end{split}
\]
Exactly the products of base minimizers with \(Y\) minimize.
For \(g_B+\epsilon^2 f^2g_Y\) with smooth \(f>0\) and ordinary
volume and tension-weighted area, use \(\rho=f^{\dim Y}\) on
the base after dividing both costs and volumes by
\(\epsilon^{\dim Y}|Y|\). The conclusion applies for sufficiently
small \(\epsilon\).

**Theorem 2 (local geometry).** For any base minimizer at
positive volumes, at almost every ideal contact point of
\(\Sigma_{ab}\), a neighborhood contains only labels of \(T\).
In suitable local coordinates, up to null sets, the label at
\((y,z)\) there is
\[
                             \{j:u_j(y)<z\},
\]
where \(u_j\le u_k\) for \(j\preceq k\). The graphs pass through
the point with common tangent plane and are \(C^{1,\alpha}\)
for any fixed \(0<\alpha<1\) on a sufficiently small box. On
a surface they are \(C^{1,1}\); in dimension one the graphs
are points. Incomparable events need not be ordered. This local
theorem requires neither (4) nor any connectivity hypothesis.

## 2. Majority-closed binary labels

Suppose the labels are a finite subset of \(\{0,1\}^d\)
closed under coordinatewise majority of every triple. Give each
coordinate a positive \(C^2\) price, and charge exactly those
coordinates on which labels differ. **Every point is an ideal
contact point for every pair.** It follows that for \(n\le2\)
Theorem 1 holds automatically, since the full adjacency graph is
connected: otherwise a nontrivial union of cells would have zero
interior perimeter. Examples include products of chains encoded
by initial segments, ideal lattices, and full binary cubes.

Indeed \(T\) consists precisely of labels agreeing with
\(a,b\) wherever these agree. The map
\(x\mapsto\operatorname{maj}(a,b,x)\) resets those fixed
coordinates and leaves all others unchanged. It satisfies (2)
deterministically, with the gain across the cut at least the
minimum coordinate price. On the variable coordinates complement
bits as needed so \(a\) is all zero and \(b\) all one. Regard
patterns as subsets of the variable coordinates. Taking majority
with \(a\) or \(b\) proves closure of the interval under
intersection and union. Say \(j\preceq k\) if every pattern
containing \(k\) contains \(j\). Identify equivalent coordinates
of this preorder, adding their prices. The patterns are exactly
the resulting poset ideals: the principal ideal of \(k\) is the
intersection of all patterns containing \(k\), and every ideal
is the union of its principal ideals. This proves (1).

## 3. Penalized families and clearing a contact

We specify the changes to [T]. Use
\[
 d_\sigma(\mathcal E,\mathcal F)
             =\int_B\sigma_{\mathcal E(y),\mathcal F(y)}(y)\,dm(y).
\]
For \(k\le r\) partitions, positive weights \(\lambda_i\)
summing to one with \(\lambda_1\) largest, write
\[
 d_i=d_\sigma(\mathcal E_i,\mathcal E_1),\qquad
 D=\sum_i\lambda_i d_i^2,\qquad
 \mathcal J=\sum_i\lambda_i P_i+A D,\qquad
 x=\sum_i\lambda_i v_i,\qquad (P_i,v_i)=(P,v)(\mathcal E_i).
\]
It suffices to prove \(\mathcal J\ge I(x)\) uniformly for one
\(A\) and \(x\in K\). In fact [T, §2] uses
\(D\le 2(1+r)\sigma_1^2\sum_i\lambda_i
d(\mathcal E_i,\mathcal W)^2\) and the convex-envelope
argument of [W, §4.2] to obtain (5). The fiber comparison
[W, §5] requires no additional hypotheses on contacts.

Suppose this fails for \(A\to\infty\), and minimize \(\mathcal J\)
at each violating set of fixed weights and fixed mean volumes.
The whole reduction in [T, §2] uses only the metric inequalities,
not order. Thus after extraction
\[
 \begin{gathered}
 \mathcal J<I(x),\quad x\to x_*\in K,\quad
 \max_i d_i\le C/A,\qquad \max_i|P_i-I(x)|\le C/A,\\
 \mathcal E_i\to\mathcal E_*\text{ in measure},\qquad
 v(\mathcal E_*)=x_*,\quad P(\mathcal E_*)=I(x_*),               \tag{6}
 \end{gathered}
\]
and each weighted interface measure (summed over pairs for
each member) converges locally weakly to that of the limit.
Furthermore arbitrary replacements with small weighted sum of
raw displacements \(e_i=d(\mathcal E_i',\mathcal E_i)\)
satisfy
\[
                       \mathcal J'\ge\mathcal J-C\sum_i\lambda_i e_i.
                                                                    \tag{7}
\]
The constants do not depend on lower bounds for individual
weights. A single base minimizer for Theorem 2 satisfies
\(P'\ge P-Ce\) for small raw displacement by [W, §2.1].

Choose a spanning tree of usable contacts of \(\mathcal E_*\).
For each edge choose an interior usable point \(o\) of the
reduced interface, and if \(n\ge3\) choose a second such point
for a backup patch. Positive area allows two distinct points
in those dimensions. Use disjoint small neighborhoods. At
each chosen point require the density-one reduced boundary
property with common tangent and orientation for every union
of labels containing \(b\) and not \(a\). This holds at almost
every interface point by the partition structure theorem and
finiteness. In particular all other labels combined have
vanishing density there. For Theorem 2 choose any ideal contact
point with these full-measure properties, using the single
minimizer as limit.

In a fixed smaller ball all members and the limit take values
in \(T\) for large \(A\). Here is why the clearance proof
[T, §3] still works. Let \(Z_i\) be the part labeled outside
\(T\), with coordinate volume \(V_i(t)\) in \(B_t(o)\).
Apply a common realization of (2) inside that ball. The
expected change of perimeter for member \(i\) is at most
\[
               -c\operatorname{Per}(Z_i;B_t)+CV_i'(t)
\]
for almost every radius, by the interface gain across the cut,
nonincrease on other pairs and the boundary trace cost.
Agreement is preserved pointwise, hence
\(d_i'\le(\sigma_1/\sigma_0)d_i\).
Together with (6) and the triangle inequality this bounds
\(A|(d_i')^2-d_i^2|\) by \(C(e_i+e_1)\).
Since \(\lambda_1\ge1/r\), (7) and isoperimetry give
\[
       \sum_i\lambda_i V_i^{(n-1)/n}
                 \le C(\bar V'+\bar V),\qquad
                         \bar V=\sum_i\lambda_i V_i ,
\]
using the indicator of positivity for exponent zero. As in
[T, §3], absorb \(\bar V\) on small balls and use
\(|V_i-\bar V|\le C_1/A\) from (6). Thus
\((\bar V^{1/n})'\ge c'>0\) a.e. where
\(\bar V>2C_1/A\). Choose \(R\) small by vanishing limiting
density, then \(A\) large, to have
\(\bar V(R)^{1/n}<c'R/2\). It follows that \(V_i(R/2)\le3C_1/A\).

Changing just member \(i\) by raw displacement \(e\) increases
the penalty by at most \(C\lambda_i(e+A e^2)\), by (6), also
when it is the anchor. Repeat the comparison on that member
alone inside this half ball: \(e\le C/A\), so division by its
weight gives \((V_i^{1/n})'\ge c''>0\) a.e. on positivity.
Thus \(V_i(R/4)=0\) for all large \(A\). For a single
minimizer the latter comparison holds directly without the
penalty, giving clearance by vanishing density.

## 4. One-event motions: weighted comparators

On the cleared patch set \(E_j=\{j\in\text{label}\}\) for one
member. If \(j\preceq l\), then \(E_j\supset E_l\).
By (1) the perimeter measure there is exactly
\[
                             \sum_{j\in J}\rho h_j |D\mathbf1_{E_j}|.
                                                                    \tag{8}
\]
Move only \(E_k\) tentatively by a smooth compactly supported
interior flow; write \(E_j'\) for the resulting sets and
\(e=m(E_k\triangle E_k')\). The bit pattern of the moved sets
may no longer be an ideal. The following comparator procedure
replaces the ordered scalar rounding of [T, §4].

At the given spatial position start with the moved bits
\(b_j=\mathbf1_{E_j'}\), allowing intermediate values in
\([0,1]\). Process the events \(j\) in a fixed linear extension,
predecessors first. For each \(j\), run through **all** its
strict successors \(l\), in any fixed order, doing the update
\[
 Q=h_j b_j+h_l b_l,\qquad
 (b_j,b_l)\ \longleftarrow\
         \left(\min(1,Q/h_j),\ \frac{(Q-h_j)_+}{h_l}\right).       \tag{9}
\]
Every update fixes ideal bits. It is nonexpanding between any
two input vectors in the weighted \(\ell^1\) metric at this
position: the two outputs are nondecreasing in \(Q\), with
weighted sum \(Q\), so the new distance on the pair is exactly
the absolute difference of the two inputs' \(Q\)'s. At the end
of processing \(j\), either \(b_j=1\) or all strict successors
are zero. No later update involves \(j\), and an all-zero set
of strict successors stays zero, since any event supplying one
of them is itself a strict successor. Thus the final vector
satisfies \(b_j\ge b_l\) whenever \(j\preceq l\).

Round by one uniform \(U\in(0,1)\) to the label
\(\{j:b_j>U\}\). It is an ideal and a finite-perimeter
labeling for almost every \(U\); it differs from the original
only in the tentative change set. Its expected local perimeter
satisfies
\[
 \sum_j\int\rho h_j|D b_j|
            \le \sum_j\int\rho h_j|D\mathbf1_{E_j'}|+Ce .        \tag{10}
\]
Indeed the left side is the expectation by (8) and coarea.
Refine the moved sets into their finite partition by membership
pattern. For each pattern the outputs of (9) are uniformly
Lipschitz functions of the spatial point and are constant for
an ideal pattern. Thus their absolutely continuous derivatives
cost \(O(e)\). The BV product rule on this finite partition
leaves no Cantor part. Across jumps use nonexpansion of the
whole sequence at the common position. This proves (10) for
nonproportional variable prices.

By (7) and the single-member penalty bound each rounding costs
at least \(-C(e+A e^2)\) in perimeter change after division
by the weight. Combining with (8), (10) and canceling unchanged
tentative terms gives the lower bound \(-C'(e+A e^2)\) for
the change of the \(k\)-th weighted perimeter alone. For a
single minimizer omit the quadratic term. Taking both signs
of flow time to zero first at fixed \(A\), exactly as in
[T, (9)–(10)], gives
\[
 \left|\int(f_k\operatorname{div}_{S}X+\nabla f_k\cdot X)\,d\mu_k\right|
          \le C\int |X|\,d\mu_k,\qquad
 f_k=\rho h_k,\quad \mu_k=|D\mathbf1_{E_k}|,                      \tag{11}
\]
where \(S\) is the ordinary approximate tangent plane. Testing
with \(X/f_k\) bounds ordinary generalized mean curvature
uniformly for each multiplicity-one threshold.

For the families, each term of (8) converges locally weakly to
its own limit by lower semicontinuity and convergence of the
total measure in (6). Divide out the positive continuous weights.
The binary Allard argument of [T, §4] applies separately to
each threshold: density one and a common tangent at the chosen
point, (11), and local weak convergence give the small mass-ratio
and curvature hypotheses on a smaller ball, also at nearby
support centers of approximants, using local isometric embedding
for \(n\ge2\). Thus [A, Theorem 2.1] gives uniform
\(C^{1,\alpha}\) graphs, converging after extraction in \(C^1\)
on smaller patches to their respective limits. For \(n=1\)
integer jump counts on a small interval converge to one.
The binary values on the two sides follow from zero variation
off the graph, oriented by the limiting halfspaces. Finiteness
gives one common smaller graph box. Containments give all
required inequalities on heights. This proves Theorem 2 except
for the surface improvement in §6.

## 5. Common translations and the repair estimate needed

Take volume coordinates \(dm=dy\,dz\) on each chosen box as
in [T, §5]. Over \(Q_{2R_0}=(-2R_0,2R_0)^{n-1}\), write
\(u_{ij}(y)\) for the height of event \(j\) in member \(i\),
with \(b\) above and \(a\) below the stack. Use a one-point
base of unit mass for \(n=1\). We have bounded slopes and
fixed margins at the ends \(z_-,z_+\) of the box. By (8)
the graph integrands are
\[
        F_j(y,z,p)=h_j(y,z)
             \sqrt{(-p,1)^T G_B^{-1}(y,z)(-p,1)}
\]
with \(G_B\) the base metric matrix. By (1), \(d_i\) restricted
to this box is
\[
             \sum_j\int_{Q_{2R_0}}\left|
                 \int_{u_{1j}(y)}^{u_{ij}(y)} h_j(y,z)\,dz\right|dy .
                                                                    \tag{12}
\]
Set \(\bar u_j=\sum_i\lambda_i u_{ij}\), \(w_{ij}=u_{ij}-\bar u_j\).
It follows that
\[
 \sum_j\int |u_{ij}-u_{1j}|\le d_i/\sigma_0,\qquad
 \sum_i\lambda_i\left(\sum_j\int |w_{ij}|\right)^2
                              \le 4D/\sigma_0^2 .                \tag{13}
\]

On a primary patch for edge \(e=(a,b)\), add the **same**
\(t\psi_e\) to every height of a given member, with \(\psi_e\)
smooth of integral one supported inside \(Q_{R_0}\), or one in
dimension one. For small \(t\) the list of labels in every
column is just translated, preserving all intermediate lengths
even when incomparable events change order from column to
column. This transfers exactly \(t\) volume from \(b\) to
\(a\). Write \(L_{ie}\) for the linear perimeter derivative
\[
 L_{ie}=\sum_j\int
       \left[(F_j)_z\psi_e+(F_j)_p\cdot\nabla\psi_e\right]
                                  (y,u_{ij},\nabla u_{ij})\,dy.  \tag{14}
\]
Here and below the displayed evaluation concerns the
coefficients and the bump is evaluated at \(y\). The Taylor
remainder is uniformly \(O(t^2)\).

We need only a common reference vector \(L^0\) with
\[
                        \sum_i\lambda_i|L_i-L^0|^2\le C D.      \tag{15}
\]
Indeed let \(M\) be the oriented tree incidence map with edge
column \(\mathbf e_a-\mathbf e_b\), an isomorphism onto
zero-sum vectors. Set \(t_i=M^{-1}(x-v_i)\). Since
\(|v_i-x|\le C(d_i+\sum_l\lambda_l d_l)\), (6) gives
\[
 \max_i|t_i|\le C/A,\qquad \sum_i\lambda_i t_i=0,\qquad
                          \sum_i\lambda_i|t_i|^2\le CD .
\]
Repairing every member separately on its primary boxes yields
\[
 I(x)\le\sum_i\lambda_i(P_i+L_i\cdot t_i+C|t_i|^2)
          \le\sum_i\lambda_i P_i+C'D
\]
by (15), cancellation and Cauchy–Schwarz. This contradicts
(6) for large \(A\).

## 6. Surfaces and curves: bypassing averaging

In dimension two, (11) implies a uniform \(C^{1,1}\) bound
on each smaller graph patch. Indeed a vertical test field equal
to \(\phi(y)\partial_z\) along the graph gives
\[
    \left|\int \left((F_j)_z\phi+(F_j)_p\phi'\right)dy\right|
                                          \le C\int|\phi|\,dy .
\]
Thus \((F_j)_p(y,u,u')\) is Lipschitz. On the bounded range
\((F_j)_{pp}\ge c>0\), so \(u'\) is uniformly Lipschitz as well,
by comparing two points first at fixed slope and then at fixed
position and height. This applies also to the single minimizer,
completing Theorem 2.

For each event in (14), subtract the expression at \(u_{1j}\)
and interpolate linearly in height and slope. With
\(\Delta=u_{ij}-u_{1j}\) the difference is
\[
                            \int(a(y)\Delta+b(y)\Delta')\,dy .
\]
The coefficient \(a\) is uniformly bounded. The other coefficient
is the interpolated average of
\((F_j)_{zp}\psi_e+(F_j)_{pp}\psi_e'\); it is uniformly Lipschitz
and compactly supported. This uses only \(C^2\) prices because
the slope dependence of the square root is smooth and all
interpolated slopes are uniformly Lipschitz. Integrating by
parts and using (13) gives \(|L_i-L_1|\le C d_i\).
In dimension one the same estimate follows directly from the
bounded height derivative of the coefficient in (14). This
proves (15) with \(L^0=L_1\), without any pressure test.

## 7. Higher dimensions: a signed volume correction

For a chain, pointwise interpolation toward the mean heights
preserves mean label volumes. This fails already with two
incomparable events. The equally weighted lists \((-s,s)\)
and \((s,-s)\) contribute weighted length \(s>0\) to each
singleton, whereas the mean heights \((0,0)\) erase both.
The missing volumes cannot simply be assigned a quadratic
repair cost. We show how (4) controls the linear term.

On the backup boxes, with their own bumps, define derivatives
\(L^{\rm bk}_{ie}\) as in (14). Let \(\Pi^A\) be the unique
zero-sum vector satisfying
\[
                \Pi^A_a-\Pi^A_b=\sum_i\lambda_i L^{\rm bk}_{ie}
                              \qquad(e=(a,b)).
\]
By individual graph convergence it converges to the multiplier
\(\Pi\) of \(\mathcal E_*\). In fact simultaneous translation
in each limiting box is realized by a smooth vertical field
equal to the bump times \(\partial_z\) over the whole stack,
cut off only beyond it in the vertical direction. Apply (3)
and the exact transfer in §5. The tree gives uniqueness.
Thus \(\Pi^A\) satisfies (4) on every selected primary
interval for large \(A\), by strictness and finiteness.

For one column of such an interval, let \(V(u)\) be the vector
of label lengths for admissible heights \(u\) between the
box ends, and set \(\Phi(u)=\Pi^A\cdot V(u)\). This function is
**concave** on the order cone within the box ends. For a linear
extension \(j_1,\ldots,j_m\) and prefixes \(S_l\), consider
\[
 \Pi^A_b z_+-\Pi^A_a z_-+
              \sum_{l=1}^m(\Pi^A_{S_{l-1}}-\Pi^A_{S_l})u_{j_l}.
\]
Sorting the events by increasing height in a compatible
extension gives \(\Phi(u)\), with ties immaterial. It gives
the **minimum** over all extensions. Indeed an adjacent
inversion \(j,k\) with \(u_j>u_k\) consists of incomparable
events, and swapping it reduces the expression by
\[
 (u_j-u_k)(\Pi^A_S+\Pi^A_{S\cup\{j,k\}}
                         -\Pi^A_{S\cup\{j\}}-\Pi^A_{S\cup\{k\}}),
\]
where \(S\) is the preceding prefix. Iteration proves the
assertion. This is the supermodular version of the elementary
Lovász-extension argument.

In one primary box replace \(u_{ij}\) by
\((1-\chi)u_{ij}+\chi\bar u_j\) for a common cutoff
\(0\le\chi\le1\) compactly supported on the box base.
All order inequalities persist. Denote the resulting change
of the weighted mean label volumes by \(b_0\). Then
\[
                    \Pi^A\cdot b_0\ge0,\qquad |b_0|\le C\sqrt D .
\]
The first follows by concavity, pointwise in each column
followed by integration. For the second, the length on which
the label changes is at most the sum of the absolute height
changes; use (13). Moreover **no** \(d_i\) increases for
large \(A\): in (12) the segment transforms by
\(z\mapsto(1-\chi)z+\chi\bar u_j\), and every point on the old
segment is within \(o(1)\) of \(\bar u_j\) by the individual
convergence. Its new charge is at most
\((1-\chi)(1+o(1)\chi)\le1\) times its old charge.

Use the same shifts \(t=M^{-1}(-b_0)\) for all members on
the disjoint backup boxes. This restores the original weighted
mean exactly. The weighted perimeter cost of the backup operation
is
\[
                 -\Pi^A\cdot b_0+O(|t|^2)\le CD .
\]
In each backup box every segment of (12) translates without
changing length, so the charge grows by at most a factor
\(1+C|t|\). The increase of the penalty over its original
value is therefore at most \(CAD|t|\le C'D\), since
\(A\sqrt D\le C\) by (6). Minimality of \(\mathcal J\) shows
that interpolation in the primary box alone changes the
weighted perimeter by at least \(-CD\).

For clarity we record the iteration with this new error. On
the original bounded range the integrand Hessians in \(z,p\)
have lower bound \(c|\dot p|^2-C|\dot z|^2\), and their pure
slope Hessians have a global upper bound on the box. As in
[T, §5], moving both height and slope toward their means at
event \(j\) saves at least
\[
 [\chi+\chi(1-\chi)]\sum_i\lambda_i
               (c|\nabla w_{ij}|^2-Cw_{ij}^2),
\]
by convexity after adding a height square and subtracting a
slope square. The extra slope \(-w_{ij}\nabla\chi\) costs a
quadratic remainder at most \(Cw_{ij}^2|\nabla\chi|^2\).
In the linear term the mean coefficient cancels, leaving at
most \(C|\nabla\chi|\sum_i\lambda_i|w_{ij}|
(|w_{ij}|+|\nabla w_{ij}|)\). Take a squared cutoff equal to
one in \(Q_l\), supported in \(Q_R\), with
\(|\nabla\chi|^2\le C\chi/(R-l)^2\), for
\(R_0\le l<R\le2R_0\). Absorbing gives
\[
 T(l):=\sum_{i,j}\lambda_i\int_{Q_l}|\nabla w_{ij}|^2
       \le C(R-l)^{-2}\sum_{i,j}\lambda_i\int_{Q_R} w_{ij}^2+CD .
\]
Cube Poincaré on a subdivision of \(Q_R\) with sides comparable
to \(\kappa(R-l)\), and (13) for the averages, give
\[
 T(l)\le C\kappa^2T(R)+C\kappa^{1-n}(R-l)^{-n-1}D+CD .
\]
Choose \(C\kappa^2<2^{-n-2}\), and iterate on radii starting at
\(R_0\) with successive gaps \(2^{-j}R_0,\ j=1,2,\ldots\).
The resulting geometric series converge and \(T\) is bounded,
so \(T(R_0)\le CD\). Subtract in (14) its value \(L^0\) on
the mean heights. Bounded second derivatives, (13) and
Cauchy–Schwarz for the integrated slope differences give (15).
This finishes Theorem 1.

## 8. A branching contact really can be essential

Take the Hamming square \(A=00,\ B=11,\ C=01,\ D=10\)
with both prices one. On a circle of coordinate length 63,
in order around it put
\[
        C,\ A,\ B,\ D,\ B,\ A
         \quad\text{on lengths}\quad 1,\ 2,\ 4,\ 8,\ 16,\ 32 .
\]
Prescribe the resulting label masses. Use \(g_B=\rho(s)^{-2}ds^2\),
so \(dm=ds\). Put \(p_A=p_B=\epsilon,\ p_C=p_D=0\)
with \(0\le\epsilon<1/10\). Around each intended cut \(s_l\),
including the seam, with left and right labels \(L,R\), make
a smooth well equal near its center to
\[
             1+\frac{p_L-p_R}{\sigma_{LR}}(s-s_l)+(s-s_l)^2 .
\]
Use six disjoint well intervals of total length less than one,
centered at these cuts, with nonempty intervening cores. Require
this quadratic as a lower bound throughout its interval and
\(\rho>8\) outside the wells, achieved by smooth cutoff blending
with a constant 10. Then \(\rho>8/9\) throughout. The given
partition has cost 8.

Any partition of cost at most 8 jumps only inside the wells,
with total unweighted Hamming variation at most 8 by integrality
and the density floor. Each intervening core has constant label.
Assign its label provisionally to the entire corresponding
interval between intended cuts. Each resulting integer mass
differs from the true one by less than one, so they agree.
Distinct subset sums force the stated core labels. The triangle
inequality now requires at least 8 Hamming variation across
the wells. Hence each realizes its shortest route: a single
jump at a unit cut, and a direct jump or two unit jumps via
\(C\) or \(D\) at each \(A,B\) cut in either orientation.

Relative to 8 the quadratic lower bounds give a sum of positive
jump weights times squared offsets, plus the linear sum
\(\sum (p_L-p_R)(s_l'-s_l)\) over the unit cuts, where
\(s_l'\) is the actual cut. The opposite cuts have zero linear
coefficient. The linear sum is \(\epsilon\) times the total
length of intermediate \(C,D\) inserted in the opposite wells:
the unit cuts account for the compensating loss of that length
from \(C,D\) by volume conservation. Thus it is nonnegative.
All jumps must be centered, proving uniqueness up to null sets.
The multiplier is \(p\) modulo constants, by differentiating
at each cut.

The ordered-contact graph has only \(A,C\) and \(B,D\) as
edges. The essential opposite contacts have two incompatible
shortest orders, and their pressure surplus in (4) is
\(2\epsilon\). For \(\epsilon=0\) even strictness fails, as
allowed by the surface and curve result. Taking the product
of this circle with any sufficiently small connected closed
factor with product density \(\rho(s)\) gives unique minimizers
in higher dimensions by the curve theorem. Their interfaces
have the same graph and the same pressure differences by testing
flows lifted from the circle. Thus for \(\epsilon>0\) the
higher-dimensional criterion also reaches examples beyond
the ordered-contact test.

## References and limits

* [T] [Complete wetting in thin products: ordered metric
  intervals, nested layers and exact volume repair](https://github.com/blakestone-x/math/blob/4e6b65097bfa88ac38faa50e629cc7bc047b358e/Square-Partitions/ordered-wetting-thin-products-3497/theorem.md),
  especially §§2–5. The new issues are branching, admissible
  simultaneous order constraints and the nonlinear volume error.
* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md),
  for finite-perimeter background, compactness, volume
  correction, convex-envelope and fiber comparison arguments.
* [A] G. De Philippis, C. Gasparetto and F. Schulze,
  [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490v3#page=3),
  Theorem 2.1, applied only to individual binary thresholds.
* For context on the discrete ingredients see H.-J. Bandelt,
  [Retracts of hypercubes](https://doi.org/10.1002/jgt.3190080407)
  and S. Fujishige,
  [A note on submodular functions on distributive lattices](https://orsj.org/wp-content/or-archives50/pdf/e_mag/Vol.26_04_309.pdf).
  The specific interval and concavity facts used here are proved
  directly in §§2 and 7.

A December 17, 2026 literature check considered median intervals,
distributive lattices, metric partition energies and product
isoperimetry. No assertion of priority or external verification
is intended. The argument does not settle all metric intervals
or eliminate the higher-dimensional hypothesis (4). The local
statement is almost everywhere, not a global description of
the singular set.
