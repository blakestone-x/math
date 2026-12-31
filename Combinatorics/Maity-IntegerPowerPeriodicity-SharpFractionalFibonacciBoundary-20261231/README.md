# Integer powers versus fractional repetitions in periodicity tests

Maity solved Puzynina's square-length question in December 2026: an infinite word has bounded square-factorization length precisely when it is ultimately periodic. This note extends the characterization to **all whole integer powers** and exhibits the exact failure for arbitrarily truncated repetitions.

- An infinite word is ultimately periodic precisely when every finite factor has a uniformly bounded number of letters and integral powers. Any nonempty fixed set of permitted integer exponents at least two gives the same characterization.
- The aperiodic Fibonacci word has sharp uniform fractional-repetition-plus-letter length **5 for all finite factors**, **4 for all prefixes**.
- Every Fibonacci factor of length at least 16 has a pure repetition factorization of width at most 3; every such prefix has width at most 2. The existence assertion follows by finite tile exhaustion and induction, and the uniform pure-width bounds use Shallit–Xu's prior conditional theorem.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact verifier](verify.py) · [Independent replay](verify_independent.py)

Run both Python scripts using Python 3; no dependencies are needed.

Primary sources: [Maity 2026](https://arxiv.org/abs/2612.48291) and [Shallit–Xu 2023](https://arxiv.org/abs/2311.14961). The square-only theorem and conditional fractional-width theorem are credited, not claimed anew.
