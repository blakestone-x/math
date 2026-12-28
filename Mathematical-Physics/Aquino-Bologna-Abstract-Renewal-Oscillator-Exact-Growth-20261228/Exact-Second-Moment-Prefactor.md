# Exact dominant second-moment matrix and exponentially small relative error for the alternating random oscillator

Two independent mathematical/source audits passed. No physical device or engineering claim. Builds on [abstract oscillator growth](Annealed-Quenched-Growth.md) and strengthens the annealed result to an exact positive definite rank-one moment limit with exponentially decaying relative error for every waiting law with a nonzero absolutely continuous component. No waiting-time moment or full-support assumptions. Historical priority and external review remain provisional.

## 1. Actual source and prior scope

Aquino–Bologna arXiv:2511.15939v4, https://arxiv.org/pdf/2511.15939 Eq. (7) is the scalar transformed oscillator; Eq. (25) already derives the arbitrary waiting-density second-moment Laplace resolvent; p.5 text adjacent to Fig.3 explicitly recognizes a single positive pole in their examples as setting the exponential growth rate. Thus no novelty claim on deriving that resolvent or the pole interpretation for examples. This companion verifies the unique dominant pole and its actual positive coefficient with an exponential convergence rate for all dwell distributions having any absolutely continuous part, including mixtures and arbitrary unbounded heavy tails. The exact uniform output asymptotic now holds even for compactly supported densities and densities with holes, outside the full-support output proof of the parent.

Classical inputs are explicit: G. Gripenberg, S.-O. Londen, O. Staffans, *Volterra Integral and Functional Equations*, Cambridge 1990, Ch.2 §2.4 half-line Paley–Wiener theorem (publisher chapter DOI10.1017/CBO9780511662805.003, https://www.cambridge.org/core/books/abs/volterra-integral-and-functional-equations/linear-convolution-integral-equations/F74222D7E0BC93A921A2C0142BEE7EBC). The proof below uses the standard convolution inverse for a unit plus an integrable kernel whose Laplace transform has no zeros on the closed right half-plane, also with exponential weights. No general operator renewal or Tauberian theorem novelty is claimed. Parent credits Furstenberg, Loparo–Feng general telegraphic positivity, and Ogura–Martin arXiv1403.6764 Thm7 bounded regenerative cycles. General classical resolvent pole decomposition also belongs to Volterra theory. Our source-specific contribution is the proof that the actual oscillator moment kernel meets the full hypotheses in the entire stated waiting class, including automatic spectral-strip separation despite singular components, with the explicit positive matrix residue. Direct conventional search found the classical Volterra theorem, not a source-specific all-density asymptotic of this form. Parent's prior lane direct WRS 13,749 papers exact2511.15939=0, Aquino Bologna=0, oscillator terms only unrelated; further Diderot gate pending. No absolute priority assertion.

## 2. Exact theorem and coefficient

Let a,b>0, a≠b. Independent successive dwell times have a common probability µ on (0,∞) with a nonzero absolutely continuous component in its Lebesgue decomposition. No moment assumption. Define
 E_c(v)=[[cos(cv),sin(cv)/c],[-c sin(cv),cos(cv)]],
 S=v+w, M=E_b(w)E_a(v),
 K_z(H)=E[e^{-zS} M H M^T] on Sym(2) for Re z>0,
 where v,w iid µ. For real z≥0 the map K_z is strongly positive, by the finite accumulation argument in the parent (or repeat it: for rank-one xx^T, a zero quadratic test on the output would be an analytic identity in w on an accumulating support, impossible by rotation). Parent proves positive per-cycle Lyapunov exponent and r(K_0)>1 via Furstenberg/Jensen, so there exists a unique s>0 with real Perron root r(K_s)=1.

Let L,R positive definite dual and primal Perron eigenmatrices of K_s, with tr(LR)=1, and let P(H)=R tr(LH), the spectral projection onto the simple eigenvalue 1. Put
 m_* = tr(L E[S e^{-sS} M R M^T]) >0.
 This is finite regardless of E S because the exponential tilt suppresses all large durations and M is uniformly bounded.

For a partial cycle define A_t(v,w)=E_a(t) if t<v, and E_b(t−v)E_a(v) if v≤t<v+w. Only used when S>t. Define the finite linear operator
 F(t)(H)= e^{-st} E[A_t H A_t^T; S>t], t≥0,
 ℱ=∫_0^∞ F(t)dt.
 For the actual random oscillator starting with fixed initial covariance H at time 0 in a fresh a-phase, let ℰ_t(H) denote its unnormalized annealed matrix (for rank-one H=xx^T this is E[X(t)X(t)^T]). Then there are constants δ>0,C<∞, depending only on the two frequencies and µ, such that
 || e^{-st} ℰ_t − (ℱ∘P)/m_* || ≤ C e^{-δt}  for every t≥0.
 This is an operator-norm statement on Sym(2), so uniform in initial covariance after dividing by its norm. In particular e^{-st} E[X(t)X(t)^T] = c(x) B_* + O(e^{-δt}||x||²), where c(x)=x^TLx/m_*>0 for every nonzero x and B_*=ℱ(R)>0. The precise limit for scalar output squared is c(x)(B_*)_{11}; for whole phase norm squared it is c(x)tr(B_*). Both are strictly positive. For complex x use real and imaginary parts and add second moments of moduli. No assertion about the random trajectory distribution follows from this second-moment identity.

## 3. Renewal identity and holomorphic kernel

All positive-frequency propagators E_c(v) and inverses are bounded uniformly v, hence complete and partial-cycle propagators have uniform bounds. K_z is holomorphic for Re z>0 by dominated convergence of derivatives, including complex moment space. Let K denote the exponentially tilted operator-valued measure on (0,∞),
 K(du)(H)=E[e^{-sS} M H M^T; S∈du].
 Its transform is K_{s+z}; it has finite exponential weighted variation for each weight exponent less than s. Define U(t)=e^{-st} ℰ_t. Conditioning on the first full cycle gives right-convolution renewal identity
 U(t)=F(t)+∫_{(0,t]} U(t−u)∘K(du).
 Consequently \hat U(z)=\hat F(z)∘(I−K_{s+z})^{-1} for Re z>0. Parent already supplies uniform boundedness of U(t) for this support class, so the transform exists; no reliance on a formal series outside convergence. The source Eq25 is an equivalent exact moment transform. F is bounded by Ce^{-st}, and right-continuous with extension zero to t<0, including when S has atoms (use convention S>t for incomplete cycle). Actual U is continuous on t≥0 by bounded-coefficient ODE uniform finite-horizon norm and pathwise continuity; extend zero to t<0 for transform arguments. Convolutions below are causal, with composition ordering as in this identity.

## 4. No other boundary poles: unital CP equality

Normalize the dual moment map on all complex 2×2 matrices, not merely the real symmetric subspace. Write B(v,w)=L^{1/2} M L^{-1/2}. Define
 T_z(Z)=E[e^{-(s+z)S} B^* Z B].
 It is a similarity conjugation of the complex-linear transpose-dual of K_{s+z} on symmetric matrices, since B real. Thus the transpose dual on complex symmetric matrices embeds into this larger complex matrix operator. T_0 is unital (T_0(I)=I) by K_s^*(L)=L, and has faithful invariant density ρ=L^{1/2} R L^{1/2}>0 with trace1. That is tr(ρ T_0(Z))=tr(ρ Z), by direct cancellation and K_s(R)=R.

For Re z>0, T_z is a strict contraction in complex operator norm. Indeed consider V_z: C²→L²(µ⊗µ,C²) defined by (V_z x)(v,w)=e^{-(s+Re z)S/2} Bx. Then T_z(Z)=V_z^* [e^{-i Im z S}Z] V_z. Since T_{Re z}(I)=V_z^*V_z<I in positive definite order (difference integrates a strictly positive scalar times invertible B^*B), ||V_z||²<1. Hence I−T_z invertible, and so is I−K_{s+z} on complex Sym(2).

Now suppose θ real, T_{iθ}(Z)=Z≠0 for a complex 2×2 matrix Z. With V=V_0 an isometry, define the multiplication operator W=e^{-iθS}Z on the L² space. Then
 T_0(Z^*Z)−Z^*Z = V^* W^*(I−VV^*) W V ≥0.
 Pairing with faithful density ρ shows its trace against ρ vanishes, thus the operator is zero. It follows (I−VV^*) W V=0, or W V=V Z since V^* W V=Z. Pointwise almost everywhere in the dwell pair, this is
 e^{-iθ(v+w)} Z B(v,w)=B(v,w)Z.                     (1)
 Continuity extends it to µ-support pairs. In each real variable both sides are real analytic functions with complex coefficients. The support has a finite accumulation point because its absolutely continuous component is nonzero. Fixing either support variable and then the other, analytic continuation gives (1) for **every real v,w**, including zero.

If Z is invertible, taking determinants uses det B=1 and gives e^{-2iθ(v+w)}=1 for all v,w, hence θ=0. If Z has rank one, (1) implies ker Z is a common invariant *complex* line of every B(v,w). Conjugating by L^{-1/2} and setting one variable zero gives a common invariant line of E_a(v) and E_b(w). Their infinitesimal generators [[0,1],[-a²,0]] and [[0,1],[-b²,0]] have eigenlines spanned by (1,±ia) and (1,±ib), respectively, with none common since a,b positive unequal. Contradiction. Therefore I−T_{iθ} invertible for θ≠0. This proves no other imaginary-axis pole for the symmetric matrix transform. At zero K_s is strongly positive on Sym(2), so eigenvalue1 is simple there; its holomorphic continuation has derivative at zero −m_* (differentiate eigenvector relation and pair L). Hence the Laurent principal part is
 (I−K_{s+z})^{-1} = P/(m_* z)+ analytic remainder near 0.       (2)
 No claim about full complex rank-one density beyond what is needed for this proof.

## 5. Removing any singular waiting component

Write µ=µ_ac+µ_sing, finite positive subprobabilities, with µ_ac mass>0. Split K=K^s+K^a according as both dwell draws belong to the singular subprobability product, or at least one belongs to its absolutely continuous complement (formally split the product measures). The duration measure of the latter event is absolutely continuous: a convolution with an absolutely continuous factor is absolutely continuous. The matrix density of K^a exists entrywise since M is bounded; its exponentially weighted L¹ norm finite for any exponent <s.

The singular part K^s can be eliminated by a causal convolution inverse. At z=0 in the same normalized dual representation, the positive map T^s_0 satisfies T^s_0(I)< I: the missing part has positive mass and integrates strictly positive definite B^*B with e^{-sS}. By continuity there are δ_0∈(0,s) and q<1 with T^s_{−δ_0}(I)≤qI. All convolution powers of K^s are positive maps on PSD matrices, and their exponentially weighted total variation norm decays geometrically (up to fixed similarity/finite-dimensional norm constants):
 ∫ e^{δ_0 u} ||(K^s)^{*n}||(du) ≤ C q^n.
 For detail, in normalized dual coordinates, a positive operator Φ on Hermitian matrices has operator norm ≤||Φ(I)|| in the order-unit norm, and on all complex matrices a harmless factor 2 suffices by decomposition into Hermitian parts. For any partition, sum of norms of positive increments is bounded by C times trace of their integrated image of I. Apply to weighted positive operator measure of the nth convolution power. Its total map is (T^s_{−δ_0})^n (composition order reversal under dual does not matter for powers), sending I to ≤q^n I. Fixed similarity and complexification preserve bounded constants. This proves asserted variation bound, not merely spectral radius at a scalar parameter.

Thus A=Σ_{n≥0}(K^s)^{*n}, including δ_0^{Dirac} I as n=0, is a matrix measure with finite δ_0 exponential weighted variation and transform Ahat=(I−Khat^s)^{-1} for Re z≥−δ_0. (Use δ_0^{Dirac} solely to denote the Dirac atom at time zero; distinguish the exponent δ_0.) Put W=A*K^a, a matrix density with exponentially weighted L¹ norm at δ_0. Exact factorization:
 I−Khat(z)=(I−Khat^s(z))(I−What(z)),
 (I−Khat(z))^{-1}=(I−What(z))^{-1} Ahat(z).
 Here Khat(z)=K_{s+z}; all multiplication orders displayed are essential. The no-zero and simple-pole assertions on Re z≥0 transfer to I−What because I−Khat^s is everywhere invertible in this strip. This argument covers purely AC laws too with K^s=0.

## 6. A genuine zero-free strip and weighted Volterra inversion

Let D(z)=det(I−What(z)). For real parts in a compact interval [−δ_0/2,B], What(z)→0 uniformly as |Im z|→∞: the family e^{-x t}W(t) with x in this compact interval is compact in L¹ by dominated continuity, and uniform Riemann–Lebesgue follows from finite nets. For x≥B, ||What(z)||≤∫e^{-B t}||W(t)||dt→0 as B→∞, because W is a density with no mass at zero. Thus nontrivial potential zeros in Re z≥−δ_0/2 lie in a fixed bounded rectangle. By Section4 the only zero on closed positive half-plane is z=0, and it is simple by (2) and analytic nonzero factor determinant from Section5. Analyticity, isolation of the simple zero and compactness imply existence of δ_1∈(0, min(δ_0/2,1)) so that D has no zeros in Re z≥−δ_1 except the simple zero at0. No uniform rate in µ or a,b is asserted.

The determinant is a polynomial in matrix entries of What with constant term1, so D(z)=1+dhat(z) where d is an exponentially weighted L¹ scalar kernel. Since D(0)=0, ∫d=−1. The scalar primitive
 g(t)=1+∫_0^t d(u)du=−∫_t^∞ d(u)du
 is itself exponentially weighted L¹, for instance at δ_1, by Fubini with the stronger δ_0 weight. Its Laplace transform is D(z)/z for Re z>0, extended analytically through0. Consequently
 ~D(z)=(z+1)D(z)/z=1+Laplace[d+g](z)
 is analytic and nonvanishing on Re z≥−δ_1, including z=0 where it equals D′(0)≠0; the artificial zero z=−1 lies outside this region. The half-line Paley–Wiener convolution inverse theorem applied after multiplying the kernel d+g by e^{δ_1 t} yields
 ~D(z)^{-1}=1+\hat h(z)
 with h exponentially weighted L¹ at δ_1. This is exactly the classical theorem (unit plus convolution kernel invertible under nonvanishing Laplace transform), not a contour shift assuming unproved Fourier integrability.

Adjugate(I−What) is I plus transform of an exponentially weighted L¹ matrix density, again polynomial convolution. Hence ~D^{-1} adjugate(I−What) Ahat is the transform of a matrix measure J with finite exponentially weighted total variation at δ_1. The exact full resolvent transform is
 (I−Khat(z))^{-1}=(1+1/z) Jhat(z).
 Comparing at z→0 with (2), Jhat(0)=P/m_*. Invert this identity on the positive halfline:
 resolvent measure = J(du)+ [∫_{[0,u]} J(dv)]du,
 since 1/z is transform of Lebesgue measure on [0,∞). The inner primitive converges exponentially in norm to Jhat(0) and differs by ≤C e^{-δ_1 u}. This formula is valid as locally finite matrix measures (each component has Laplace transform for Re z>0). It applies unchanged if J has singular atoms.

## 7. Actual time-domain asymptotic and strict positivity

From the exact renewal equation and the resolvent,
 U(t)=∫_{[0,t]} F(t−u)∘J(du)
      +∫_0^t F(t−u)∘[∫_{[0,u]}J(dv)]du.
 To justify equality at every time instead of almost every time, both sides are right-continuous for t≥0: F extended by zero on negative times is right-continuous and bounded on compact sets; integrate against the locally finite measures using dominated convergence on a slightly larger compact. Actual U right-continuous by Section3. Laplace-transform uniqueness gives almost-everywhere equality; right continuity upgrades to every time.

The first term has norm O(e^{-δ_1 t}) since ||F(v)||≤Ce^{-sv}, δ_1<s, and J has finite δ_1 weighted total variation. Substitute Jhat(0) into the second term; error bounded by ∫_0^t C e^{-s(t−u)} e^{-δ_1 u}du=O(e^{-δ_1 t}). Extending the remaining integral of F from [0,t] to [0,∞) introduces O(e^{-st}). We obtain
 U(t)=ℱ∘Jhat(0)+O(e^{-δ_1t})=ℱ∘P/m_*+O(e^{-δ_1t})
 in matrix operator norm, proving the claim with δ=δ_1.

Finally R>0 and every A_t on S>t is invertible with uniformly bounded inverse, so F(t)(R) is positive definite for any t with P(S>t)>0. In particular for all t in a small interval adjacent to0 (S>0 almost surely). Thus B_*=ℱ(R)>0. m_*>0 and L>0 already established. The exact coefficient is strictly positive for each nonzero x regardless of any gaps in dwell support. No assumption on regularity beyond a nonzero absolutely continuous part is required; in particular Mittag–Leffler and other infinite-mean densities satisfy the hypotheses, while the parent demonstrates atomic counterexamples outside them.

The theorem is for a mathematical linear oscillator with switching; it neither implies practical acceleration or heating nor makes a device design claim. It is an application of classical positive matrix and Volterra theory with an explicit source-specific spectral verification and residue, not a new generic renewal theorem.


[Geometry audit](Audit-Geometry.md) · [Hypercube audit](Audit-Hypercube.md).
