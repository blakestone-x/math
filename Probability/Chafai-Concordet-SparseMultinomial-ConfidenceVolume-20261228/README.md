# Exact confidence-region volume in the high-dimensional sparse multinomial regime

**Status:** internally audited theorem answering the normalized volume component of Chafaï–Concordet's 2009 open sparse-dimensional question. Not a full geometric characterization. Priority provisional.

For n observations and d categories, d/n→∞, the relative confidence-region volume has an exact uniform exponential asymptotic for every observed histogram. Its exponential rate lies between 1−γ and exp(−γ), with sharp equality profiles and an explicit variational formula for intermediate multiplicities. The theorem also gives the exact limiting volume for fixed positive n and d→∞. The result uses the actual level-set likelihood confidence region, not a chi-square approximation, and credits prior finite-sample optimality.

[Full proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original source](https://arxiv.org/abs/0805.1971)

[Actual finite Lean score and Gamma-tilt core](Formal-MultinomialScore/) independently replayed, 37 declarations. The stochastic and limiting theorem remains prose.
