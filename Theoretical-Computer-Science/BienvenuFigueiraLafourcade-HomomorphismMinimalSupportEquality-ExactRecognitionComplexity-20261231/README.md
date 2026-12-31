# Equality of homomorphism and minimal-support counts

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

Answers Open Question 44 of Bienvenu–Figueira–Lafourcade, *Shapley Revisited* ([arXiv:2503.22358v3, §7.2](https://arxiv.org/abs/2503.22358v3)). Recognizing a Boolean conjunctive query whose numbers of homomorphisms and minimal supports agree on every database is coNP-complete.

- Hard even over a fixed schema of only two binary relation symbols with input constants.
- Hard without constants at arity two when the vocabulary can vary.
- Exact polynomial-time criterion for unary queries, even with constants and varying vocabulary.
- Tractable on fixed schemas with bounded constants, including the constant-free case. A template-anchor argument gives an explicit fixed-parameter bound.

The source quotient characterization is credited; the proof uses a direct certificate of two distinct assignments with comparable fact images. Classical monotone NAE-3SAT supplies both reductions.
