# Third-distance separation between isolated-chord components

Keep the hypotheses of [batch 792](isolated-endpoints-792.md) in the 17-point Erdős #132 residual: diameter \(1\), second-largest distance \(d\), minimum distance \(s\), one nontrivial diameter tree on \(m+1\) vertices (\(7\le m\le10\)), and an isolated \(d\)-chord. Let \(t<d\) be the third-largest distance; assume at least three distinct distances occur. Write \(p,q,Q,H,A,B,\beta_s,\sigma\) as in batch 792. Let \(J+1\) be the number of components of the graph formed by the isolated chords and their used endpoints.

**Theorem.** Define
\[
 \tau_t=2\arccos\left(\min\left\{\frac td,\frac{d^2+t^2-s^2}{2dt}\right\}\right).
\]
Chords in distinct components have angular separation at least \(\tau_t>2\sigma\). Thus
\[
 AQ+BH+2\beta_s+(p+q-2)\sigma+J(\tau_t-2\sigma)<\pi.
\]
Every chord component is a caterpillar tree (its non-leaf vertices, if any, induce a path). Every used endpoint has chord degree at most
\[
 1+\left\lfloor\frac{\arcsin(t/(2d))}{\arcsin(s/(2d))}\right\rfloor .
\]

## Angular separation

Fix two chords \(L_iR_j,L_{i'}R_{j'}\) from different components. The mixed pairs \(L_iR_{j'}\) and \(L_{i'}R_j\) cannot be at distance \(d\): they would be isolated chords connecting those components. They cannot be at distance \(1\) because all endpoints are isolated. Thus both mixed lengths are at most \(t\).

Use the batch 792 crossing coordinates, with chord directions \(u,v\), endpoints \(-au,(d-a)u\) and \(-bv,(d-b)v\), and \(0<b\le a<d\) after a possible exchange of labels. Set \(\theta=\delta/2\), where \(\delta\in(0,\pi)\) is the lifted angle between the two directions, \(r=a-b\), and \(x=a+b-d\). The squared length of the mixed pair from \(-au\) to \((d-b)v\) is \((d+r)^2\cos^2\theta+x^2\sin^2\theta\le t^2\). In particular \(\cos\theta\le t/d\) and \(r\cos\theta\le t-d\cos\theta\). As in batch 792, the smaller squared same-role length is at most \(d^2\sin^2\theta+r^2\cos^2\theta\). Hence
\[
 s^2\le d^2+t^2-2dt\cos\theta.
\]
The two bounds on \(\cos\theta\) give the stated \(\tau_t\). For strict improvement let \(h=t/d<1\) and \(z=s/d>0\). The minimum in the formula is \(\min\{h,(1+h^2-z^2)/(2h)\}\), equal to \(h\) up to \(h=\sqrt{1-z^2}\) and strictly increasing thereafter (by differentiation). Its value at \(h=1\) is \(1-z^2/2\), which gives \(2\sigma\). Thus the improvement is strict.

In particular the presence of distinct components forces \(t\ge d/\sqrt2\). In fact all four pairs connecting the endpoints of the two chords are at most \(t\): the opposite-bank pairs were just handled, and the same-bank pairs cannot be isolated chords. If \(w\) is the midpoint offset, the squared lengths of those four pairs sum to \(2d^2+4|w|^2\), proving the bound. The two same-role squared lengths have mean \(d^2\sin^2(\delta/2)+|w|^2\), so also \(\delta\le2\arcsin(t/d)\). If \(t=d/\sqrt2\), equality forces the two chord midpoints to coincide and all four connecting lengths to equal \(t\); their four endpoints form a square with these chords as diagonals.

The two-bank chord order has exactly \(J\) consecutive disjoint pairs, one at each component boundary. Indeed, a disjoint step raises both indices; monotonicity then keeps all earlier and later endpoints disjoint. An incident step raises just one index and connects the successive edges. There are \((p+q-2)-2J\) incident steps, each costing at least \(\sigma\). Summing with the \(J\) strengthened charges and the seam bounds from batch 792 proves the inequality.

## Degree and component shape

For a fixed endpoint, the other endpoints of its incident chords lie in the same interbank gap. Their pair cannot be an isolated chord since all isolated chords join the two different gaps. Their mutual distance is therefore at most \(t\). The full angular span of all these incident chords is at most \(2\arcsin(t/(2d))\): the two extreme chords are at the same-role endpoint and their other endpoints have distance \(2d\sin(\delta/2)\). Each successive incident direction costs at least \(2\arcsin(s/(2d))\). This gives the degree bound.

Monotonicity of the chord indices also shows that the edges containing a given vertex occur in one contiguous interval. If \(v\) is adjacent to another non-leaf \(w\), the edge \(vw\) must be at one end of the interval for \(v\): if it were interior, either adjacent edge in the order would contain \(v\) and not \(w\), so the interval for \(w\) could not extend to any other edge. Thus the non-leaf vertices have induced degree at most two. Since the component is a tree by batch 792, that induced graph is connected whenever nonempty and is a path.

## A strictly additional parameter exclusion

Take the ten-edge case with exactly two disjoint chords, \(d=19/20,\ s=1/4,\ t=17/20\). The batch 792 left side is about \(3.03126\); the new one is about \(3.42932\). For exact brackets, the angles \(\arccos((1+d)/2),\arccos d,\beta_s,\arcsin(s/(2d)),\tau_t/2\) lie respectively in \((.22,.23),(.31,.32),(.48,.49),(.13,.14),(.46,.47)\), as the degree-six lower and degree-four upper cosine bounds and degree-three lower and degree-five upper sine bounds verify at the rational endpoints. The old left side is less than \(3.10<223/71\), whereas the new one exceeds \(3.38>22/7\). This compares necessary inequalities at a parameter triple, not an assertion of geometric realization. The full 17-point problem remains open.
