# Alternate ambient-form proof and synchronized finite-cutoff Green–Kubo identity

Mathematical companion, December 27, 2026. Two independent internal cold mathematical and source audits passed. The [previous public proof](../README.md) already resolves the interval Eq51=52 identity and absolute convergence; this alternate form argument and synchronized finite-cutoff extension are not a second named solution. No claim to resolve microscopic NESS correlation conjecture, actual physical device, or first priority.

## Source and priority

Aritra Kundu, Cédric Bernardin, Keji Saito, Anupam Kundu, Abhishek Dhar, Fractional equation description of an open anomalous heat conduction set-up, arXiv:1808.10870v1, https://arxiv.org/pdf/1808.10870#page=18, published J. Stat. Mech. (2019), DOI 10.1088/1742-5468/aaf630. Section 4.3 physical page 18, directly read in displayed PDF, gives Eqs. (51)–(55) and explicitly leaves equality of (51) and (52) open for every fractional exponent β∈(1/2,3/2). Their β=1 elementary check, numerical β tests and fractional eigensystem are prior. Their Eq. (57), physical page 20, a different microscopic steady-state energy-correlation conjecture, is not addressed. Aritra Kundu's 2019 dissertation chapter 4 repeats the open zeta identity and separately the correlation conjecture (https://thesis.icts.res.in/sites/default/files/2019-04/dissertation%28Aritra%20Kundu%29.pdf). Conventional targeted searches for source ID, authors, equation numbers and zeta/Green–Kubo identity revealed no later exact proof, and live blakestone-x/math commit searches for 1808.10870, Kundu Bernardin Saito, fractional Green Kubo returned zero. Specialty archive direct coverage incomplete; no first-priority claim. Rank-one constrained quadratic minimization/Schur complement and compact self-adjoint spectral theorem are classical tools, not discoveries of this paper.

## 1. Exact source formulation

Let λ_l=(πl)² for positive integer l, and use only odd l=2m+1, m≥0. Put a_m=λ_(2m+1)^β, w_m=λ_(2m+1)^(β−1). Source Eq. (55) defines μ_(2k+2) as the ordered roots in the open gaps between consecutive a_m of

Σ_m 1/(a_m−μ)=0.

Eqs. (53)–(54) give χ_(2k+2,2m+1)=d_k/(a_m−μ_(2k+2)), where d_k=[Σ_m (a_m−μ_(2k+2))^−2]^−1/2. In the proof index these roots by k≥0 and denote them μ_k, χ_k. The two source right-hand sides become

E51 = 1/[8 (2^(2β)−1) (2π)^(-2β) ζ(2β)],

E52 = 8(1−2^(2β−4)) π^(2β−4) ζ(4−2β)
      −8 Σ_k μ_k^−1 Σ_m Σ_j w_m w_j χ_(k,m) χ_(k,j).

The theorem is E51=E52 for every β∈(1/2,3/2) with convergence of all series as written; even the triple absolute sum of the second term is finite there. In addition, a coupled finite mode regularization gives a well-defined cancellation-resolved value for every β>0, specified in §5; this does not assert ordinary zeta-series convergence outside the source interval.

## 2. Explicit constrained inverse and complete eigensystem

We work on H=ℓ²(N_0), real notation (complex analog with conjugates). Let D=diag(a_m). Since a_m≍(m+1)^(2β), β>1/2 implies S=Σ_m a_m^−1<∞. Define form domain V={x:Σ_m a_m |x_m|²<∞}, with energy inner product. Every x∈V has absolutely summable coordinates by Cauchy–Schwarz. Let V0={x∈V:Σ_m x_m=0}, a closed energy hyperplane. It is dense in H: approximate a finite vector by adding a block of M entries, each equal to minus its coordinate sum divided by M, arbitrarily far past its support; squared ℓ² error equals sum²/M→0, and each approximation has finite support and zero sum. Thus V0 defines a densely defined closed strictly positive form, not a closed codimension-one subspace of ℓ². This distinction is important.

Let v=(a_m^−1)_m∈V. The inverse of the constrained form operator is exactly

C = D^−1 − (v⊗v)/S.

Indeed given f∈H, x=Cf has coordinates f_m/a_m−c/a_m with c=(Σ_j f_j/a_j)/S. The vector belongs to V0, and for all y∈V0 the energy pairing Σ a_m x_m y_m=Σ f_m y_m since Σ y_m=0. This verifies inverse variationally, including the constraint. C is positive by Cauchy–Schwarz, self-adjoint and compact (diagonal tending to zero plus rank one). If Cf=0 then f_m=c for all m, impossible in ℓ² unless zero, so C injective. The compact spectral theorem gives an orthonormal basis of eigenvectors with strictly positive eigenvalues 1/μ.

For an eigenvector x, Cx=x/μ implies (a_m−μ)x_m=−μ c, with c=(Σ x_j/a_j)/S, constant in m. If μ equals a_m, then c=0, x is supported on that single index, and since x=C(μx) belongs to V0, it vanishes, impossible. Also if c=0 away from a pole, all coordinates vanish. Therefore x_m is a common nonzero multiple of (a_m−μ)^−1 and its zero-sum constraint is exactly Eq. (55). Conversely any root away from poles gives a vector in V0 because Σ a_m/(a_m−μ)²<∞; for y∈V0 its energy pairing is μΣ x_m y_m, so it is an eigenvector of the inverse. Normalize by d_k to recover Eqs. (53)–(54) up to irrelevant signs.

The root series converges absolutely and locally uniformly away from poles because Σ1/a_m finite. Its derivative is strictly positive between poles, with uniform convergence on compact subintervals. In each gap (a_k,a_(k+1)) it tends to −∞ at left endpoint and +∞ at right, since other terms stay finite nearby. There is one and only one root in each gap, none below a_0 (all terms positive). This proves precisely the ordering and completeness of the source's even branch without requiring assumptions on the odd branch. In particular the vectors χ_k are an orthonormal basis of H because they exhaust nonzero eigenvectors of injective compact C.

## 3. Evaluation of the spectral quadratic form

Initially for finitely supported w, Parseval in the basis just proved yields

Σ_k μ_k^−1 |Σ_m w_m χ_(k,m)|²
= ⟨w,Cw⟩
= Σ_m w_m²/a_m − (Σ_m w_m/a_m)²/S.

Now w_m=λ_m^(β−1) in the odd-index notation; it need not belong to ℓ². Instead Σ w_m²/a_m=Σ_odd λ_l^(β−2)<∞ exactly when β<3/2. The numerator Σ w_m/a_m=Σ_odd λ_l^−1 is absolutely convergent. Let w^(N) be truncations. For any finitely supported z, the spectral sequence (μ_k^−1/2 ⟨z,χ_k⟩)_k has squared norm ≤Σ z_m²/a_m. Hence the sequences for w^(N) are Cauchy in ℓ², with coordinate limit the desired inner product, which is individually absolutely convergent by weighted Cauchy–Schwarz because χ_k∈V. Their squared norms converge to the right side above by the energy convergence and absolute sum. This extends the spectral equality rigorously to all β in the source range, including w outside ℓ². The double inner series over m,j is the square of an absolutely convergent real series.

For completeness the entire triple sum converges absolutely. Write s=2β∈(1,3) and n=k+1. Then a_m=π^s(2m+1)^s, w_m≍(m+1)^(s−2), μ_k between a_k,a_(k+1), so μ_k≍n^s. The normalization satisfies d_k≤a_(k+1)−a_k=O(n^(s−1)), and each |χ_(k,m)|≤1. For m comparable to k, exclude m=k,k+1 and use the power mean-value estimate |a_m−μ_k|≥c n^(s−1) min(|m−k|,|m−k−1|). Summing their |wχ| contributes O(n^(s−2) log(n+1)); the two nearest terms contribute O(n^(s−2)). For m+1≤n/2, |a_m−μ_k|≥c n^s for all sufficiently large n, so contribution ≤C n^−1 Σ_(m+1≤n/2)(m+1)^(s−2)=O(n^(s−2)), using s>1. For m+1≥2n+2, denominator ≥c(m+1)^s, contribution ≤C n^(s−1) Σ_(m+1≥2n+2)(m+1)^−2=O(n^(s−2)). Finite remaining small indices are harmless; comparability bands can overlap without harm. Thus Σ_m |w_m χ_(k,m)|≤C n^(s−2)(1+log n). Consequently Σ_k μ_k^−1(Σ_m|w_mχ_(k,m)|)²≤C Σ_n n^(s−4)(1+log n)²<∞ because s<3. All interchanges, if interpretation requires them, are therefore justified.

## 4. Exact cancellation

Use the elementary sums over positive odd integers:

Σ_m w_m²/a_m = π^(2β−4)(1−2^(2β−4)) ζ(4−2β);
Σ_m w_m/a_m = π^−2 (1−2^−2) ζ(2)=1/8;
S = π^(-2β)(1−2^(-2β)) ζ(2β)
  = (2^(2β)−1)(2π)^(-2β) ζ(2β).

The first term of E52 is precisely eight times the first sum in the quadratic form. It cancels, leaving eight times the square of 1/8 divided by S, namely 1/(8S)=E51. All values are finite and positive in β∈(1/2,3/2). For β=1 the value equals 1, in agreement with the ordinary diffusive case. This proves the full source §4.3 conjectured mathematical identity, rather than a selected numerical exponent.

## 5. Universal finite-cutoff and exact cancellation regularization

There is a simple statement independent of power laws. For any finite N, positive diagonal A=diag(a_0,…,a_(N−1)), and arbitrary real w, constrain to sum x_i=0. The inverse of the restricted quadratic form, regarded as an operator on the ambient Euclidean space with zero action on constant vectors, is

C_N=A^−1−A^−1 1 1^T A^−1/(1^T A^−1 1).

The same direct calculation as §2 gives this identity without any asymptotic assumption (N=1 yields the zero operator). Its nonzero eigenvalues are 1/μ_k,N, from N−1 roots of the finite pole sum when a_i distinct, and the eigenvectors are the finite versions of source Eqs. (53)–(55). Therefore, for the actual odd mode powers and every β>0, define the coupled cutoff difference

R_N(β)=8 Σ_(m<N) w_m²/a_m
       −8 Σ_(k<N−1) μ_k,N^−1 (Σ_(m<N) w_m χ_k,N,m)².

Exactly
R_N(β)=8(Σ_(m<N) λ_(2m+1)^−1)² / Σ_(m<N) λ_(2m+1)^−β.

As N→∞ the numerator converges to 1/8; denominator tends to S finite for β>1/2, diverges for 0<β≤1/2. Thus the regularized difference equals E51 for every β>1/2, including β≥3/2 where the individual infinite positive terms diverge, and equals 0 for 0<β≤1/2. This is a synchronized cutoff in both the pole equation and quadratic form; it is not an assertion of analytic continuation in β or of the ordinary unconstrained infinite expression outside (1/2,3/2). At β=1/2, S_N∼(1/(2π)) log N so R_N∼π/(4 log N); at 0<β<1/2, S_N∼(2π)^(-2β) N^(1−2β)/(1−2β), giving R_N∼(1−2β)(2π)^(2β) N^(2β−1)/8. These are exact leading finite cutoff asymptotics by the integral test. For β>1/2, R_N converges with error O(N^−1+N^(1−2β)), constants depending on β, since the numerator tail is O(N^−1) and denominator tail O(N^(1−2β)). No interchanging divergent sums.

## 6. Scope

The proof identifies the fluctuation expression as a rank-one boundary-constrained form inverse and exactly evaluates it for arbitrary fractional powers in the original convergence range. It also explains why finite synchronized cutoffs agree despite potentially divergent separated pieces. This does not establish equality of the physically defined microscopic finite-chain observables in Fig. 6, prove Eq. (57) NESS correlation, or supply a microscopic derivation for arbitrary β. The mathematical operator and the source formula are the objects of this result. Independent review and specialty priority checks remain required.
