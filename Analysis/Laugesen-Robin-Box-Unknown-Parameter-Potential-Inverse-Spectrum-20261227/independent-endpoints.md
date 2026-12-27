# Hearing an interval with independent Robin endpoints and unknown constant potential: twelve heat coefficients suffice

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical audits passed; no priority or external acceptance claim.

## Source and scope

This is an elementary inverse-spectral extension of Laugesen's inverse rectangle theorem for prescribed common nonzero Robin coefficient (arXiv:1905.07658, Thm3.12) and the companion Laugesen-Robin-Boxes-AllDimensions-Unknown-Common-Robin-Coefficient-UniformPotential-Exact-Inverse-Spectral-HeatGerm-Review-20261227.md (12,878 bytes). It permits different and unknown Robin coefficients at both interval endpoints. The principal result is an explicit finite heat-invariant identifiability bound, not a claim to be the first full-spectrum uniqueness theorem for constant-potential Sturm–Liouville operators. General inverse Sturm–Liouville theory and the standard separated Robin heat kernel are prior. Current exact queries for unknown Robin boundary parameters, constant potential, one-spectrum uniqueness and interval heat traces located inverse problems with additional nodal/eigenfunction or partial potential data, not an exact statement using twelve heat coefficients. A conventional negative search cannot certify priority; no direct historical exhaustive review is claimed.

**Theorem.** For any l>0 and any real α,β,V, consider −d²/dx²+V on (0,l) with u'(0)=αu(0) and u'(l)=−βu(l). The first twelve coefficients, through s^11 inclusive, of the analytic germ of s Tr exp(−s²A) at s=0 uniquely determine l,V and the unordered pair {α,β}. Thus the complete spectrum determines these parameters up to reflection. Twelve is sufficient, not claimed optimal. This refers to heat coefficients, not twelve eigenvalues.

## 1. Exact heat germ

The parent half-line proof applies independently to the two endpoints. The integrated correction for each endpoint parameter c is −1/4+(1/2)e^(c²s²)erfc(cs). Consequently, setting a=l/(2√π)>0 and b_c(s)=e^(c²s²)erfc(cs)−1/2, the normalized trace has entire germ

F(s)=e^(−Vs²)[a+(s/2)(b_α(s)+b_β(s))].

This holds for both signs, including negative Robin bound states, with exponentially flat error on the physical positive s axis. The same local cutoff/Duhamel trace-class argument from the parent works because the endpoint boundary conditions are imposed separately by their local kernel; the interior approximation has no endpoint support. A constant V only multiplies by e^(−Vs²). The zeroth coefficient a determines l.

Write E(s)=(F(s)+F(−s))/2 and O(s)=(F(s)−F(−s))/2. Since erfc(z)+erfc(−z)=2 and erf=1−erfc, exact cancellation gives

O(s)/s = (1/2)[e^((α²−V)s²)+e^((β²−V)s²)−e^(−Vs²)], (1)

E(s)=a e^(−Vs²)−(s/2)[e^((α²−V)s²)erf(αs)+e^((β²−V)s²)erf(βs)]. (2)

These formulas are analytic at s=0, including O(s)/s. We will show that the even coefficients through s^6 and odd coefficients through s^11 suffice.

## 2. Recover a signed exponential measure from six odd coefficients

Put r₀=−V, r₁=α²−V, r₂=β²−V. By (1), for k=0,...,5 the odd coefficients determine the moments

m_k=2k! [s^(2k+1)]F = r₁^k+r₂^k−r₀^k.

This is the moment sequence of the finite signed measure μ=δ_(r₁)+δ_(r₂)−δ_(r₀), with at most three distinct support points. Two such signed measures with the same first six moments agree: their difference has at most six atoms; if these have distinct locations x_i, the equations for powers k=0,...,N−1 with N≤6 form the invertible Vandermonde system for the atom weights. Thus the first six moments recover μ uniquely within the class, without requiring any numerical positivity of the moment matrix.

If neither α nor β is zero, r₁,r₂>r₀. The unique negative atom of μ is precisely −δ_(r₀), and the other two positive atoms, counted with multiplicity, recover the unordered pair {r₁,r₂}; equal exponents simply give weight 2. Hence V and {|α|,|β|} already determined. The coefficient s² in E from (2) is −aV−(α+β)/√π, giving the sum of the signed endpoints. The sum and unordered magnitudes determine the unordered signed pair: its possible values are ±(x+y), ±(x−y) for x,y>0. Coincidences when x=y only exchange the endpoints; with unequal magnitudes the four values are distinct. This proves this branch using just the specified coefficients.

If either endpoint is zero, its positive atom cancels the negative atom of μ. Then μ is one positive atom δ_r, r=b²−V, where b denotes the other endpoint (possibly also zero). Conversely a measure with no negative atom is necessarily this branch, because if both endpoints are nonzero, the negative atom is strictly to the left of the two positive atoms and cannot cancel. Therefore this degeneracy is detectable from the same finite moment data.

## 3. One or both Neumann endpoints: four even coefficients finish

In the single-atom branch formula (2) reduces to

Q(s):=e^(−rs²)E(s)=a e^(−b²s²)−(s/2)erf(bs).

From a,r and coefficients of E through s^6, we know coefficients of Q through s^6. Define, for k=0,1,2,3,

D_k=(-1)^k k! [s^(2k)]Q(s),  H_k=(2k−1)D_k.

The Taylor series of erf gives D₀=a and, for k≥1,

D_k=a b^(2k)+ k b^(2k−1)/(√π(2k−1)).

Thus for b≠0 and all k≥0,

H_k=[(2a+1/(√π b))k−a](b²)^k. (3)

For b=0 the sequence is H₀=−a, H_k=0 for every k≥1. Each possible sequence satisfies the order-two constant-coefficient recurrence with characteristic polynomial (z−b²)²: for b≠0 this follows by applying the discrete forward shift S to a degree-one polynomial times (b²)^k, and for b=0 it says H_(k+2)=0, which holds. If two b,c yield the same known H₀,...,H₃, their difference is annihilated by (S−b²)²(S−c²)², a monic order-four recurrence. Hence all subsequent H coincide as well.

For b nonzero, the leading coefficient of the polynomial in k on the right of (3) may vanish exactly when b=−1/(2a√π); even then its constant term −a is nonzero. Thus the sequence is eventually nonzero and lim |H_k|^(1/k)=b²>0. This distinguishes b=0 (identically zero after index zero). It also recovers the magnitude if two nonzero endpoint parameters produce identical H sequences. Finally D₁=a b²+b/√π recovers b itself from the known magnitude. Then V=b²−r. This includes every critical sign/cancellation and proves uniqueness of the degenerate branch using only four even coefficients.

The recurrence proof is solely a finite-data uniqueness argument; no infinite additional heat coefficients are assumed measured. It works with exact real coefficients, including arbitrary negative parameters. Together Sections2–3 prove the theorem. Reflection exchanges the endpoint parameters and exactly preserves spectrum, so the unordered pair is the strongest possible conclusion without labeled endpoint measurements.

## 4. Direct scope and caution

The derivative convention matches the outward Robin condition on both endpoints. The parent proof for a single common coefficient on higher-dimensional boxes is not automatically extended to separate coefficients on each coordinate-face pair; those spectral factors multiply, obscuring the signed exponential measure available in dimension one. Nor is this theorem a general inverse problem for nonconstant potentials. The first twelve Taylor coefficients of the normalized trace are sufficient even though ordinary heat invariants may require infinitely many eigenvalues for exact evaluation. We do not claim stability, optimal data count, finite spectral-prefix uniqueness, external review, or a new first solution to any named source question. No public edits.
