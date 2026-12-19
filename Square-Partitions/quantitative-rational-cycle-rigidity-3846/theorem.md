# Quantitative rational shared-cycle rigidity near the disk

December 19, 2026 UTC. Independently cold-audited. Fix coprime positive p,m with x=πp/m∈(0,π/2), z=π/2−x and the disk marked area A=a(x). For all area-π strictly convex C² walls sufficiently C²-close to the disk (up to translation), every nearby proper disk-sign minor orthogonal shared-endpoint p-step m-cycle whose arcs have common length L and equal area A on their positive wall intervals fails to be minimizing unless the wall is a disk. This drops the analytic-family assumption of [3840](../rational-fence-cycle-rigidity-3840/theorem.md). In fact, after the centering below, put s=||ρ−1||∞ and δ=||ρ″||∞ for the radial function. For a nonround wall the common cycle length exceeds the infimal length by at least c_x s²/δ, uniformly for sufficiently small C² neighborhoods; constants may depend on x,m. No half share or cycles outside the stated geometric branch.

## Radial centering, in a C² neighborhood

Choose an origin near the input disk's center so that the two first Fourier harmonics of the radial perturbation g=ρ−1 vanish. Indeed the map from center displacement to (∫g cos θ,∫g sin θ) is differentiable, with derivative −πI at the disk and uniformly close to it in a C² neighborhood. This follows by differentiating the intersection of the ray with the wall; transverse intersection persists uniformly. The corresponding fixed-point map is a contraction on a small displacement ball about the given center (its value at zero tends to zero), or use the local implicit-function theorem. Radial and support closeness are equivalent here: if h is support then P=h n+h′τ and radial angle α=θ+atan(h′/h) with α′=h(h+h″)/(h²+h′²)>0, and radial derivative in α is ρh′/h, giving C² smallness. The same formula reversed, or implicit normal parametrization, covers the other direction. In this centered origin write h=1+f. The maximum of h and ρ is the common outer radius; minimum is the common centered inradius. Thus ||f||∞=||g||∞=s exactly. Area normalization gives ∫g=−½∫g², hence |\bar g|≤s²/2. If δ=0 then g constant and area forces g=0; otherwise s≤Cδ for small s from periodicity and the bound on the mean.

## Uniform lower bound for the actual cycle

Take normal angles θ_j in traversal order with positive jumps 2x_j winding p, and x_j near x. Let f_j=f(θ_j) and d_j=f′(θ_j). Orthogonal circle center identity shows the chord is L D(z_j) τ(midpoint), where z_j=π/2−x_j and D(z)=sin(z)/z; its radial midpoint component is zero. Substitution of P_j=(1+f_j)n_j+d_jτ_j gives
\[
(f_{j+1}-f_j)\cos x_j=(d_{j+1}+d_j)\sin x_j.
\]
Thus d_{j+1}+d_j=O(s). For odd m inversion on the cycle gives d_j=O(s); set t=0. For even m iteration gives d_j=(-1)^j t+O(s) with t=d_0. Let Δ=max_j|x_j−x|. Taking a common phase out of the normal offsets, their sup norm is O(Δ), since successive differences are 2(x_j−x) and m is fixed.

The Fourier Green formula from [3840](../rational-fence-cycle-rigidity-3840/theorem.md) gives L²Q=x−A, with Q=A_polygon/(mL²)−mean E(z_j), E(z)=(2z−sin(2z))/(8z²). Extend Q smoothly to all small angle offsets by using the nonzero-frequency Fourier formula (ignoring possible lack of closure away from actual configurations). It is invariant under common angle shifts and has zero differential at the disk: mean aperture change zero, midpoint phase contributes only imaginary first-order changes to the base mode modulus; all other squared modes vanish to first order. Therefore L−L_D=O(Δ²).

The exact marked area on interval j equals
\[
 B(x_j,L)+\sin^2 x_j(d_{j+1}-d_j)+O(s+t^2),\quad
 B(u,L)=u-\tfrac12\sin(2u)+L^2 E(\pi/2-u).
\]
For the expansion, the wall Green integral is ½∫ h(h+h″)=x_j+½[d]+\int f+½∫(f²+ff″); terms not displayed are O(s) for bounded C². Chord Green is ½sin(2x_j)+½cos(2x_j)(d_{j+1}−d_j)+O(s+t²) by the cross product formula. The cap area is wall Green minus chord Green plus L²E(z_j). At the disk B(x,L_D)=A, and
\[
 B_u(x,L_D)=\frac{2\cos^2 z\,(z-\sin z\cos z)}{z\sin^2 z}>0
\]
by E′=−cos(z)D′/(2z), L_D=2cos(z)/D(z). Expanding the area equality gives Δ=O(s+|t|+Δ²), hence Δ=O(s+|t|) after shrinking the neighborhood. Substituting back gives
\[
 x_j-x = \gamma(-1)^j t+O(s+t^2),\qquad
 \gamma=2\sin^2 x/B_u(x,L_D)>0
\]
in the even case; in the odd case Δ=O(s). Therefore even normal offsets, after common phase, are \(-\gamma t((-1)^j)_j\) plus \(O(s+t²)\). On the alternating line the Hessian of Q is strictly negative by [3831](../actual-even-cycle-fence-branches-3831/theorem.md)'s exact fixed-midpoint length law (the explicit alternating chords close, so the extended Fourier Q there is exactly Q in that result). Taylor expansion and the cross term inequality then imply
\[
 Q-Q_D\le -c t²+C|t|(s+t²)+C(s+t²)^2+C(s+|t|)^3\le C' s²,
\]
using small t,s and absorbing |t|s into negative t². In the odd case stationarity alone gives O(s²). Hence L≥L_D−C_x s² for all these cycles.

## Uniform upper bound via radial comparison arcs

For each angle t, fix the *radial* endpoint angles t−x,t+x. The new endpoint positions differ from their unit disk counterparts by O(s). Join them by a circle arc near the disk arc, using half central bend as the variable. The wall interval Green value is exactly ½∫_{t−x}^{t+x}(1+g)². The chord Green and chord length are smooth in the endpoint positions. The segment area as a function of the bend at fixed chord is strictly increasing locally, since for bend z it is \(\text{chord}^2(z-\sin z\cos z)/(4\sin² z)\) and its derivative is positive (proportional to sin z−z cos z). Thus the exact area condition solves locally for bend as a smooth function of endpoint positions and wall Green value. Each input changes by O(s), so Taylor remainder for the resulting length is uniformly O(s²), even for high frequencies of g. The reference disk arc is orthogonal, so the length differential is the sum of the two radial endpoint shifts plus cot x times outward arc area flux. The area flux of the wall interval is ∫g; exact area sets arc flux to its negative. This gives competitor length
\[
 L_D+J_xg(t)+O_x(s²),\qquad
 J_xg(t)=g(t-x)+g(t+x)-\cot x\int_{t-x}^{t+x}g(\theta)\,d\theta.
\]
It is a proper interior cut for all nearby walls: its interiors outside endpoint neighborhoods stay a fixed distance inside, and at endpoints the inward entry remains transverse as the wall and arc are C¹ close. Global minimality does not require competing arcs themselves to start orthogonally.

## Coercivity at *all* rational shares

The multipliers are λ_n=2(cos(nx)−cot(x)sin(nx)/n) for n≠0. They vanish at n=±1, and by [Van Cyr's rational-angle theorem](https://arxiv.org/abs/1103.5072) not for |n|≥2. On the nonresonant residue classes cos(nx)≠0, the reciprocal is \(1/(2\cos(nx))+O_x(1/|n|)\). The first is periodic in n (put zero on the resonant classes); the error is square summable after the finite n=0,±1 corrections and is therefore convolution by an L², hence L¹ kernel. On the resonant classes cos(nx)=0, the reciprocal equals \(in[-1/(2i\cot(x)\sin(nx))]\) exactly; the bracket is periodic after putting zero on the nonresonant classes. Periodic multipliers correspond to finite shifted copies of the input. Overall,
\[
 g-\bar g=U(J_xg)+V\,\partial_\theta(J_xg)
\]
with U,V bounded convolution operators by finite measures, the n=0 multiplier in U set to zero via a finite frequency correction. This identity uses radial centering (first harmonics zero); distributional derivative is sufficient.

Set e=max(0,−min J_xg). The mean of J_xg is λ_0 times \bar g=O_x(s²), so \(\|J_xg\|_1\le C_x(e+s²)\). Convolve the inverse identity with a smooth even approximate identity of width η≤1. Its sup norm is O(1/η), derivative sup O(1/η²); the error in approximating g is O(δ η²). Therefore
\[
 s\le C_x(e+s²)\eta^{-2}+C\delta\eta²+s²/2.
\]
Take η=c\sqrt{s/\delta}, with absolute c small enough that η≤1 (using s≤Cδ) and the second term ≤s/4. It follows that \(e+s²\ge c_x s²/\delta\). For δ sufficiently small, e>0 and the radial competitor bounds the infimal length by \(L_D-c'_x s²/\delta\); absorb its O(s²) term by shrinking δ. Compare with the cycle lower bound \(L\ge L_D-C_x s²\). This proves the quantitative positive difference for nonround walls. If a round wall realizes such minimizing cuts, each orthogonal minor arc of area A has the regular angular gap by strict monotonicity of a(x). The independent proof review reconstructed the cap derivative, alternating-mode cancellation, uniform radial competitor and resonant Fourier inverse; it is not external review.

## When nearby regular normals follow automatically

The independent requirement that the cycle approach the regular disk configuration can be dropped for the proper disk-sign minor arcs whose positive normal half-gaps all lie in (0,π/2). In any sequence of C²-near-disk walls, chord magnitude differs uniformly from 2sin x_j by o(1); \(D(\pi/2-x_j)\ge2/\pi\), so the length differs uniformly from \(2\sin x_j/D(\pi/2-x_j)\) by o(1), even at the endpoints of the half-gap range. Signed wall Green differs uniformly from x_j by o(1), and chord Green from \(\frac12\sin(2x_j)\) by o(1). E is smooth at z=0 and bounded on [0,π/2]. Thus \(A=a(x_j)+o(1)\) holds uniformly. The disk area function extends continuously and strictly increasingly from 0 to π/2 (the endpoint limits describe a zero-size cap and a half disk; equivalently use the explicit formula), so every x_j tends to x. Consecutive lifts with this half-gap and the stated p-step cycle then give a configuration close to the regular disk angles after a uniform phase. This optional refinement uses the same sign and winding assumptions and not arbitrary shared cycles.