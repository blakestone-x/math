# Deterministic recognition of short-twist Gabidulin codes

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact diagnostic](check_recognition.py)

A single positive twist with arbitrary hook and **k + 2t < n** can be recognized deterministically using a proper Gabidulin envelope formed by t Frobenius shifts. Its unique generator line is recovered by intersections; the original twist parameters are read from a systematic coefficient matrix. This works with arbitrary full-rank rectangular evaluation vectors, without an MRD oracle.

For narrow-sense nonzero twists with the usual norm condition, duality extends recognition to all nontrivial dimensions 2 ≤ k ≤ n−2 for n ≥ 5. An exact noncyclic gain-graph condition also recognizes every sparse multi-twist representation admitting a saturated proper envelope.

The result gives a precise efficiently recognizable class in the direction of the [Neri–Puchinger–Horlemann-Trautmann Section 7 question](https://arxiv.org/abs/1911.13059v2). Earlier square twisted-code recognition and Frobenius-sum methods are credited. This extends the [subfield duality and arbitrary-shift gain-rank paper](https://github.com/blakestone-x/math/tree/851ce9db95e6b6831941ce31fdf98fe894de8011/Coding-Theory/NeriPuchingerHorlemann-SubfieldTwistedGabidulin-DualTranspose-ArbitraryFrobeniusGainRanks-20261231) to noncyclic proper envelopes with arbitrary evaluation support.

Scope: not all long-twist codes, not the n=4,k=2 narrow boundary, and no claim about arbitrary code equivalence or minimum-rank-distance testing.
