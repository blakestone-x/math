# Doubly reflected signed Cox rigidity through every zero mask (2622)

**Proposition.** Take the entire closed signed unit-square Cox class in the Setting and Conventions of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md). In particular the ten signed Green areas are \(1/10\), the signed face turn defects \(b_i\) are \(0,0,\pi/3,-\pi/6\) for types \(I,J,H,K\), each oriented interface turn is \(\ell_e(p_{\rm left}-p_{\rm right})\), and all virtual triple and wall-normal tangent phases apply at zero lengths. Impose the two geometric coordinate reflections acting on the named vertex and face signs. Then the only realization is the exact 2544 competitor. In particular all nineteen lengths are positive. There is no perimeter-budget assumption, no ordering of the interior coordinates, and no embeddedness assumption on the signed input. This is a stronger closure statement than [2555's uniqueness of doubly reflected embedded regular disk nets](https://github.com/blakestone-x/math/blob/edae7d9e289912915a7c6e500e6ee6bc03cf9c59/Square-Partitions/ten-square-turning-and-reflection-rigidity-2555/README.md), but is strictly limited to this labeled reflection incidence and its stated face turn/area equations. It does not assert that any unrestricted partition or optimizer satisfies these conditions.

Use the square \([-1/2,1/2]^2\), write \(A=A_+=(a,0)\), \(B=B_{++}\), \(D=D_{++}\), \(S=S_{++}\), \(T=T_{++}\). The opposite \(A_-=(-a,0)\) is not yet assumed to be to the left. Splitting the reflected top \(DD\) into halves at its symmetric midpoint \(M\) gives the right-half path \(DM\) of length \(g\); if that edge is constant, take \(M=D\), \(g=0\). The remaining quadrant paths \(AB,BD,BS,DT\) have lengths \(R,C,r,b\). In a signed reflection each nonzero arc is reflected with its directed parametrization or the reverse according to the named incidence, and zero arcs retain the virtual phases. No sign of \(M_y\) or of any individual chord is assumed for the signed data.

## 1. The reflected pressure quotient also works at zeros

The positive-length dual support is connected by 2587's signed wall-chain argument: an empty positive cut of a nonempty proper label subset would leave just the oriented CCW wall subchain; its signed area is either 0 or 1, not the sum of the prescribed areas of that subset. Explicitly a closed subchain of the square wall occurring once has constant coefficient along the cyclic subdivision into nonzero intervals, so only the two possibilities occur. The same proof is valid with repeated wall tips and overlaps of unrelated edges, since only the two opposite occurrences of any named interface cancel.

The face equations are the weighted Laplacian system \(b_i=\sum_j \ell_{ij}(p_i-p_j)\) with nonnegative total interface lengths \(\ell_{ij}\). On connected positive support its pressure solution is unique up to a constant, since the kernel's quadratic form is \(\sum_{i<j}\ell_{ij}(p_i-p_j)^2\). Both reflections preserve lengths, the face types and \(b_i\), so in a fixed mean-zero gauge each reflection preserves \(p\). The four pressures can thus be written \(p_I,p_J,p_H,p_K\), and a common offset is immaterial.

For completeness, a maximal pressure cannot occur on \(K\), whose defect is negative. If a harmonic label \(I\) or \(J\) is maximal, every neighbor across a positive edge has the same pressure. Following a positive path to an \(H\) or \(K\) thus gives a maximal \(H\), since \(K\) is impossible. If the original maximal label already has type \(H\), no path is needed. Likewise \(p_K\) is the minimum since a minimal \(H\) would contradict its positive defect. Thus \(p_H\ge p_I\ge p_K\). All neighbors of \(J\) have type \(I\) or \(K\), with at least one positive incident edge, so its harmonicity gives \(p_I\ge p_J\ge p_K\), allowing equality throughout these deductions where appropriate.

Write \(u,v,t\) for the real signed turns of \(AB,BD,DT\), \(w=u+v\), \(\gamma\) for the \(BS\) turn, and \(\delta\) for that of \(DM\). Because \(AA\) separates equal interior pressures, it is straight or constant. Sum turns on the \(I,J,H\) walks, reflecting and reversing the other halves, exactly as in the face identities of 2555:
\[
 2(u+v+\delta)=0,\qquad -2(u+\gamma)=0,\qquad
 2(-\delta+t)=\pi/3 .
\]
Zero arcs contribute zero and introduce no division. Hence \(\delta=-w,\gamma=-u,w+t=\pi/6\). The pressure order gives nonnegative \(u=R(p_I-p_J),\ v=C(p_I-p_K),\ t=b(p_H-p_K)\), so
\[
             0\le u,v,w,t\le\pi/6,\qquad \delta=-w,\quad\gamma=-u .
\tag{1}
\]

## 2. Recovering the needed placements and angle phases

Let \(\theta\) be the virtual initial bearing of \(AB\). At \(B\) the oriented labeled \(120^\circ\) sectors give start bearings \(\theta+u+\pi/3\) for \(BD\) and \(\theta+u-\pi/3\) for \(BS\), modulo \(2\pi\). Together with the reverse \(BA\) bearing \(\theta+u+\pi\), these are three distinct rays separated by \(2\pi/3\), also for a collapsed branch. The \(BS\) arrival is the right wall's outward normal, bearing 0, and its turn is \(-u\). Thus \(\theta=\pi/3\) modulo \(2\pi\). At \(A\) the other \(AB\) bearing is the reflected \(-\pi/3\), so the virtual \(AA\) direction from \(A_+\) to \(A_-\) must be \(\pi\). If \(AA\) is positive, its straight displacement shows \(a>0\); otherwise reflection and coincident endpoints give \(a=0\). In either case \(\ell_{AA}=2a\).

At \(D\) the same prescribed cyclic sectors give start angles \(\pi+w\) and \(\pi/3+w\) for oriented \(DD\) (leftward) and \(DT\). Along a positive \(DD\) the tangent ranges between \(\pi-w\) and \(\pi+w\), so its horizontal coordinate is strictly decreasing. Reflection exchanges its endpoints; hence \(D_x>0\), the midpoint is the unique crossing of \(x=0\), and each half has turn \(-w\). If \(DD\) is constant, then \(D_x=0\) and (1) implies \(w=0\); all displacement identities below still hold. Equivalently \(D_x=g\,\operatorname{sinc}(w)\) follows for either case. By the \(AB\) bearing and (1), its north/east displacements are nonnegative; by the \(BD\) bearing and (1), its west/north displacements are nonnegative. Put
\[
 h=1/2-B_x,\quad k=1/2-D_y,\quad Y=B_y,\quad U=D_x,\quad
 d=B_x-D_x,\quad e=D_y-B_y .
\]
All six lie in \([0,1/2]\): positions are in the square, with \(B_x\ge a\ge0,\ D_x\ge0,\ D_y\ge B_y\ge0\), and the indicated displacement signs. The \(\operatorname{sinc}\) chord formula applies at zero length and turn by continuity. With \(H=\operatorname{sinc}\), write
\[
 \theta_0=\pi/3+u/2,\quad \phi=\pi/3-(u+w)/2,\quad
 r_y=H(u/2)\sin\theta_0,\quad r_x=H(u/2)\cos\theta_0.
\]
The exact equations (no denominators involving possibly zero lengths) are
\[
 Y=Rr_y,\quad B_x-a=Rr_x,\quad
 d=C H(v/2)\cos\phi,\quad e=C H(v/2)\sin\phi,\quad
 h=rH(u),\quad U=gH(w),\quad k=bH(t).
\tag{2}
\]
For \(h,k\) this uses the wall normal projection of the arcs; for \(U\) it uses the \(DM\) half chord. Since \(BS,DT\) also have nonnegative displacements toward their respective positive wall-coordinate halves, the right-wall midpoint \(E=(1/2,0)\) and top-wall midpoint \(N=(0,1/2)\) lie between their corresponding reflected tips in weak order.

## 3. The exact closed-box contractor applies even at zero lengths

Let \(s=p_I-p_K\ge0\), **not** a quotient of possibly zero lengths. In addition to \(sC=v\), the identities
\[
 u=R(p_I-p_J)=r(p_J-p_K),\quad
 w=g(p_H-p_I),\quad t=b(p_H-p_K)
\]
hold by turns, so multiplication and (2) give
\[
 sYh=u(r_yh+H(u)Y),\qquad skU+wH(w)k=tH(t)U.
\tag{3}
\]
These require neither \(Rr>0\) nor \(Cg>0\).

The formal \(I,J,H\) half-face closures along their respective axes each have signed area \(1/20\). For \(I_+\) split \(AA\) at \(O=(0,0)\) and \(DD\) at \(M\), and add the closure \(M\to O\) on the vertical axis. Adding its reflected reverse cancels that closure as a chain and restores exactly the original oriented face. For \(J_+\), close through \(E\) on the horizontal axis, and for \(H_+\) close through \(N\) on the vertical axis. Again these artificial axis segments cancel under reflection and reversal. Green's integral is additive and reflection plus reversal preserves sign. No geometric cut of a face set is used, and the argument still holds if \(M\) happens not to lie on the positive vertical half-axis, or if a chain crosses another chain. The full corner cycle has area \(1/10\) by hypothesis.

In (2)–(3) every line/arc displacement and every signed Green term of these formal loops is identical to that in the public 2555 reduction. To make the applicability explicit, its normalized functions \(J(x)=(x-\sin x\cos x)/(2x^2),\ F(x)=J(x)/H(x)^2\), extended at zero, and \(G=(r_x/r_y-J(u/2)/r_y^2)/2\), give the same three area identities
\[
\begin{aligned}
 1/20&=Yh+GY^2+F(u)h^2,\\
 1/20&=Uk+F(w)U^2+F(t)k^2,\\
 hk+he+kd+de/2&=1/10+F(u)h^2+F(t)k^2+C^2J(v/2)/2 .
\end{aligned}
\]
These are shoelace determinants plus directed circular segment areas on exactly the displayed cycles, so positivity of the arc lengths is not part of their derivation. The segment term \(Q(\ell,\tau)=\ell^2J(\tau/2)/2\) and all the functions in these formulas have continuous values at zero. There are no divisions by the lengths of any individual arms.

The initial 2555 contractor's other requirements also hold. \(C<1\) because its chord has length at most \(\sqrt{1/2}\) and \(H(v/2)>.98\); the case \(C=0\) is immediate. The top area identity and the public bound \(F(w),F(t)<.182\) prove \(k>.008\): otherwise its right side is at most \((1/2)\cdot .008+.182[(1/2)^2+.008^2]<1/20\). Then \(b=k/H(t)>0\), and \(s\le p_H-p_K=t/b=t H(t)/k<.524/.008<66\). All turns lie in the outward rounded closed range of that contractor by (1). The box includes zero endpoints of all the appropriate variables. The remaining linear equations \(h+d+U=1/2\) and \(k+e+Y=1/2\) are immediate from the coordinates.

The [public 2555 outward cover](https://github.com/blakestone-x/math/blob/edae7d9e289912915a7c6e500e6ee6bc03cf9c59/Square-Partitions/ten-square-turning-and-reflection-rigidity-2555/cover.py) therefore returns the same radius-\(.005\) nine-parameter enclosure when \(R=Y/r_y\), \(a=1/2-h-Rr_x\), \(g=U/H(w)\), \(r=h/H(u)\), \(b=k/H(t)\) are recovered, keeping \(C,u,v,t\). The denominators in these recovery formulas stay strictly positive on all of (1); none is an unknown length. Every center component in the public 2544 certificate exceeds \(.005\), so all recovered \(a,R,C,g,r,b\) are now positive. Thus none of the named interfaces was collapsed. In particular any subsequent substitution of the two ratio-form pressure equations is now legitimate.

All necessary actual nine-equation root conditions hold (three exact endpoint conditions, three signed \(I,J,H\) half-areas, exact turn relation and two pressure equations); they are the conditions defining the fixed point in [2544](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md). The same certified contraction in 2555 gives at most one zero in the radius-\(.005\) box, and 2544 gives an exact embedded realizer there. Each recovered arc is determined by its starting point, virtual bearing, length and signed turn, so equality of the nine parameters identifies the whole reflected realization. All additional coordinate orders and embeddedness are consequences at that unique solution. This completes the stated signed closure result.

**Scope and dependencies.** Signed label-area and turn identities are hypotheses of 2587, not deduced for arbitrary self-crossing networks. The only prerequisites are publicly pinned 2587, 2555 and 2544. The genuinely new step beyond 2555 is avoiding every positivity division and removing open-quadrant/embeddedness assumptions by exact phase reconstruction, so that zero masks on the reflection-fixed part of the closed system are ruled out without any length budget. Nothing here excludes asymmetric zero masks or proves any global optimum.

## Reproduction

Run \(\texttt{python3 -IB diagnostics.py}\) from this packet and compare \(\texttt{replay.txt}\). The independent exact diagnostic checks the reflection action, turn rows, and all exact triple and wall-arrival phases, the half-face chain equalities after all symbolic subdivisions, both polynomial pressure relations without division, and the rational initial bounds and positive contraction-center margins.

The numerical enclosure itself is reused unmodified from the pinned public 2555 directory. Exact SHA-256 pins:
- \(\texttt{cover.py}\): \(\texttt{43b3b79568d79d03d642a00da970fe0588d35d42c997e59020032a203c4ee1c6}\).
- \(\texttt{root2544.py}\): \(\texttt{5f198e176a949a0ba9e4359a5c519a042c87d7b5c987d49baef796291038ddf6}\).
- \(\texttt{cover.txt}\): \(\texttt{c017ece41b110e2601adc67f20c1e14cf8f6353ba6a64b46b2bcad9965938931}\).

The exact public replay is \(\texttt{env -u PYTHONPATH python3 -B cover.py | diff -u cover.txt -}\) from that dependency directory. It covers 587 boxes, retaining 15 small leaves, and certifies Lipschitz norm \(<.685\) in the positive radius-\(.005\) uniqueness box. This packet supplies the zero-safe mathematical reduction to that same cover, not a rerun under the old strictly-embedded hypotheses.
