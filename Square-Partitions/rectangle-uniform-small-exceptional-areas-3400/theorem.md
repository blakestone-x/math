# A uniform small-area theorem for minimal partitions of rectangles

## Abstract

We determine the exact free-wall perimeter and all minimizers when there are enough slots for small exceptional regions among ordinary regions. The bounds on exceptional areas are absolute: the number, total area and total square-root cost of the exceptional labels are all unrestricted. When slots are insufficient the same lower bound is strict.

The proof is by componentwise projection and flux. Individual test functions sharply price a wall cap, yet their signs must reverse between the two walls. A finite sequence of intermediate tests makes the opposing signs compatible at every interface, even along arbitrarily long chains of interacting components. It needs neither a common empty slice nor a topological hypothesis on any label.

## 1. Theorem and competitors

Let \(r\ge2,\ m\ge1\) be integers. In the rectangle \((0,W)\times(0,1)\) prescribe \(r\) ordinary areas \(b_j\) and \(m\) exceptional areas \(a_i\), all positive, adding to \(W\). Minimize the interface length
\[
                 L=\tfrac12\sum_E P(E;(0,W)\times(0,1))
\]
over labeled finite-perimeter partitions, modulo null sets. Outside walls are free, and labels need not be connected. Set
\[
 K=\sqrt{4\pi/3-\sqrt3},\qquad
 Q=\sqrt3/2,\qquad \kappa=K^2/4=\pi/3-\sqrt3/4.
\]
Use **either** row of the following table, applied simultaneously to all labels:
\[
\begin{array}{c|c|c}
 &\text{ordinary areas}&\text{exceptional areas}\\\hline
 \mathrm{A}& b_j\ge3& K\sqrt{a_i}<\beta=1/8\\
 \mathrm{B}& b_j\ge1& K\sqrt{a_i}<\beta=.016 .
\end{array}
\]
For instance, row A allows each exceptional area up to but not including \(1/(64K^2)\), and row B includes \(a_i\le10^{-4}\).

**Theorem.** In either row,
\[
                   L_{\min}\ \ge\ r-1+K\sum_{i=1}^m\sqrt{a_i}.             \tag{1}
\]
Equality holds if and only if \(m\le 2(r-1)\). In equality the entire list of minimizers is as follows:

* Order the ordinary labels arbitrarily as vertical strips. Each cut between successive strips has two slots, one on each long wall. Assign the exceptional labels injectively to the slots.
* Add half of each assigned area to each adjacent starting strip width, so the widths before carving sum to \(W\). At the resulting cut \(x=x_0\) carve the assigned cap of area \(a_i\):
  \[
   0<t< Q R_i,\qquad
   |x-x_0|<\sqrt{R_i^2-t^2}-R_i/2,\qquad R_i=2\sqrt{a_i}/K,             \tag{2}
  \]
  with \(t\) distance from the chosen wall.

The cap [3352, §1][C] has area \(\kappa R_i^2=a_i\) by integration, split equally about the cut. Two arcs of total length \(2\pi R_i/3\) replace \(QR_i\) of cut, an excess \(K\sqrt{a_i}\). Each half-width is at most \(R_i/2 <1/(8K^2)<.06\), and each depth is less than \(\sqrt3/(8K^2)<.09\). Thus all assignments fit. When \(m>2(r-1)\), (1) is strict; we do not claim the exact minimum in that case.

## 2. A component test

A minimizer exists and has the finite regular representative of [2673][R]: its interfaces are finitely many straight or circular arcs or full circles, with regular interior triples of three distinct labels at \(120^\circ\), perpendicular wall contacts and no corner contacts. Work with such a minimizer. Temporarily index the **connected open chambers** separately by \(i\), including different chambers of the same label. Write \(v_i\) for the chamber area. Its projection on the height axis is an open interval \((l_i,u_i)\) of length \(T_i>0\), with midpoint \(c_i\). Connectedness gives the interval, and openness gives positive section length at every interior height. Every interface point of chambers \(i,j\) has height in both closed intervals, including on any horizontal interface.

Choose on each chamber interval a nondecreasing affine test \(q_i(y)\) with range \([A_i,B_i]\), extending it constantly outside. Require \(q_i(0)=0\) when \(l_i=0\) and \(q_i(1)=0\) when \(u_i=1\). Also choose a horizontal charge \(0\le H_i(y)\le1\) on the closed interval, piecewise continuous. Put \(p(s)=\sqrt{1-s^2}\) for \(|s|\le1\). Our compatibility condition at every incident pair is
\[
             |q_i-q_j|\le1,\qquad
                  (H_i+H_j)/2\le p(q_i-q_j).                           \tag{3}
\]
For the unit normal \(\nu\) from \(i\) to \(j\), Cauchy–Schwarz then gives
\[
                 1\ge (H_i+H_j)|\nu_x|/2+(q_i-q_j)\nu_y .              \tag{4}
\]
Summing the signed term is summing the outward flux of \((0,q_i)\) on each chamber. The missing wall fluxes are zero. Thus by the divergence theorem this term integrates to \(\sum_i(B_i-A_i)v_i/T_i\).

Projecting \(|\nu_x|\) counts jumps on almost every horizontal line. List all successive runs, including repeated chambers. The horizontal sum equals
\[
             \sum_{\rm runs}H_i-\tfrac12(H_{\rm first}+H_{\rm last})
                \ \ge\ -1+\sum_{i:\ l_i<y<u_i}H_i .
\]
This also works for just one run. Repetitions cost nonnegative extra charge; no ordinary label has to be present a priori. Consequently
\[
 L+1\ \ge\ \sum_i C_i,\qquad
 C_i=\int_{l_i}^{u_i} H_i(y)\,dy+\frac{(B_i-A_i)v_i}{T_i}.             \tag{5}
\]
An unweighted chamber \(q_i=0,\ H_i=1\) pays \(C_i=T_i\). If \(A_i<B_i\) and \(H_i(y)=F_i(q_i(y))\), write \(J_i=\int_{A_i}^{B_i}F_i(s)\,ds\). Then
\[
          C_i=\frac{T_i J_i}{B_i-A_i}+\frac{(B_i-A_i)v_i}{T_i}
                         \ge 2\sqrt{J_i v_i}.                           \tag{6}
\]
We seek \(J_i=\kappa\) on wall caps and a strictly larger integral on interior exceptions.

## 3. Bridging opposite signs

For nonnegative arguments in the indicated ranges put
\[
              h(s)=2p(s)-1,\qquad
              D_a(s)=1+2[p(a+s)-p(a)]\quad (a+s\le1).
\]
In particular \(D_Q(s)=2p(Q+s)\). Concavity of \(p\) gives \(D_a(s)\le h(s)\). Every test below has \(|q_i|\le Q,\ H_i\le h(|q_i|)\).

* Equal signs, or a zero test, satisfy (3): for \(x\ge s\ge0\), \(h(x)+h(s)\le2p(x)\le2p(x-s)\). The first inequality is strict if \(s>0\).
* At opposite signs with magnitudes \(x,s\), it is enough that \(x\le a,\ a+s\le1\), and the \(s\)-charge is at most \(D_a(s)\). In fact
  \[
       h(x)+D_a(s)=2[p(x)+p(a+s)-p(a)]\le 2p(x+s)
  \]
  since increments of \(p\) decrease with the base point.

### Exceptional chambers

If \(T_i>K\sqrt{v_i}\), take the unweighted test. Its charge is already strictly greater than \(K\sqrt{v_i}\). Otherwise call the chamber short: \(T_i\le K\sqrt{v_i}<\beta\). Two short chambers sharing an interface must have
\[
                     |c_i-c_j|\le(T_i+T_j)/2<\beta .                    \tag{7}
\]

A short chamber reaching the lower wall (\(l_i=0\)) has class \(L_0\), with \(c_i<\beta/2\). Its upper-wall counterpart has class \(R_0\). Such a chamber cannot reach both walls. Among the remaining short chambers give the lower classes \(L_1,L_2,L_3\) according as
\[
 c_i\le 3\beta/2,\qquad
 3\beta/2<c_i\le5\beta/2,\qquad
 5\beta/2<c_i\le7\beta/2
\]
respectively. Define \(R_1,R_2,R_3\) by the same rules using \(1-c_i\). Give the rest class \(M\). Since \(1-7\beta\ge\beta\), (7) allows only the same or successive classes in
\[
               L_0,\ L_1,\ L_2,\ L_3,\ M,\ R_3,\ R_2,\ R_1,\ R_0 .      \tag{8}
\]
The criterion is by overlapping closed projections, so it also covers tangencies in projection and horizontal edges.

For \(L_0\) take range \([0,Q]\) and \(H=h(q)\). Then
\[
                      J=\int_0^Q h(s)\,ds=\kappa.
\]
For \(L_1,L_2,L_3\) take the following ranges \([-b,d]\), with charge \(h(q)\) when \(q\ge0\) and \(D_a(-q)\) when \(q<0\).
\[
\begin{array}{c|ccc}
    & b&d&a\\\hline
 L_1& .13&.65&Q\\
 L_2& .30&.48&.65\\
 L_3& .40&.40&.48
\end{array}                                                             \tag{9}
\]
The \(R\)-classes reflect the ranges and the charge functions by \(q\mapsto -q\), always increasing \(q\) with height. Finally \(M\) has range \([-.45,.45]\) and charge
\[
                H=\min\{D_{.40}(|q|),\, p(2|q|)\}.                      \tag{10}
\]

For two lower classes with opposite signs, the negative side in (9) allows every positive magnitude of its own and adjacent lower classes by its listed \(a\). The upper check is reflected. For \(M\) against \(L_3\) or \(R_3\), the latter has magnitude at most \(.40\), so (10) suffices regardless of which sign \(M\) takes. For \(M\) against \(M\), \(p(2x)+p(2s)\le2p(x+s)\) by concavity. In all of these opposite-sign checks the arguments lie in \([0,1]\). This proves (3) for all exceptional pairs, without any limit on the number sharing a height. For every interior short class the charge is positive and \(J>.615>\kappa\) by §5. Thus all exceptional chambers pay at least \(K\sqrt{v_i}\), strictly unless of class \(L_0,R_0\).

## 4. Ordinary chambers

For a chamber with \(T_i=1\) take the unweighted test, paying exactly one. Write \(T,l,u,v\) for the data of an ordinary chamber with \(T<1\).

### Row A

Choose range \([0,.13]\) if \(u<1\), and \([-.13,0]\) otherwise. Set \(H=D_Q(|q|)\). All other magnitudes are at most \(Q\), and \(Q+.13<1\), so (3) follows. Section 5 gives \(J>.085>1/12\), hence the charge is strictly greater than \(\sqrt{v/3}\). Summing the ordinary chambers of a single label of area \(b_j\ge3\) gives at least one: if none spans the whole height, use \(\sum\sqrt v\ge\sqrt{b_j}\); if one does, every extra chamber pays positively. Equality requires exactly one chamber with \(T=1\).

### Row B

Here \(2\beta=.032\). The only possible negative tests of magnitude \(>.48\) are in classes \(R_0,R_1\), wholly confined to \(y>1-2\beta=.968\) by their midpoint and length bounds. Positive magnitudes \(>.48\) are confined to \(y<.032\). The ordinary tests specified below have magnitude \(\le.40\).

If \(u\le.968\) use range \([0,.40]\); if \(l\ge.032\) use \([-.40,0]\); either applies if both conditions hold. Set \(H=D_{.48}(|q|)\). The location excludes every opposing sign of magnitude \(>.48\), so (3) follows. By §5, \(J>.265>1/4\) and the charge exceeds \(\sqrt v\).

Otherwise \(l<.032,\ u>.968\). Use these rules:

* If \(l=0\), use \([0,.12]\) and mark the upper band \(y>.968\).
* If \(u=1\), use \([-.12,0]\) and mark the lower band \(y<.032\).
* If neither, use \([-.12,.12]\) and mark both bands.

These cases are disjoint since \(T<1\). Take \(H=D_Q(|q|)\) in marked bands and \(D_{.48}(|q|)\) elsewhere. An opposing sign of magnitude \(>.48\) is possible only inside a marked band. This proves (3) for all pairings, including with another ordinary chamber. All assigned affine tests vanish at every wall at height zero or one reached by the chamber.

Put \(k=1\) or \(2\) equal to the number of marked bands. Then \(1-.032k<T<1\). The mean of \(D_{.48}(|q|)\) over each of the three ranges exceeds \(.926\); moreover its loss upon replacing it by \(D_Q(|q|)\) is \(<.52\) throughout (see §5). Hence
\[
                C_i\ge .926T-.032k\cdot .52+.12k\, v/T
                           >\min\{1,\sqrt v\}.                           \tag{11}
\]
For the last step write \(w=\min\{1,\sqrt v\}\) and replace \(v\) by \(w^2\). After subtracting \(w\), the derivative in \(w\in[0,1]\) is \(.24kw/T-1<0\). At \(w=1\) the expression increases in \(T\), since \(.926-.12k/T^2>0\). Substituting \(1-.032k\) for \(T\) still gives a positive difference for both \(k\).

Thus every ordinary chamber of height less than one pays strictly more than \(\min\{1,\sqrt v\}\). With \(b_j\ge1\), their sum for a label is at least one and equality again requires just one chamber with \(T=1\).

## 5. Elementary exact guards

All decimal inputs above are terminating rationals. The only nontrivial integral comparisons used for compatibility and charges are the following, where the arguments of \(D_a\) and \(h\) in integrals are \(s\):
\[
\begin{array}{c|c}
 \text{integral}&\text{strict lower bound}\\\hline
 \int_0^{.13}D_Q+\int_0^{.65}h & .615\\
 \int_0^{.30}D_{.65}+\int_0^{.48}h & .615\\
 \int_0^{.40}D_{.48}+\int_0^{.40}h & .615\\
 2\int_0^{.45}\min(D_{.40},p(2s)) & .615\\
 \int_0^{.13}D_Q & .085\\
 \int_0^{.40}D_{.48}&.265\\
 \int_0^{.12}D_{.48}&.12\cdot.926
\end{array}                                                             \tag{12}
\]
Every integrand is concave, including the pointwise minimum of concave functions, so its 16-panel equal-interval trapezoid sum is a lower bound. For an elementary rational check, let \(E=10^8\), and for each required rational abscissa \(x\) enclose \(p(x)\) between \(n/E\) and \((n+1)/E\) using
\[
                        n^2\le E^2-(Ex)^2<(n+1)^2.
\]
Use lower endpoints on positive terms and upper endpoints on subtracted ones. For \(D_Q(s)=2p(Q+s)\), use \(Q<.866026\) and the lower bound for \(2p(.866026+s)\). The resulting rational lower sums, rounded down again to millionths, have numerators
\[
                641320,\ 633904,\ 648222,\ 621217,\ 90013,\ 270144,\ 111211 .
\]
Every listed charge is nonnegative and \(\le1\): for interior and ordinary tests the smallest value is at an extreme argument on one of these monotone branches and all such endpoint lower bounds are positive. For wall tests \(h(Q)=0\). Also \(D_{.48}(s)-D_Q(s)\) is increasing by concavity of \(p\), and at \(s=.12\) the same enclosure gives
\[
                       1+2[p(.60)-p(.48)]-2p(Q+.12)<.52 .
\]
These integer checks and the two endpoint tests in (11) are reproduced in [check.mjs](check.mjs). The basic constants, including \(\kappa<.615\), follow from \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\).

## 6. Rigidity

Summing (5) over all chambers proves (1), since for each exceptional label \(\sum\sqrt{v_i}\ge\sqrt{a}\) with equality only for one chamber. Suppose equality holds. Every ordinary label occupies a single chamber of full projection and every exceptional label a single wall chamber. All inequalities in (4) and the horizontal run count are exact almost everywhere. In particular every label occupies one interval on almost every line where it occurs: all charges are strictly positive in projection interiors. An exceptional interval cannot be first or last, since its charge is strictly less than one at every positive distance from the wall.

No exceptional chambers share an edge. Opposite walls are separated, and exceptional chambers on the same wall have nonzero tests of the same sign at every interior interface height. This makes the horizontal coefficient in (4) strictly less than \(p(q_i-q_j)\), while \(|q_i-q_j|\le Q<1\), precluding equality. Ordinary–ordinary interfaces are vertical. On an exceptional–ordinary interface orient the normal out of the exception and take \(t\) to be distance from its wall. Equality in (4) gives, continuously up to the ends of regular edges,
\[
          \nu_t=Qt/T_i,\qquad |\nu_x|=p(Qt/T_i)\ge1/2 .                   \tag{13}
\]
Thus no edge has a horizontal tangent or meets a short end (where perpendicularity would require that tangent). Every triple has one exceptional label and two ordinary ones. Its vertical ordinary edge and \(120^\circ\) angles force \(|\nu_t|=Q\) for both other edges. Hence it occurs at \(t=T_i\).

Fix an exceptional label. At almost every \(0<t<T_i\) it lies between two distinct ordinary neighbors; distinctness follows from the one-run property. Its two flanks are graphs over this interval, since (13) excludes horizontal tangencies and there are no intervening triples or nonterminal wall tips. The neighbors are fixed. For the endpoints \(x_l,x_r\) of the interval, (13) gives
\[
             x_l'(t)=\frac{Qt/T_i}{p(Qt/T_i)},\qquad
             x_r'(t)=-\frac{Qt/T_i}{p(Qt/T_i)} .
\]
The width tends to zero at \(T_i\); otherwise a positive horizontal segment would be in the interface at that height, as the chamber is absent above. The midpoint is constant. Integrating gives precisely (2), with \(R_i=T_i/Q\), and the area determines \(R_i=2\sqrt{a_i}/K\).

At its apex the two flanks meet at a triple, since their tangents differ and the distinct ordinary neighbors meet there. The straight cut continues away from the chosen wall. All exceptional chambers have depth \(<1/8\); in the common empty middle band the ordinary strips occur in a definite order. Traversing a triple adds or removes only an exceptional interval between the same ordered neighbors, leaving this order unchanged. The same holds for simultaneous triples at different positions. Thus every cap belongs to a slot of a definite cut. Two caps using the same slot would both occur between its two consecutive ordinary intervals sufficiently near the wall, impossible by the one-run property and absence of exceptional–exceptional edges. Adding back to each neighbor its half-cap areas recovers the prescribed starting widths. This proves the claimed classification, and existence of a minimizer gives strict inequality in the absence of enough slots.

## Scope and inputs

The geometric inputs are the regular finite representative [2673][R] and the elementary cap formula [3352][C], recomputed in §1. No classification of large clusters or a priori assumption of a vacant cross-section is needed. The cutoffs are sufficient, not claimed sharp. The result is an analytic theorem with a reproducible finite rational estimate, not a formal proof or a historical priority claim.

[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
