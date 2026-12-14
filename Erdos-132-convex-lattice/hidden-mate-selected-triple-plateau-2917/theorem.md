# Hidden original fan mates in a selected triple, and an eight-vertex selector plateau (2917)

Take finitely many distinct planar points whose two largest distinct distances are normalized to \(D>1\) and \(1\). The original diameter graph has a pair as an edge exactly when it realizes \(D\). A retained diameter path omits only true leaves that are strictly intermediate original mates in an original diameter fan. A selected pivot has an original diameter-isolate unit from both actual extreme original diameter mates; the displacement is its distance to that pivot. No point is removed from any length set or multiplicity.

**Theorem A (hidden mate in a selected triple).** Suppose the original diameter graph is a forest, \(16/15<D<1143/1000\), and the actual original minimum is \(q<81/500\). If three consecutive retained pivots have actual selected seams of common displacement \(q\) and at least one of their fans contains a strictly intermediate original true-leaf mate, then there are at least eleven distinct actual distances. No component count, cut, number of pins or population assumption is imposed here.

**Theorem B (five selectors and two real closing marks).** Suppose there is one original diameter tree apart from isolates, its retained path has eight vertices, and there are at most ten actual distances. If five of the six internal retained pivots are selected with common displacement \(q\ge1/13\), then the two real active closing legs \(P_0P_6,P_1P_7\) cannot both be unit. There is no minimum-band or omitted-leaf assumption in this statement.

**Scoped application.** Consider a hypothetical failure of two rare distances on 21 distinct points, with one original diameter tree retaining eight vertices, no unit pair of original isolates, \(u\) suppressed original leaves, and \(i\) original isolates without a unit partner. A distance is rare if it occurs on at most 21 original pairs. Assume \(u+i\ge3\) and \(m>w/\sqrt2\), where \(m\) is the actual minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). If the common selected mate span is strictly on the wide side \(\ell^2>D(D-1)\), then no three consecutive retained pivots are actually selected. At equality only Theorem B is asserted; the remaining masks and neither the unrestricted order-21 nor the full Erdős–Pach conjecture are closed here.

The strictly intermediate original mate is indeed a true leaf in the original forest: any second diameter from that point would need to cross both extreme spokes with its other endpoint, which in the strictly convex active cyclic order requires two disjoint open arcs (sharing an extreme endpoint would create a diameter cycle). This is the local argument of [2803, §2][2803]. The next sections prove the two statements and their restricted composition.

## Proof of Theorem A: actual frame and baseline labels

For the pivot U with hidden mate X, choose one adjacent selected pivot \(V\) in the actual three-run, write the opposing extreme mate of U as \(A\), and let \(W\) be the other actual extreme mate of V. The four original retained sites occur as \(A,U,V,W\) in the common direction. Set
\[
 U=0,\quad A=D e^{-\mathrm i a},\quad V=D e^{\mathrm i a},\quad
 W=D(e^{\mathrm i a}-e^{3\mathrm i a}),\quad X=D e^{\mathrm i t},
 \qquad 0<a<\pi/6,\quad |t|<a .
\]
Here the middle site U need not be the middle of the selected triple. Both terminal roles simply choose the direction toward the neighboring selected pivot. Put
\[
 l=2\sin a,\quad \ell=Dl,\quad x=l^2,\quad c=\cos a,\quad r=q/D,\quad
 \lambda=(1-q^2)/D^2=1-2rc .
\]
The actual near selected isolate of U is \(Y=q\); the actual selected isolate of V is \(Y_V=q+\lambda V\), by [2816]. The common displacement, actual unit mate equations and the signed common-turn frame are the only selected-seam normal form used. Let \(L_3=D(1-x)\), \(M_3=\sqrt{q^2+\lambda L_3^2}\), \(I_1=\lambda D\); all are actual in the selected triple. The lag-four bound in [2824 §1] gives \(x<(3-\sqrt5)/2<2/5\). In particular,
\[
 l<19/30,\quad c>47/50,\quad \cos3a=c(1-x)>14/25,\quad
 \lambda>37/50,\quad r<19/125<1/6 .
\]
The lambda bound is direct from the displayed input caps on D and q. The actual seam span \(\ell<1\) gives \(q<w<2(D-1)/\sqrt3\) from the near-junction formula, where \(w^2+\sqrt3w=D^2-1\); the second inequality follows by substituting \(2(D-1)/\sqrt3\) in this increasing polynomial. Since \(L_3\le1\) by the original induced path, \(\ell^2\ge D(D-1)\), hence
\[
 \frac{q^2}{\ell^2}<\frac{4(D-1)}{3D}<1/5,\qquad
 r/l < (7/6)l.
\]

Let \(s_A=|XA|\), \(s_V=|XV|\). Writing \(W= -2\mathrm iD \sin a\,e^{2\mathrm i a}\) gives the exact two comparisons
\[
 |XW|^2-L_3^2=2\ell s_A\cos((5a-t)/2),\qquad
 1-|XY|^2=r s_A s_V .
\]
For the first use the difference of \(\sin3a,\sin(2a-t)\); for the second expand the two unit equations at \(A,V\), or use \(2Dq(\cos t-c)=r s_A s_V\). Since X is an actual intermediate **true leaf**, \(XW\le1\). The first right-hand side is positive, so \(L_3<1\). Moreover \(2\ell\cos((5a-t)/2)>r s_V\), as \(\cos((5a-t)/2)>\cos3a>14/25,\ s_V<\ell,\ r<1/6\). Therefore the actual hidden-to-selected chord \(C_X=|XY|\) satisfies
\[
       L_3<C_X<1,\qquad C_X^2>17/18>(15/16)^2>1/D^2 .
\]
The lower bound here follows from \(D<7/6,q<1/6,c>\sqrt3/2>6/7\), and \(C_X^2=1-2Dq(\cos t-c)\).

From the strict lag-three row of [2824 §3], the eight actual core labels in strict order are
\[
 q,\ \lambda\ell,\ \sqrt{q^2+\lambda\ell^2},\ \ell,\ M_3,\ L_3,\ 1,\ D .
\]
So \(C_X\) is a fresh high label, also strictly above \(I_1<1/D\). Now \(I_1>\ell\) from \(\lambda>37/50\) and \(l<\sqrt{2/5}\). It is also strictly above \(M_3\): \(s_A\ge q\) and the first comparison give \(L_3^2<1-2\ell q\cos3a\), and
\[
 \frac{2\ell\cos3a}{q}
 >2(11/5)(14/25) =308/125
 >87/37>1+1/\lambda .
\]
Use \(I_1^2-M_3^2=\lambda(1-q^2-L_3^2)-q^2\). Thus the sole possible collision of \(I_1\) with the eight core labels is \(I_1=L_3\).

### A fresh low label using a real selected neighbor

Put \(s=\min(s_A,s_V)\), \(v=\max(s_A,s_V)\); \(q\le s\le v<\ell\), and \(s\le2D\sin(a/2)<\lambda\ell\) by \(\cos(a/2)>\sqrt3/2\). The actual mixed chord \(z=|X Y_V|\) satisfies
\[
       z^2=q^2+\lambda s_V^2-rsv .
\]
Indeed expand \(X-(q+\lambda V)\) and cancel using \(D(1-\lambda)=2qc\).

* If \(t\ge0\), near side is the selected side (either at \(t=0\)). If \(s>q\), use s. If \(s=q\), then \(z^2-q^2=q^2(\lambda-v/D)>0\) and \(z^2<2q^2<(2/5)\ell^2<\lambda^2\ell^2\). Thus a fresh low always exists.
* If \(t<0\), V is the far side and always \(z>q\), because \(\lambda v-rs\ge(\lambda-r)v>0\). In fact \(z<\lambda\ell\) throughout this half of the fan. For this, let \(v_*=l\sqrt{1-r^2/4}-rc\), the scaled longest possible far chord when the near chord is \(q\) instead of a possibly larger s. Monotonicity of chord along the short arc gives \(v_*\ge v/D\ge r\), and \(v_*<l-rc\). The increasing function \(\lambda v'^2+r^2(1-v')\) for \(v'\ge r\) bounds \(z^2/D^2\) at \(v'=v_*\). Hence
\[
 \frac zD \le \sqrt\lambda\,v_*+\frac{r^2}{2\sqrt\lambda\,v_*},
 \qquad
 \lambda l-\sqrt\lambda\,v_*>
 \sqrt\lambda\,r c\left(1-\frac{2l}{1+\sqrt\lambda}\right).
\]
Here the first inequality uses the square-root tangent bound and \(0<v_*<1\), and the second uses \(\lambda=1-2rc\). It suffices that \(r/v_*<2\lambda c(1-2l/(1+\sqrt\lambda))\). Write \(v_*/l>99/100-r/l\), because \(r<1/6\). Use the following rational upper endpoints B for l and A for \(r/l\):
\[
 (B,A)=(2/5,211/500),\ (1/2,19/50),\
        (3/5,38/125),\ (19/30,19/75).
\]
The first bound for A follows from \(r/l<\min((7/6)l,(19/125)/l)\) and \((7/6)(19/125)<(211/500)^2\); the others use \(r<19/125\) and the preceding nonoverlapping lower endpoint for l. In each row,
\[
 \frac{A}{99/100-A} <
       2(37/50)(47/50)\left(1-\frac{2B}{1+43/50}\right),
 \qquad \sqrt\lambda>43/50 .
\]
So z is the required fresh low on this side too.

Unless \(I_1=L_3\), this gives eight core labels plus \(C_X\), \(I_1\), and one actual new low between \(q,\lambda\ell\): eleven.

### The sole collision \(I_1=L_3\)

Now \(\lambda=1-x\), \(x=2rc\), \(r=2(1-c^2)/c\), \(1/D^2=1-x+r^2=1-x+x^2/(4-x)\).

**Inner half \(t\ge0\).** The same actual remote chord satisfies
\[
 |XW|^2-g^2=2D\ell[\sin2a-\sin(2a-t)],\qquad
 g^2=D^2\{1-x(2c-1)\}.
\]
Its length is at most one. In this equality case
\[
 \frac{1-g^2}{D^2}=r[r-4c(1-c)]
     =r\,\frac{2(1-c)^2(2c+1)}{c}\le 3a^6/c^2.
\]
Since \(r<1/6\), \(\sin^2a=rc/2<1/12\), so \(a<3/10,\ c>19/20,\ \sin a>(49/50)a,\ \cos2a>5/6\). By the derivative of sine on the actual interval, \(4\sin a\cos(2a)t\le(1-g^2)/D^2\). These rational constants give \(0\le t<a/50\), hence \(s>(19/20)Da,\ v<(51/50)Da\). The inequalities \(\lambda s-rv>0\) and
\[
 Dq< (40/19)D^2a^2<(29/10)(19/20)^2D^2a^2<2c s^2+sv
\]
then give \(q<z<s<\lambda\ell\) by the exact z identity and \(1-\lambda=2rc\). Both new low labels are actual and different.

**Exterior half \(t<0\).** Here \(q<z<\lambda\ell\) from the earlier far-side estimate, and \(s<v\).
* If \(s>q\) and \(s\ne z\), s is the second fresh low. If \(s=z\), write \(k=s/v\). The exact identity yields \(k^2+rk=\lambda+q^2/v^2\). It forces \(k>3/4\), since \(9/16+(1/6)(3/4)<37/50\). The true chord-angle formula gives \(\ell\ge c(s+v)>c(7/4)v\), and \(\lambda c(7/4)>1\). Thus \(z=s<v<\lambda\ell\), again providing the second low.
* If \(s=q\), then \(v/D=v_*\). The function \(f(x)=1-x+x^2/(4-x)\) decreases strictly on \(0<x<2/5\), since \((8x-x^2)/(4-x)^2<1\) there. Directly \(f((251/500)^2)<(1000/1143)^2\); the strict D cap on the tied locus implies \(l<251/500\). The identity \(v_*/l=\sqrt{1-r^2/4}-l/2\) now gives \(v<\lambda\ell\): if \(l\le1/2\) this follows at once from strict square-root loss, and otherwise \(l^2-l/2<(251/500)^2-251/1000<1/480\le r^2/8\le1-\sqrt{1-r^2/4}\) using \(r^2=l^4/(4-l^2)\ge1/60\). Finally \(v_*/l>99/100-251/1000>1/(2c)\), so \(l^2 v_*^2>r^2\), and
\[
 \frac{v^2-z^2}{D^2}=l^2v_*^2-r^2(1-v_*)>0 .
\]
Thus \(q<z<v<\lambda\ell\), supplying the second new low in the only corner where the closer active chord is the minimum.

Including the fresh high \(C_X\), either tied half gives eleven actual labels. This argument did not use an extra diameter beyond the actual original three-run or substitute an unrealized missing label.

## Proof of Theorem B: the marked selector plateau

Let the eight original retained actives be \(P_0,\ldots,P_7\); use oriented signed diameter vectors \(E_j=(-1)^j(P_{j+1}-P_j)/D\). Original orientation gives six positive half-turns, within a forward half-period, and set \(E_0=1\). First, a four-run is impossible in this original eight-active setting. The at-most-fourteen conclusion of [2835] alone would not establish this for arbitrary finite order; use its exact completion argument. By [2822] a true four-run gives the six outer radius-one vertices in heptagon order \(V_2,V_5,V_1,V_4,V_0,V_3\) up to reflection and similarity, with four selected isolates at \(\lambda V_5,\lambda V_1,\lambda V_4,\lambda V_0\), \(0<\lambda<1\). The step-three outer chord is the original rescaled diameter \(D_0=2\sin(3\pi/7)>1\), and a step-three mixed chord is the original rescaled second distance by the actual unit supports. The normalized displacement is still at least \(1/13\), so [2827] applies to these original sites. All sites must lie on its two heptagons or at their center, and the seventh outer point is absent in the original forest (it closes the step-three diameter cycle). Moreover an inner–outer square is at most \((1-\lambda)^2+\lambda D_0^2<D_0^2\), since \(D_0^2>1-\lambda\). Inner–inner distances are at most \(\lambda D_0<D_0\) and center distances are at most \(1<D_0\). Thus every active original site must be one of the six remaining outer vertices. This contradicts the eight actual retained active vertices.

The sole unselected index is consequently 3 or 4 among pivots 1,…,6. Reflect/reverse to 4, so the ordered half-turn profile is \(a,a,a,b,a,a\). Let \(X=e^{2\mathrm i a}\), \(Z=e^{2\mathrm i b}\). Then
\[
 (E_0,\ldots,E_6)=(1,X,X^2,X^3,X^3Z,X^4Z,X^5Z).
\]
Set \(R=E_1-E_2+E_3-E_4+E_5\). The two **real** closing leg lengths are \(D|1-R|\) and \(D|E_6-R|\). If both are actual unit, \(R\ne0\) and \(|1-R|=|E_6-R|\). Since \(1,E_6\) are distinct unit vectors, the line through 0 and R is their perpendicular bisector; hence \(e^{-\mathrm i(5a+b)}R\) is real. Here one may also see directly that \(R_x>0\) from \(D|1-R|=1<D\), so this is the first-quadrant bisector. Its imaginary part expands as
\[
  -\sin(3a+b)+\sin(a+b)+\sin(a-b)-\sin(a+b)+\sin(3a+b)
   =\sin(a-b).
\]
Therefore \(b=a\). All eight actual retained sites form one constant-turn circular sequence, and the five actual selected isolates (at \(1,2,3,5,6\)) are the same radial contraction of their own sites. This follows by the same oriented-step recurrence and selected bisector equation of [2816]; it does not require the missing selector to exist. For exactness, if \(\rho=D/(2\cos a)\) is the retained circle radius, the true common near displacement yields radial coefficient \(1-q/\rho=(1-q^2)/D^2\), positive.

The actual outer chord lags include 1 through 6 since the actual original retained set has eight sites. Actual mixed lags cover 0 through 5, for example by using selected pivot 1 and retained positions 1 through 6. Actual isolate–isolate lags 1 through 4 occur via (1,2),(1,3),(2,5),(1,5), respectively. Therefore every chord value used by the proof of the [2824] five-run twelve-label lower bound is present, even with the one actual missing selector. This invokes the algebraic separation among actual \(A_j,I_j,M_j\), not the assertion that a five-consecutive run exists: for each \(j\ge2\) required there, the outer lag is realized by an original nondiameter, bounding \(A_j\le M_1<A_1\), exactly the hypothesis of its separation inequalities. The realized displacement and unit are the actual labels \(M_0,M_1\); this argument does not require \(M_0\) to be the minimum. With the label proof's \(m_{\rm lag}=3\), the increasing list uses only outer lags \(1,2,3,4\), isolate lag \(2,3,4\) (lag 1 compensates possible unit tie), mixed lag \(0,1,2,3,4\), and the outer lag-six test for no wrap. All are actual here. Thus at least twelve original distinct lengths are forced, contradiction.

## Strict-wide application on the original order-21 roster

Under the application hypotheses, [2793] supplies exactly ten actual labels, at least one selected seam, and common displacement \(q=m>1/13\). The true junction formula and original spans give \(D>16/15\); the six retained paired Ptolemy turns and actual closing gap of [2849, §1][2849] give \(D<1.143\), so \(m<w<.162\). Thus Theorem A's numerical hypotheses are satisfied. The original [2265, §§1–2][2265] rolling order and unit-support roster apply before its separate minimum assumption. In original P8 with no cut, \(e+J\ge9+u+i\), where \(e\le7\) counts actual five switch marks and two unit closing legs, \(J\le b+2\) counts actual doubles, and \(b\) counts selected internal pivots. This is exact from the supported original site count \(21-8-u-i\). Assume \(u+i\ge3\), \(a>h=\tfrac12\arccos((D+1)/(2D))\) (strict wide selected span), and an actual selected triple. Theorem A implies that each of those three original selected fans is bare, not merely that the retained description suppresses its other mates. For an original switch between adjacent raw half-turns \(t,t'\) the end chord squared is \(D^2-8D^2\sin t\sin t'\cos(t+t')\), by expanding the three alternating diameter vectors. The term subtracted increases strictly in each angle below \(\pi/6\) (the derivative in \(t\) has sign \(\cos(2t+t')>0\)), and at \(t=t'=h\) it is \(D^2-1\). Both original switches between the triple's adjacent singleton turns \(a,a\) are therefore strictly below one. Thus \(e\le5\). By the four-run bound \(b\le5\), so \(e+J\le5+5+2=12\). This excludes any triple if \(u+i>3\). At \(u+i=3\), equality gives \(b=5\), both true ordinary doubles, and \(e=5\). The two missing triple switches then exhaust all missing actual active marks; both actual closing legs are unit, contradicted above. Consequently **no actual selected triple** is possible in this stated strict-wide branch. In the equality band \(a=h\), only the separate five-selector plus both-closing-legs argument applies; do not infer all triples are gone, or that missing-closing-leg cases close.

In the specific original \(u=2,i=1\) stratum, remaining strict selection profiles have only runs of length one and two, \(b=3,4\). If \(b=3\), both ordinary junctions and every active unit candidate are actual (since \(e+J\ge12\)). If \(b=4\), at least one ordinary double is actual; one requires \(e=7\), both require \(e\ge6\). Two adjacent selected singleton pairs in two separate runs already consume two missing switches at strict wide, so any two-pair mask at \(b=4\) has an original omitted leaf in at least one of the pair endpoints. These are only necessary reductions.

## Exact controls, not hypotheses

The companion Python file checks the rational constant comparisons, the exact conjugate cancellation and required lag set, and two local original-metric fixtures at \(D=27/25\) with a true hidden mate and actual selected triple. The central and terminal-exterior fixtures independently exhibit 14 and 17 disjoint realized squared-label enclosures respectively. Their actual diameter, unit and minimum contacts follow from the circle/near-junction equations; all other pairs are checked by directed rational root bounds to be strictly between the minimum and one. They are not presumed to be 21-site failures. No finite checker replaces the analytic proof. No priority, formal-verification, or external peer-review claim is made.

    sha256sum -c 2917.sha256
    python3 -IB verify.py | diff -u replay.txt -

[2816]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
[2824]: https://github.com/blakestone-x/math/blob/849188dee3e5626d1ffc6d5ed226a903fb2191b6/Erdos-132-convex-lattice/sharp-equal-seam-run-label-counts-2824/theorem.md
[2824 §1]: https://github.com/blakestone-x/math/blob/849188dee3e5626d1ffc6d5ed226a903fb2191b6/Erdos-132-convex-lattice/sharp-equal-seam-run-label-counts-2824/theorem.md
[2824 §3]: https://github.com/blakestone-x/math/blob/849188dee3e5626d1ffc6d5ed226a903fb2191b6/Erdos-132-convex-lattice/sharp-equal-seam-run-label-counts-2824/theorem.md
[2803]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2793]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2822]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[2827]: https://github.com/blakestone-x/math/blob/1b7d8aca03fcdeaa09ace2247d9c7459b59eecb2/Erdos-132-convex-lattice/heptagon-sharp-fourteen-completion-2827/theorem.md
