# Noise-induced nonergodicity of two-step nilpotent cellular automata

**Negative answer to Marcovici–Sablik–Taati's 2019 Problem 5.** A three-symbol deterministic cellular automaton forgets every initial configuration in just two steps, yet its uniform positive-noise perturbation has multiple invariant measures. The same negative answer holds on the one-dimensional lattice using a fixed larger finite alphabet.

The construction goes further: for any chosen finite number of bands, one can arrange alternating open intervals of noise strength in which the same fixed rule is uniformly exponentially ergodic and nonergodic. Three symbols suffice in two dimensions. Only the finite neighborhood grows; deterministic nilpotency remains exactly two steps.

This addresses the possible ergodicity-regime question in Marsan–Sablik–Törmä (2026), by proving unbounded finite alternation and allowing separated compact prescriptions in a low-noise interval. It does not characterize all ergodicity sets or exact boundary locations.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Full proof checkpoint](freeze.md)
- [Sources and audit](VERIFICATION.md)
- [Lean 4: actual three-symbol nilpotency, independent residue indexing, and arbitrary-band finite gate inequalities](Lean/MarkerCA/README.md). The stochastic coupling and classical robustness inputs remain in the paper.

The mechanism: a transient marker activates an otherwise dormant robust data rule; separate spatial residue classes supply fresh and independent markers without feeding a class's own current data history back into its gate.
