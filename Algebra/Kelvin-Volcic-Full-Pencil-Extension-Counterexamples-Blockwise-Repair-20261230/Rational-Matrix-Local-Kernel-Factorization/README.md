# Local factorization of free rational matrices from dimension-free kernel inclusions

For matrices R and S over the free skew field of any field, with the same number of columns, the following are equivalent:

- At every finite matrix tuple in their common scalar-expression domain, ker R(X) is contained in ker S(X).
- At every such tuple Y, there is a rational matrix Q_Y evaluable at Y such that S=Q_Y R as an identity over the free skew field.

For square invertible R the multiplier is uniquely SR^{-1}, giving its domain inclusion. In the general rectangular case the multiplier may depend on the chosen tuple; no global common-domain multiplier is asserted.

The proof combines the preceding all-fields stable-finite module approximation theorem, matrix atomic localization, explicit simultaneous syntax linearization, and pointwise elimination in a finite-dimensional algebra. Quotient module separation then proves the local rational certificate.

## Scope and prior art

The rectangular polynomial theorem with a polynomial multiplier is already the matrix Linksnullstellensatz of Helton–Klep–McCullough–Slinglend, *Noncommutative ball maps*, JFA 257 (2009), 47–87, §6.4 Theorem 6.8 ([primary manuscript](https://igorklep.codeberg.page/files/lmiMaps05mar09.pdf#page=32)); its quotient row-module proof is also prior. The scalar rational theorem over C is Volčič, [*Hilbert’s 17th problem in free skew fields*](https://doi.org/10.1017/FMS.2021.54), Proposition 6.3. The present rational rectangular extension also supplies a replacement proof of that valid scalar theorem without its dependence on the unrestricted pencil-completion assertion in Proposition 3.6.

Fox, [arXiv:2612.46277v1](https://arxiv.org/abs/2612.46277), Remark 2.10 and Lemma 2.2 supply the atomic embedding and module-equivalence framework. The required stronger approximation theorem was established in the [accompanying earlier packet](https://github.com/blakestone-x/math/commit/15169e6c3e9268d31aa235a3f0419cdf4983db2e). No novelty is claimed for polynomial kernel factorization, scalar rational cancellation itself, linearization, or stable-range algebra. No fixed-size or Hermitian-only version, nor claim about the main Hilbert 17 theorem, is made.

## Files

- manuscript.tex: theorem and complete proof, with the previously established approximation theorem explicitly cited as an input.
- VERIFICATION.md: independent analytical review scope.

Research manuscript, not external peer review. No numerical tests or formal proof-assistant certification.