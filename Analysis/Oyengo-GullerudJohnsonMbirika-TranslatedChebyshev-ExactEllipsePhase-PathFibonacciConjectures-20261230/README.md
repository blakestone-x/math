# Translated Chebyshev zeros and Fibonacci path-polynomial conjectures

The manuscript proves an exact all-phase confocal ellipse criterion for second-kind Chebyshev translates, characterizes the minimal confocal ellipse, proves the path Fibonacci equation's all-order sharp ellipse containment and simple-root counts, gives an exact degree-eight counterexample to the literal arbitrary-ellipse conjecture, and proves a quantitative angular-grid asymptotic with first-order correction for fixed positive minor semiaxis.

## Source and scope
- Gullerud–Johnson–Mbirika, arXiv:2201.08490v3, Conjectures 5.4–5.5: exact-on-ellipse is refuted at n=8; simple counts and imaginary bound hold for all n; real-part unboundedness was already refuted by Oyengo.
- Oyengo, arXiv:2611.21142v1, Corollary 4.5, Remark 4.6, Section 6: prior broader Cassini bound, exact all-unit-phase ellipse inclusion left unresolved. The earlier Oyengo thesis and historical Davis–Farnsworth v1 (later withdrawn) establish the ellipse connection and partial work; no first qualitative asymptotic or bounded-real-part claim is made.
- Direct live catalog and conventional historical/current searches returned no exact matching phase theorem, degree-eight arbitrary-conic counterexample, or all-phase quantitative grid; thesis full primary PDF inaccessible, so thesis prior is credited as reported in sources. Original source and linked historical repository checked; no updates after 2025-09-24, no issues/PRs.

## Verification
Independent root and prior-lane hard mathematical reconstructions of exact theorem A–D; no numerical assertion is needed. The exact polynomial remainder for the n=8 witness was independently computed; see verify.py for a small standard-library integer replay. The final manuscript is a conventional analytic proof, not a full Lean formalization. No external expert validation or priority declaration.

## Reproduction
`python3 verify.py` replays the exact integer continuant and cubic remainder. `pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice builds PDF.
