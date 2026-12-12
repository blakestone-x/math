# Projective packing of isolated-chord components

Use batch 793's setting for the 17-point Erdős #132 residual and its notation: second and third distances \(d,t\), smallest distance \(s\), bank endpoint counts \(p,q\), incident cost \(\sigma=2\arcsin(s/(2d))\), and
\[
 \tau_t=2\arccos\!\left(\min\left\{\frac td,\frac{d^2+t^2-s^2}{2dt}\right\}\right)>2\sigma .
\]
Write \(c\) for the number of nonempty isolated-chord components.

**Theorem.** Two chords in distinct components with lifted angle \(\delta\) satisfy \(\tau_t\le\delta\le\pi-\tau_t\). If \(c\ge2\), then
\[
 c\tau_t+(p+q-2c)\sigma\le\pi .
\]
In particular, with \(\gamma=\pi/(2c)\),
\[
 t/d\ge\cos\gamma,\qquad s^2\le d^2+t^2-2dt\cos\gamma.
\]
These bounds supplement the diameter-tree seam involving \(A Q+B H+2\beta_s\); they do not assume an improvement to the staircase span.

**Proof.** All four distances connecting the endpoints of two different components are at most \(t\), as noted in batch 793. The two chords cross. With their intersection at the origin write their endpoints as \(-au,(d-a)u\) and \(-bv,(d-b)v\), where \(u,v\) are unit vectors. Relabel so \(a\ge b\), and set \(\theta=\delta/2,\ r=a-b,\ x=a+b-d\). The mixed-pair squared distance \((d+r)^2\cos^2\theta+x^2\sin^2\theta\le t^2\) gives \(\cos\theta\le t/d\) and \(r\cos\theta\le t-d\cos\theta\). The smaller squared same-role distance is at most \(d^2\sin^2\theta+r^2\cos^2\theta\), so \(s^2\le d^2+t^2-2dt\cos\theta\). This argument did not rely on the orientation convention: the same all-four bound holds if one reverses a chord. That changes \(\delta\) to \(\pi-\delta\) and proves the companion upper bound. Equivalently the two lines have separation at least \(\tau_t\) on the projective circle of circumference \(\pi\).

In lifted order the components are contiguous, and consecutive chords inside a component share an endpoint. There are \(c-1\) consecutive inter-component steps and \(p+q-2c\) incident steps by the forest and ordering argument of batches 792–793. Summing gives a span at least \((c-1)\tau_t+(p+q-2c)\sigma\). The first and last chords are in different components when \(c\ge2\), so the span is at most \(\pi-\tau_t\). This proves the packed inequality. Dropping the nonnegative endpoint term gives \(\tau_t\le\pi/c\), which implies both displayed inequalities by taking cosines and separating the two terms in the minimum.

**A strict additional parameter exclusion.** In the ten-edge case, suppose there are three single-edge isolated components, and set \(d=199/200\), \(t=43/50\), \(s=3/40\). The batch 793 seam admits these parameters: \(C_t=t/d\), \(\beta_s=\arccos(d-s^2/d)\), and its left side \(2Q+H+2\beta_s+2\tau_t\) is less than \(2.896<\pi\). For exact upper bounds use \(\arccos((1+d)/2)<.072,\ \arccos d<.101,\ \beta_s<.147,\ \tau_t/2<.528\), each from the rational inequality \(\cos z\le1-z^2/2+z^4/24\) at the displayed rational argument. The new bound rejects the parameters, since \(t/d=172/199<\sqrt3/2\), by \(4\cdot172^2<3\cdot199^2\). The comparison is between necessary inequalities, not a claim of geometric realization. The full 17-point case remains open.
