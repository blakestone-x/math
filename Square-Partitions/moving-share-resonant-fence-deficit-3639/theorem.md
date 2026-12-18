# Varying-share resonant fence branches lose to the disk

December 18, 2026. This comparison neither constructs nor excludes a nonlinear branch.

**Theorem.** Consider a regular full family of compatible orthogonal minor circular fences as in [3605](../nonlinear-fence-endpoint-moments-3605/theorem.md), with each wall scaled so that the common fence length is 2. Suppose the pressure in chord direction $\phi$ satisfies
$
k_\epsilon(\phi)=a+\epsilon\cos(m\phi)+\epsilon^2 v(\phi)+o(\epsilon^2)
$
in $C^2$, where $0<a<\pi/2$, $m\ge2$, and $v$ is any fixed $C^2$ function. Let $T_\epsilon$ be wall area, $S_\epsilon$ the common smaller cap share and $T_{\rm disk}(S)$ the area of the disk whose minimum cut for share $S$ has length 2. Put $x=\cot a$, $r=m^{-2}$, $R=\tan(a)/a$, $U=R'/R$, and $y=Ux$. Then
$
T_\epsilon-T_{\rm disk}(S_\epsilon)
=\pi R^2\,\frac{U(1-r-y)}{2a(1-r)}\,\epsilon^2+o(\epsilon^2),
\qquad 1-r-y>0.
$
Thus for all sufficiently small nonzero amplitudes the wall's minimum fence is strictly shorter than that of the equal-area disk at the wall's own moving share. It is not necessary that the exhibited arcs minimize. The same conclusion applies when this normalized pressure expansion holds with $\epsilon=u^j$, $j\ge1$, and a remainder $o(u^{2j})$. In particular it applies to jointly analytic compatible pressure charts with a finite first nonconstant jet, by the moment normalization in [3631](../analytic-wall-fixed-share-rigidity-3631/theorem.md). This last assertion is conditional on having such a pressure chart, and does not presume that an arbitrary wall family admits one.

**Proof.** By [3605](../nonlinear-fence-endpoint-moments-3605/theorem.md) the first-order $m$-moment gives the resonance $\tan(m\delta)=m\tan\delta$, with $\delta=\pi/2-a$ and nonzero $\cos(m\delta)$. Its explicit brackets rule out $m=2,3$. Properness of the exhibited arcs near the circle and constancy of cap area follow as in [3624]. The circular forward cap has smaller share strictly between 0 and 1/2, which persists by continuity. For disks, Wang–Wang Proposition 4 identifies a minimizing relative-perimeter cut as connected and an orthogonal circular arc or line segment. If interior circles are considered separately, they cost strictly more than the disk cap: along the cap family Proposition 6 gives $dI/dA=k$ for cap length $I$ and cap area $A$, hence $d(I^2)/dA=2Ik=4a<2\pi$ and $I^2<2\pi A$, whereas an interior circle costs $\sqrt{4\pi A}$. Straight cuts cannot satisfy the smaller share here because a straight orthogonal chord of a disk is a diameter. With $F=a-\sin a\cos a$, the disk share is $S_d(a)=(\delta-\sin a\cos a+x^2 F)/\pi$, strictly decreasing from 1/2 to 0, and $T_{\rm disk}(S_d(a))=\pi R^2$.

Use primes for derivatives in $a$, $F_0=2\sin^2(a)/F-2/a$ and $\mu=\langle v\rangle$. The area and cap share computations of [3624] apply with $\mu$ replacing $c_2$. Indeed the second-order mean curvature radius is $R'\mu+R''/4$ by the exact pushforward of arclength; every contribution linear in the second-order wall or midpoint jet occurs under a fixed-window average and uses only its mean. Contributions from moving endpoints against linear wall data depend only on the first harmonic, and the second-order endpoint displacement acting on constant wall data uses only the mean. In particular the values forced by the moment system for the mean and second harmonic are not used. The coefficients are
$
\frac{T_2}{\pi R^2}
=2U\mu+\frac{R''}{2R}-\frac{U^2(r+x^2)}{2(1-r)},\qquad
\frac{S_2}{S_d'}
=\mu+U+\frac{S_d''}{4S_d'}-\frac{U^2x}{4(1-r)}.
$
The former uses $\mathcal A^2=(1+m^2x^2)(R')^2$ and the latter uses $S_d'=-2x(1+x^2)F/\pi$. The linear coefficients vanish. Differentiating $T_{\rm disk}(S_d(a))=\pi R^2$, the desired second coefficient divided by $\pi R^2 U$ is $T_2/(\pi R^2 U)-2S_2/S_d'$. Use
$
 R''/R'=F_0+2/x,\qquad
 S_d''/S_d'=-1/x-3x+2\sin^2(a)/F,\qquad U=x+1/x-1/a.
$
The expression becomes
$
-2U+\tfrac32(x+1/x)-1/a+
\frac{U(Ux-r-x^2)}{2(1-r)}
=\frac{1-r-Ux}{2a(1-r)},
$
where the last equality follows from $Ux-x^2=1-x/a$.

Here $U>0$ since $F>0$. Also $1-y=x(1/a-x)\ge ax/3$: the function $\sin a-a\cos a-(a^2/3)\sin a$ vanishes at zero and has positive derivative $(a/3)(\sin a-a\cos a)$. If $a\le\pi/4$, then $a\cot a$ decreases, so $ax/3\ge\pi/12>1/m^2$. If $a>\pi/4$, then $x=\tan\delta\ge\delta>\pi/m$. The strict bound follows because $\tan(m\delta)>m\tan\delta$ by strict convexity for $0<\delta<\pi/(2m)$, the pole is not a root, and the left-hand side is nonpositive for $\pi/(2m)<\delta\le\pi/m$. Therefore $ax/3>\pi^2/(12m)>1/m^2$ for $m\ge4$. The equal-area disk has minimum fence $2\sqrt{T_\epsilon/T_{\rm disk}(S_\epsilon)}>2$, whereas the exhibited wall arcs give an upper bound of 2. For the analytic implication, [3631](../analytic-wall-fixed-share-rigidity-3631/theorem.md) extracts the $C^2$ normalized jet, with amplitude $u^j$, from the compatible pressure chart before using fixed share; the fixed-share contradiction in that paper is not used.

**Scope and prior work.** No claim of existence, no isolated-wall or fixed-neighborhood estimate over arbitrary walls, and no global conjecture resolution. Wang–Wang Theorem 14 gives a broader perturbative disk comparison at a *fixed* area share. The calculation here gives the explicit positive quadratic loss for actual compatible arcs at their *moving* share. The half-share global theorem of Esposito–Ferone–Kawohl–Nitsch–Trombetti is distinct (https://arxiv.org/abs/1011.6248).

[3605](../nonlinear-fence-endpoint-moments-3605/theorem.md): https://github.com/blakestone-x/math/blob/cbfef299567b57855255b6bc249b4e6d8dbe4ebf/Square-Partitions/nonlinear-fence-endpoint-moments-3605/theorem.md
[3624]: https://github.com/blakestone-x/math/blob/8041a0c3c0dab7bce000379412cf49369395a134/Square-Partitions/fence-fixed-share-resonance-obstruction-3624/theorem.md
[3631](../analytic-wall-fixed-share-rigidity-3631/theorem.md): https://github.com/blakestone-x/math/blob/99c97120e1c71a06fdeb768d0c30fd94cd7e1f9a/Square-Partitions/analytic-wall-fixed-share-rigidity-3631/theorem.md
[Wang–Wang]: https://arxiv.org/pdf/2104.04954
