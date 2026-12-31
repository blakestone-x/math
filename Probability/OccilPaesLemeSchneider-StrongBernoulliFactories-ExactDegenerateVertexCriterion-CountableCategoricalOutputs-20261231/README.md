# Strong Bernoulli and categorical factories at degenerate inputs

**Complete answer to Occil's strong-simulability question; generalization to compact multiparameter domains and countable discrete outputs.**

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification and scope](VERIFICATION.md)

A Bernoulli factory converts samples from an unknown-bias coin into samples with a prescribed function of that bias. The strong version permits no additional source of randomness. We characterize exactly when strong factories exist even if the input may be deterministic.

- For a single coin on any subset of the closed unit interval, the classical interior conditions, deterministic values at included endpoints, and pointwise linear approach to those values are necessary and sufficient. This answers Occil's polynomial-envelope necessity question, with explicit 0/1 Bernstein envelopes.
- For finitely many input coins on any compact parameter domain, every finite or countable discrete output law admits a strong factory exactly under the ordinary face-polynomial bounds, continuity, and analogous deterministic-vertex and linear-loss conditions.
- The theorem extends to finite categorical input streams and implies no-auxiliary-randomness combinatorial sampling on every affine cube slice, including its boundary.

The construction screens the finitely many deterministic inputs before extracting fair bits from the input. A second step uses ordinary compact-domain factories for **unnormalized** residual probabilities; this avoids any continuity assumption on the normalized residual at removed vertices.

Classical ordinary factory results of Keane–O'Brien (1994) and Paes Leme–Schneider (2023), and Occil's prior sufficiency approach, are explicitly credited. Results concern almost-surely finite mathematical stopping trees, not effective synthesis for arbitrary noncomputable target functions or optimal expected flip counts.
