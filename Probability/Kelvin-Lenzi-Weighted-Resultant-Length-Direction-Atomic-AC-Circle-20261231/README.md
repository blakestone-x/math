# Conditional independence of weighted resultant length and direction

An extension of Jacopo Lenzi's [December 24, 2026 preprint](https://arxiv.org/html/2612.40526v1), which already solves the equal-weight all-Borel problem.

For independent identically distributed unit vectors with arbitrary positive deterministic weights, ask whether resultant length and direction are independent above a fixed length threshold.

## Results

1. **Any atom:** complete classification without assuming the rest of the law is discrete. The possibilities are finite separated point populations or symmetric antipodes. Exact threshold for unequal antipodal masses is given.
2. **Any absolutely continuous component on a support-component span sphere:** the entire normalized component is uniform on that sphere. No initial density regularity, boundedness below, or absence of a singular remainder is assumed.
3. **Two unequal weights on the circle:** complete all-Borel classification, even for purely singular input laws. Exchangeability forces every sufficiently high angular Fourier coefficient to vanish, permitting an absolute-continuity bootstrap. The result also applies to any two-dimensional support component in higher ambient dimension.
4. **Classified mixtures:** all uniform sphere components have a common dimension. The minimum cutoff allowing two spheres, the orthogonality boundary, and recovery of population weights from retained direction weights are explicit.

The principal mechanism for arbitrary sample size is an absolute-continuity bootstrap, an exact weighted fibre covariance, a viscosity equation for a power of the unknown density, and a tangent-barrier contradiction excluding proper support. The two-sample circular proof instead uses Fourier annihilation.

Lenzi's equal-weight theorem, support geometry, near-aligned product estimate, and final arithmetic–geometric-mean method are credited, along with Bingham and Kent–Mardia–Rao's earlier unweighted circle results.

**Remaining open:** general purely singular nonatomic weighted components in higher dimensions and arbitrary sample sizes on the circle. No claim of full all-Borel weighted classification, independent external acceptance, or established priority.

## Files

- `paper.tex` — complete analytical proof.
- `paper.pdf` — compiled manuscript.
- `VERIFICATION.md` — independent review scope and prior-art checks.

Internal independent analytical audits passed. Build with `pdflatex paper.tex` twice. This is not a formal proof-assistant certification.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
