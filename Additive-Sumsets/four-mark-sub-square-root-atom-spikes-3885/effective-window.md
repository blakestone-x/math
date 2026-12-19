# Localized Hecke Sobolev control for four-mark local probabilities

December 19, 2026 UTC. Independently internally audited extension of batch 3878. In its notation, for arbitrary ordinary Betti-vector events in \(d=2\), the total-variation estimate improves to \(O_\epsilon(b^{-25/224+\epsilon})\). Consequently every growing integer \(N\le b^{25/448-\epsilon}\) has \(\Pr(G_b=N)\sim12/(\pi^2 N^2)\), uniformly over integer degrees in the stated sequential sense. This is an effective sublinear window, not the full mesoscopic law.

## Keep the wall mass inside the derivative estimates

Work before conditioning on the sorted weights, on the product of the probability Haar rank-two lattice space and weight torus. Use the exact smoothing and perturbation guards of [3878](https://github.com/blakestone-x/math/blob/3255298e68062c9c84eb160a7e785c95e97c830e/Additive-Sumsets/adaptive-betti-smoothing-and-local-law-3878/theorem.md). Its bad set \(B_\rho\) consists of sorted domain strips and intrinsic displacement walls, with Haar mass \(O(\rho^{1/2}\log^2(2/\rho))\); every fixed-factor enlargement used in transport has that same order. Use fixed enlarged constants big enough that every radius-\(2\rho\) neighbor of a bad point lies in an enlarged set (outside the doubled domain strips, the original proof gives \(\delta\) comparable, shortest length changes by \(1+O(\rho)\), guard radius changes by a bounded factor, and lifted values by \(O(\rho M)\)). Conversely, the radius-\(2\rho\) neighborhood of any of the required finite-factor enlarged sets sits in one further enlargement, with the same Haar bound.

Let \(f_\rho\) be the radius-\(\rho\) smoothing of an arbitrary sorted Betti event indicator, or the radius-\(\rho\) smoothing of the enlarged bad-set indicator used as a majorant. For the former, every derivative of positive order vanishes off \(B_{C\rho}\), where \(C\) is a fixed large factor. Indeed each contributing raw indicator is constant throughout a radius-\(2\rho\) neighborhood there, by the perturbation sign lemma or constant exterior value; in a neighborhood of the base point its smoothed value is that same constant. For the latter every derivative has support contained in the radius-\(2\rho\) thickening of the enlarged bad set, itself in \(B_{C'\rho}\), because the convolution is identically zero away from that support. Derivatives here and below are in fixed invariant Lie directions; any fixed finite family of such directions works. Standard kernel derivative bounds already used in 3878 give \(O_j(\rho^{-j})\) pointwise. Thus every order-\(j\) derivative, \(j\ge1\), satisfies
\[
 \|D^j f_\rho\|_{L^2(\mathrm{Haar}\times\mathrm{torus})}
 \ll_j \rho^{-j+1/4}\log(2/\rho).
\]
The zeroth norm is at most one. Averaging first over weights preserves these inequalities by Cauchy–Schwarz; subtracting the integral leaves positive-order derivatives unchanged.

## Shape evaluation

The normalized cyclic Hecke operator \(T_b^{\rm cyc}\) has centered \(L^2\) norm \(O(\tau(b)b^{-25/64})\) and commutes with the invariant derivatives, as in 3877–3878 ([El-Baz–Huang–Lee](https://arxiv.org/abs/1811.04019) and Kim–Sarnak normalization there). Positive-order derivatives of a smooth function with bounded derivatives have zero mean: differentiate the Haar integral of its group translates. This also holds after torus averaging. Set \(g=T_b^{\rm cyc}(\overline f_\rho-\int\overline f_\rho)\) where a bar denotes torus averaging. In a fixed compact coordinate chart around the identity lattice (real dimension 3), multiply \(g\) by a smooth fixed cutoff equal to one there. Local coordinate derivatives through order two are bounded linear combinations with bounded smooth coefficients of invariant derivatives of orders at most two. Hence the Euclidean local \(H^1\) and \(H^2\) norms are respectively
\[
 O\bigl(\tau(b)b^{-25/64}\rho^{-3/4}\log(2/\rho)\bigr),\qquad
 O\bigl(\tau(b)b^{-25/64}\rho^{-7/4}\log(2/\rho)\bigr).
\]
The zeroth-order term is harmless in both. Use Fourier inversion with a split at frequency \\(\\rho^{-1}\\). Cauchy–Schwarz using the \\(H^1\\) weight inside this ball costs \\(O(\\rho^{-1/2})\\), whereas the \\(H^2\\) weight outside costs \\(O(\\rho^{1/2})\\). Indeed in dimension three their squared weight integrals are respectively \\(O(\\rho^{-1})\\) and \\(O(\\rho)\\). Both bounds cost the same power, so the shape error for either smooth test is
\[
 O_\xi\bigl(\tau(b)b^{-25/64}\rho^{-5/4}\log(2/\rho)\bigr).
\]

## Unchanged conditional-weight bound and balance

The averaged Ramanujan proof of 3878 only uses the uniform pointwise derivative estimates, unchanged here. It keeps the error \(O(b^{-1}\tau(b)\log^2(2b)\rho^{-2})\) for both smooth tests. Raw-to-smooth replacement still costs the Haar bad mass plus the discrepancy for the smooth majorant. Therefore the combined uniform raw-event bound is
\[
 O_\xi\left(\rho^{1/2}\log^2(2/\rho)
  +\tau(b)b^{-25/64}\rho^{-5/4}\log(2/\rho)
  +b^{-1}\tau(b)\log^2(2b)\rho^{-2}\right).
\]
Set \(\rho=b^{-25/112}\). The first two polynomial powers before logarithms and divisors are both \(-25/224\); the third is \(-31/56\), smaller. The explicit TV bound is \(O(b^{-25/224}[\log^2(2b)+\tau(b)\log(2b)])\). In particular it yields the local law whenever \(N^2 b^{-25/224}[\log^2(2b)+\tau(b)\log(2b)]\to0\). The [sub-square-root spike construction](theorem.md) shows that a local law cannot hold across the entire sub-square-root range. Sorting conditions cost the same \(O(b^{-1})\) normalization error as 3878. For the atom result apply the TV estimate to the singleton \(\{G_b=N\}\) and use the independently sharp Haar atom law 3866; choose the TV loss smaller than twice the local-window loss. No claims about a full local law outside the stated range.

This is primarily a quantitative refinement, not a priority claim. The new input is to retain the square root of the wall mass in the Sobolev derivative cost instead of estimating every derivative globally by its supremum.
