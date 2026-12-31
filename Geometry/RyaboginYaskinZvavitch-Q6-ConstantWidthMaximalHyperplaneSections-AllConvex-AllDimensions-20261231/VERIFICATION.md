# Verification and source scope — 2026-12-31

## Exact claim

Question 6 in Ryabogin–Yaskin–Zvavitch, *Harmonic Analysis and Uniqueness Questions in Convex Geometry* (2013), §4 p.7, asks whether a convex body in R³ whose maximal sections have constant width is a ball. The paper proves this for every convex body with interior, without curvature or smoothness hypotheses, and the same statement for maximal hyperplane sections in every d ≥ 4. The width can vary by section direction; selecting one constant-width optimizer suffices because all maximizing parallel slices are translates. It does not treat arbitrary codimension in the constant-width problem.

## Proof checks

Independent mathematical audits: root, prior-research lane and proof lane independently reconstructed the full nonsmooth dimension-three proof (the exact mixed-area derivative, first-harmonic cancellation, uniform coercivity, compact limit and almost-everywhere support stationarity, including the saturation contradiction). The smooth special case was independently reconstructed earlier by root, prior and proof lanes. The higher-dimensional argument and strict-convexity reduction were independently checked by root and proof lane; the geometric conclusions use the established maximal-transversal theorem. This is a written mathematical proof; no Lean formalization of the full theorem is asserted.

Key audit points:
- Uniform offset Lipschitz bound follows from an exact mixed derivative and planar Fourier coercivity after removing the translation mode. Curvature bounds are used only for the smooth approximants' local IFT and not in the Lipschitz constant. For an arbitrary body the theorem only asserts existence of one Lipschitz selector; strict convexity makes it unique.
- Constant-width maximizers imply strict convexity of the ambient body. Interior slice support data are locally Lipschitz. The chosen normal slopes can be measurable without unique ambient supporting normals. Weak mixed-area stationarity selects slopes with exact zero weighted mean.
- The width gradient identity is valid almost everywhere by Rademacher and two-sided supporting inequalities. Its fixed-sign integral contradiction covers the possibility of saturation q b = r²; it does not assume positive curvature.
- For d ≥ 4 the three-dimensional analytic step is unnecessary: the prescribed-plane maximal-transversal theorem propagates ambient width from a diameter pair. The normal-concurrence mechanism then finishes all dimensions.

## Prior and scope checks

- Actual source: https://www.math.kent.edu/~ryabogin/RYZ.pdf , Question 6, p.7 (PDF page 7). The exact requested maximal-section hypothesis is present.
- Makai–Vrećica–Živaljević, *Plane sections of convex bodies of maximal volume*, Discrete & Computational Geometry 25 (2001), pp. 33–49, Theorem 6 and the prescribed-plane consequence of Theorem 4, credited explicitly.
- F. Nazarov's normal-concurrence mechanism, as communicated in Ryabogin–Zvavitch, *Analytic methods in convex geometry*, 2014 lecture notes p.45, credited explicitly. In particular the established equal inner-section/brightness observation is not claimed as novel.
- Meyer, *Maximal hyperplane sections of convex bodies*, Mathematika 46 (1999), 131–136, DOI 10.1112/S0025579300007622. The accessible primary abstract proves convexity of the three-dimensional cross-section body (radial maximal-volume data). The full paywalled text was unavailable; no first standalone maximizer-regularity claim is made.
- arXiv:2308.02956v2 (2026) concerns supporting and concurrent sections, not directionwise maximal hyperplane sections.
- The preceding Q5 congruent-maximal-sections theorem is separately available at repository commit df50b47f5d3ef7449f6de6fa0d364fb3292860be; Q6 permits different shapes and widths.
- Focused own-repository and historical/current source queries for the literal varying-width Q6 theorem returned no competing exact statement. Direct live World Research State index (14,045 entries) gave no exact maximal-section/constant-width result. These checks are scoped, not an exhaustive historical priority certification.

## Artifact validation

Eight pages compiled twice using pdflatex, with no overfull boxes, undefined references, or warnings. All pages rendered and visually inspected; TeX/Markdown inspected for malformed control bytes. Exact SHA-256:
- manuscript.tex: 7416da4700a50b6fa9519fb201609130aa631f6461d2710e0d093bdb0a2fd775
- manuscript.pdf: 822528310963c57dcc9152f7b50646c1143a1ab6d678ade5e196ceb6a084a33c
