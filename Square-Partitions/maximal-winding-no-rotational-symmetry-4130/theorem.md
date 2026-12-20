# Maximal-winding odd fence successors exclude all nonround rotationally symmetric walls

**Theorem.** Let a strictly convex \(C^2\) arclength oval have a globally exact proper fixed-fence-length successor \(f\) of odd least period \(q\) and winding \(p=(q-1)/2\). If the wall has any nonidentity physical rotation, it is a circle. In particular a nonround wall with such a successor has at most one reflection axis. No symmetry or curvature lower bound on a general wall is assumed to prove the turn bound below.

**Closure bounds every complementary turn.** Use the normal angle on a lift. Write \(\theta_i=\theta(f^is)\), \(u_i=\theta_{i+1}-\theta_i\in(0,\pi)\), and let \(\delta_i=\pi-u_i\). These positive deficits sum to \(\pi\). Set \(\beta_i=\theta_i-i\pi\), so \(\beta_{i+1}=\beta_i-\delta_i\) and \(\beta_q=\beta_0-\pi\). Let \(n(\beta)\) denote the unit normal with that angle, and let \(M_i=(\beta_i+\beta_{i+1})/2\).

The fixed-fence-length law of [4091](../odd-return-finite-contact-order-4091/theorem.md) writes the wall chord as \(A(u_i)(n(\theta_{i+1})-n(\theta_i))\), where \(A(u)=L\cot(u/2)/(\pi-u)\) and \(L>0\) is the common fence length. The chords close around this exact orbit. Substituting the complementary turns and dividing by \(L\) gives
\[
 \sum_i (-1)^i \frac{2\sin(\delta_i/2)}{\delta_i}n(M_i)=0.
\]
(The same overall minus sign on every summand has been removed.) The alternating sum of \((n(\beta_i)+n(\beta_{i+1}))/2\) also vanishes by telescoping, since \(q\) is odd and the last normal is the negative of the first. Subtract this identity to get \(\sum_i(-1)^i F(\delta_i)n(M_i)=0\), where
\[
 F(x)=\frac{2\sin(x/2)}x-\cos(x/2)
     =\int_0^1(\cos(tx/2)-\cos(x/2))\,dt .
\]
For \(0<x<\pi\), the integral gives \(0<F(x)\le x^2/12\) by integrating \(\sin y\le y\), and monotonicity follows from \(\sin y\ge t\sin(ty)\) for \(y=x/2\in(0,\pi/2)\).

Rotate the index so \(\delta_0=s\) is a largest deficit, and project onto \(n(M_0)\). The deficit intervals partition one interval of length \(\pi\) in \(\beta\). For each other interval of length \(x\), the midpoint separation from \(M_0\) is between \((s+x)/2\) and \(\pi-(s+x)/2\). Its absolute cosine is at most \(\cos((s+x)/2)\le(\pi-s-x)/2\). Put \(T=\pi-s\). Thus
\[
 F(s)\le \sum_{i>0}\frac{\delta_i^2(T-\delta_i)}{24}\le \frac{T^3}{96},
\]
using \(x(T-x)\le T^2/4\) and \(\sum_{i>0}\delta_i=T\). For \(y=3/5\), the alternating sine and cosine Taylor bounds give
\[
 F(6/5)\ge (1-y^2/6)-(1-y^2/2+y^4/24)=573/5000>1/12.
\]
If \(s\ge6/5\), then \(T<2\), contradicting monotonicity and the projected bound. Hence each \(\delta_i<6/5\), at every mark of every such wall.

**Central symmetry forces constant support.** Center coordinates at the symmetry center. The \(C^1\) support function \(h\) is \(\pi\)-periodic. Its chord identity from [4112](../corrected-exact-five-fence-rigidity-4112/theorem.md) is
\[
 h'(\theta_i)+h'(\theta_{i+1})
  =\cot(u_i/2)\big[h(\theta_{i+1})-h(\theta_i)\big].
\]
Since \(u_i=\pi-\delta_i\), periodicity bounds the bracket by \(\delta_i\|h'\|_\infty\) in absolute value and the multiplier equals \(\tan(\delta_i/2)\). The odd alternating sum thus bounds \(|h'(\theta_0)|\) by \(\frac12\sum_i \delta_i\tan(\delta_i/2)\|h'\|_\infty\). The function \(x\tan(x/2)\) is convex on \([0,6/5]\). At fixed sum \(\pi\), the maximum subject to this cap has two coordinates equal to \(6/5\), one equal to \(\pi-12/5\), and the rest zero: if two coordinates are interior, moving their mass to an extreme in either direction does not reduce the larger attainable objective. With \(\pi<22/7\), the alternating Taylor bounds give \(\tan(3/5)<7/10\) and \(\tan((\pi-12/5)/2)\le \tan(13/35)<2/5\). Hence the contraction factor is strictly less than
\[
 \frac12\left[2(6/5)(7/10)+(26/35)(2/5)\right]=173/175.
\]
Taking the supremum over the initial mark yields \(h'=0\). This treats every physical half-turn, regardless of whether it commutes with \(f\).

**Other rotations and reflection axes.** A globally exact successor on a given wall is unique at fixed \(L\) and winding \(p/q\): if two meet, use the nonzero target partial derivative from the [arclength chord-law implicit argument](../c2-quarter-rotation-fence-rigidity-4072/theorem.md) to get local uniqueness from a scalar residual component. Their coincidence set is closed and open. If they never meet, their proper lifts have increments in \((0,\pi)\) in normal angle and are strictly ordered everywhere. They both increase, so the strict order persists under taking their respective \(q\)-th iterates, contrary to the same prescribed lifted \(q\)-th iterate. Conjugation by a rotation preserves the length law, proper lift and winding, so every rotation of the wall commutes with \(f\). For finite even order the wall has a half-turn, already decided. For finite odd order at least three, apply [4122](../odd-successor-persistent-ties-4122/theorem.md). Infinite-order rotation invariance forces a circle by continuity. If a nonround compact oval admitted two different reflection axes, their composition would give a nonidentity rotation, or a nonzero translation if the axes were parallel, which is impossible for a compact wall.

**Prior art and scope.** The proof uses the chord and support identities of 4091 and 4112, the last symmetry restriction of 4122, and the complementary argument [4126](../complementary-rotation-contraction-4126/theorem.md) already gives a separate exclusion of order four. The published [area-bisection theorem](https://arxiv.org/abs/1011.6248) is a different problem. The trigonometric and support estimates were independently reconstructed internally. This does not exclude asymmetric walls in the maximal-winding setting, establish the successor for an optimizer, or settle arbitrary area shares.
