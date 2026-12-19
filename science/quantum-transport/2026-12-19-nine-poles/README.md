# Nine resonances beat the global reciprocal limit

**19 December 2026 · Proposed computer-assisted result**

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Device proof](design.md) · [Independent residue proof](residues.md) · [Return thresholds](cutoff.md) · [Global stability](stability.md) · [Search](search.md) · [Radio-frequency test](radio.md)

A fixed, passive directional four-port with **nine simple determinant poles** gives power above **0.37042612** at the direct reference heat. This exceeds the [global reciprocal maximum](../2026-12-19-two-probe-optimum/README.md) of 0.37038077406153, which allows arbitrary energy profiles. Both sides have one hot channel at temperature 2, one cold channel at 1 and two one-mode Fermi probes. The probes separately balance particle and energy current. Use $k_B=h=1$ and $Q_*=1.520925068455434\ldots$.

| Design | Ideal power interval | Uniform return at first loss of advantage |
|:--|:--|--:|
| [9 poles](degree9.json) | $(0.37042612,0.37042614)$ | 0.016727% |
| [11 poles](degree11.json) | $(0.37232848,0.37232850)$ | 0.703260% |
| [13 poles](degree13.json) | $(0.37282781,0.37282783)$ | 0.880660% |

Each stage applies one scalar allpass to a complex combination of the four channels. The constant background and mixing directions are given by integers. The selected bias gives exact heat under the stated conditions. At that fixed bias the probe equilibrium is globally unique and exponentially attracting in the instantaneous inventory model. The [stability certificate](stability.txt) also covers the [ideal directional optimum](../2026-12-19-directional-maximum/README.md).

### What the return model covers

A fraction $\delta$ of attempts returns unchanged to its input, independently of energy and channel. The probability matrix becomes $(1-\delta)T+\delta I$. The bias and probe states adjust with $\delta$ at fixed circuit parameters to keep heat exact. The rounded thresholds in the table describe the first crossings of the reciprocal ceiling on the verified operating branches. This probability-level model excludes absorption, arbitrary component errors, thermal leaks and extra feedback dynamics. No thermal links or ancillary scattering channels are included.

A quick rejection test uses transmission from probe port $A$ to cold port $C$ at $E=2v_0+0.5$, with $v_0$ the first state integer divided by $10^{15}$. With the other ports matched, absolute reading error at most 0.001, energy error at most $10^{-5}$ and return fraction at most 0.01, a power fraction at or below 0.875 forward or at or above 0.007 reverse falsifies the corresponding model. The [synthetic reference files](radio.md) use a 5.05 GHz center and include tighter individual thresholds. Passing that test cannot establish power or equilibrium.

Nine is the smallest determinant degree found in the reported searches. No lower bound against all degree-eight designs is claimed. The model omits fabrication and control costs. A passive directional scattering matrix still requires a physical means of breaking reciprocity.

### Reproduction

Run here with Python 3.11 or later and assertions enabled. The first three checks need only the standard library. The stability replay also needs the adjacent [stability directory](../2026-12-19-stability/README.md) and GNU C++17 with signed 128-bit arithmetic and undefined behavior sanitization.

~~~sh
python3 -B certify.py
python3 -B exact.py degree9.json degree11.json degree13.json
python3 -B cutoff.py
python3 -B stability.py
~~~

The [real-axis checker](certify.py) gives [power and return bounds](certify.txt). The [residue checker](exact.py) gives [independent tighter ideal intervals](exact.txt) with either fixed or moving energy origin. The [continuation proof](cutoff.py) uses both methods to obtain the [first crossing intervals](cutoff.txt). The [stability replay](stability.py) checks 613 terminal boxes. The optional [decimal diagnostics](digest.txt) use mpmath. The optional search uses NumPy, SciPy and a GNU C++ shared library. To run them, then rebuild both PDFs using Pandoc and pdfLaTeX, use

~~~sh
python3 -B digest.py degree9.json degree11.json degree13.json
g++ -O3 -march=native -ffast-math -funroll-loops -fPIC -shared gate.cpp -o gate.so
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 -B search.py --more
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [search log](search.txt) is a numerical diagnostic. No floating-point optimization enters the proofs. These are AI-assisted research drafts for independent review, without formal verification or laboratory confirmation.
