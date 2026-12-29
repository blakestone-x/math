# Exact linear-arithmetic MAP decoding for automorphism orbit codes

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Bibliography](references.bib) · [Exact verifier](verify_map.py) · [Verification](VERIFICATION.md).

For automorphism orbit codes of finite abelian p-groups under the uniform-group-element (nonuniform-orbit) prior, exact MAP decoding for every distinct length partition is possible in O(n) arithmetic operations in the explicit codeword length n, by threshold dynamic programming with sliding-window minima. The prior is exactly modular iff the fundamental poset is a chain. Otherwise the natural indicator-variable cut formulation fails submodularity, even with auxiliary variables, but the linear-arithmetic dynamic program still works. Exact rational likelihood products avoid logarithms and handle zero-probability observations; bit-polynomial claim is in expanded explicit input, not compressed binary multiplicities or arbitrary real inputs.

Answers [Bazaz–Raja arXiv:2612.42164](https://arxiv.org/abs/2612.42164), Problem 12.6, via Dutta–Prasad's classical orbit-size formula and prior uniform-orbit minimum-cut decoding. No impossibility claim for arbitrary encodings. Two independent internal hard audits, multiple exact exhaustive checks, priority provisional.
