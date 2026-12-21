# Research checkpoint · 20 December 2026 · Hidden family sizes

[Release 8](v8/README.md) · [Primary manuscript](v8/Hidden-families.pdf) · [Tests](v8/verification.txt) · [Integrity manifest](v8/SHA256SUMS)

## What merits review first

The best candidate for a self-contained paper after further review is the hidden-family classification. It combines a finite observational obstruction with two proposed asymptotic criteria. All statements use independent reproduction across parents and generations. Displacements are bounded, families have finite mean and never vanish, and the mean measure has the finite, nondegenerate critical tilt of [the width note](v8/width.md). Dependence between siblings is allowed. No claim is made about the origin of physical time.

For each fixed observation ceiling, entire retained histories can be identical, including parental relationships, even though family sizes above the ceiling are very different. The construction is exact. The speed separation is conditional on the proposed proofs. It does not say that the same pair has identical observations at every unbounded capacity.

Write $F(t)$ for the tail of log family size under the tilted child law. The [leading law](v8/leading.md) predicts the standard coefficient precisely for $t^2 F(t)\to0$. At $t^2F(t)\to c>0$ an inverse-square potential gives the coefficient. Slower regularly varying tails can determine the entire leading slowdown. The [width calculation](v8/width.md) gives the bounded remainder in the 2006 prediction precisely for finite third log moment under the tilted law. In particular the coefficient of the logarithmic correction can change sign, including under the second logarithmic moment condition.

## What the proof must establish

The upper bound integrates probabilities of at least one successful descendant over all translations of a test function. This limits the contribution of an enormous family without counting each sibling as an independent opportunity. The lower bound prunes an entire family above a position-dependent cutoff. The two cutoff arguments differ by only a logarithmic displacement, whose effect on the phase is estimated in equation (14). Charging each lost completion to competitors is essential because the pruned forest is still subject to selection. Using an unrestricted second moment would fail for these family laws.

For the leading transition the lower proof normalizes the weighted number of returns to an interior interval every diffusive block. This allows polynomially long trials after preparing exponentially many seeds. Check the conditioning at partially completed blocks and the distinction between same-seed and distinct-seed charges. In the upper proof check the absolute Taylor error near the boundary and the order of taking the padding, capacity and regularization limits. In the width proof check equations (5), (9), (10) and (12)–(14). The bounded-jump strip estimates and stopping rule come from release 7.

## Literature and scope

[Brunet, Derrida, Mueller and Munier](https://arxiv.org/abs/cond-mat/0512021) proposed the width correction. [Mallein's synthesis, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) records the predicted precision. [Bérard and Gouéré](https://arxiv.org/abs/0811.2782) treat the binary leading speed. [Mallein (2017), equation (1.3)](https://arxiv.org/abs/1502.07390) gives the related logarithmic integrability condition. His [consistent maximal displacement work](https://arxiv.org/abs/1510.00602) addresses a different observable. The new counterexamples allow unbounded family sizes. They do not refute a claim made only for binary reproduction.

For the continuous companion distinguish [Maillard's cubic-time fluctuation result](https://arxiv.org/abs/1304.0562) and [Mercer's rank-based systems](https://arxiv.org/abs/2605.04860) from the proposed fixed-capacity velocity precision. The [fluctuation manuscript](v8/Fluctuation-laws.pdf) uses the actual speed and variance in its central limit statements. Replacing the actual speed by a truncated expansion can spoil them. These are separate proposed results with a longer chain of dependencies.

## What was checked

Two local runs of the three diagnostics matched. Rational enumeration checked 211 one-step genealogy distributions for pairs with the same clipped counts and different second moments. The first positive nonzero solution of $\tan k=k$ gives $k^2/\pi^2=2.0457485159\ldots$. A 4,096-interval tridiagonal approximation gave 2.0457483897. Numerical quadrature of the model phase agreed with a separate high-precision series. These calculations probe the analytic predictions. They do not simulate the tail limit. The remaining tests checked 72 finite capacity comparisons, 13,931 coupling combinations, 111 noise kernels and 1,252 schedules. An attempted proof of concavity across survivor capacities failed at the unequal caps. The [counterexample to the coupling](v8/residual.md) is retained.

Internal AI review is not peer review. Priority is unestablished. No outside submission or correspondence was made. The most valuable next step is independent review of the two classification proofs, followed by a genuinely independent derivation in the shared-jump example. The next open mathematical target is the exact transition for irregular tails with no limit of $t^2 F(t)$.
