# Independent assessment before reading the controls manuscript

I used only the problem statement and the earlier multiplier normalizations. I found no rank obstruction for the values at one fixed interior input when the preserved jets are those of the deduction transform at the critical conditional mean. There is an exact relation involving a derivative with respect to the initial mean, so extending the claim to arbitrary simultaneous jets in the initial mean would require qualifications.

## Incoming coordinates

Use x=s−σ, h=(m−1)u, w(x)=ω(σ+x), and α=w′(0)/2. Let Γ_j(τ) be the incoming critical state at phase τ+j, in these two coordinates. Its tangent has signs (+,−). Write (X_j,H_j) for differentiation in p. The Jacobian determinant of the recurrence is h_{j+1}/h_j. Therefore det(Γ′_j,(X_j,H_j))/h_j is independent of j. From the normalized incoming orbit asymptotics and their phase derivatives,
\[
 \partial_\tau x_j/h_j\to1,\qquad
 \partial_\tau h_j/h_j=2\alpha x_j+o(1/j).
\]
Together with X_j=O(j), H_j=O(1) these show that the invariant determinant tends to the transverse number e of the transit theorem. Evaluating at j=0 gives
\[
 e=\frac{\partial_\tau s_0^c}{p_c},\qquad
 C^2=\frac{\pi^2 p_c}{\alpha}\frac{d\tau_{\rm in}}{ds_0}.
\]
This dependence is consistent with free control of the three values at a fixed input.

For ideal variations supported near the first and second evaluation sites s₁,s₂ of the critical orbit, take arbitrary infinitesimal changes to ω(s₁),ω(s₂). The state at j=2 as a function of these controls has a triangular first-variation matrix in (s₂,h₂), with diagonal h₀,h₁. The critical state at j=2 obtained by pulling the later trajectory back from infinity is fixed as a function of the terminal phase when all later evaluations are left unchanged. Thus for arbitrary prescribed changes to p_c and τ_in one can match the required state at j=2 by the two controls. The local matching equations are nonsingular by the determinant argument. Now change only ω′(s₁), keeping the orbit and phase fixed. Since s₀=s₁−h₁/ω(s₁), the variation of ∂τs₀ is h₁(∂τs₁)δω′(s₁)/ω(s₁)^2. This controls C independently.

One can use any two consecutive late evaluation sites instead. This is useful for several distinct means since sufficiently late pairs accumulating at different σ values can be chosen away from each other's incoming trajectories. The first two controls still have the triangular matrix after propagation to that pair. A change to the derivative at the first site produces a nonzero change in the earlier first coordinate of the phase tangent by the sign-preserving inverse map in (x,−h) coordinates.

## Outgoing coordinates

With fixed jets at σ the outgoing normalization is fixed. In z=1−d/s coordinates use
\[
 (z^{L'}-z^L)
 \left(\frac{z-z_*}{1-z_*}\right)^{J+1}
       \exp(-m^{-2N}/\sqrt{1-z}),
 \qquad L\sim m^N y,\quad L'\sim cL,\quad z_*=1-d/\sigma .
\]
Take J sufficiently large and log_m c irrational. The flat factor gives zero variations of all moments. For each fixed N the coefficients decay stretched exponentially, by contour deformation at the slit or a Gevrey derivative estimate. Thus the assumed lower tail permits both signs of sufficiently small perturbation. All jets at and before σ tend to zero on fixed compact subdomains. In the scaled tail at s∼m^N the extra factors tend to one. The relative energy response as in the earlier response theorem therefore tends to the periodization
\[
  \sum_j (e^{-c m^{v-j}}-e^{-m^{v-j}}),
 \qquad v=\log_m(d y)-\log_m f(t).
\]
Its DC is −log_m c and all nonzero frequencies survive by the Mellin integral and the gamma function. The translates span a dense real subspace by duality. Composition with the phase homeomorphism and multiplication by the positive leading profile preserve density. Any finite Fourier coordinate projection therefore has full rank. The associated incoming responses converge to zero, making the joint first variation onto. Conjugate frequencies of a real profile are of course redundant.

## Alternative localized controls

The same control principle works without high-frequency asymptotics. Multiply real polynomials by z, a product of sufficiently high powers at the preserved jet sites, and exp(−1/√(1−z)). Such variations approximate any smooth function supported away from those sites and the endpoints in an arbitrary fixed C^K norm by polynomial approximation of the quotient. The local interpolation argument above applies to these limits. For outgoing energy, an impulse at a single evaluation s(t+j) changes the next ordinary mean by a positive multiple of the test value, with strictly positive derivative of the future energy in that mean. On an interval of evaluations short enough to correspond to less than one unit of phase, these variations test arbitrary smooth functions on an open phase arc with positive weights. A trigonometric polynomial annihilating them must vanish on that arc. This also gives density for finite coordinate projections. For distinct offspring means, order the distinct σ values increasingly. Supports between successive σ values avoiding the discrete incoming nodes act on the corresponding outgoing phases and leave all later ones unchanged. This gives a triangular rank proof, regardless of commensurability of the periods.

A technical requirement in using real approximation is continuity of the first variations in the approximating norm. With critical jets fixed to sufficiently high order, a parabolic impulse at distance O(1/j) from σ is O(j^{−K}) in the transform and O(j^{−K−2}) in the second coordinate. The trial-point norms multiply this by at most O(j³), and their propagation products are bounded. The same summable estimates for the phase derivative follow either by one more real derivative in the recurrence or by estimating the differentiated products. At positive infinity the relative forcing is O(m^{−j}) for a C¹ test vanishing at one. Alternatively, for a localized incoming argument alone use holomorphic approximation on separate small compact disks about the first sites and a larger compact tube around the later orbit, with a common fixed flat and jet factor, and use the remote controls above for the outgoing rank. Those two ingredients only require the established holomorphic parameter dependence on compact sets and the summable mixed response estimates. In all cases the inverse function theorem is applied after finitely many genuine analytic perturbations have been selected.
