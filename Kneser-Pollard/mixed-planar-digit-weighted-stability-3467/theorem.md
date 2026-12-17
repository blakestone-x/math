# Quantitative stability and the small-deficit window for mixed planar carries

**Abstract.** We compare the loss in the number of mixed carry-free additions with a geometric cost for each wrong digit. The comparison is uniform over all sufficiently large bases and arbitrary unbounded coordinates. It distinguishes the two competing center classes, even when one trails by a single ordered pair. The resulting edit-distance lower bound is optimal in order.

## 1. Systems, templates and costs

We use the zero-sum convention of [the mixed exact theorem][Exact]. For three sets \(X_a\subset\mathbb Z^2\), \(1\le a\le3\), each representing every residue modulo \(b\mathbb Z^2\) exactly once, let
\[
 T(X)=\#\{(p_1,p_2,p_3)\in X_1\times X_2\times X_3:\textstyle\sum p_a=0\},
 \qquad T_*=\max_X T(X),\qquad \Delta=T_*-T(X).
\]
For addition into an output system negate the latter in slot 3. Put \(z(x,y)=(2x-y,2y-x,-x-y)\), \(q(u)=\max_i |u_i|\), and \(d_i\) the triple with 2 at index \(i\) and \(-1\) elsewhere. Write
\[
 D(c)=\{p\in\mathbb Z^2:q(z(p)-c)<b\},\qquad D_0=D(-d_1/3).
\]

A **template** \(\mathcal H\) consists of a common integer \(2\times2\) matrix \(M\) invertible modulo \(b\), integer translations \(t_a\) with \(\sum_a t_a=0\), and one of the following lists of centers, allowing any permutation of slots:
\[
 \begin{array}{c|ccc|c}
 &c_1&c_2&c_3&\text{penalty }\pi\\ \hline
 \mathrm A&-d_1/3&-d_2/3&-d_3/3&0\\
 \mathrm B&-d_1/3&-d_1/3&2d_1/3&1_{\{3\nmid b\}} .
 \end{array}
\]
Write \(H_a=t_a+M D(c_a)\). Both types are included for **every** base. For all sufficiently large \(b\), [Exact][Exact] says \(T_*-T(H)=\pi\), and these templates with zero penalty give all maximizers.

Define
\[
 w_a(p;\mathcal H)=
 \begin{cases}
 b^2,&p\notin t_a+M\mathbb Z^2,\\
 b\min\{b,\,(q(z(M^{-1}(p-t_a))-c_a)-b)_+\},&\text{otherwise}.
 \end{cases}
\]
A template digit has weight zero. Every incorrect digit costs at least \(b/3\) since the center coordinates are thirds but not integers. Put
\[
 V(X)=\min_{\mathcal H}\left(\pi+\sum_a\sum_{p\in X_a}w_a(p;\mathcal H)\right),
 \qquad d(X)=\min_{\mathcal H}\sum_a|X_a\setminus H_a|.
\]
The minima exist by discreteness of the possible values.

**Theorem.** With absolute implied constants for all sufficiently large \(b\),
\[
 \Delta\asymp V(X),\qquad
 \Delta\gg b\,d(X)+d(X)^2 . \tag{1}
\]
For every sequence of integers \(1\le m=o(b^2)\), there are examples with \(m/2\le d(X)\le m\) and \(\Delta\ll bm+m^2\).

In particular, below an absolute positive constant times \(b\) in deficit, only the two template types occur. Their deficits are zero or one as in the table. Also, writing
\[
 D=\min_{M,t_a}\sum_a|X_a\setminus(t_a+M D_0)|
\]
with the same matrix and translation requirements,
\[
 D^2\ll\Delta+b^2. \tag{2}
\]
Indeed every template differs from its corresponding three copies of \(D_0\) in \(O(b)\) points since the bounded changes of center affect only a bounded number of boundary layers. The distinction between \(D\) and \(d(X)\) is relevant at small deficits.

## 2. Upper bound on the deficit

Fix a template and write \(m_{\mathcal H}=\sum_a |X_a\setminus H_a|\), \(W_{\mathcal H}=\sum_a\sum_{p\in X_a}w_a(p;\mathcal H)\). Then
\[
 W_{\mathcal H}\gg b m_{\mathcal H}+m_{\mathcal H}^2. \tag{3}
\]
For each fixed positive cost below \(b^2\) there are \(O(b)\) possible points, since in the pulled-back lattice they lie on six line segments of length \(O(b)\) per slot. The costs are multiples of \(b/3\), so the \(j\)-th point in order of increasing positive cost costs \(\gg j\) before saturation. At saturation the same bound holds since \(m_{\mathcal H}\le3b^2\). The minimum positive cost gives the other term.

Expand \(T(X)\) using the three differences \(1_{X_a}-1_{H_a}\) about the template. Terms in at least two differences total \(O(m_{\mathcal H}^2)\) in absolute value, since two positions determine the third. For each incorrect \(p\in X_a\), pair it with the same-residue \(y\in H_a\). The corresponding first-order term is the difference between the scores of \(p,y\) against the two other template sets. We claim its magnitude is \(O(w_a(p;\mathcal H))\).

This is immediate for saturated cost since every score is at most \(b^2\). Otherwise remove the compatible shifts and common matrix, using integer coordinates for all three slots. Write \(u=z(M^{-1}(p-t_a))\), \(v=z(M^{-1}(y-t_a))\). By [the hexagon overlap estimate, §3][One], the score at \(u\) is \(G(u-c_a)+O(b)\), where \(G(t)\) is the normalized area of intersection of the centered closed hexagon \(q\le b\) in the plane of coordinate sum zero with its translate by \(t\). Indeed the other two template indicators differ by \(O(b)\) points in \(\ell^1\) from the even reference weight in that proof, giving \(G(u)+O(b)\); shifting by bounded \(c_a\) changes area by \(O(b)\) by the side lengths. Likewise for \(v\).

Here \(q(u-c_a)=b+k\), \(1/3\le k<b\). On a maximizing axis \(i\) of sign \(\varepsilon\), the partner \(u-\varepsilon b d_i\) lies in the closed hexagon centered at \(c_a\), by the geometry of [One, §3][One]. Since there are no ties, it is \(v\). In the overlap formula (2) there the squared norms differ by \(6bk\), and all positive-part square corrections are \(O(k^2)\). Hence \(|G(u-c_a)-G(v-c_a)|\ll bk\). The \(O(b)\) errors are absorbed since \(k\ge1/3\). This proves the claim.

Combining the expansion with (3) gives \(\Delta\ll\pi+W_{\mathcal H}\). Minimizing proves the upper bound; (3) will also give the edit-distance assertion once we prove the lower bound.

## 3. Deep corrections and choice of scale

Suppose the lower bound fails along a sequence \(b\to\infty\) with \(V(X)>0\) and \(\Delta=o(V(X))\). We may take \(\Delta\ge1\) since the exact maximizers have \(V=0\). As \(V=O(b^4)\), the mixed limit and [mixed rigidity][Inv] imply \(D=o(b^2)\). Fix a matrix and compatible translations attaining \(D\), with reference systems \(t_a+M D_0\).

We first remove points off the corresponding affine lattice in each slot, and all points in it whose pulled-back norm exceeds \(b+K_0\), where
\[
 K_0=C(1+D/b)=o(b)
\]
for a sufficiently large absolute constant \(C\). Each replacement uses the corresponding reference representative of the same residue, so the total discrepancy with the reference never increases. Each removed point gains at least a constant times its price, where the price is \(b^2\) off the lattice and \(b\min(k,b)\) at pulled-back norm \(b+k\).

To verify this, with the other two slots fixed, compare their current score with that for the two reference systems. At every tested point the difference is at most \(2D\) by fixing a changed entry. An off-lattice point has zero reference score, whereas the replacement has score at least \(b^2/3-O(b)\) by the overlap bound. For a point of pulled-back norm \(b+k\) the reference score is \(G(u)+O(b)\) in the pulled-back three coordinates \(u\). For \(k\le b\) the closed partner in [One, §3][One] has overlap larger by at least \(bk/3\). The \(D_0\) representative has that same overlap: if different, the two closed choices are related by a coordinate permutation and central reflection. For \(k\ge b\) the old overlap vanishes and the new one is at least \(b^2/3\). Thus \(C\) large enough gives the claimed gains, using \(D=o(b^2)\).

Let \(U\) be the total number removed. The replacements give valid systems, so the total price is \(O(\Delta)\) and \(U\ll\Delta/(b K_0)\). Pull back the corrected systems and identify them with \(Y_a\subset\Gamma=z(\mathbb Z^2)\). Thus
\[
 T_*-T(Y)\le\Delta,\qquad
 \sum_a|Y_a\setminus z(D_0)|\le D,\qquad q(p)\le b+K_0
 \quad(p\in Y_a). \tag{4}
\]
Here and below \(T\) uses the same zero-sum relation on \(\Gamma\).

The type A template with the original reference matrix and shifts gives
\[
 V(X)\ll \Delta+(D+b)b(K_0+1)\ll\Delta+D^2+b^2. \tag{5}
\]
Indeed the removed points cost at most a constant times their prices since the new centers are bounded. Among the unchanged points at most \(D+O(b)\) miss these template systems, each with cost at most \(b(K_0+O(1))\).

We split into subsequences with \(D/b\to\infty\) or \(D=O(b)\). The only uses of the proof of [Exact][Exact] below are its algebraic expansion, capacity and rounding inequalities, and the score comparison formula for arbitrary systems in a thin shell. We record why each applies without assuming exact maximality.

## 4. Larger discrepancies

Suppose \(D/b\to\infty\). By (5) and \(\Delta=o(V)\) we have \(\Delta=o(D^2)\), and \(U=o(D)\) since \(bK_0\gg D\). The centroids of the \(Y_a\) have norm \(O(D/b)\) by (4), since the reference \(D_0\) has bounded centroid by symmetry of its interior and \(O(b)\) boundary ambiguity. Translate the first two systems by elements of \(\Gamma\) of norm \(O(D/b)\) making their centroids bounded, and the third by the negative sum. Call the result \(Z\).

Let \(L\) be the total number outside the closed centered hexagon \(q\le b\) in these systems, \(K\) their greatest depth and \(S\) the sum of depths. We have \(K=O(D/b)=o(b)\), \(L=O(b(K+1))=O(D)\). Conversely,
\[
 D\le U+L+O(b).
\]
Indeed the corrected systems after translation miss the reference \(z(D_0)\) only at exterior digits and \(O(b)\) possible boundary points per slot, since the reference contains the entire interior. Undoing these translations produces another admissible common reference for \(X\) with at most \(U\) further mismatches, and \(D\) was minimal. Thus \(L\asymp D\), and \(bS\gg L^2\) by the capacity \(O(b)\) per depth.

Apply [Exact, (3)–(4)][Exact] to \(Z\). These formulas follow by decomposing closed choices and exterior replacements into signed pairs, valid with the bounds just established. To make the sizes explicit, let \(B\) be the centered even hexagon weight of that proof, \(E_a\) its three-vector of aggregate signed pair coefficients in slot \(a\), and \(\Pi\) the orthogonal projection onto the plane of coordinate sum zero. The centroid formula gives \(\Pi E_1,\Pi E_2=O(b)\) and trivially \(E_3=O(L+b)\). Thus in
\[
 T(Z)-T(B,B,B)=-bS-3\sum_{a<r}\Pi E_a\cdot\Pi E_r
 +O((L+b)(K+1)^2)
\]
the cross term is \(O(b(L+b))=o(D^2)\) and the error is \(O(D^3/b^2)=o(D^2)\). In contrast the type A system has value \(T(B,B,B)+O(b^2)\) by the same formula with \(K=L=0\). Hence \(\Delta\ge T_*-T(Z)\gg D^2\), a contradiction.

## 5. Boundedly many layers

Now \(D=O(b)\). By (5) we have \(\Delta=o(b^2)\). Use the systems \(Y_a\) from (4) directly; their greatest depth is \(O(1)\) and they have only \(O(b)\) exterior points. We detail how the rounding and score calculations of [Exact, §§4–5][Exact] apply at this scale.

Let \(m_b=b/3+O(1)\) be the number of nonvertex boundary pairs per axis in that proof. Pass to a subsequence with \(E_a/m_b\to e_a\) in each slot and all exterior counts divided by \(m_b\) convergent at each depth, axis and facing. The normalized excess
\[
 \frac{T(Y)-T(B,B,B)}{m_b^2}
\]
tends to three: this is the type A value in the limit, and (4) puts \(T(Y)\) within \(o(b^2)\) of it. Consequently equality holds in the rounding bound [Exact, (6)–(7)][Exact]. Indeed the expansion gives a sum of three slot contributions each at most \(1-\sum_i v_{a,i}\), with \(v_{a,i}\) the variances of rounding the three coordinates of \(e_a\) to adjacent half-integers, minus \(\tfrac32\|\Pi\sum_a e_a\|_2^2\). The bound uses only the depth capacities and independent rounding. Its equality forces all \(e_{a,i}\) to be half-integers, their row sums each \(\pm1/2\), and all column sums equal. Thus \(c'_a=\Pi e_a\) have total zero and all nine coordinates congruent to the same \(1/3\) or \(-1/3\) modulo one, just as in that proof.

The score against the two other fixed systems satisfies the uniform comparison [Exact, (8)][Exact]. Namely for a pair of lattice points \(p^\pm\) differing by \(bd_i\), whose \(i\)-th coordinates are \(b+h,-b+h\) respectively, with \(h=O(1)\) and both norms at most \(b+O(1)\), the positive-minus-negative score difference is
\[
 -b(h-c'_{a,i})+o(b).
\]
This is the signed-pair computation using the refined overlap and the bounded number of exceptional interactions. It does not use best responses. Every digit outside the centered-at-\(c'_a\) open hexagon has its same-residue partner inside: choose the maximizing signed coordinate after subtracting \(c'_a\) and move by \(\pm bd_i\) toward the interior. The comparison applies because the centers and layer widths are bounded. As \(|h-c'_{a,i}|\ge1/3\), this gains at least \(b/4\) for all large \(b\) along the subsequence.

Holding the other two slots fixed, change **all** wrong digits of one slot at once. Their gains add exactly because \(T\) is linear in that slot and the partners have distinct residues. Thus each slot has at most \(4\Delta/b\) wrong digits relative to \(z(D(c'_a))\). Those wrong digits cost \(O(b)\) apiece by boundedness of the centers and layer widths.

As in [Exact, §6][Exact], this center list is obtained from type A or B by compatible translations in \(\Gamma\), a common coordinate permutation and possible common negation. These symmetries preserve \(q\), and preserve the lattice. After undoing the initial shifts and matrix pullback, this gives an admissible template; membership of the affine lattice in each slot is unchanged. The cost of each previously corrected point, now measured against the bounded centers \(c'_a\) in the initial pulled-back coordinates, is at most a constant times its price from §3. Thus for the original \(X\) the total cost is \(O(\Delta)\), including the penalty at most one since \(\Delta\ge1\). This contradicts \(\Delta=o(V(X))\), proving (1) and (2).

## 6. Sharpness across edit scales

Take the centered type A triple with identity matrix. Given integers \(1\le m=o(b^2)\), select \(m\) interior points in slot 1 of the form
\[
 (-b+k,t,b-k-t)\in\Gamma,\qquad
 1\le k\le \lceil 20m/b\rceil,\quad 4\le t\le b-k-4,\quad
 t\equiv-b+k\pmod3.
\]
Use every third admissible \(t\) on a given layer as candidates. There are at least \(b/12\) candidates per layer for large \(b\), hence enough overall. Each selected point is the midpoint of the two points of the same form at \(t-3,t+3\), and all these triples are disjoint. The neighbors lie in the strict interior of the original centered hexagon and belong to the slot. Move each selected midpoint by \(b d_1\) in these coordinates, preserving residues. The new digits have norm \(b+k\) and cost \(O(b(k+1))\) against the old template. Thus \(d(X)\le m\) and \(\Delta\ll bm+m^2\).

Suppose a template differs in fewer than \(m\) digits. Its second slot is then \(o(b^2)\)-close to the unchanged second system. In each of the two standard basis directions, translating that system by one changes \(O(b)\) points by its bounded number of sides of length \(O(b)\). The template's second system therefore differs by \(o(b^2)\) points from its own translate in each direction. It is contained in a coset of \(M\mathbb Z^2\); both basis vectors must lie in that lattice since otherwise the corresponding translate is disjoint. Thus \(M\) is unimodular.

In particular the template's first slot is the intersection of a convex region with the integer lattice. In each disjoint midpoint triple the modified first slot contains both endpoints and omits the midpoint; no such lattice intersection can do this. The first-slot symmetric difference thus has size at least \(m\). The one-sided discrepancy is half that, since the cardinalities agree. This proves \(d(X)\ge m/2\), finishing the proof. \(\square\)

**Scope.** The comparison constants and starting base are not made effective. The weights are not a statement that all systems at the same edit distance have comparable deficits; very distant replacements may be much more expensive.

[Exact]: https://github.com/blakestone-x/math/blob/c50481c7ff887a25974cd53909aec0f2bdd8c578/Kneser-Pollard/exact-eventual-mixed-planar-carries-3465/theorem.md
[Inv]: https://github.com/blakestone-x/math/blob/cf3dbc0c220d3c197ba8a72ebb2e2e9a688bf703/Kneser-Pollard/mixed-planar-digit-rigidity-3463/theorem.md
[One]: https://github.com/blakestone-x/math/blob/3aa0141ce231c0f634abd9e2f66e3fb45ba7cd91/Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md
