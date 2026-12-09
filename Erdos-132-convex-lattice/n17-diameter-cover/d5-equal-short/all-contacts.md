# The last five-chord chamber is excluded at seventeen points

**Proposition.** In the degree-four short-arc regime with successive gaps \((a,a,z)\) and \(0<z<a\), a seventeen-point set with at most eight distances has no true crossing. This includes all extreme-contact flags, and also the reflected orientation \((z,a,a)\). It does not exclude the remaining three- or four-chord chambers or the lower diameter-degree cases.

The arc coordinates are \(0,a,2a,\delta=2a+z<\pi/3\), and the five old nonunit angleified labels are \(z<a<a+z<2a<\delta\). By the [short-gap palette reduction](two-novel-necessary.md), the two crossing lists already reveal the two distinct novel labels \(n_1<n_2\), so the full eight-length palette is present on the seven-point support. Write \(\ell_t=2\sin(t/2)\), \(S_t=\ell_t^2\). The array entries \(p_i,q_i\) are angleified labels to \(A_i\) from \(P,Q\) respectively, in anchor order.

## 1. Exact phase and support coverage

Generate both novel tags and the old tags in the correct near-to-far orders with the unit tag exactly at a contact; reverse \(Q\)'s list. Use the [earlier two-variable projection and exact paired-incidence root tests](../d5-equal-intermediate/all-contacts.md#1-exact-phase-and-support-coverage). The regenerated ratio line for \(x=y=a,\ 0<z<a\) is the open interval from \((1/2,1/2,0)\) to \((1/3,1/3,1/3)\), with strict \(z>0,a>z\). Keep the rotor test for each actual contact and applicable old opposite-side label, and the two strict radius signs and equality branch by shared-span comparisons. The phase scale lower bound is \(1/2\) with a contact and \(1/3\) without, by contraction from an assigned old label as in the cited proof. The upper bound is \(22/21\) with the exact short-arc cosine test. Projection with the *other* novel angle eliminated bounds each novel angle on every ratio/scale cell.

In addition to the paired-incidence negative-root reconstruction, equal-radius phases with a same-anchor common tag \(p_i=q_i\) make \(P,Q\) reflections in the ray \(O A_i\): they have equal angular deviations from that ray, to opposite sides of it. The same happens about the arc midpoint when both opposite near and far tags coincide, by oriented two-circle uniqueness. In either reflection frame the ordinates are \(-1/2,+1/2\) since \(PQ=1\). An incidence to an anchor at relative angle \(u\) bounds the common abscissa \(H\) by \(\cos u-\sqrt{S_{\rm tag}-(\pm 1/2-\sin u)^2}\), with the correct endpoint ordinate. The minus branch holds because the reflected endpoints lie beyond both ends of the arc and \(r<1\), so their absolute deviation from the reflection ray is larger than each anchor's and \(H<\cos u\). Intersect these enclosures before the usual two-circle tests. If reflection is about \(O A_1\), it exchanges \(A_0,A_2\) because the gaps are \(a,a\); thus it requires \(p_0=q_2,p_2=q_0\). A violation of this tag equality is an exact profile exclusion.

The usual support checks include unit \(PQ\), radial order and palette, actual old incidences, and intersection of repeated novel measurements. Use also the [opposite-corner inequality](../diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests),
\[
 1+S_\delta-S_{p_3}-S_{q_0}\ \le\ 2\ell_{p_0}\ell_{q_3}.
\]
In the special proportional test both near tags are at most \(z<1/2\) (either old \(z\), or novel strictly below a neighboring old \(z\)). If a far tag is novel and is followed by a larger old tag in the other endpoint's increasing list, upper-bound that far tag by the larger old one. Write \(f_P,f_Q\) for the resulting old far upper bounds whenever both are available, nonunit. If \(\sin f_P,\sin f_Q\ge1/2\) and the gap coefficients of \(2\delta-f_P-f_Q\) dominate those of \(z\), the left side is at least \(2\delta-f_P-f_Q\ge z\) by monotonicity and the derivative \(S_t'=2\sin t\), but the right side is at most \(2z^2<z\).

When needed transfer to diameter coordinates and use the [full-palette candidate alignment test](../d5-sum/two-contacts.md#3-exact-enlargement-and-boundary-gates). Fewer than ten candidate assignments to the three diameter-frame references exclude seventeen points. The enclosing checks never discard a cell for lack of a bounded reconstruction denominator alone.

## 2. Cluster and small-distance principles used at boundaries

If every short length is at most \(0.002\) and every other length is greater than twice that, equality or a short link gives an equivalence relation. Between distinct classes, distances are long. With only one short label a class is equilateral and has at most three points. With two short labels, a class also has at most three when their squared ratio lies in \([2.50,2.54]\) or \((2.9,3)\): the exact four-point two-distance factors are contained in the list
\[
 t-2,\ t-3,\ t^2-3t+1,\ t^2-4t+1
\]
for a ratio \(t>1\). For completeness this list is verified by factoring the doubled Gram determinants of all 64 quadruple labels in the [standalone two-distance test](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries) included here. None is the zero polynomial (at \(t=1\) all six distances are one), and none has a root in either stated interval. Alternatively if the short length ratio (larger over smaller) is \(<\sqrt2\), an angle of at least \(90^\circ\) in any four-point group would force a longer diagonal, so at most three points.

For long labels in two bands \(0.267949\pm0.005,\ 1\pm0.005\) of squared lengths, at most five classes exist by the [two-band Gram test](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries), replayed here. For long labels in the three bands \(0.12061,\ 0.46791,\ 1\) each with tolerance \(0.001\), the same finite method gives 127 allowed quadruple patterns and no global six-point assignment. Thus in either version three points per class give at most fifteen overall.

A final boundary version has only the one short length \(\ell_{n_1}\le0.001\), old \(S_a,S_z\) in the squared band \(0.06815\pm0.0005\), old \(S_{2a},S_{a+z}\) in \(0.26795\pm0.0005\), old \(S_\delta\) in \(0.58579\pm0.0005\), and \(S_{n_2}\) in any of these or \(1\pm0.0005\). With unit, these four long bands allow 404 local quadruple patterns but no global seven-point assignment, so at most six primary classes. To reach seventeen points there would have to be at least five equilateral triple classes. For any two equilateral classes of short side \(\sigma\), all their cross distances belong to the same band: changing endpoints within these classes moves the cross distance by at most \(2\sigma\), which is smaller than every inter-band gap in lengths. Moreover two such classes use at least three distinct cross lengths. If there were at most two, each vertex of the second triple would share two equal distances to vertices of the first and lie on one of its three perpendicular bisectors. The three lines meet at the first triple's center, with pairwise acute angle \(60^\circ\). Each vertex of the second triple is farther than \(4\sigma\) from this center (by its long distances to the vertices of the first), so two vertices on distinct lines could not be only \(\sigma\) apart. All three would have to lie on one line, an impossibility. Only one band may contain three labels, since the old nonunit and the unit labels occupy the four bands with counts \(2,2,1,1\), and only \(n_2\) can be added. Thus the representatives of any triple classes are pairwise in one band with length ratio \(<\sqrt2\), and there are at most three triple classes. The six classes together therefore hold at most \(3\cdot3+3\cdot2=15\) points.

For the new three- and four-band certificates the replay first tests the doubled four-point Gram determinant on all band assignments using outward integer intervals (endpoints scaled by \(10^5\)). It then searches the exact finite label graph, starting with sorted label triples on the first triangle and adding all edges to one new vertex at a time, checking every newly completed quadruple. Sorting is without loss because all permutations of the triangle's edges are realized by its vertex permutations. Failure of every assignment gives the claimed no-six or no-seven bound.

## 3. Exact hypotheses of the small-\(z\) gates

All the following quantitative gates require \(z\le10^{-4}\). On the medium/high gate, old \(S_a,S_{a+z}\) are tested within \(0.004\) of \(0.267949\), and old \(S_{2a},S_\delta\) within \(0.004\) of \(1\). A novel square is accepted in the appropriate band if its directed test gives medium \(0.267949\pm0.005\) or a lower bound \(0.995\) (its actual upper bound is one).

* If both novel labels are measured in those long bands, only \(z\) is short. If \(p=(z,n_1,n_2,*)\), both bands follow without the measurement: \(P\) is within \(\ell_z\) of \(A_0\), so its squared incidences to \(A_1,A_2\) differ from \(S_a,S_{2a}\) by at most \(2z\). The same triangle comparison handles this prefix on the three-band gate: old \(S_a,S_{a+z}\) must first be within \(0.00075\) of \(0.12061\), and old \(S_{2a},S_\delta\) within \(0.00075\) of \(0.46791\), so shifts by \(2z\) keep both novel squares within the final \(0.001\) bands.
* The inequality \(q_1=a,\ q_3=z\) is impossible altogether. Set \(g=a+z\), the offset of \(A_1\) from \(A_3\) at \(Q\). Its radius satisfies \(r_Q\ge1-\ell_z\); since its angular deviation to \(A_1\) is greater than \(g\), \(S_a\ge r_Q S_g\). It follows that \(S_g-S_a\le\ell_z S_g\), whereas the exact difference is \(2\ell_z\sin(a+z/2)\), which is strictly bigger than \(\ell_z\ell_g>\ell_z S_g\).
* For \(q_1=a+z,\ q_2=n_1,\ q_3=z\), suppose \(S_{n_2}\) is already in a long band. This also follows if \(q_0=n_2\) (compare with \(QA_3=\ell_z\)), or if \(p_0=n_1\) and \(n_2\) occurs at \(P A_2\) or \(P A_3\) (here \(\ell_{n_1}=QA_2\le2\ell_z\), so squared incidences to these far anchors shift from \(S_{2a},S_\delta\) by at most \(4z\)). To classify the two short labels, write \(g=a+z\), \(\epsilon=1-r_Q\), and \(\phi>0\) for \(Q\)'s deviation beyond \(A_3\). Then
\[
 S_z=\epsilon^2+r_Q S_\phi,\qquad
 S_g=\epsilon^2+r_Q S_{g+\phi}.
\]
Here \(\epsilon\le z,\ r_Q\ge0.9999,\ \phi\le1.001z\) (the last follows from \(\ell_\phi\le\ell_z/\sqrt{r_Q}\) and the sine bounds at this small argument). The mean value theorem gives
\[
 \lambda=\phi/\epsilon=(S_g-\epsilon)/(2r_Q\sin \xi),\quad g<\xi<g+\phi .
\]
The inner band on \(S_g\) gives \(0.496<\sin \xi<0.505\), hence \(0.261<\lambda<0.275\). Since \(S_z=\epsilon^2+r_Q \phi^2(\ell_\phi/\phi)^2\), using \(\ell_t/t>0.99999999\) at the small arguments in question gives \(0.252<\phi/z<0.266\). Finally
\[
 S_{n_1}/S_z=1+r_Q(S_{\phi+z}-S_\phi)/S_z\ \in\ [2.50,2.54].
\]
Indeed \((S_{\phi+z}-S_\phi)/z^2\) differs from \(1+2\phi/z\) by less than \(10^{-6}\) from the same sine bounds. The discrete four-point ratio exclusion applies.

* The profiles \(p=(n_1,a+z,n_2,\pi/3\text{ or }\delta)\), \(q=(\pi/3,\delta,n_2,2a)\) have two short labels of almost the same length. The gate also requires \(a\ge1/2\). In the \(O\)-centered frame put \(Q=q\) as a vector and let \(\theta_Q\) be its argument. The unit \(Q A_0\) gives \(\operatorname{Re}q=r_Q^2/2\), \(\sin\theta_Q\ge\sqrt3/2\). Since \(Q A_1=\ell_\delta,\ Q A_2=\ell_{n_2}\), expanding these two squares gives
\[
 S_\delta-S_{n_2}
 =r_Q\{2\sin\theta_Q(\sin2a-\sin a)-r_Q(\cos a-\cos2a)\}>0.2r_Q .
\]
Here \(\sin2a>.84,\ \sin a<.5,\ \cos a-\cos2a<.378\). Since \(P A_2=\ell_{n_2}\ge\ell_\delta-\ell_z\), the left side is at most \(2z\). Thus \(r_Q<10z\), and \(r_P\ge1-10z\) by unit \(PQ\). Let \(\theta_P>0\) denote the deviation of \(P\) before \(A_0\). Using \(P A_1=\ell_{a+z}\) first gives \(\theta_P<15z\): dividing by \(r_P\) bounds \(S_{a+\theta_P}-S_{a+z}\le11z\), while \(S'_t>0.94\) throughout the pertinent acute range. It follows that \(|\operatorname{Re}q|\le50 z^2,\ |P_{\mathrm{Im}}|\le15z\) and hence \(|P\cdot q|\le200z^2\). Unit \(PQ\) now implies \(1-r_P\le1-r_P^2\le500z^2\). More sharply,
\[
 S_{a+\theta_P}-S_{a+z}=(1-r_P)S_{a+\theta_P}-(1-r_P)^2 .
\]
This difference is positive (since \(S_a>1-r_P\)) and at most \(1000z^2\), giving \(z<\theta_P<z+1100z^2\). Consequently \(\sqrt{r_P}\ell_z\le P A_0\le z+1600z^2\), so the two short lengths have ratio less than \(\sqrt2\). The novel \(n_2\) is long high since \(\ell_{n_2}\ge\ell_\delta-\ell_z\). Apply the two-band primary bound.

* Finally, in the equal-radius profile \(p=(n_1,n_2,\delta,\pi/3)\), \(q=(\delta,n_2,n_1,z)\), \(P,Q\) reflect about \(O A_1\). Put \(t=a+z\), with \(A_3=e^{it}\) in that frame. The difference of the unit \(P A_3^2\) and \(Q A_3^2=S_z\) is \(2\sin t\). Thus \(2\sin t=1-S_z\), and \(Q=(H,1/2)\) with \(H=\cos t-\sin z\), using the negative root of \((H-\cos t)^2=S_z-(S_z/2)^2\). In complex coordinates \(Q-A_2=(e^{it}+i)(1-e^{-iz})\), since \(A_2=e^{i(t-z)}\) and \(Q-e^{it}=i(1-e^{-iz})\). Hence
\[
 S_{n_1}/S_z=|e^{it}+i|^2=3-S_z\in(2.9,3).
\]
The other novel square is \(Q A_1^2=(1-H)^2+1/4\), within the medium band since \(\sin t=(1-S_z)/2\) and \(z\le10^{-4}\) give \(0.8659<H<0.8661\). The discrete four-point ratio exclusion and the medium/high primary bound again yield at most fifteen points.

## Replay

| Contacts | Raw strict profiles | After rotor | Radius/span exclusions | Exact closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| Zero | 1,307 | 1,307 | 397 | 910 | 25,373 |
| One | 1,208 | 840 | 84 | 756 | 63,186 |
| Two | 311 | 311 | 111 | 200 | 13,667 |
| Total | 2,826 | 2,458 | 592 | 1,866 | 102,226 |

The maximum respective depths are 29, 35, and 29.

All numerical endpoints are exact directed rational/integer bounds; no finite-limit residual is accepted. The script uses standard Python 3, with no packages and with an ordered-profile ledger hash for each contact count.

`python diameter-degree-four-d5-equal-short-all-contacts.py | diff -u diameter-degree-four-d5-equal-short-all-contacts-replay.txt -`
