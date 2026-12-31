# Verification

## Scope and source

Primary source [Passenbrunner, arXiv:2612.38723v1](https://arxiv.org/html/2612.38723v1), December 23, 2026, directly inspected: H1–H3, Theorem 3.2, Proposition 4.1, Lemmas 2.7 and 4.2–4.3, Theorem 4.5 and Remark 4.4, and Section 5.3. The source's shared closed null discontinuity set, canonical finite-variation measure, upper semicontinuity bound, Haar example, nonsymmetric forward extension and two-index exact Poisson case are credited.

Older related work includes Chatterji (1968), Diestel–Uhl (1977), Müller–Passenbrunner spline sequences (arXiv:1711.01859), Passenbrunner tensor-spline convergence (arXiv:2101.08971v2), and Edgar–Sucheston, *Amarts: A class of asymptotic martingales. A. Discrete parameter* (1976), Theorem 3.2, DOI 10.1016/0047-259X(76)90031-2. The classical martingale decomposition and typewriter sequence are not originality claims.

Rolling 90-day and older independent search of the exact theorem/source and neighboring kernel hypotheses found no exact general essential-oscillation radius/vanishing integrated oscillation or compatible two-index stability theorem in the inspected literature. This is not a priority guarantee.

## Internal analytical checks

Two independent nonauthor audits checked the main theorem and complex/two-index extensions, including:

- C₀ weak-star cluster construction, finite-variation norm domination, real and complex essential local clusters and their measurable center/radius, and upper semicontinuous portmanteau without mass tightness.
- Exact local-radius error, sharp Haar equality, arbitrary local null discontinuity sets, oscillation-truncation plus weak maximal estimate, and singular-measure contribution.
- The nonsymmetric converse's Bochner row composition using countably many determining tests and nonrepresentable operators transported onto a finite nonatomic set.
- Exact summable one-step telescoping, common maximal tail estimate and all-(p>1) time-error typewriter obstruction.
- Strict dense-jump weighted dyadic example: all row, localization, maximal and uniform approximation conditions, and impossibility of a common closed null exceptional set even after null redefinition.
- General two-index composition, row limit, transpose approximation by dual testing, exact defect and nonrepresentable converse, and the additional transition maximal majorant needed for summable stability.

The strengthened arbitrary bounded Borel target estimate and resulting sharp complex deletion and singular constants were independently identified during audit; the exact final refinement was independently checked in the final manuscript review and reconstructed by the coordinator. The coefficient-one Borel estimate follows by approximating the bounded Borel target in L¹ of the controlling measure with continuous compactly supported functions, using the 1-Lipschitz radius functional and variation domination.

No numerical tests are needed for this analytical proof. No Lean or proof-assistant certification is claimed. External acceptance and priority have not been established. No general assertion is made for arbitrary nonsymmetric kernels lacking the stated conditions or arbitrary classical amarts.

