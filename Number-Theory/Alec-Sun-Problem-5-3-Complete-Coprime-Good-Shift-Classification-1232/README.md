# Sun's Problem 5.3: complete classification of bounded good shifts in the coprime normalization

**Theorem.** For coprime positive integers r,s, the least good shift is uniformly bounded over positive multiples k of r+s exactly for the unordered pairs (1,1) and (1,2). Sun already established these positive cases; the new proof excludes every other normalized pair. For each negative pair and each A, it constructs arbitrarily large admissible k for which shifts 0 through A are all bad. Along a sequence of admissible k, the upper limit of the least good shift divided by log k is at least 1/max(r,s).

- [Standalone paper (PDF)](paper.pdf) · [TeX source](paper.tex)
- Independent exact mathematical audits: [1](AUDIT-1.md), [2](AUDIT-2.md), [3](AUDIT-3.md).
- [Prior-art and scope note](PRIOR-ART.md).
- [Exact supplementary replay](check.py) · [output](REPLAY.txt). Run `python3 check.py`.
- [SHA-256 manifest](SHA256SUMS).

Source: [Alec Sun, JCTA 179 (2021), 105385](https://doi.org/10.1016/j.jcta.2020.105385), [arXiv:1907.06623v3](https://arxiv.org/abs/1907.06623v3), Definition 4.2 and Problem 5.3. The source explicitly assumes gcd(r,s)=1 throughout the relevant section. The theorem does not classify raw noncoprime alphabets, since good-shift gcd conditions do not scale invariantly.

This is distinct from the quadratic zero-sum arithmetic-progression threshold, already established by Zixuan He, [WRS-P008712-v1](https://worldresearchstate.com/research/papers/WRS-P008712/v/1/), December 13, 2026. The obstruction is only to Sun's bounded-good-shift strategy.

Three independent internal mathematical reviews passed the exact final source. The finite integer replay is supplementary, not a proof of the infinite theorem. This is not an external human review or a complete Lean formalization. Priority remains provisional.

