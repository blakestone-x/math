# Independent audit of the cylinder-string fibre certificate

**Date:** 2026-12-17 UTC  
**Verdict:** PASS, internal mathematical review and exact checker replay. Not external review or formal verification.

Reviewed SHA-256 digests:

* Theorem: `5cf9a3202022127fe0c3f2881869001ae2cc0be75b76bd40440d4906d52786ed`
* Checker: `36177ca8b78d2aeab7af610082591c66a1bcbd824eb7cdc4af0bc67cf6208820`

## Geometry and admissibility

I checked the short chart and necessary score inequalities against [3366](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md). They apply also at ties. The two exterior sheets above each enclosed region have the stated base lengths. Arc curvature is twice sine of the half-angle divided by chord length; the other principal curvature is zero. In particular the junction coefficient uses the full arc curvature in the conormal direction, not its half.

In the orientation of [Hutchings–Morgan–Ritoré–Ros, §§2–3](https://math.berkeley.edu/~hutching/pub/bubble/bubble.pdf#page=5), the normals satisfy \(N_1=N_2+N_0\), hence so do the normal velocities. The two volume constraints are the integral relations for sheets \(1+0\) and \(2-0\); both only involve the fibre mean. Taking the horizontal component of the mean ambient velocity gives an admissible base velocity. Two independent corrections in exterior sheet interiors integrate its linear constraints without changing the initial velocity. Equivalently, a piecewise smooth compatible normal field on the base specifies a single horizontal displacement at each vertex; one extends the accompanying tangential speeds onto incident edges and then applies these same area corrections. For compatible \(H^1\) limits one can first truncate the fibre series, approximate each edge coefficient in \(H^1\) keeping its endpoint values by linear interpolation corrections, and restore the two means by interior corrections. This gives the indicated trace-continuous extension.

## Independent endpoint sign check

Write a horizontal edge displacement as \(fN+gT\), orienting the edge with \(N\) the left normal and \(T'=\kappa N\). The second derivative of length for a linear displacement is \(\int(f'+\kappa g)^2\); the pressure-weighted signed-area term to subtract is \(\kappa\int(gf'-fg'+\kappa(f^2+g^2))\), by the planar area integral. Their difference is
\[
           \int(f'^2-\kappa^2 f^2)+\kappa[fg].
\]
The product adds \(\int f_\tau^2\) from the strip area element. A fibre component is tangential and can be removed by reparametrization, consistently along each triple curve. At an endpoint the displayed bracket contributes minus curvature times normal speed times inward conormal speed.

For example take \(N_1=(1,0), N_2=(1/2,\sqrt3/2), N_0=(1/2,-\sqrt3/2)\). Inward conormals along the edges in this labeling are \((0,-1),(-\sqrt3/2,1/2),(\sqrt3/2,1/2)\), respectively. For a common displacement \(\xi\), put \(f_i=\xi\cdot N_i\) and let \(g_i^{\rm in}\) denote the conormal speeds. Direct expansion gives
\[
 \sum_i\kappa_i f_i g_i^{\rm in}
   =\big[(P-2Q)f_1^2+(Q-2P)f_2^2+(P+Q)f_0^2\big]/\sqrt3 .
\]
This checks both the minus sign in the form and the three absolute bounds, independently of the cited second-variation formula. Rotations and reflections preserve the identity. The form separates by Fourier orthogonality; the zero term is \(h\) times the base form. For nonzero frequencies the positive weight \(\cosh(\lambda(s-L/2))\) and integration by parts produce exactly \(\lambda\tanh(\lambda L/2)\) at both ends. The strict scalar estimate therefore suffices without dropping any permissible mode or using a boundary constraint to conceal a negative summand.

## Enclosures and traversal

* The closed root is the full chart rectangle; each bisection includes its midpoint in both children. Boxes touching a missing denominator use the broad angle enclosure or defer the pressure test. The depth guard fails closed.
* I checked signed floor/ceiling, interval multiplication, inversion away from zero, sign-crossing squares and outward integer roots. The alternating bounds in Machin's identity have the correct endpoints. The arctangent series stops with a positive term and subtracts an upper bound for the first omitted magnitude. The cosine polynomial through degree 34 is also the Taylor polynomial through degree 35; the stated degree-36 remainder covers both trigonometric sums.
* \(M''(v)\) has numerator \(v(1+2\cos^2v)-3\sin v\cos v\) over \(\sin^4v\); the numerator starts at zero and has derivative \(4\sin v(\sin v-v\cos v)>0\). This verifies the convexity used by the near-zero shortcut. The other endpoint bounds follow by monotonicity and the elementary sine estimate.
* The planar suggestion is only a choice of rational angle in range: bisection stays in \([0,1.04719]\), strictly below \(\pi/3\). [Corneli et al., Proposition 7.1.1](https://arxiv.org/pdf/math/0308262#page=40) gives the two chord-scaled areas and length. Both mass requirements use upper bounds on the squared chord before taking their maximum; [Foisy et al., Corollary 2.10](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf#page=12) gives the required monotonic comparison. No correctness of the floating-point inversion is needed. All score discards are strict.
* With \(S\) the downward polynomial lower bound on \(e^{wL_0}\), the actual Robin margin is at least \((S(w-q)-(w+q))/(S+1)\). The verifier tests positivity by integer cross multiplication, including the \(10^{16}\) scale.

Unchanged JavaScript replay in V8 gave 443 nodes, maximum depth 13, and 222 leaves: 0 band, 81 lens, 95 plane, 46 stable. In a second, instrumented replay I summed all leaf areas to exactly \(1/4\) and evaluated the rational margin above on all \(46\cdot3=138\) accepted edge tests. Explicitly, for integer-scale variables \(S,w,q\) and \(U=10^{16}\), use
\[
 \left\lfloor\frac{S(w-q)-U(w+q)}{S+U}\right\rfloor .
\]
The smallest such integer was \(31812341165216\), giving a conservative endpoint margin above \(0.00318\). This is not a claim of a sharp spectral gap.

The conclusion concerns constrained second variation of these products. It neither proves global optimality nor decides whether all nearby competitors with other topologies have strictly greater cost.
