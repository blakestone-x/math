# Exact characteristic threshold for Loewy lengths at a fixed Braun profile

Fix an algebraically closed field and a prime affine PI algebra finite over a normal center. At a central maximal ideal, let the simple fiber modules have dimensions d_i and multiplicities a_i in Braun's specialized reduced characteristic polynomial, so that the PI degree is n = Σ a_i d_i.

**Theorem:** With this entire profile fixed, central-fiber Loewy lengths are uniformly bounded exactly in characteristic zero or characteristic p > max_i a_i. The same dichotomy holds even if only affine domains are allowed.

- Bounded range: explicit upper bound Σ_i N(a_i) ≤ Σ_i (2^{a_i}−1), from a reduced Cayley–Hamilton identity in primitive corners, Nagata–Higman, and Peirce paths through the radical.
- Unbounded range: if any a_i ≥ p, domains of that same PI degree and exact multiplicity profile exist with lengths at least m(p−1)+1 for arbitrarily large m. This does not require p to divide the PI degree.
- Construction: polynomial derivation δ = Σ x_i^p ∂/∂x_i produces a normal degree-p inseparable quotient with truncated-polynomial special fiber. Insert it into the selected multiplicity block of an endomorphism order; then deform matrix multiplication inside an Azumaya domain with error divisible by w³t, controlling denominators in the nonfree order. Exact characteristic ranks at the marked point identify the specified multiplicities, even where w vanishes.

The normal centers in the unbounded construction are permitted to be singular. No unboundedness statement is made for smooth centers, a prescribed center, or fixed center dimension. The bounded-range estimate is not claimed to be optimal. The earlier internal two-step Lie star family already gave fixed degree-p domain examples with one scalar simple and exact lengths (m+1)(p−1)+1; that prior is cited explicitly, and degree-p unboundedness alone is not claimed new. See pinned source at commit 77b28d4aaee37adc79f6a52bfef42e1105919141.

Primary sources: Braun, J. Algebra 96 (1985), DOI 10.1016/0021-8693(85)90020-1; Brown–Yakimov, Adv. Math. 340 (2018), DOI 10.1016/j.aim.2018.10.024; Higman, Proc. Cambridge Philos. Soc. 52 (1956), DOI 10.1017/S0305004100030899. The theorem extends prior internal exact trace-branch profile and central-fiber Loewy work, without conflating nonnormal and normal centers.

[Full proof (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md). Internal independent proof audits passed; external priority and peer review remain provisional.
