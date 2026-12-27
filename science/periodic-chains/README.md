# Periodic chains from vibration spectra

**Research drafts · 27 December 2026.** All claims concern the specified linear spring and mass models. They have mathematical arguments and finite checks, with no external peer review, formal verification or priority determination.

1. [The original obstruction](../observability-20261227/baseline/crystals.py) gives six pairs at length 18 indistinguishable under every nearest-neighbor-only setting. Adding uniform second-neighbor springs changes the experiment.
2. [The marked-site proof](marked/README.md) treats arbitrary lengths. The [accelerated decoder](marked/fast.md) reconstructs the twelve difficult inputs using high precision. The [composite supplement](marked/composite.md) gives additional sufficient conditions without a marker.
3. [One fixed unmarked spectrum](marked/gap.md) gives a noise-tolerant computer-assisted result at every length 5 through 24. [Integer certificates](marked/gap.py) check 743,184 classes across those lengths. The [decoder](marked/untagged.py) uses exponential lookup.
4. [Hearing an unmarked binary chain](unmarked/Unmarked-chains.pdf) gives a proposed analytic proof for all prime and semiprime lengths, including prime squares, and an exceptional-set bound for every length. [Text](unmarked/README.md) · [TeX](unmarked/Unmarked-chains.tex) · [Tests](unmarked/check.py).

5. [Phase recovery](phase-recovery/README.md) extends exact unmarked recovery to every odd prime power, odd lengths with $f_1\ne0$ and even lengths with $f_1 f_2\ne0$. For even lengths with $f_1\ne0$, at most two classes remain. Here $f_j$ is the discrete Fourier coefficient of the binary profile. [Arithmetic and identity checks](phase-recovery/check.py).

The earlier fourth-order obstruction at prime cubes is resolved by a richer invariant. A different family of pairs has identical full spectra for every species-independent finite-range spring law in the model. A subfamily first separates at order five under affine spring changes. [Integer proof for every spacing and phase](phase-recovery/fifth.py) · [Independent certificate](phase-recovery/lift.py).

The unmarked theorems use exact data except where the finite noise gap is specified. Unrestricted unmarked reconstruction for the affine law remains open.

[Research index and reproduction instructions](../observability-20261227/README.md)
