# Turning bounds and reflection rigidity for the ten-cell Cox incidence

**Theorem.** For the specified ten-cell Cox incidence, every regular stationary partition into disk cells has only minor interfaces: the absolute turn of each is strictly less than \(2\pi/3\), without symmetry or a restriction on the positive areas. If the cells have equal area and the embedded network has the two axis reflections in the prescribed incidence, it is exactly the stationary competitor of 2544. No relative coordinate orders or minor-arc assumptions are needed for this uniqueness. The incidence remains fixed throughout. Neither result implies global optimality or uniqueness without reflection.

## Embedded graph and disk faces

Take an embedded regular network with the full labeled incidence of [2544](https://github.com/blakestone-x/math/commit/f6fe5f51a93f36440f939bb8e3c7853792a5ead6) and [2550](https://github.com/blakestone-x/math/commit/e8893d1bbca793ba799fde2ff2f4c5d9e0c9938c). The candidate geometry goes back to [Cox and Flikkema, Figure 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf); only the stated fixed-incidence conclusions are certified here. Its interior triples are \(A_-,A_+\), four \(B_{\sigma\eta}\) and four \(D_{\sigma\eta}\); wall tips \(S_{\sigma\eta},T_{\sigma\eta}\) lie in the interiors of their specified walls, two per wall. The edges are the central \(A_-A_+\), four copies of each of \(AB,BD,BS,DT\), and the two arcs joining the left and right \(D\)'s over the top and bottom. On each wall, its two wall tips separate its middle side label from the corresponding two corner labels. Vertices are pairwise distinct except for prescribed incidences; edge interiors do not meet other edges or walls. Each labeled cell is the simple disk bounded by its listed cyclic boundary. To see this, the full top interior boundary is
\[
 A_- A_+ B_{++}D_{++} D_{-+}B_{-+} A_-,
\]
the right side boundary is
\[
 A_+ B_{+-} S_{+-} S_{++} B_{++} A_+,
\]
the top side boundary is
\[
 D_{++}T_{++}T_{-+}D_{-+}D_{++},
\]
and the upper-right corner boundary is
\[
 B_{++}S_{++} K_{++} T_{++}D_{++}B_{++}.
\]
The analogous boundaries of the other cells are obtained by reflection of this incidence list (not necessarily a geometric symmetry). Every displayed curve traverses distinct vertices before returning, and edges and wall intervals meet only at the indicated vertices, making each a simple Jordan curve. Each cell is specified to be its bounded side within the square, not an exterior/complementary face; these are the ten cells of this incidence with no holes or extra components. The two degree-two \(M\) axis joins, when present in the reflected representation, are on the two \(DD\) edges and are not additional corners after stationarity. The point \(O\) on the axis cut is not an additional corner either.

## Pressure-level bound (no symmetry or minor-arc assumption)

Stationarity is with fixed cell areas and fixed walls (variations tangent to the walls), not with fixed endpoint positions. Connectedness of the dual graph and localized interior edge bumps give nine independent area derivatives. Correcting area changes by these bumps via the implicit function theorem yields Lagrange multipliers \(p_i\); the first variation along an interface oriented with cell \(i\) to its left is signed curvature \(\kappa=p_i-p_j\). At a triple, endpoint work balance gives \(120^\circ\) for each cell; at a wall contact the transverse free-boundary edge is orthogonal, so both cells have \(90^\circ\) there. Wall segments are straight and their curvature contribution is zero; each corner cell also has the \(90^\circ\) corner of the bounding square.

For the positively oriented boundary of a simple disk, continuous signed curvature plus the signed exterior turns is \(2\pi\). The interior-sector angles here are \(2\pi/3\) or \(\pi/2\), hence their exterior turns are \(+\pi/3\) or \(+\pi/2\). Use the complete boundary list above:
| Cell type | Count | Triple corners | Wall tips | Square corners | Continuous signed curvature |
|---|---:|---:|---:|---:|---:|
| Interior \(I\) | 2 | 6 | 0 | 0 | \(0\) |
| Left/right \(J\) | 2 | 3 | 2 | 0 | \(0\) |
| Top/bottom \(H\) | 2 | 2 | 2 | 0 | \(+\pi/3\) |
| Corner \(K'\) | 4 | 2 | 2 | 1 | \(-\pi/6\) |

Let \(b_i\) be the last column and \(\ell_{ij}\) the total interface length between labels \(i,j\). Consequently
\[
b_i=\sum_j\ell_{ij}(p_i-p_j),\qquad \sum_{b_i>0}b_i=2\pi/3.
\]
For an interface with \(p_i>p_j\), choose a threshold \(\lambda\in(p_j,p_i)\) different from every pressure, and let \(U=\{k:p_k>\lambda\}\). Sum the equations over \(U\); interior pairs cancel and every boundary term is nonnegative:
\[
\sum_{k\in U} b_k=\sum_{k\in U,\,l\notin U}\ell_{kl}(p_k-p_l)\le2\pi/3.
\]
The absolute total turn of the chosen interface is its length times \(p_i-p_j\), so it is at most \(2\pi/3\). In fact it is strictly smaller here: every interface has an interior triple endpoint with three distinct incident labels, so one of the other two positive-length edges also strictly crosses the chosen pressure cut. If \(p_i=p_j\), the turn is zero. Thus the network has only minor arcs, with a uniform bound strictly below \(\pi\), even without reflection and for arbitrary prescribed positive areas realizing this disk incidence. This is the standard turning identity combined with a potential-level sum, not a novelty claim about planar foam's general Gauss–Bonnet relation. The [graph diagnostic](graph.py) reconstructs the full incidence, verifies the counts and that every interface has a triple with a distinct third label, and also verifies that every nontrivial dual cut contains at least three edges. Only the analytic second-edge argument is needed for strictness.

## Reflection removes all phase and coordinate-order assumptions

Now also require actual reflection in both axes with the named graph deployed in the corresponding quarters. Concretely \(A_+=(a,0)\) is on the positive horizontal half-axis, \(M=(0,M_y)\) is on the positive vertical half-axis, \(B,D\) are in the open upper-right quarter, \(S\) is on its right wall, and \(T\) on its top wall. Primitive interfaces \(AB,BD,DM,BS,DT\) lie in that quarter's interior except their prescribed endpoints; mirrored copies give the full embedded network. Do **not** require coordinate orders between these vertices, monotonicity of the original arcs, a specified branch of the tangent angles, or a minor-arc assumption. In a \(C^2\) embedded network the first variation already gives constant curvature on each interface and hence circular arcs or straight segments. Symmetry permits averaging the pressures over the reflection group; the two interior pressures are equal, so \(A_-A_+\) is straight. If using half-edges \(DM\) and their reflection, stationarity across \(M\) gives tangent continuation (two-edge endpoint work or the interior single-edge equation). The short wall segments across the axes introduce no new vertices or tangent turns.

In the upper-right quarter orient \(AB,BD,DM,BS,DT\) by the indicated arrows, and write their signed total turns as \(u,v,\delta,\gamma,t\), with positive lengths \(R,C,g,r,b\). The direction of \(AB\) at \(A\) is \(\pi/3\); triple balance and the prescribed cyclic order of the labels give initial tangent angles \(2\pi/3+u,\pi+u+v,u,\pi/3+u+v\) for \(BD,DM,BS,DT\) modulo \(2\pi\), respectively. No lift choice for the terminal angles is needed:
- The top interior \(I_+\) is oriented counterclockwise from \(A_-\) through \(A_+,B_{++},D_{++},M\), then around the reflected half. The right-half turns are \(u,v,\delta\); reflected reversal gives the same signed turns on the other half. Its zero curvature budget gives \(2(u+v+\delta)=0\).
- The right side \(J_+\) has upper-half oriented boundary from the right wall down the two arcs \(S\to B\to A_+\); those turns are \(-\gamma,-u\). Its other half is the reflected reversal, and its zero budget gives \(-2(u+\gamma)=0\).
- The top side \(H_+\) has right-half oriented arcs \(M\to D_{++}\to T_{++}\), giving \(-\delta,t\). Its left half is the reflected reversal, and its budget gives \(2(-\delta+t)=\pi/3\).

Thus, exactly rather than modulo \(2\pi\), with \(w=u+v\),
\[
\delta=-w,\quad\gamma=-u,\quad w+t=\pi/6.
\]
The pressure equations are
\[
v/C=u/R+u/r,\qquad t/b=w/g+v/C.
\]
Indeed, with \(p_I=0\), the left/right labels on the five arcs give \(p_J=-u/R\), \(p_{K'}=-v/C\), \(p_H=-\delta/g=w/g\); \(BS,DT\) provide the two displayed equations. If \(u\le0\), then \(v,w,t\le0\), contradicting \(w+t=\pi/6\). Therefore \(u,v,w,t\) all lie in \((0,\pi/6)\). This proves the exact unwound phase even starting with general embedded arcs of arbitrary turn; no zero/equality branch is lost.

In particular the tangent of \(BD\) lies strictly between \(2\pi/3\) and \(5\pi/6\) along that directed arc. Its two coordinate changes are strictly west and north. The other displacement formulas used in 2553 follow from the deduced phases, not a coordinate hypothesis. For example \(BS\) angles decrease from \(u>0\) to \(0\), so \(S_y>B_y\) is now a consequence. For the contractor one only needs:
- \(h=1/2-B_x,\ k=1/2-D_y,\ Y=B_y,\ U=D_x\) in \((0,1/2)\) from interior positions;
- \(d=B_x-D_x,\ e=D_y-B_y\) in \((0,1/2)\), from the derived \(BD\) angles and the same interior positions;
- positive \(C<1\) because its chord length is \(<\sqrt{1/2}\) and \(H(v/2)>.98\);
- the unchanged top area formula \(1/20=Uk+F(w)U^2+F(t)k^2\), from its labeled boundary and derived turns. Since \(F\le F(\pi/6)<.182\), it gives \(k>.008\) as in 2553;
- \(s=v/C<t/b=tH(t)/k<66\), again by the exact pressure and area bounds.

Neither the polygon determinant calculation for the quarter faces nor the graph-label orientation uses \(a<D_x\), \(T_x<B_x\), \(S_y<M_y\), or any other inequalities comparing distinct vertices beyond the quadrant placement and the signs just deduced. The looser closed initial box has exactly the same bounds as 2553. Its unchanged 587-box replay and contraction therefore force the 2544 root also under these broader hypotheses. This is uniqueness among stationary doubly reflected regular nets of this **one** prescribed labeled incidence, not among all doubly reflected partitions. The remaining coordinate orders of the unique solution can be read from the embedding certificate in 2544.

For completeness, the next two sections reproduce the reduction and exact **outward** cover of the repaired 2553 certificate. They are valid here by the deductions above; the original ordering hypotheses of 2553 are not imported.

## Twelve-variable positive enclosure

Use the variables
\[
\begin{gathered}
h=1/2-B_x,\quad k=1/2-D_y,\quad Y=B_y,\quad U=D_x,\quad
d=B_x-D_x,\quad e=D_y-B_y,\quad s=v/C,\\
C=\text{length of } BD,\quad u,v,w,t.
\end{gathered}
\]
Define \(H(x)=\operatorname{sinc}x\), \(J(x)=(x-\sin x\cos x)/(2x^2)\) by continuity, \(F(x)=J(x)/H(x)^2\), and put
\[
\theta=\pi/3+u/2,\quad \phi=\pi/3-(u+w)/2,\quad
r_y=H(u/2)\sin\theta,\quad r_x=H(u/2)\cos\theta,\quad
G=\tfrac12(r_x/r_y-J(u/2)/r_y^2).
\]
Constant curvature gives
\[
Y=Rr_y,\quad B_x-a=Rr_x,\quad
d=C H(v/2)\cos\phi,\quad e=C H(v/2)\sin\phi,\quad
h=r H(u),\quad U=g H(w),\quad k=b H(t).
\]
The cover uses these (or the following equivalent necessary equations):
\[
\begin{aligned}
u+v&=w,& w+t&=\pi/6,& h+d+U&=1/2,& k+e+Y&=1/2,& s C&=v,\\
Yh+G Y^2+F(u)h^2&=1/20,\\
Uk+F(w)U^2+F(t)k^2&=1/20,\\
hk+he+kd+de/2&=1/10+F(u)h^2+F(t)k^2+C^2J(v/2)/2,\\
sYh&=u(r_y h+H(u)Y),&
skU+wH(w)k&=tH(t)U.
\end{aligned}
\]
Include also the two displayed equations for \(d,e\). The last line simply clears denominators in \(s=u/R+u/r\) and \(t/b=w/g+s\).

Here is a derivation of all three area equations used in the cover. For an arc of length \(l\), signed turn \(\alpha\), the signed segment beyond its chord determinant is \(Q(l,\alpha)=l^2(\alpha-\sin\alpha)/(2\alpha^2)=l^2J(\alpha/2)/2\). For an arc whose projected displacement is \(p=lH(\alpha)\) and whose transverse displacement magnitude is \(\delta=l(1-\cos\alpha)/\alpha\) at \(\alpha>0\), its shoelace half-triangle plus its positive segment give
\[
p\delta/2+Q(l,\alpha)=p^2F(\alpha).
\]
Let \(\delta_u,\delta_w,\delta_t\) denote the positive transverse displacements of \(BS,DM,DT\). The right face's shoelace area is \(Yh+(B_x-a)Y/2+h\delta_u/2\), and its correction is \(Q(r,u)-Q(R,u)\); substitution yields \(Yh+GY^2+F(u)h^2\). The top face's shoelace area is \(Uk+U\delta_w/2+k\delta_t/2\), with correction \(Q(g,w)+Q(b,t)\). In coordinates centered at the square corner, the corner face's shoelace area is \(hk+he+kd+de/2-h\delta_u/2-k\delta_t/2\) with correction \(-Q(r,u)-Q(b,t)-Q(C,v)\). These give precisely the top and corner equations above.

From coordinate bounds \(h,k,Y,U,d,e\in[0,1/2]\). The chord \(BD\) is shorter than \(\sqrt{1/2}\), \(v/2<.262\), and \(H(v/2)\ge1-(v/2)^2/6>.98\), so \(C<1\). On \([0,\pi/6]\), \(F\) is increasing: \(J\) increases and \(H\) is positive decreasing there. The endpoint \(F(\pi/6)=\pi/3-\sqrt3/2<.182\). Thus if \(k\le.008\), the top area would be at most
\[
(1/2)\cdot.008 +.182\big((1/2)^2+.008^2\big)<1/20,
\]
a contradiction. Hence \(k>.008\), and \(s=v/C<t/b=tH(t)/k<.524/.008<66\). These are the coarse initial box bounds, not numerical guesses about a solution. Each turn is included in its closed interval \([0,523598775599/10^{12}]\).

## Complete outward cover and root uniqueness

The [checker](cover.py) uses grid endpoints at scale \(10^{12}\) and outward-rounded integer interval operations. For each row of the polynomial-in-parameters contractor, coefficients are fixed enclosures for the current angular box and all factors are nonnegative. If left total lies in \([L_0,L_1]\), right total in \([R_0,R_1]\), and a given left term initially lies in \([l,h]\), then equality necessitates that term lie in \([R_0-L_1+h,\ R_1-L_0+l]\); this follows by summing the other term bounds, without any independence assumption. Smooth coefficients may depend on box variables: to contract a selected factor it is valid to hold the original coefficient enclosure fixed while improving the other factor bounds. Dividing by their nonnegative interval (or skipping the unavailable upper division at zero) produces only necessary bounds. In scaled integer units the new lower endpoint is rounded **down** and the new upper endpoint **up**; the real factors are not restricted to grid points. The checker includes the regression \(3x=1\), for which \(x\) is strictly between the adjacent bounds \(333333333333/10^{12}\) and \(333333333334/10^{12}\). Repeated factors are safe, since the old bound on a separate occurrence is still a valid bound. Each strict rejection is an interval contradiction. Bisections take both closed children, overlapping at their rational midpoint; an exhausted queue therefore covers the initial box including its endpoints. Hitting a search cap, any unsupported arithmetic domain or an unsplit unclassified box raises rather than claiming coverage.

For trigonometric enclosures the checker evaluates through the first eleven Taylor monomials by integer Horner formulas. The first omitted alternating term is bounded on \([0,7/5]\) for \(H,\sin,\cos\) and on \([0,3/5]\) for \(J\) by less than one \(10^{-12}\) grid unit, verified by integer inequalities. On these ranges \(\sin,J\) are increasing and \(\cos,H\) are decreasing, permitting the respective endpoint interval bounds. For \(J'\) at \(x\le3/5\) the first two terms of its decreasing alternating derivative series give \(J'(x)\ge1/3-3\cdot8x^2/5!>0\). The endpoint brackets for \(\pi/6,\pi/3\) are checked against the Machin interval in 2544.

The complete cover uses 587 boxes, with 15 retained leaves and maximum depth 29. Each retained leaf encloses only candidate values in the radius-\(0.005\) box around the exact rational center used in 2544, on converting by
\[
 R=Y/r_y,\quad a=1/2-h-Rr_x,\quad g=U/H(w),\quad r=h/H(u),\quad b=k/H(t)
\]
and taking \(C,u,v,t\) unchanged. In fact the certified coordinate deviation is \(<0.004963\). No assertion that the retained boxes each contain a root is needed.

Finally, the checker evaluates the interval Jacobian of the original nine-equation system on that entire radius-\(0.005\) box and certifies \(\sup\|I-P Df\|_\infty<0.685\) for a rational preconditioner \(P\). Every root there is a fixed point of \(z\mapsto z-Pf(z)\), which is strictly contracting between any two points of the box. There is therefore at most one such root. The already verified 2544 root lies in the much smaller radius-\(10^{-31}\) box and meets all hypotheses by its embedding, reflections, and stationarity. Thus the class has exactly one stationary partition; each recovered minor arc is determined by these parameters. Its additional coordinate orders are conclusions from 2544, not hypotheses of this theorem.

Replay (the graph check is independent of the root check):
```bash
set -eo pipefail
python3 -IB graph.py | diff -u graph.txt -
env -u PYTHONPATH python3 -B cover.py | diff -u cover.txt -
```
