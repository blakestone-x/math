# The cyclic Haar Fourier-ratio coefficient is not a spectral invariant: strict cospectral bipartite witnesses

Blake Stone, December 25, 2026. Short additive candidate proof for the existing arbitrary-row cyclic Haar-phase theorem, not a new claimed resolution of the original Gupta–Iosevich Q11.3. No change to that exact audited manuscript is needed. Intellectual scope: this establishes the sentence that its ratio comparator can depend on incidence structure rather than spectrum alone; the earlier different fourth-moment witness established only that the entire coefficient law need not be spectral, not different first absolute moments.

Let \(a,b\ge2\) be fixed integers, with at least one even; swap the parts to assume b even. Let \(m=ab\). For n sufficiently large compare graphs \(G_n=K_{1,m}\) padded by isolates to n vertices and \(H_n=K_{a,b}\) padded by isolates to n vertices. Their adjacency spectra are exactly the same for each n, namely \(+\sqrt m,-\sqrt m\) and n−2 zeros: a complete bipartite graph's adjacency matrix has nonzero eigenvalues equal to ±square root of the product of part sizes. Both Frobenius norms equal \(\sqrt{2m}\).

By the fixed-finite-graph corollary of the cyclic arbitrary-row Haar-phase law, for uniformly random cyclic relabeling \(\sigma\), their FR/n limits in probability and L¹ are respectively
\[
 L_G=\frac{E|U^\top A_{K_{1,m}}V|}{\sqrt{2m}},\qquad
 L_H=\frac{E|U^\top A_{K_{a,b}}V|}{\sqrt{2m}},
\]
where all U,V coordinates are independent uniform unit-circle phases. The centered matrix projection can be dropped here because its normalized Frobenius loss tends to zero as the finitely many nonisolated vertices are padded by more isolates.

**Proposition.** \(L_G>L_H\). Thus every such fixed pair gives distinct typical linear Fourier-ratio coefficients despite identical adjacency spectra at every n. In particular \(K_{1,4}\) and \(K_{2,2}\sqcup K_1\), each padded with matching further isolates, are a concrete minimal-sized witness in this family.

Proof. Write \(S_j=\sum_{i=1}^j Z_i\) for independent uniform unit-circle summands (different displayed copies use independent summands). Let \(J(t)=E[e^{it\Re Z_1}]=E\cos(t\Re Z_1)\), the real even Bessel \(J_0(t)\). By rotational invariance and independence, the unnormalized star form
\(U_0\sum_{j=1}^m V_j+V_0\sum_{j=1}^m U_j\)
has exactly the law of \(S_{2m}\): conditional on the two center phases, each rotated array of leaf phases is iid uniform, independent of the other. Its real-part characteristic function is \(J(t)^{2m}\).

For the complete bipartite form, split the first and second phase vectors by part. It has the law of \(S_a S'_b+\widetilde S_a\widetilde S'_b\) with four independent phase sums. Conditional on \(S_a\), the real-part characteristic function of one product is \(J(t|S_a|)^b\), because \(S'_b\) is independent circular and is sum of b independent unit phases. Consequently the real-part characteristic function of the full complete bipartite form is
\[
 \left(E\,J(t|S_a|)^b\right)^2.
\]
Since b even, the map \(z\mapsto z^b\) is convex and nonnegative for real z, and Jensen gives
\[
 E\,J(t|S_a|)^b\ \ge\ [E J(t|S_a|)]^b
 = J(t)^{ab}=J(t)^m.
\]
The equality for the expectation uses circular invariance of \(S_a\): conditional on its modulus its angular average of the characteristic function is \(J(t|S_a|)\), and its unconditional real-part characteristic function equals \(J(t)^a\). As m even (b even), both sides are nonnegative, so after squaring the complete bipartite characteristic function is ≥ the star's at every real t. For small t>0 the inequality is strict: \(|S_a|\) is nonconstant since a≥2 (positive-probability phase neighborhoods yield all nearly aligned versus one approximately opposite), bounded by a, and \(J(u)=1-u^2/4+O(u^4)\) with derivative \(-u/2+O(u^3)\), strictly decreasing for sufficiently small positive u. The derivative expansion follows by differentiating \(E\cos(u\Re Z_1)\) over bounded phases; \(E(\Re Z_1)^2=1/2\). Thus \(J(t|S_a|)\) is nonconstant for all sufficiently small positive t and strict Jensen for \(z^b\), b≥2, yields strict inequality. Taking small t also gives both sides positive.

For any integrable real Y, the identity
\[
 E|Y| = C\int_0^\infty \frac{1-E\cos(tY)}{t^2}\,dt,\qquad
 C=\left[\int_0^\infty(1-\cos u)u^{-2}\,du\right]^{-1}>0
\]
follows from scaling the nonnegative integrand and Tonelli; finiteness of the constant follows boundedness of the integrand near zero and O(u^-2) at infinity. Apply this identity to real parts of the two bounded circular-invariant forms. The pointwise characteristic-function comparison implies \(E|\Re H|<E|\Re G|\), with strictness from the positive-length interval of strict characteristic inequality. Finally for circular-invariant complex Z, \(E|\Re Z|=(2/\pi)E|Z|\) by averaging over angle (valid also for atom at zero). The same Frobenius denominator then gives \(L_H<L_G\), as claimed. \(\square\)

This proof does not give a closed elementary formula for either mean absolute value, only their strict difference via characteristic ordering. It does not claim all cospectral graph pairs have different coefficients, or that the Gaussian spectral-chaos target is invalid under its row-delocalization assumptions: these finite-edge padded sequences are intentionally localized. The same argument for all b even and a≥2 includes \(K_{1,2k}\) versus \(K_{2,k}\) with k≥2 by using the part of size two as b.

Classical Bessel characteristic functions, Jensen, rotational invariance and the absolute first-moment integral are credited; the specific conclusion concerns the entrywise comparator from our same-day cyclic approximate Haar law. Prior screening of original source and cyclic/Steinhaus random-label queries was clear provisionally; this is an additive corollary of the same research direction, not an independent historical conjecture. Independent mathematical and supplemental prior audit required before any public novelty claim.
