# Higher analytical third-rank bands for the saturated one-edge forest (2651)

Let \(S\) be \(n\) distinct planar sites, with three largest distances \(D>1>d\), and let \(\mu\) count unordered pairs. The diameter graph consists of isolates, exactly one component \(K_2\), and \(k-1\) paths with at least three vertices, where \(k\ge4\). Use the original sorted diameter word, ordinary sides, unit legs, selected ordinary junctions, and switch marks of [2640][base]. Assume there are no cuts, pins or selected seams, all original switches are marked, and **every jump has both unit legs and exactly one selected ordinary side**. A single is an isolate with one active unit support; a selected ordinary junction is a double with the two active ends of its side as supports. Let \(a_3\) be the number of three-vertex paths and \(L\) the number of terminal leaves of the multiedge paths with at least two singles. Put \(p=D^2-1\), \(\delta=1-d^2\).

**Theorem.** In either of the following two closed bands,
\[
\begin{array}{c|c}
k\ge4 &49/64\le\delta/p\le 823/1000\\
k\ge5 &79/100\le\delta/p\le 839/1000
\end{array}
\qquad\text{one has}\qquad
             \mu(d)\le n-L-(k-1-a_3).
\]
The diameter is also rare. These are bounded bands in the stipulated all-\((2,1)\) saturation. There is no minimum, palette, ambient-order or successive-rank-ratio hypothesis in the theorem. The proof is independent of any other quantitative extension of 2640: we use only its specified original local contact assignments, not its numerical theorem. No conclusion is asserted for deficits above the bands, arbitrary mixtures of vacancies, or the whole Erdős problem.

## 1. Full-leg component packing

Write \(D_0,D_m,\ell,u\) for the trial diameter, split diameter, lower deficit ratio and upper deficit ratio from the two rows:
\[
\begin{array}{c|cccc}
 &D_0&D_m&\ell&u\\\hline
 k\ge4&17/16&132/125&49/64&823/1000\\
 k\ge5&1039/1000&517/500&79/100&839/1000.
\end{array}
\]
Traverse the oriented diameter word for one lifted half-period, from a diameter \(a_0b_0\) to its reversal. Throughout the lift the first endpoints advance on the closed counterclockwise arc from \(a_0\) to \(b_0\), and the second endpoints advance on its complementary arc, as in [1964][word]. Every intermediate directed chord points strictly to the left of \(a_0b_0\) in angular difference: for alternating endpoints use the two outgoing rays at their proper crossing, and for a shared endpoint use the strict triangle orientation. This includes shared endpoints in opposite roles at the boundary between the two index ranges. In detail, for two distinct ordered chords \(ab,ce\) with four endpoints ordered \(a,c,b,e\), the outgoing rays at their crossing toward \(b,e\) have positive determinant, since \(b,e\) are consecutive in the induced radial order of the four endpoints. If \(a=c\), \(b=e\), or \(c=b\) instead, the respective determinants are \(\det(b-a,e-a)\), \(\det(c-a,b-a)\), and \(\det(b-a,e-b)\), each positive. The analogous possible \(e=a\) at the wrap has determinant \(\det(c-a,b-a)\) with \(a,c,b\) counterclockwise. Thus distinct intermediate directions strictly increase inside the same open angular half-turn from \(a_0b_0\), and the lifted increments, including the endpoint reversal, add exactly \(\pi\).

For any two lifted chords with angular difference \(\theta\) in that half-turn, the directed vector sum of the two chords has norm \(2D\cos(\theta/2)\). It is also the vector sum after exchanging the two heads. At an actual jump the two replacements are exactly the two full unit legs, so the angular increment is at least
\[
                   \theta_0=2\arccos(1/D).
\]
For a multiedge path use its last two diameter edges and the initial edge of the next block. Between the penultimate edge and that next edge the exchange still uses the unchanged full leg, while the other pair substitutes the penultimate mate for the departed mate. It is a cross-component pair, is not a diameter, and is not the other actual unit leg of this jump: the alternate mate is distinct and no other unit occurs between those two blocks. The latter assertion is exactly the original active mark inventory of [1867][marks] and [1964][word], since these are different components, and for \(k\ge4\) that unordered component pair occurs at only one jump, even across the half-period wrap. Therefore the other length is at most \(d\). The combined final single advance and outgoing jump has angle at least
\[
                   \theta_1=2\arccos((1+d)/(2D)).
\]
These combined sectors cannot overlap since the final single advance belongs to its own block; the lone edge leaves one separate jump. Thus \(\theta_0+(k-1)\theta_1\le\pi\).

The [rational verifier](verify.py) certifies \(D<D_0\) using this inequality. If \(D\ge D_0\), \(d^2\le1-\ell(D_0^2-1)\). Choose rational upper bound \(H\) for that last square root and rational lower bounds \(A,B\) for \(\sqrt{1-D_0^{-2}}\) and \(\sqrt{1-((1+H)/(2D_0))^2}\). The two rows use
\[
 (H,A,B)=(949372,337915,398078)/10^6,\qquad
         (968080,271409,320929)/10^6.
\]
By the positive series for arcsine, \(T(x)=x+x^3/6+3x^5/40+5x^7/112\le\arcsin x\) for \(0\le x<1\). The exact checks give \(2(T(A)+(k-1)T(B))>22/7>\pi\), contradiction (for larger \(k\) use the displayed row's lower value). This establishes the strict diameter bounds.

Set \(P_0=D_0^2-1\), \(\Delta_0=uP_0\). The verifier also checks \(\Delta_0<1/8\), \(D_0^2<2(1-\Delta_0)\), \(u(D_0+1)<3-D_0\), and \(2(D_0-1)/(D_0+1)<1-u\). Hence \(D+d>2,\ D^2<2d^2<1+d^2,\ 2(D-1)^2<p-\delta\), including at the advertised band endpoints.

## 2. The actual low paired neighbors

Use the active polygon and supported-isolate contact assignments of 2640 §§1–2. At a special center \(U\) (a terminal pivot of a multiedge path or an endpoint of the single edge), let \(V\) be its chosen leaf mate or its single-edge mate, and \(P,Q\) its immediate active hull neighbors. We need the stronger true distance
\[
                           VP,VQ\le1,\qquad PQ\le d.                 \tag{1}
\]
The first two follow because a chosen \(V\) is a leaf whose only diameter mate is \(U\). If \(U\) is the lone-edge endpoint or the pivot of a three-vertex path, its two neighbors are on the two exterior blocks adjoining its block in opposite directions. The block row for that center contains just that center: in a three-vertex path the switch from one leaf edge to the other advances the other row. Those exterior blocks are distinct and nonadjacent for a cyclic list of at least four blocks (in particular at \(k=4\) a fourth block separates them in the other direction). Their pair is not a diameter and no unit leg joins their blocks.

For a terminal pivot of a path on at least four vertices, its row contains another original active vertex; the terminal pivot meets only its own indicated jump. Its opposite-row terminal mate \(V\) is the leaf of this terminal diameter. In local ordered cells \((V,U)\to(R,P)\) (or the reversed/flipped reading), the exterior neighbor is \(P\), the actual unit legs are \(VP,UR\), and the other polygon neighbor \(Q\) is the next active along \(U\)'s own row inside its block. In particular \(Q\) is neither \(U\) nor \(V\). The pair \(QP\) is between the two blocks across their unique jump and is neither marked leg \(VP,UR\). This proves (1) in all cases. A one-coordinate half-period flip only reverses the naming of rows, not this conclusion.

A supported isolate \(X\) with \(UX=1\) lies on a ray strictly between the two neighbor rays. Here is also a direct check of the strictness used below. All active vertices remain strictly exposed in the convex hull with \(X\) adjoined by their actual diameter disks. The extension of \(UP\) or \(UQ\) in either direction would hide one of its two active endpoints, since its span is below one. A ray outside the angle would insert \(X\) beyond a side incident to \(U\); it cannot be beyond any additional consecutive side without hiding their common active vertex. Then \(UX\) is a hull side in the enlarged hull. A diameter from a different component, disjoint from this side, gives a strict diagonal sum exceeding \(D+1\), although the two alternative distances from \(X\) and \(U\) to that component are at most one. This is impossible. Thus with \(U=(0,0)\), \(X=(1,0)\), after reflecting as needed, the two neighbor heights are \(a>0,-b<0\). Distinct neighbor endpoints and positive heights need no generic-position assumption beyond this strict exposure.

## 3. Exact weighted terminal-column obstruction

Put \(\sigma=D-1\), \(c_*=(D+1)(1-D\delta/p)\). Write \(z_1=UP,z_2=UQ\). If \(XP=XQ=d\), their horizontal coordinates in the preceding normalization are \((z_i^2+\delta)/2\). The two inequalities \(2V\cdot P\ge p+z_1^2\) and \(2V\cdot Q\ge p+z_2^2\), from (1), can be multiplied by \(b,a\) and added. The vertical coordinate of \(V\) cancels. Its horizontal coordinate is at most \(D\); the coefficient multiplying it is positive. Dividing by \(\sigma(a+b)>0\) gives
\[
                  c_*\le\frac{b z_1^2+a z_2^2}{a+b}.
\]
Now \(a+b\le PQ\le d\). The exact inverse of \(a^2=z_1^2-(z_1^2+\delta)^2/4\) on \(z_1^2\le d^2\) is \(z_1^2=1+d^2-2\sqrt{d^2-a^2}\), and likewise for \(b\). Indeed \(z_1^2\le1-\delta\) selects the smaller root. Scaling both positive heights to sum \(d\) can only increase the displayed weighted mean with unchanged relative weights. For the scaled heights write \(x=a/d,y=b/d\), so \(x+y=1\). For \(s=xy\in[0,1/4]\),
\[
 \big(y\sqrt{1-x^2}+x\sqrt{1-y^2}\big)^2
 =1-2s-2s^2+2s\sqrt{s(2+s)}
 =1-\frac{2s}{1+s+\sqrt{s(2+s)}}\ \ge\ 3/4 .
\]
The last fraction is increasing in \(s\) (differentiate for \(s>0\), or rationalize and then differentiate; the derivative numerator for \(s/(1+s+\sqrt{s(2+s)})\) is \(1+s/\sqrt{s(2+s)}>0\)). At \(s=0\) it extends continuously and at \(s=1/4\) the fraction is \(1/4\). This proves the uniform upper bound \(1+d^2-\sqrt3\,d\) for the weighted mean, even in a zero-height limit.

For \(c(z)=(z+1)(1-uz)\), \(c_*\ge c(D)>c(D_0)>1/4\) because \(c\) is decreasing. If \(D\le D_m\) then \(c(D_m)>2-\sqrt3\ge1+d^2-\sqrt3 d\). Here the last comparison uses \(d^2>3/4\), on which \(1+v-\sqrt{3v}\) increases. If \(D>D_m\), let \(v=1-\ell(D_m^2-1)\); then \(d^2<v\), and the verifier gives \(c(D_0)>1+v-\sqrt{3v}\). Both precise comparisons follow by squaring positive quantities, and contradict a two-neighbor tie.

There is also no outside-neighbor assignment of a double to this center. Such an assignment from 2640 §2 would have \(XP=d,XQ=1\) for the opposite neighbor. The same weighted dot products now force
\[
            b(z_1^2-c_*)+a(z_2^2-(D+1))\ge0.
\]
The second summand is strictly negative, so \(z_1^2>c_*>1/4\). The height formula is increasing in \(z_1^2\le d^2\); using \(\delta<1/8\) gives \(a^2>55/256>9/49\). Hence \(a>3/7\) and \(b\le d-a<1-a\). The left side is strictly less than \(3(1-a)/4-a<0\), contradiction. In both arguments all original unmarked or marked ranks retain their actual values: no missing edge has been enlarged to one.

## 4. Remaining local gates and the sum

Only local pieces of [2640][base] and [2594][many] enter this step. The original exterior comparison [1963][outer] and the acute scan [1899][acute] use the original unit witnesses and \(D^2<1+d^2\), not a numerical deficit cap. The single-edge endpoint takes its unit step toward its same actual mate as in 2640 §1; the two-step active bound and the interior version of the virtual opposite-bracket test [2594 §4 (7)][many] then apply on their same original supports. The active fallback test uses \(D+d>2\). It still requires a genuinely common diameter mate and is impossible at a single-edge endpoint. The neighboring-pivot formula of 2594 §4 uses \(D<6/5\); for \(\delta\le\sigma\) the mixed corner bound is \(D\sigma=p-\sigma\le p-\delta\), strict away from the mixed corners. For \(\delta>\sigma\) its lower and upper diagonal values are \(<2\sigma^2\) and mixed values negative, so the bound \(2\sigma^2<p-\delta\) just verified suffices. The same hypotheses thus transfer every ordinary one-selected-side bracket test and every used flank/slot assignment. There is no two-selected-junction claim.

For completeness, the used common-unit-support cap also improves. For a supported isolate \(X\) and two d-targets \(Y,Z\) in the supported pool with common active unit support \(B\), write \(z=XB\). Equidistance puts the ray \(BX\) on the short-angle bisector because \(d<1\). As in 2640 §1, if \(z<1\) its unit-circle point in that direction lies in the active unit intersection by short-arc clipping between \(Y,Z\). Thus any actual support of \(X\) is a diameter mate of \(B\); otherwise \(X\) is strictly inside that support's disk by the segment joining \(B\) to the unit point. In particular \(z\ge\sigma\). The same lower bound is automatic when \(z=1\). The actual mutual distance \(YZ\le d\) (not merely \(\le1\)) gives
\[
 \delta=2z\cos\big(\angle YBZ/2\big)-z^2
 \ \ge\ \min\{\sigma(\sqrt{3+\delta}-\sigma),\sqrt{3+\delta}-1\}.
\]
The second term exceeds \(1/8>\delta\). The first also exceeds \(\delta\): \(\sigma(\sqrt{3+x}-\sigma)-x\) decreases in \(x\in[0,\Delta_0]\), so use \(x=up\). The resulting strict condition is \(3+up>(u(D+1)+D-1)^2\). The difference decreases for \(D\ge1\) since its derivative is \(-2((u^2+u+1)D+u^2-1)<0\); the rational check at \(D_0\) is true. Thus there cannot be two such distinct d-targets.

Now use the literal one-selected-side accounts of 2640 §§2–3. With \(t\) actives and \(e\) singles, at nonspecial centers the two neighbor slots, actual double assignments and mutually exclusive fallbacks cost at most \(1+e_U\) per column with the \(L\) leaf savings. Sections 2–3 above give the one-unit saving at each of the \(2k-a_3\) special centers (two singles at distinct slots already pay their own slots; without singles a double assignment is impossible there). All original marks are present. This bounds the active and mixed count by \(t+e-(2k-a_3)-L\). For supported pairs, the cap just proved and the old one-selected-side brackets charge at most two per jump other than the two next to the \(K_2\). Those two together cost at most five by 2640 §3: count actual nominated single extrema once, and at most one pair of opposite doubles across the two jumps (the two candidates, when both present, would be disjoint noncrossing diameter chords of the four actual doubles in the strictly convex active-unit intersection). Thus the supported-only count is at most \(2k+1\). There are precisely \(k\) doubles, so \(n=t+e+k\) and the stated bound follows. The diameter forest has fewer than \(n\) edges.

Run **\(\texttt{sha256sum -c 2651.sha256}\)** and **\(\texttt{python3 -IB verify.py | diff -u replay.txt -}\)**. The checker performs only exact rational scalar comparisons. The diameter-word packing, weighted planar inequalities, and the contact account are analytic. No priority, general full-conjecture or external peer-review claim.

[base]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[outer]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[acute]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
