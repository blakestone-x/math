# Parity of signed distance energy and exact isolated-shell deficit

For the signed mass-one Euclidean distance energy \(M(X)\), equality in the classical mean-width bound forces every full-dimensional compact set in even dimension to be a solid ellipsoid. In odd dimension at least three, any arbitrarily sparse sequence of complete concentric shells approaching the outer sphere has exactly the same energy supremum as the full ball. For concentric-shell sets that accumulation condition is necessary and sufficient.

The proof identifies a unique distributional limit of maximizing sequences, with Fourier transform \(\cos|\xi|\); its support is the whole ball in even dimension and only the sphere with normal derivatives in odd dimension.

A separate exact theorem computes the gap for \(X_h=B(0,1-h)\cup S^{d-1}\) in every dimension \(d\ge2\):
\[
b_d-M(X_h)=b_d\left[h-\frac{(\int_0^h g)^2}{\int_0^h g^2}\right],
\]
where \(g(s)=\Pr(\omega_1>1-s)\) and \(\omega\) is uniform on the sphere. The sharp leading coefficient is \(b_d((d-1)/(d+1))^2\). In odd dimension the same exact formula holds when the inner ball is replaced by arbitrarily sparse concentric shells accumulating at the inner radius.

Source: Finch [arXiv:2611.31045v2](https://arxiv.org/abs/2611.31045v2), Proposition 3.4. He already answered the planar convex-body equality question; our earlier Meckes work also established the general p=1 ellipsoidal hull criterion. The distinct contributions are compact-support parity, exact radial-shell equality, and the isolated-shell gap formula. No general odd compact sufficiency or hollow-ellipse positivity threshold claim.

Two independent internal mathematical audits passed for each theorem. Not peer reviewed or fully Lean-formalized.

[Manuscript PDF](manuscript.pdf) · [TeX](manuscript.tex)
