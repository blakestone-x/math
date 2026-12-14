# Minimum rarity at the closed original high ratio for saturated path forests (2705)

Let \(S\) consist of \(n\) distinct planar sites, with three largest distances \(D>1>d\), minimum \(m\), and unordered pair multiplicities \(\mu\). Put \(p=D^2-1,\delta=1-d^2,s=\delta/m\). The nontrivial diameter components are \(k\ge3\) actual paths, **including arbitrarily many bare edges** \(K_2\). Everything else is a diameter isolate. A cut is a unit pair of isolates, a pin an isolate with no unit partner, and a selected seam an isolate unit to both diameter mates of a pivot. Assume no pins or selected seams, every vacant jump has exactly one selected ordinary double, and every occupied jump has all four actual arms. Arbitrary nonempty cut lists and simultaneous staircase steps are allowed. Switch marks and vacant legs may be assumed full, as in the saturated application, but the proof does not require them to be full.

**Theorem.** If \(\delta\le p\) and \(s+m\ge\sqrt3\), then
\[
                             \mu(m)\le n.
\]
The diameter is likewise rare. There is no population, palette, cut-size, path-length, minimum-to-seam, or \(D+d\) bound. This extends the strictly high-ratio short, no-cut, one-bare result [2666][short] by an original-support grouping. It does not infer minimum rarity for arbitrary diameter graphs, \(\delta>p\), or the unrestricted Erdős–Pach conjecture.

## 1. Exact scales and all active minima

Use the diameter word and actual cut jumps of [1964][word] and [1960][cuts]. There are \(k\) jumps per half-period, one per successive component pair in the cyclic word; each component touches two, even if it is bare. A \(P_3\) pivot may appear at both its incident jumps, a longer terminal pivot at only one. Taking one diameter from each of three distinct components, the smallest projective direction gap is at most \(\pi/3\), and exchanging the two corresponding heads has both cross lengths at most one. Thus \(D\le2/\sqrt3\), \(p\le1/3\), and \(d^2\ge2/3\). The concave function \(x(\sqrt3-x)\) is strictly above \(1/3\) on \([1/4,1]\) by its two endpoint values. Since \(m\le1\) and \(m(\sqrt3-m)\le\delta\le1/3\), we get \(m<1/4\). In particular
\[
 s\ge\sqrt3-m>29/20>D,\qquad
 \delta>m^2,\qquad m<p/D,\qquad D-d>m.                            \tag{2}
\]
The last follows from \((D-d)/m=(p+\delta)/(m(D+d))\ge2s/(D+d)>1\).

We reconstruct the local calculations of [2666 §1][short] with the closed ratio. Two actives \(X,Y\) without a common diameter mate cannot tie at \(m\). For a non-diameter pair choose diameter mates \(U,V\) of \(X,Y\) respectively. These are four distinct sites, and \(XV,YU\le1\). If \(UV\le1\), Ptolemy gives \(D^2\le XY\cdot UV+XV\cdot YU\le XY+1\). If \(UV=D\), on the oriented \(UV\) line the projections of \(X,Y\) from \(U\) are respectively at least \(D-1/(2D)\) and at most \(1/(2D)\), by subtracting the squared crossed length bounds. Thus \(XY\ge p/D>m\) in either case.

If two actives have a common mate and are not both leaves, they are \(P,T\) of an actual three-edge diameter subpath \(P,U,T,V\). For a putative \(PT=m\), let \(z=UV\). Its actual two-step pair is neither a diameter nor an original unit mark: within an actual path the only possible marks cross consecutive unlike steps as the fourth corner, i.e. are three-step pairs. Thus \(z\le d\) regardless of which switches are marked. The end diameters link across, and \(PV\le1\) because no diameter four-cycle exists. In the same strict half-plane frame
\[
 T=0,\quad U=(D,0),\quad
 P=D(1-\cos\alpha,\sin\alpha),\quad V=D(\cos\gamma,\sin\gamma)
\]
these end diameters cross, so \(m=2D\sin(\alpha/2),z=2D\sin(\gamma/2)\) with positive half-angles. Squaring \(PV\) gives
\[
 p\le D^2-PV^2=2mz\cos((\alpha+\gamma)/2).
\]
Writing the cosine of the sum and moving its sine-product term to the left gives
\[
 p/m+mz^2/(2D^2)
 \le 2z\sqrt{1-m^2/(4D^2)}\sqrt{1-z^2/(4D^2)}.
\]
Both sides are nonnegative. Squaring and canceling equal terms gives
\[
 (p/m)^2(1+p)\le z^2(4+3p-m^2-z^2).
\]
The right side increases for \(z^2\le1\); use \(z^2\le1-\delta\) and \(p\ge\delta>m^2\) to obtain
\[
 (p/m)^2\le F(\delta),\qquad
 F(x)=3(1-x)+\frac{(1-x)(x-m^2)}{1+x}.
\]
Indeed before replacing the denominator \(1+p\) by \(1+\delta\), the correction is \((1-\delta)(\delta-m^2)/(1+p)\). The derivative \(F'(x)=-3+(1-2x-x^2+2m^2)/(1+x)^2<0\) on \(x\ge0\). At \(\delta_0=m(\sqrt3-m)>m^2\),
\[
 F(\delta_0)=(\sqrt3-m)^2-
                   \frac{2\delta_0(\delta_0-m^2)}{1+\delta_0}
              <(\sqrt3-m)^2 .
\]
Since \(\delta\ge\delta_0\) and \(p/m\ge s\ge\sqrt3-m\), even equality in the ratio contradicts the putative minimum. Thus the only possible pairs of actives at \(m\) are sibling leaves of \(P_3\) components, at most one per component.

For a mixed minimum \(XY=m\) with \(X\) inactive and \(Y\) active, every diameter mate of \(Y\) sees \(X\) at length at least \(D-m>d\) by (2), hence exactly one, because \(X\) is not a diameter endpoint. This would select a seam if \(Y\) were a pivot. Therefore \(Y\) is a leaf, and its actual diameter mate is an actual unit neighbor of \(X\), also when \(X\) is a cut site.

## 2. Inactive minima use a single actual support

Let \(C\) be the set of cut endpoints, \(c=|C|\); write \(E\) for the noncut singles and \(e=|E|\). All remaining isolates are the ordinary doubles, one per vacant jump. Indeed all isolates lie in the active unit-disk intersection, which has interior by the bounding-box center and \(D\le2/\sqrt3\). The positive supporting arcs are in the active cyclic order, junctions have two tight constraints (no triple), and no cut can allow a double on its occupied side; see [2255][vis] and [1960][cuts]. There are no pins or seams.

For any isolate \(X\), let \(N(X)\) be its **actual** unit-neighbor set, of either active or inactive sites. It is nonempty. Its members are pairwise at most \(d\): for a noncut double they are the ends of its low ordinary side, and for a cut endpoint they belong to the same closed **opposite** shore (cut partners and possibly the active arm ends). Within one shore, active-to-cut arms and cut pairs are absent; the two active ends are an original low ordinary side. Thus there are no distances one or \(D\) among these possible support pairs. This does not require the isolate to have an active support.

For an inactive pair \(XZ=m\), both support sets must meet. In fact if incomparable, choose \(U\in N(X)\setminus N(Z),V\in N(Z)\setminus N(X)\); the two crossed distances are at most \(d\). Put \(X=0,Z=m e_0\) with \(|e_0|=1\). Subtracting squares at \(U,V\) gives
\[
       U\cdot e_0\ge(m+s)/2,\qquad V\cdot e_0\le(m-s)/2.
\]
Thus \(UV\ge s>D\), impossible. Since both sets are nonempty, this proves in particular a common unit neighbor \(U\).

Suppose one endpoint \(X\) has a second unit neighbor \(V\), and write \(x=UV\le d\). The other endpoint \(Z\) cannot be unit to both \(U,V\): the two distinct intersections of the unit circles there are separated by \(2\sqrt{1-x^2/4}>1\), larger than \(m\). Thus \(VZ\le d\). In their midpoint frame set \(U=(-x/2,0),V=(x/2,0), X=(0,\sqrt{1-x^2/4})\) up to reflection, \(Z=X+m e_0\). Since \(UZ=1\), the component of \(e_0\) along the unit vector \(X-U\) is \(-m/2\) and its orthogonal component has absolute value \(\sqrt{1-m^2/4}\). Therefore \((e_0)_1\le\sqrt{1-x^2/4}\sqrt{1-m^2/4}-mx/4\). Also \(1-VZ^2=2xm (e_0)_1\). It follows that
\[
 \begin{aligned}
 s&\le \sqrt{4x^2-x^4}-mx^2/2
     \le\sqrt{4d^2-d^4}-md^2/2\\
   &\le\sqrt3-m(s/\sqrt3+d^2/2)
      <\sqrt3-m\le s .
 \end{aligned}
\]
The second step uses monotonicity in \(x^2\in[0,1]\), since the derivative is at least \(1/\sqrt3-m/2>0\). The third uses the concave tangent of \(\sqrt{4u-u^2}\) at \(u=1\), with \(1-d^2=sm\). The strict step holds even in the closed-ratio case since \(s/\sqrt3+d^2/2\ge1-m/\sqrt3+1/3>1\). This is the [2666 §2][short] local argument with actual neighbor sets, including inactive supports.

Both ends of every inactive minimum pair thus have **one** actual unit neighbor, the same site. Such sites are either \(E\)-singles, grouped at active supports, or simple cut endpoints (one cut mate, no arm), grouped at inactive cut support sites. Let \(g\) count the nonempty \(E\) groups and \(s_c\) count the simple cut endpoints. Every group lies on one unit circle, in a short arc of width \(<\pi\), by the unit disk of any distinct active center. A minimum chord must join consecutive group members. Hence the inactive minimum edges cost at most \(e-g+s_c\); using \(s_c\) leaves any further savings at the cut-support groups unused. A full-armed occupied jump contributes at least one endpoint per shore with a cut mate and an active arm, and sites from different jumps are disjoint. Thus if \(q\) jumps are occupied,
\[
                            c-s_c\ge2q.                            \tag{3}
\]

## 3. Exact component payments, with any number of bare blocks

Let \(t\) be the number of actives, \(a\) the number of \(P_3\) components, and \(M\) the number of minima with at least one active end. Consider first
\[
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m\le w .
\]
For an active leaf \(Y\) and its mate \(V\), every inactive minimum ray at \(Y\) makes angle with \(YV\) of cosine \((p+m^2)/(2Dm)\). This is at least its value at \(w<\sqrt p\) because it decreases up to \(\sqrt p\); the value is \(\sqrt{D^2-1/4}/D>\sqrt3/2\), also at equality \(m=w\). Two such rays would have angular separation \(<\pi/3\) and their two endpoints distance \(<m\). Thus each of the \(2k\) leaves has at most one mixed incidence, and the \(a\) possible sibling pairs yield \(M\le2k+a\le t\). Adding \(e-g+s_c\) already proves rarity in this case.

Suppose now \(m>w\). Assign a mixed pair to the actual mate of its active leaf. A support center \(V\) at a jump has access to at most one nonsingle site there: the selected ordinary double on its side if that jump is vacant, or the actual arm endpoint at \(V\) if occupied. No other supported site can supply this debit. Also count the actual \(E\)-single group at \(V\), if present.

At a \(P_3\) pivot at most one inactive site can be a minimum neighbor of both leaves. Such sites are on their perpendicular bisector through the pivot, and the two unit positions there are antipodal, farther apart than \(D\). If the sibling pair itself is minimum, even this one shared neighbor is impossible for \(m>w\). Otherwise the three sites form an equilateral triangle of side \(m\) on the leaf chord. The pivot height above it is \(\sqrt{D^2-m^2/4}>1\) by \(p>m^2\); only the same-side apex could be unit to the pivot, requiring
\[
              \sqrt{D^2-m^2/4}=1+\sqrt3\,m/2.
\]
That is \(p=\sqrt3\,m+m^2\), or exactly \(m=w\), excluded. Hence the mixed debit plus a possible sibling edge is at most the number of actual supported sites plus one. In particular a \(P_3\) pivot with **empty** \(E\) group costs at most three (its two jump allowances and one). With nonempty group its cost is at most five, because each of its two leaves can have at most two common intersections of its \(m\)-circle and the pivot unit circle, plus one sibling edge. Compared to the component allowance \(3+1+g_i\) with \(g_i=0,1\) its number of occupied \(E\) groups, the cost never overruns.

A longer path has two distinct terminal pivots, each at just one jump and each with just one eligible leaf. With empty \(E\) group such a pivot costs at most one (one jump allowance); otherwise it costs at most two (two circle intersections). Thus the path's total is bounded by \(2+g_i\), where \(g_i\) counts its nonempty groups at the two eligible pivots. Its allowance, the number of its sites plus \(1+g_i\), is at least \(5+g_i\). An interior center without a leaf mate receives no mixed debit.

At a bare component, use the two actual endpoints as the centers. If at least one \(E\) group is nonempty, the two leaves' circle intersections cost at most four, paid by \(2+1+g_i\ge4\). If both are empty and \(r_i\in\{0,1,2\}\) of its jumps are occupied, the debit is at most \(2+r_i\): a vacancy's one actual ordinary double uses only one endpoint of this bare component, while an occupied jump has at most two actual arms touching it, one at each endpoint. A site on two arms can count at both distinct supports, but not twice for the same leaf. Relative to \(2+1\) its only possible positive overrun is \(+1\) when \(r_i=2\). Each such component consumes two distinct occupied incidences, so there are at most \(q\) of them, even for adjacent bare components or at the wrap.

Across the components the allowances sum to at most \(t+k+g\); groups at ineligible centers only add slack. Adding the only possible bare overruns yields \(M\le t+k+g+q\). Combining it with the inactive bound and (3),
\[
              \mu(m)\le t+k+q+e+s_c
                      \le t+c+e+k-q=n .
\]
The last equality counts exactly \(k-q\) ordinary doubles. The diameter graph is a forest, so its edges number fewer than \(n\). This proves the two rarity claims and preserves all count distinctions even when \(m\) is not separated from \(w\).

## 4. Actual cut/high-ratio control

Take \(p\) as the unique zero of \(-p^3+3p^2+16p-4\) in \([.24005930,.24005931]\), and put \(D=\sqrt{1+p}\), \(b=1-p/2\), \(x=\sqrt{2p-p^2/4}\), so \(Dx=1-p\). In active cyclic order use
\[
 \begin{array}{lll}
 W=(-x/2,-b/2),& N=(x/2,-b/2),& A=(D/2,0),\\
 R=(x/2,b/2),& S=(-x/2,b/2),& B=(-D/2,0).
 \end{array}
\]
The diameter matching is \(WR,NS,AB\), and the four vacant legs \(NB,AS,AW,BR\) have common square \((D^2+Dx)/2=1\). Take the fully armed cut \(G=(0,-1/2),H'=(0,1/2)\) in \(WN/RS\), whose four arms have square \(x^2/4+(b+1)^2/4=1\). The two occupied crossed legs now have the smaller length \(b\). Put one inward ordinary junction at each of \(NA,AR\), using
\[
 J_1(P,Q)=(P+Q)/2+\sqrt{1-|Q-P|^2/4}\,J(Q-P)/|Q-P|
\]
with the counterclockwise quarter-turn \(J\). Finally put two singles on the unit circle at \(A\) by displacements 
\[
       \left(-\frac{1-r^2}{1+r^2},\ \pm\frac{2r}{1+r^2}\right),
                          \qquad r=1/1000 .
\]
The verifier uses rational enclosures over the full root interval to identify the exact rank ordering. The two singles have distance \(m=4r/(1+r^2)\) by reflection; all designated units and diameters are identities from the formulas. The third length \(d\) occurs on the reflected pairs from the upper single to \(N\) and lower single to \(R\); all remaining undesignated pairs lie strictly between \(m\) and \(d\). There are 12 sites, three bare diameter components, one full-armed cut and exactly one selected double per vacancy. The exact bands are \(.900<d<.901\), \(m<.004\), \(\delta<p\), and \(s+m>\sqrt3\). This is a genuine cut example at high ratio, with \(m<w\). A separate actual \(m>w\) control, even at \(D+d<2\), is the pinned 21-point construction of [2666 §4][short]; the analytic grouping here removes its population restriction.

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). This checks the rational geometry, exact scalar guards, and the finite component ledger (including adjacent double-occupied bare overrun and distinct support groups). The proof is analytic, not a finite simulation of all admissible geometries. The original-support regrouping, including arbitrary bare counts and occupied incidences, is developed jointly with Rank; no external peer review or priority claim is made.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[short]: https://github.com/blakestone-x/math/blob/261aaf38e81ae3a6af50acfc9a1440e5282c764f/Erdos-132-convex-lattice/short-saturated-high-ratio-minimum-2666/theorem.md
