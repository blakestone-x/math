# At most two shared incidence labels in the equal-gap degree-four case

**Theorem.** In the seventeen-point degree-four residual with at most eight distances, no true crossing of an equally spaced four-anchor diameter star shares more than two distinct squared arc-incidence labels between its endpoints. This does not exclude crossings sharing zero, one or two labels.

By [shared-label rigidity](diameter-degree-four-ap4-shared-label-rigidity.md), three shared labels force the two endpoint radii to be equal. Put the anchor arguments at \(-3u,-u,u,3u\), \(0<u<\pi/18\). A label at near-to-far slot \(i\) of the left endpoint and near-to-far slot \(j\) of the right endpoint determines the mean of their arguments: it equals \(u(i-j)\) when slots are numbered 0 to 3. Indeed, the two positive angular deviations are opposite relative to the corresponding anchors, and equal radius and equal squared label make their absolute sizes agree. Thus \(i-j\) is constant on the three matches and belongs to \(\{-1,0,1\}\); larger shifts leave at most two slots in common. Zero shift is reflection about the original bisector, already [excluded](diameter-degree-four-ap4-symmetric-complete.md).

## The shifted geometry

After rotation to the mean axis and, if needed, reversing the configuration by reflection, the four anchor arguments are \(-4u,-2u,0,2u\). Equal radii and \(PQ=1\) give \(P=(h,-1/2)\), \(Q=(h,1/2)\), with \(h>0\), since the witnesses' arguments can be chosen in a common interval of length less than \(\pi\). The degree-four condition gives \(\rho=h^2+1/4<1\). The true crossing places the endpoint arguments strictly outside the two extreme anchor arguments; therefore \(\cos(4u)-2h\sin(4u)>0\). The two arc-incidence lists together have exactly the five distinct squares
\[
 F(\gamma)=5/4+h^2-2h\cos\gamma+\sin\gamma,\qquad
 \gamma\in\{-4u,-2u,0,2u,4u\}.
\]
Here \(F\) is strictly increasing over this interval, by the strict crossing inequality. In particular \(F(4u)\le1\), and any unit incidence belongs to its last slot.

The four anchor-and-center labels are \(S_1,S_2,S_3,1\), with \(S_a=4\sin^2(au)\). At least one of the five \(F\)-values must belong to them. Split the possibilities as follows.

* **Two or more old arc labels.** Enumerate the ordered pairs of slots and old labels. If the two cosines differ, subtracting the incidence equations gives \(h\) rationally in \(t=\tan(u/2)\); substitute into the first equation. If the cosines coincide, the difference gives a phase polynomial directly. For each irreducible phase factor with a root in the candidate interval, factor the remaining quadratic for \(h\) over that phase field. All four quadratics arising in this equal-cosine branch split into two linear factors. Test both roots. Three of these branches and three unequal-cosine branches satisfy the necessary physical constraints.
* **Exactly one old arc label.** All eight palette values are already present among the anchor and arc incidences. Hence the radius collides with one of them. It is not \(1\) by degree four, or \(S_1\) since \(\rho\ge 1/4>S_1\). The [radius \(S_2\) inequality](diameter-degree-four-ap4-old-radial-s2.md) gives \(F(3u)>1\), so monotonicity would give \(F(4u)>1\). The remaining possibilities are \(\rho=S_3\) or \(\rho=F(\gamma_j)\) at a novel slot. In the first case subtracting the known old arc equation gives \(h=(1+S_3+\sin\gamma_i-F(\gamma_i))/(2\cos\gamma_i)\); in the second case \(h=(1+\sin\gamma_j)/(2\cos\gamma_j)\). Substitute and impose the assigned equations exactly. Fourteen branches survive.

The verifier uses the overinclusive rational interval \(0<t<9/100\), rejecting phase factors with \(S_3=1\), and tests \(h>0,\rho<1,\cos(4u)-2h\sin(4u)>0,F(4u)\le1\) by polynomial equality and exact signs on rational isolating intervals. The one-old check also rejects a second old incidence. No numerical estimate of a phase root enters these tests.

## Exact seven-reference completion

At each of the twenty surviving supports, compute the palette as a set in its exact algebraic field. The resulting palettes have seven or eight labels. The seven reference points are all diameter endpoints and so in strict convex position; in particular any three reference points are noncollinear. An extra point with at least three known radii is uniquely determined by the two squared-distance difference equations for such a triple. If there are fewer than three known radii in a seven-label support, it has at least five incidences of the single unknown length and so occurs among the reference circumcenters.

The modular filter only discards impossible ordered triples of assigned known radii. Its map fixes every exact equality and can only reduce the number of distinct new labels. Every surviving triple and each relevant circumcenter are tested in the exact phase field, along with the finite joint palette budget. Four supports allow at most one additional point and the other sixteen allow none. An extension to seventeen needs ten additional points. This completes the shifted case and the theorem.

**Replay.** Python 3 with SymPy: run `python diameter-degree-four-ap4-shifted-shared-label.py | diff -u diameter-degree-four-ap4-shifted-shared-label-replay.txt -`.
