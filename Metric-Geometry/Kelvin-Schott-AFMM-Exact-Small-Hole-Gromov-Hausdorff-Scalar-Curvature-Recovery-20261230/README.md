# Exact small-hole Gromov–Hausdorff distance and scalar curvature recovery

**Status:** six independent internal analytical checks, two per component (comparison/space forms, arbitrary metric and scalar limit, equilateral optimizer). External review and priority remain pending.

[Full manuscript (PDF)](manuscript.pdf) · [Editable LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

For every smooth connected closed Riemannian n-manifold (n ≥ 2), the Gromov–Hausdorff distance to the complement of a sufficiently small open geodesic ball about a is exactly half the least diameter of a balanced unit-direction simplex on its geodesic sphere. Every minimizing simplex is actually geodesically equilateral; the remaining exact optimization is over a compact orientation family.

The first curvature correction recovers **scalar curvature at a point from the GH distance to punctured complements**:

d_GH(M, M minus B_r(a)) = c_n r − c_n Scal_M(a) r³ / (12 n²) + o(r³),

where c_n = √((n + 1)/(2n)). This works for arbitrary smooth Riemannian metrics, not just space forms, and nonorientable closed manifolds.

We also retain the exact curved Jung function in the general dense-subset Hausdorff/GH lower bound, hence exact arcsin/asinh formulas for sufficiently small holes in positive/negative constant curvature. The [AFMM Question 1](https://arxiv.org/abs/2309.16648) local small-density optimal constant is c_n for all closed manifolds.

Prior work includes [Schott 2609.12625v1](https://arxiv.org/abs/2609.12625), whose Euclidean exact result and general manifold first-order upper comparison are credited, and AFMM's topological approach and cited exact Dekster Jung inequality. Karcher interpolation and normal curvature expansion are classical. The new exact local characterization, cubic curvature recovery and optimizer family are scoped separately; we do not claim full curvature tensor recovery, arbitrary hole radii, path distance within the punctured complement, or analyticity of the minimized orientation value.

Compile with `pdflatex manuscript.tex` twice.

### Companion: quartic curvature detector

[Proof and verification](Quartic-Harmonic-Ricci-Derivative-Detector/README.md) · [Four-page PDF](Quartic-Harmonic-Ricci-Derivative-Detector/manuscript.pdf). One order beyond scalar curvature, the quartic term equals −A(H)/(48 cₙ n²), where H is the harmonic cubic component of the symmetrized covariant Ricci derivative and A(H) is a norm defined by maximizing its sum on a rotated regular simplex. It vanishes exactly when H=0. Analytic conformal tori realize arbitrary harmonic cubics at zero-curvature points in n≥3; an explicit example has coefficient −1/(54√2) and an even normalized squared profile not C³ at zero. Two independent analytical audits and a separate realization check passed. This is a distinct extension of the same parent result, not full tensor recovery.
