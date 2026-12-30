# Discriminator sequences: finite chains, infinite phases and universal prime reservoirs

Extends the discriminator results of [Bašić–Sanna, arXiv:2612.43382v1](https://arxiv.org/abs/2612.43382v1).

- **Exact finite characterization:** A divisibility chain satisfying the size conditions is realizable if and only if every strict jump quotient is a prime power, including arbitrary capacity-permitted plateaus.
- **Infinite obstructions:** Every discriminator satisfies n−ω(d_n)→∞; every strict jump also obeys an explicit least-common-multiple constraint.
- **Infinite constructions:** Arbitrary divisible chains with every appearing jump prime recurring indefinitely are realizable.
- **Exact infinite phase:** For d₁=S=qᵃ and dₙ=S p^{eₙ} with distinct primes p,q and strictly increasing exponents e₁=0, infinite realization is equivalent to having infinitely many jump factors p^{eₙ₊₁−eₙ}>S.
- **Universal prime reservoir:** A single prime set of divergent reciprocal sum, upper relative natural and harmonic density one, meeting every reduced progression infinitely often, supports every nondecreasing prime-valued sequence respecting the size conditions.

The prior finite primorial construction, primorial forest obstruction, Haque's divisible-sequence sufficient condition and the source's prime hypotheses are credited. Neither unrestricted prime-valued discriminator sequences nor a general infinite divisible-chain characterization is claimed.

[Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

## Complete formal finite-chain characterization

[Lean 4 necessity and constructive sufficiency](Lean/FiniteChain/README.md).
