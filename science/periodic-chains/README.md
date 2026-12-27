# Periodic chains from vibration spectra

**Research drafts · 27 December 2026.** All claims concern the specified linear spring and mass models. They have mathematical arguments and finite checks, with no external peer review, formal verification or priority determination.

1. [The original obstruction](../observability-20261227/baseline/crystals.py) gives six pairs at length 18 indistinguishable under every nearest-neighbor-only setting. Adding uniform second-neighbor springs changes the experiment.
2. [The marked-site proof](marked/README.md) treats arbitrary lengths. The [accelerated decoder](marked/fast.md) reconstructs the twelve difficult inputs using high precision. The [composite supplement](marked/composite.md) gives additional sufficient conditions without a marker.
3. [One fixed unmarked spectrum](marked/gap.md) gives a noise-tolerant computer-assisted result at every length 5 through 24. [Integer certificates](marked/gap.py) check 743,184 classes across those lengths. The [decoder](marked/untagged.py) uses exponential lookup.
4. [Hearing an unmarked binary chain](unmarked/Unmarked-chains.pdf) gives a proposed analytic proof for all prime and semiprime lengths, including prime squares, and an exceptional-set bound for every length. [Text](unmarked/README.md) · [TeX](unmarked/Unmarked-chains.tex) · [Tests](unmarked/check.py).

The unmarked generic theorem concerns exact data. Its fourth-order invariant fails to separate an infinite family at prime cubes even though the complete spectral product separates the three tested pairs. It remains important to determine whether any pair survives the full spectral sweep.

[Research index and reproduction instructions](../observability-20261227/README.md)
