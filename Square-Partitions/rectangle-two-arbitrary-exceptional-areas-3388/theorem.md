# Two arbitrary exceptional areas: the complete large-ordinary rectangle profile

## Abstract

Prescribe any two positive areas and any number \(r\ge2\) of ordinary areas at least \(166\), in a free-wall rectangle of height one and the corresponding width. We give an exact minimum over all labeled finite-perimeter partitions and classify every minimizer. The only competition is between independent strips or caps and one reflected three-wall Y containing both exceptional labels. There is no lower or upper cutoff on the two exceptional areas.

We optimize the deficit from the proposed profile over the exceptional masses themselves. The gradients of active trial scores then bound the pressure of every exceptional chamber, even in a disconnected competitor. A planar incidence count reduces any genuinely interacting configuration to an alternating stack. A conserved stress forces exact repetition, which is incompatible with minimality unless the stack has only two cells. A folding comparison deals with the short ends.

## 1. Statement

Let \(r\ge2\) be an integer. In \(\Omega=(0,W)\times(0,1)\), prescribe ordinary areas \(b_i\ge166\), \(1\le i\le r\), and two exceptional areas \(0<a\le b\), where \(W=\sum_i b_i+a+b\). Minimize the internal interface length \(L=\tfrac12\sum_E P(E;\Omega)\) over labeled finite-perimeter partitions modulo null sets. The sum includes all the labels. There is no connectivity assumption. For physical short side \(H_0\), first divide coordinates by \(H_0\) and areas by \(H_0^2\).

Put
\[
 K=\sqrt{4\pi/3-\sqrt3},\qquad h=K^{-2},\qquad
 \phi(v)=\min(1,K\sqrt v),\qquad g=\pi/6+\sqrt3/4 .
\]
Use the three-wall chart score \(H(A,B)\) of [3079, §4, (7)][Y] with \(A\ge B>0\), recalled in §2. This is the length of a specified Y, **not** a minimum over all three-label topologies. Define the two excess scores
\[
    P(a,b)=\phi(a)+\phi(b),\qquad D(a,b)=2H(b/2,a/2)-1.
\]
For \(D\) require a chart solution with \(0<x<1/2\); set \(D=+\infty\) if there is none. A longer chart with \(x\ge1/2\) cannot win. Write \(T=\min(P,D)\), extending symmetrically under exchange of the areas.

**Theorem.** The exact minimum is
\[
                         \boxed{r-1+T(a,b)} .                           \tag{1}
\]
Every minimizer is one of the following drawings. At ties take all indicated choices.

* **Independent, when \(P=T\).** Each exceptional area \(v<h\) is a cap, each \(v>h\) a strip, and at \(v=h\) either is allowed. Order all non-cap labels in full-height strips in any order. For each cap choose a neighboring cut and one of the two long walls, without repeating a cut/wall pair. Increase both adjacent starting widths by \(v/2\) each, adding these increases for multiple caps. Place the cap from [3352, §1][C] at the chosen cut against its chosen wall.
* **Paired, when \(D=T\).** Order the ordinary labels along the long direction, choose two consecutive ones, and increase their starting widths by \((a+b)/2\) each. Take the three-wall Y for areas \(b/2,a/2\) at their common cut and reflect it across that cut, with matching labels on the two sides. The exceptional labels are against opposite long walls in either order. Their common separator is straight for \(a=b\), curved otherwise.

All the listed winning drawings fit and attain (1). In particular independent caps can occupy opposite walls of a single cut whenever they win.

## 2. Chart, trials and continuation

Write \(\beta=\pi/6,\ 1/2\le y<1,\ z=1-y,\ t=2y-1\), and
\[
 \delta=\arctan\frac{t}{\sqrt3+2yz/x},\quad v_\pm=\beta\pm\delta,\quad
 M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\qquad J(v)=\frac v{\sin v}
\]
with \(M(0)=0,\ J(0)=1\). In [3079, §§3–6][Y] the full chart \(0<x<1\) is
\[
 \begin{aligned}
 A&=xy+y^2M(v_+)-x^2M(\delta),&
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 H&=xJ(\delta)+yJ(v_+)+zJ(v_-),&
 dH&=p_A\,dA+p_B\,dB,\\
 p_A&=\sin(v_+)/y,\qquad p_B=\sin(v_-)/z,&
 p_B-p_A&=\sin\delta/x .
 \end{aligned}                                                         \tag{2}
\]
The inverse is unique and nonsingular, including by local extension on the equal-area edge; reflecting in the midline interchanges the two halves of that local extension. We use \(A\ge B\), with equality exactly at \(y=1/2\), \(p_A\le1\) by the tangent bound for sine and \(\delta\le t/\sqrt3\), and
\[
 H>1+x,\qquad H\ge A+B+g-(g-\pi/4)t^2,\qquad
 H\ge x+\pi/3 .                                                        \tag{3}
\]
The last follows by Jensen: \(J'=\sin v\,M'(v)\) is increasing on \([0,2\beta]\) and \(yv_++zv_-=\beta+t\delta\). Also
\[
 .18<M(\beta)<.182,\quad .4<M(2\beta)<.41,\quad
 1/3\le M'(v)<.53\ (0\le v\le2\beta),\qquad M'(\beta)<.38 .
\]
The derivative \(M'\) increases, and \(B(x,y)\) decreases at fixed \(x\) as \(y\) increases. These facts are in [3079, (5), §§4–6][Y].

The paired trial fits by the short-axis construction in [3079, §4][Y] on each side separately, with its own ordinary area. The two stem tips match with opposite tangents and identical traces, so the cut itself costs nothing. Its excess is \(D\). In the independent trial a cap has radius \(2\sqrt v/K\), depth \(\sqrt{3v}/K<1\), and offsets \(\sqrt v/K\le h\). A neighboring starting width is at least \(h+v/2\) even when an exceptional strip is used. The only possible interference is two caps at the same cut. We show they fit strictly whenever \(P\) wins.

Indeed, if \(a,b\le h\) and \(\sqrt a+\sqrt b\ge K/\sqrt3\), then
\[
 a\ge d_0^2,\quad d_0=K/\sqrt3-1/K>.26,\qquad
 K^2/12\le(a+b)/2\le h<.408 .
\]
The paired chart exists: for total \(s_0=(a+b)/2>M(\beta)\), its allowed smaller area lies above \(M(\beta)\max(0,s_0-M(2\beta))^2\) and up to \(s_0/2\) by [3079, §4][Y]. The lower endpoint is below \(d_0^2/2\), and \(x<s_0<1/2\). By (2), varying at fixed sum towards equal areas increases the score up to \(H=s_0+g\). On the other hand
\[
 P-(a+b)\ge 1-h+Kd_0-d_0^2>2g-1 .
\]
For the first inequality minimize the increasing concave function \(Kw-w^2\) summed over the two square roots in \([0,1/K]\): decrease their sum to \(K/\sqrt3\), then use an extreme split. Thus \(D<P\). This proves the fit assertion and the upper bound in (1).

The trial envelope \(T\) is continuous and coordinatewise nondecreasing on the positive quadrant, and locally a minimum of finitely many smooth functions. To see this it suffices to check disappearing chart branches with \(D\le P\). With positive limiting areas, \(x\to1/2\) would give \(2H>3\). At \(x\to0,\ y<1\) the limiting areas \(a,b\) are \(2M(\beta)(z^2,y^2)\), so
\[
                1+P\le1+K\sqrt{2M(\beta)}<2<2J(\beta)=\lim 2H.
\]
At \(y\to1,\ x>0\), the limiting smaller area is \(2x^2 M(\beta)\), so
\[
               1+P\le2+Kx\sqrt{2M(\beta)}<2[J(2\beta)+xJ(\beta)].
\]
The joint corner \(x=0,y=1\) gives zero smaller area. These exclusions and (2) give the local statement, with equal masses handled by symmetry and equal first derivatives. All active partial derivatives are nonnegative. The same envelope extends continuously to \(a=0\) by \(T(0,b)=\phi(b)\), since \(2H\ge2\pi/3>2\). It equals \(P\) if either area is at least \(166\), by the bounded areas on the short chart.

## 3. Pressure bounds for both trial scores

For every active smooth branch with gradient \((p_a,p_b)\) we claim
\[
         p_a,p_b\ge0,\qquad a p_a^2,\ b p_b^2\le K^2/4 .               \tag{4}
\]
For \(P\) use the two smooth entries of each \(\phi\), with both allowed at its kink. For \(D\), set \(m=a/2,\ n=b/2\) and use the standard-chain score \(C(m,n)=2H(n,m)\) of [3369, (1)][T]. The hypothesis \(D\le P\) gives
\[
             C\le\min(3,\,2+c\sqrt m),\qquad c=\sqrt2 K .
\]
By [3369, §3][T] on the short chart with \(C\le3\), we have \(C_m<c/(2\sqrt m)\) and \(m p_B^2<3/10\). Since \(p_a=p_B,\ p_b=p_A\), this proves (4) for the smaller area.

### A size bound for an active pair

We first show \(b<.692\). If \(n\ge.346\), vary \(m\) to \(m_1=1/c^2\in(.20352,.20353)\) at fixed \(n\). Increasing \(m\) below \(m_1\) preserves \(C\le2+c\sqrt m\le3\) by the derivative comparison above; decreasing it above \(m_1\) preserves \(C\le3\le2+c\sqrt m\) by positivity. The inverse cannot terminate: \(x=1/2\) costs over 3, \(x=0\) would require \(m+n\le M(\beta)\) or \(m=0\), and the limiting \(y=1,\ x>0\) cost exceeds \(2+c\sqrt m\) by §2.

At \((m_1,n)\), \(C\le3\) is impossible. Here is a rational witness in chart (2):
\[
 \begin{gathered}
 x=.44795,\quad y=.60933,\qquad
 .20350<B<.203515,\quad .34590<A<.34599,\\
                              3.00002<2H<3.00004 .
 \end{gathered}                                                        \tag{5}
\]
Decrease \((m_1,n)\) linearly to \((B,A)\) of (5). The score decreases, and the chart again cannot terminate: \(m>.2035\) excludes \(y=1\) since there \(m=x^2M(\beta)\le M(\beta)/4\); \(x=0,1/2\) are excluded as before. Uniqueness contradicts (5). This proves the size bound independently of any decision of phase ties by plotting.

### The larger pressure

Since \(x\le3/2-\pi/3<.453\), (2) gives
\[
 p_A=\cos\delta\left(1-\frac{zt}{\sqrt3 x+2yz}\right)
       \le 1-.388\,t(1-t) .
\]
For \(.19\le t\le.81\) this gives \(p_A<.941\). For \(.81\le t\le.85\) use \(zt\ge.06375,\ \sqrt3x+2yz<.958\) in the first expression, and for \(t\ge.85\) use \(p_A\le(\sqrt3/2)/.925\). Thus for \(t\ge.19\),
\[
                        b p_A^2<.692(.941)^2<K^2/4.
\]
For \(0\le t\le.19\) we have \(y\le.595,\ \delta\le .36t\), so
\[
 A-B\le (x+.182)t+(.53y^2+.38z^2)\delta\le .74t .
\]
Combining (3) with \(H\le1.5\) gives \(b=2A<.544+.74t+.172t^2\). On this interval
\[
        (.544+.74t+.172t^2)[1-.388t(1-t)]^2<K^2/4.
\]
Indeed its derivative is positive: the first factor has derivative at least \(.74\) and value below \(.692\), while the bracket is above \(.94\) with derivative at least \(-.388\). Evaluate at \(.19\). This proves (4).

## 4. Optimizing the deficit instead of the areas

For fixed \(r\) write \(L_r(a,b)\) for the true minimum. It is independent of the ordinary areas above \(166\) by [3357][S]. Consider the global infimum
\[
             \inf_{a,b\ge0}\big[L_r(a,b)-(r-1)-T(a,b)\big] .           \tag{6}
\]
At zero omit the corresponding exceptional label. With either area zero or either at least \(166\), the difference is zero. Indeed, absorb any additional large area as an ordinary label. With at most one remaining exception use the pure cuts from [3357][S] and the collar bounds, subadditivity and trials of [3352][C]; with none, the ordinary transverse cuts alone give the strip lower bound. This argument uses the block estimates, not the sufficient area condition depending on the label count in the statement of [3352].

It suffices to minimize on \([0,166]^2\), and the infimum is attained. Fix all ordinary areas at \(166\), take a minimizing sequence with converging exceptional areas, and map the rectangles to the limiting one by horizontal rescalings tending to the identity. Areas change by the scale factor and lengths by factors between the smaller and the larger of that factor and one. Compactness of the finite family of BV indicators and lower semicontinuity, together with continuity of \(T\), give attainment even with a vanishing label.

We analyze **any optimizer of (6) with positive exceptional areas**, including any outside this box. This suffices: a negative difference would have a positive optimizer, and once the infimum is zero every actual minimizer at a positive pair optimizes (6).

Choose one trace-good pure transverse cut per ordinary label by [3357][S]. As in [3359, §§1–2][P], keep just the trace color at each end block and the two distinct trace colors in each interior block, absorbing all other ordinary colors of that block into a trace color. Keep exceptional labels unchanged. Adjoin matching pure collars to the cut sides and reassemble with a strip of width \(167\) of the corresponding ordinary label at every seam. By [3359][P] this loses no length. The resulting partition still optimizes (6), with slack in every ordinary area. Use the regular representative of [2673][R]: finitely many circular and straight arcs or full circles, triple vertices at \(120^\circ\) with three distinct labels, perpendicular tips on the open walls and no corner contacts. All block cuts now lie in open collars. A comparison using arbitrary collared blocks can always be assembled with fresh wide strips as above, so the ordinary lower bounds impose no additional matching of widths.

For smooth wall-tangent variations denote by \(\delta v=(\delta a,\delta b)\) the exceptional area derivatives. Then
\[
       \delta L=p_a\delta a+p_b\delta b                                \tag{7}
\]
for some \((p_a,p_b)\) in the convex hull of active gradients in §3. In fact the pairs \((\delta v,\delta L)\) form a linear subspace. First-order minimality in (6) gives \(\delta L\ge\min_j g_j\cdot\delta v\) for every field, with \(g_j\) the finitely many active gradients. If the length derivative as a linear functional were outside the convex hull of the functionals \(g_j\cdot\delta v\), strict separation on this finite-dimensional image would contradict the inequality. Thus (7) holds, even at a nonsmooth tie.

Assign the ordinary labels pressure zero. By (4) every exceptional chamber of label \(i\), pressure \(p_i\) and area \(v\), satisfies
\[
               p_i\ge0,\qquad p_i^2v\le K^2/4,                         \tag{8}
\]
with equality only if it contains its entire label. If both pressures are positive, **both areas are below \(.692\)**: either a paired gradient participates, or positivity comes from the independent entries and both areas are at most \(h\). A regular arc traversed with cell \(i\) on the left has signed curvature \(p_i-p_j\), positive for a convex side of \(i\), by testing (7) with an outward bump. This applies even to disconnected labels.

In each block the ordinary colors have only their respective collar components. Otherwise recolor a component missing its own collar into any neighboring color along a positive-length arc. This strictly saves length and can only increase exceptional areas, so by monotonicity of \(T\) the deficit strictly decreases. Fresh strips ensure the ordinary thresholds if necessary.

Write \(L_j\) for a block length and \(e_j=L_j-1\) in an interior, \(e_j=L_j\) at an end. If \(a_j,b_j'\) are the two exceptional amounts there, [3352, §2][C] applied after merging them gives
\[
  e_j\ge\phi(a_j+b_j'),\qquad \sum_j e_j\le T(a,b)\le2 .                \tag{9}
\]
In particular any block with \(e_j>1\) is the only such block.

## 5. Low-sided chambers in an interior block

Extend the two ordinary collars to infinity in the horizontal direction; write \(U,V\) for their colors. We count triple incidences \(q\) on each bounded exceptional chamber, excluding tips at the horizontal walls. Only two exceptional labels exist.

A bounded exceptional chamber has no enclosed holes and meets each wall in at most one interval. Indeed a bounded complementary pocket of the chamber cannot contain either ordinary color because both ordinary chambers connect to infinity. This applies to a hole or a pocket cut off against one wall. Along its separating boundary and inside it, apart from the wall, there are only the two exceptional colors; at any triple on the separating boundary the two remaining sectors would lie in the pocket, one necessarily ordinary. Thus no triples occur there. The interfaces in such a pocket are circles or semicircles meeting that wall perpendicularly. Taking an innermost one gives a disk or half-disk chamber. But a circular chamber of radius \(R\) has \(1/R=p_i-p_j\le p_i\), so \(p_i^2v\ge\pi/2>K^2/4\), contradicting (8). Two separated intervals of the same chamber on a single wall would cut off such a pocket: join interior points of these intervals by a simple path through the chamber, forming a Jordan curve with the wall segment. A complementary region along a gap cannot escape to infinity or reach the opposite wall. These arguments also show that the chamber has a single simple boundary, including its wall intervals. More explicitly, distinct sectors at a triple prevent self-contact, and the finite piecewise smooth boundary decomposes into disjoint Jordan curves, of which any inner one would enclose a hole.

For an interior chamber with \(q\le3\), or a one-wall chamber with \(q\le1\), the total smooth signed turn is positive: traverse with the chamber on the left and subtract \(\pi/3\) per triple and \(\pi/2\) per right-angle tip from \(2\pi\). Consequently \(p_i>0\) since every side curvature is at most \(p_i\). Dilate by \(p_i\) so the area is now \(p_i^2v\), an ordinary-neighbor side has curvature one, and a side against another exceptional label has curvature \(k=1-p_j/p_i\le1\), possibly negative. Without triples such a chamber would be a disk or half-disk, excluded above. An interior chamber with just one triple is impossible since its remaining single edge cannot have two different neighboring labels at its ends.

### Two triples in the full plane

This includes the reflection of a wall chamber with one triple, since its two sides reflect smoothly across the wall. The resulting two-sided chamber has two distinct neighbors, at least one ordinary. Let its signed arc turns be \(2u\) on the unit-curvature side and \(2w\) on the other. By total turning
\[
 u+w=2\pi/3,\qquad 0<u<\pi,\qquad -\pi/3<w<2\pi/3.
\]
The common chord has length \(2\sin u\), so \(\sin w=k\sin u\), also for a straight side. Since \(k\le1\), the identity \(\sin w-\sin u=2\cos((w+u)/2)\sin((w-u)/2)\) yields \(u\ge\pi/3\). With \(f(v)=v-\sin v\cos v\) the area of the full chamber is the signed sum of circular segments,
\[
            G(u)=f(u)+\sin^2u\ \frac{f(w)}{\sin^2 w},
             \qquad w=2\pi/3-u ,
\]
using continuous limits for \(w=0\). The formula includes a major outer arc and a concave inner arc. For \(w\ne0\),
\[
 G'(u)=2\sin^2u\,(\cot u+\cot w)\frac{f(w)}{\sin^2w}>0,
\]
because \(\cot u+\cot w=\sin(2\pi/3)/(\sin u\sin w)\) and \(f(w)\) has the sign of \(w\). Continuity at zero therefore gives
\[
                 G(u)\ge2f(\pi/3)=K^2/2 ,
\]
with equality only for \(u=w=\pi/3,\ k=1\). This rules out an interior two-sided chamber by (8). A wall chamber with one triple has at least half this area, hence equality is forced. Both neighbors have zero pressure, and the chamber is precisely the cap of §1, containing its whole label by (8). Its two equal arcs are centered on the wall, and the third, zero-pressure, arm is normal to the wall by the triple angles.

### Three triples in the interior

The three cyclic neighbors must be distinct, hence exactly \(U,V\) and the other exceptional label. The two outer sides have curvature one. Put their common vertex at the origin and take the outgoing right unit arc to have initial tangent angle \(\pi/6\) in ordinary oriented coordinates. The incoming left unit arc is placed symmetrically at the origin. If the positive turns of the right and left arcs are \(\alpha,\gamma\in(0,2\pi)\), their other endpoints are
\[
 P=\big(\cos(\alpha-\pi/3)-1/2,\ \sqrt3/2+\sin(\alpha-\pi/3)\big),
\quad
 Q=\big(1/2-\cos(\gamma-\pi/3),\ \sqrt3/2+\sin(\gamma-\pi/3)\big).
\]
We justify symmetry, including the possibility of a concave third side. If its curvature \(k\ne0\), its center is both
\[
       P-(\cos\alpha,\sin\alpha)/k
       \quad\text{and}\quad Q+(\cos\gamma,-\sin\gamma)/k
\]
by the two exterior turns \(\pi/3\). With \(u=(\alpha+\gamma)/2,\ w=(\alpha-\gamma)/2\), subtracting the coordinates gives
\[
 2[(1/2-1/k)\cos u+(\sqrt3/2)\sin u]\,(\cos w,\sin w)=(1,0).
\]
Hence \(w=0\). If \(k=0\), total turning gives \(\gamma=\pi-\alpha\); the straight chord then satisfies \((Q-P)\cdot(\cos\alpha,\sin\alpha)=\cos\alpha=0\), again giving \(\alpha=\gamma\).

Simplicity forces \(\alpha<2\pi/3\), since at that turn the two outer arcs meet a second time. Put \(d=\cos(\alpha-\pi/3)-1/2>0\). The curvature balance from the center formula gives \(kd=\cos\alpha\), also valid for \(k=0\). Since \(k\le1\),
\[
              \cos\alpha\le\cos(\alpha-\pi/3)-1/2 ,
\]
so \(\alpha\ge\pi/3\). The third side has signed turn \(\pi-2\alpha\). For \(\pi/3\le\alpha\le\pi/2\) it lies on or above its horizontal chord, whose height is at least \(\sqrt3/2\). For \(\pi/2<\alpha<2\pi/3\) it may bow down, but by at most \(d\tan(\pi/12)<1/2\), while its chord is at height at least \(\sqrt3/2+1/2\). The chamber thus contains the portion of the unit-radius lens between heights zero and \(\sqrt3/2\), of area
\[
 \int_0^{\sqrt3/2} \big(2\sqrt{1-v^2}-1\big)\,dv
       =\pi/3-\sqrt3/4=K^2/4 ,
\]
**and** a positive area beyond it. At \(\alpha=\pi/3\) this extra area follows from the strictly bowed third side. This contradicts (8). The low-sided estimate is proved.

## 6. From the incidence count to an alternating stack

Write \(m,n\) for the two local exceptional masses, not necessarily ordered. If there is a one-wall chamber with just one triple, §5 makes it an exact cap containing its entire label, say of area \(m\). Both neighbors have pressure zero. Remove this cap by continuing the straight third arm through its axis to the wall, splitting its area equally between its neighbors. The length drops by \(K\sqrt m\) by the cap formula. The residual exceptional amount is \(n'=n\) or \(n+m/2\), according as the other exceptional label is not or is a neighbor. By [3352, §2][C],
\[
                  e_j\ge K\sqrt m+\phi(n')\ge\phi(m)+\phi(n).          \tag{10}
\]
Equality forces \(m\le h\) and the residual one-label optimum, or the ordinary straight cut when \(n=0\). If the other exceptional label is a neighbor, equality also forces \(n\ge h\), so the residual exceptional chamber is a strip. Reinstatement puts the removed cap at a free cut/wall slot, precisely as in §1. Indeed its restored vertical seam extended to the wall in the residual drawing, hence did not enter any residual cap.

Suppose now that there is no such cap and there are \(N>0\) bounded exceptional chambers. For each such chamber let \(w_i\in\{0,1,2\}\) count its wall intervals. Put \(W_0=\sum_i w_i\). Let \(b_0\) count all wall tips and \(v_0\) all triples. We have
\[
 b_0\ge W_0+2,\qquad v_0\le 2N+2-b_0 .
\]
Indeed on each wall there is an initial ordinary interval and a final ordinary interval. For the second inequality truncate in the two collars and include the rectangle boundary in the graph. With \(d\) network components not touching that boundary, the \(N+2\) bounded faces, Euler's formula and the degree sum give \(v_0+b_0=2N+2-2d\). A smooth closed component may be marked by a degree-two vertex for this count. Every triple has at most two exceptional sectors, so §5 gives
\[
  4N-2W_0\ \le\ \sum_i q_i\ \le\ 2v_0
        \ \le\ 4N+4-2b_0\ \le\ 4N-2W_0 .                              \tag{11}
\]
All equalities hold. In particular \(d=0\), every triple has the two exceptional labels and one ordinary label, and on either wall there are no ordinary intervals except the initial \(U\) and final \(V\).

In fact each wall has a nonempty consecutive run of exceptional intervals. Otherwise a \(U,V\) tip issues a straight vertical cut which cannot terminate at a triple. Its opposite tip also separates \(U,V\), so there are no exceptional intervals there either. No other network can then touch a wall, contradicting \(d=0\). A chamber on both walls has \(q_i=0\); it lies between two vertical cuts, since a circle cannot meet opposite parallel lines orthogonally. Every bounded neighbor across either cut must likewise span both walls, and iteration gives only strips. This yields \(e_j\ge\phi(m)+\phi(n)\), with equality only for one strip per present exceptional label of area at least \(h\).

In the remaining case a one-wall chamber has \(q_i=2\), an interior one \(q_i=4\). Around any such chamber the other color across successive nonwall edges alternates between ordinary and exceptional. On the bottom wall the first exceptional chamber starts next to \(U\); after two triples the far tip is again next to an ordinary chamber, necessarily \(V\). Thus the bottom has just one exceptional interval and the same holds at the top. Its nonwall boundary consists of one side each against \(U,V\), joined by a separator against the other exceptional label.

Follow this separator to the chamber across it. If the latter does not touch the top, it is an interior four-sided chamber. The two sides immediately adjacent to the separator border \(U,V\) respectively, so its other separator again has one endpoint against each of \(U,V\). Continue. In the finite multigraph of chambers joined across exceptional separators, the two wall chambers have degree one and the visited interior chambers degree two. They form a path from bottom to top without repeats. All network edges issuing from its triples or wall tips have been accounted for. A further interface component has no remaining wall tip, impossible since \(d=0\).

Thus there is an alternating **stack** of \(N\ge2\) cells, with two outside chains against \(U,V\) joining bottom to top and \(N-1\) separators. Both exceptional pressures are strictly positive: by the same turning argument the total smooth turns in a wall cell and an interior cell are \(\pi/3\) and \(2\pi/3\), respectively. Also \(L_j>2\) because each outside chain spans height one and there is a positive-length separator.

## 7. A strictly positive stress

In a stack write \(\ell=L_j\), \(\tau=(\tau_x,\tau_y)\) for the unit interface tangent, and \(v_i,w_i(y)\) for the amount and total horizontal slice width of exceptional label \(i\) in the block. Integrals below count each interface once. In (7) take first the horizontal dilation field \((x,0)\) then \((0,\eta(y))\), smoothly tapered to zero in the pure collars. Here \(\eta\) is smooth with \(\eta(0)=\eta(1)=0\). Tangential divergence and the area derivatives give
\[
 \int\tau_x^2\,ds=\sum_i p_i v_i,\qquad
 \int \eta'(y)\tau_y^2\,ds=\int_0^1\eta'(y)\sum_i p_i w_i(y)\,dy .
\]
Thus the pushforward of \(\tau_y^2\,ds\) to the vertical axis minus \(\sum p_iw_i(y)\,dy\) is constant times Lebesgue measure, as the test derivatives are all smooth functions of mean zero. Denote this constant by \(F\). Its integral and its limiting value just above the bottom wall yield
\[
 F=\ell-2\sum_i p_i v_i=2\int \tau_y^2\,ds-\ell=2-p_i w,              \tag{12}
\]
where \(i\) is the bottom cell and \(w\) its wall width. Indeed near that wall the network consists of just two arcs meeting it perpendicularly; each projected density tends to one.

We have \(F>0\). If \(\ell<2\sqrt2\), use \(\int|\tau_y|\,ds\ge2\) from the outside chains and Cauchy–Schwarz to get \(F\ge8/\ell-\ell>0\). Otherwise (8) and positivity of both pressures imply \(2\sum p_i v_i\le K\sum_i\sqrt{v_i}\le 2K\sqrt{.692}<2\sqrt2\).

## 8. The exact stack period

Set \(R_i=1/p_i\). Center the bottom interval at the origin and ascend the left and right outer arcs. Their positive turns inward are \(\alpha,\gamma\in(0,\pi)\), since a half-circle would return to the bottom wall. At the first separator their endpoints are
\[
 P=(-w/2+R_i(1-\cos\alpha),\,R_i\sin\alpha),\quad
 Q=( w/2-R_i(1-\cos\gamma),\,R_i\sin\gamma).
\]
Put \(u=(\alpha+\gamma)/2,\ d=(\gamma-\alpha)/2\). The separator from \(P\) to \(Q\) has tangent angles \(\beta-\alpha,\gamma-\beta\) relative to the positive horizontal direction, by the triple angles. Its signed **clockwise** turn is \(2(\beta-u)\), by total turning in the bottom cell. The chord points in direction \((\cos d,\sin d)\): it has the mean tangent direction with a positive multiplier, since the turn of a simple circular arc has magnitude below \(2\pi\), including the straight limit. But
\[
 Q-P=(w-2R_i+2R_i\cos u\cos d,\,2R_i\cos u\sin d).
\]
Thus \((w-2R_i)\sin d=0\); (12) gives \(d=0\). We obtain a horizontal chord of positive length \(C\). With \(j\) now denoting the next cell's label, we have
\[
 F=2\cos u-p_i C,\qquad (p_i-p_j)C=2\sin(\beta-u).
\]
In particular \(0<u<\pi/2\). Set \(v=2\beta-u\), possibly signed for now. The cosine difference gives
\[
 F=2\cos v-p_j C,\qquad 0<F<\sqrt3 ,                                  \tag{13}
\]
since one of \(u,v\) is at least \(\beta\), and both lie in \((-\pi/2,\pi/2)\).

On cell \(j\) the new outer arcs begin with outward tilts \(v\) from the upward vertical by the triple angles. Their centers lie at the same height, with signed horizontal difference (right minus left)
\[
                   C-2R_j\cos v=-F/p_j\ne0.
\]
If the cell is interior, define final inward tilts \(\alpha',\gamma'\) by requiring that the actual positive turns of its outside arcs are \(\alpha'+v,\gamma'+v\), each less than \(2\pi\). Put \(u'=(\alpha'+\gamma')/2,\ d'=(\gamma'-\alpha')/2\). Its lower separator contributes clockwise turn \(-2(\beta-u)\) in a clockwise traversal. Since the cell's smooth clockwise turn is \(2\pi/3\), its upper separator contributes
\[
           2\pi/3+2(\beta-u)-2(u'+v)=2(\beta-u').
\]
The same chord calculation applies with the signed center difference \(-F/p_j\) in place of \(w-2R_i\). Indeed the vector of the chord is
\[
 (-F/p_j+2R_j\cos u'\cos d',\ 2R_j\cos u'\sin d')
\]
and the first tangent has angle \(\beta-\alpha'\). Thus \(\sin d'=0\), whence \(d'=0\) because \(|d'|<\pi\). For the positive new chord \(C'\),
\[
        2\cos u'-p_jC'=F,\qquad (p_j-p_i)C'=2\sin(\beta-u').
\]
The first implies \(\cos u'>0\); with \(|\beta-u'|<\pi\) this puts \(u'\) in \((-\pi/2,\pi/2)\). Both \(u'\) and \(v\) now solve
\[
       \frac{2\sin(\beta-s)}{2\cos s-F}=1-p_i/p_j
\]
in that interval with positive denominator. The domain is an interval and the derivative has numerator \(2F\cos(\beta-s)-4\cos\beta<0\) by (13). Therefore \(u'=v,\ C'=C\). The two positive outer turns \(2v\) force \(v>0\). The centers and equal endpoint tilts show that the chord midpoint has unchanged horizontal coordinate.

If the next cell is instead the last one at the top wall, its outside arcs must finish vertically upward. Their positive turns are \(v\) modulo \(2\pi\), and the total smooth turn of this wall cell gives their sum \(2\beta+2(\beta-u)=2v\). Hence \(v>0\) and both turns are \(v\). Repeating these steps throughout proves that the two angles alternate exactly, their sum being \(2\beta\), and the separators have the same horizontal chord lengths with aligned midpoints.

## 9. A longer stack cannot improve the profile

Let \(k=N-1\). Associate to each label the half-angle of its outer arcs, so that wall arcs have this angle and interior ones double it. Write \(v_+=\beta+\delta\) for the larger and \(v_-=\beta-\delta\) for the smaller. Here \(0\le\delta<\beta\). The pressure-difference equation shows that the larger angle belongs to the lower pressure, with either order if equal. Write the corresponding radii as \(R_+,R_-\). Each label occurs in exactly \(k\) half-cells counted with multiplicity: each separator has one half-cell of each label adjacent to it, cutting an interior cell at its outer arc midpoints. Equivalently an outside arc advances vertically by \(R_\pm\sin v_\pm\) per half, so
\[
 x=kC/2,\qquad y=kR_+\sin v_+,\qquad z=kR_-\sin v_-,\qquad y+z=1,\ y\ge z .
\]
These identities need only the outside arcs and chord heights. The pressure difference gives
\[
 \sin(v_-)/z-\sin(v_+)/y=\sin\delta/x,
\]
equivalent to the arctangent in §2. Summing the lengths along the two outside chains and the \(k\) separators gives
\[
                  \ell=2[xJ(\delta)+yJ(v_+)+zJ(v_-)]\le3
\]
by (9). Hence \(x<1/2\). The half-cell cuts really are unobstructed: after scaling by \(k\), a separator bows toward the larger-angle side by at most \(x\tan(\delta/2)<.14<y\). The outer arcs are graphs over height since both angles are below \(\pi/2\).

The strip between two successive half-cell cuts (using a wall at either end when applicable), dilated by \(k\), is exactly the §1 paired drawing, with either vertical order. Indeed its chord has length \(2x\), its two chord-to-wall distances are \(y,z\), and both sides are mirror images by §8. Bisecting the chord gives the two three-wall Ys of (2). All \(k\) such units are congruent up to vertical reflection with labels respected. If the local exceptional masses are now ordered \(m\le n\), each unit after dilation has masses \(km,kn\); hence
\[
                 e_j=D(km,kn)\ \ge\ T(km,kn)\ \ge\ T(m,n).              \tag{14}
\]
Equality with \(k>1\) is impossible. It would make \(T(sm,sn)\) constant on \([1,k]\). Every smooth active branch has strictly positive radial derivative unless both independent contributions are the strip entries. By §2 this forces \(m,n\ge h\) (otherwise there is strict increase on some initial subinterval). But the paired entry is active at the far endpoint, where \(kn\ge2h>.692\) contradicts §3. Thus equality requires \(k=1\).

## 10. Ends and a strict folding inequality

### Small ends are empty

At an end with \(e_j=L_j<1\), some open interval of heights has entirely ordinary horizontal sections. Indeed the integral of the number of section jumps is \(\int |\tau_y|\,ds\le L_j\), and we avoid the finitely many heights of junctions, horizontal tangencies and horizontal edges. A jump-free section has the collar color. Use \((x-x_0,\chi(y))\) in (7), with \(x_0\) the outside end, tapering only in the ordinary collar. Set \(\chi=y\) below this empty interval and \(\chi=y-1\) above it, joining smoothly inside. On all exceptional pieces the divergence is two, and on the whole network the tangential divergence is one. Consequently for ordered local masses \(0\le m\le n\),
\[
                   e_j=2\sum_i p_i v_i\le K(\sqrt m+\sqrt n) .
\]
Here \(v_i\) is the local mass of label \(i\), and we used (8) for its total mass. If \(m=0<n\), [3352, §2][C] gives \(e_j\ge\min(1,\sqrt{\pi n})\), impossible. If \(m>0\), extend the pure collar to give the ordinary label larger area than \(n+2\). By [3079, §1 and (6)][Y], the strip/cap baseline and the three-wall \(H(n,m)\) exceed one, and every corner score exceeds \(K(\sqrt m+\sqrt n)\). This also is impossible. Thus \(e_j<1\) forces an empty end with \(e_j=0\).

### Consequence for a heavy block

Suppose a block with \(e_j>1\) contains both exceptional labels. Every other block has excess below one by (9). The other ends are empty. An interior with excess below one cannot contain a stack or a strip configuration by §6. The only remaining occupied possibility has a cap containing its entire label, impossible when both labels occur in the heavy block. Thus all mass is in that block. Empty interior blocks achieve exactly one cut by [3359, §3][P] and the local optimality in [3359, §2][P]; the equality drawing is a single vertical cut by [3352, §2][C].

### Folding a three-wall Y

We show that if the chart \(H=H(n,m)\) exists at \(0<m\le n\) and \(H\le P(m,n)\), a paired competitor at an ordinary interior cut has excess **strictly below** \(H\). This argument uses the full end chart \(0<x<1\). Take the Y with both exceptional pieces at the left end, compress its entire horizontal coordinate by a factor two, then reflect across the left end, with a different ordinary color on the reflected side. Matching exceptional traces cost nothing at the reflection line. The exceptional areas are restored. Each outside arm now gives two arms and the stem doubles as well. The transformed arcs need not be circular.

To compare the new length with \(1+H\), allocate the extra one according to the vertical spans \(d=y,z\) of the two outside arms. For an outside arm of angle \(v=v_+,v_-\), measure the tilt \(s\) from the vertical at its wall tip. The saving from its original length plus \(d\), less the two transformed lengths, equals
\[
 \frac{d}{\sin v}\int_0^v (1+\cos s-\sqrt{1+3\cos^2s})\,ds
 \ \ge\ d\left[\frac12-\frac{J(v)+\cos v}{4}\right]
 \ \ge\ .066\,d v^2 .                                                   \tag{15}
\]
Rationalization gives the integrand bound \(\cos s(1-\cos s)/2\). For the last inequality the bracket has derivative \(\sin v(1-M'(v))/4\); dividing this derivative by \(v\) gives a positive decreasing function on \(0<v\le\pi/3\). Thus the bracket divided by \(v^2\) is decreasing by integration, and its endpoint value exceeds \(.066\).

The stem, measured from the horizontal at its wall tip, has length increase
\[
 \frac{x}{\sin\delta}\int_0^\delta
      (\sqrt{1+3\sin^2 s}-1)\,ds
 \ \le\ \frac{x}{\sin\delta}\frac{\delta^3}2
 \ \le\ .524 x\delta^2 ,
\]
with value zero at \(\delta=0\). Use \(J(\delta)\le J(\beta)=\pi/3\). Since \(t\ge\sqrt3\,\delta\), the net saving is bounded below by
\[
           .066(.523)^2-
           [.524x-.066(1+2(.523)(1.732))]\delta^2 .                    \tag{16}
\]
This is positive if \(x\le.47\) by \(\delta<.524\).

For the rest, take each row of the following rational table:
\[
 \begin{array}{c|c|c}
 l&u&t_0\\\hline
 .47&.60&.70\\
 .60&.75&.62\\
 .75&.90&.50\\
 .90&1&.40
 \end{array}
\]
For \(l\le x\le u\) we claim \(t<t_0\). Put \(z_0=(1-t_0)/2\) and \(d_0'=t_0/(1.732+(1-t_0^2)/(2u))\). If \(t\ge t_0\), use that \(B\) decreases at fixed \(x\) as \(t\) increases, then evaluate at \(t_0\), where \(\delta\le d_0'\). By (2),
\[
 \frac{m}{x^2}\le\frac{z_0}{l}+.182\left(\frac{z_0}{l}\right)^2+.38d_0'
                   <.407(1+.047/u)^2 .
\]
But \(x+\pi/3\le H\le1+K\sqrt m\) contradicts this. Thus \(\delta\le d_0'\), and (16) stays positive at the worst bounds \(x=u,\ \delta=d_0'\) in each row. This proves the folding comparison entirely by strict inequalities.

### Consequence for every end

If an end contains both labels and \(H(n,m)\le P(m,n)\), [3079, §1 and (6)][Y] gives \(e_j\ge H(n,m)>1\), as the other scores are at least \(P(m,n)\). All exceptional mass is then in this block. Leave that end empty and use the folded drawing in place of a single ordinary cut (one exists since \(r\ge2\)). The strict saving contradicts minimality via [3359][P]. Hence an end with both labels always satisfies
\[
                     e_j\ge P(m,n).
\]
Equality can use only the [3079][Y] baseline \(\min(2,1+K\sqrt m)\): both labels are strips of eligible areas or there is a cap of area \(m\le h\) on the cut between an exceptional strip of area \(n\ge h\) and the ordinary label. The ordinary collar places that strip at the outside end. With just one label, [3352, §2][C] gives the same bound and only a strip of eligible area in equality.

## 11. Conclusion and undoing the cuts

If any stack occurs, §10 confines all exceptional mass to it. Then (14) proves the lower bound, and equality requires the paired drawing of §1. Otherwise (10), the strip alternative of §6, the empty-block cases, and §10 give
\[
             \sum_j e_j\ge \sum_j[\phi(a_j)+\phi(b_j')]
                          \ge P(a,b)\ge T(a,b).
\]
The middle inequality is strict if either label splits across blocks: a capped term plus any positive term exceeds one, while below capping the square-root function is strictly subadditive in the sense \(\sqrt{s+t}<\sqrt s+\sqrt t\) for \(s,t>0\). Thus equality allows exactly the independent drawings already described. This proves that the global infimum in (6) is zero, and the same argument applies to each minimizer for each positive pair.

Finally, coarsening at the original pure cuts lost no length. On each connected open ordinary carrier after coarsening, the original ordinary indicators therefore have zero relative variation and are constant almost everywhere. The collar identifies the original label. Removing the padding and joining across the pure cuts restores exactly the original strip order, with the widths fixed by the mass balances in §1. In the paired case the two ordinary neighbors each lose half of the combined exceptional area by reflection. This proves (1) and every equality case.

## Reproduction and scope

Run `node verify.js` for the rational arithmetic guards, including the chart witness (5) and the end-folding table. The proof of the geometric and variational assertions is analytic. Prior inputs supply two- and three-label profiles, the ordinary-area saturation and cut reduction, planar regularity, and the short-chain smaller-chamber pressure estimate. This theorem uses two arbitrary exceptions and at least two large ordinary labels. It does not address three exceptions, improve the sufficient ordinary-area threshold, or assert external review, formal verification or priority.

[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[P]: https://github.com/blakestone-x/math/blob/267cc2873fadae9c7ca17f0ab6aa72467a9057fd/Square-Partitions/rectangle-annexed-block-profiles-3359/theorem.md
[T]: https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md
