# Verified switching of two persistent currents

[One-page test](brief.pdf) · [Paper](paper.pdf) · [Proof and replay](tube.md) · [Earlier pulse simulations](../2026-12-20-pulse/pulse.md) · [Circuit](../2026-12-20-equal/binary.md)

**Proposed computer-assisted theorem.** A fixed two-resonance reciprocal four-port can be initialized, set and reset indefinitely by changing only the external voltage. It has two internal Fermi probes with constant unit density of states. The result bounds the complete continuous motions and the set of possible initial states at every repetition. Both states consume power. The voltage and timing are prescribed exactly in model units.

Start the internal reservoirs at potentials 0 and temperatures 2 and 1. Hold the lead temperatures at 2 and 1 and the hot chemical potential at zero. The control is the cold chemical potential. Initialize once and repeat the last four rows.

| Operation | Control | Time | Guaranteed hot current after the specified time |
|---|---:|---:|---|
| Initialize | 13 | at least 30,000 | (−0.05743, −0.05741) |
| Set | 15 | 16,000 | Return to 13 |
| Read | 13 | at least 1,500,000 | (−0.25494, −0.25491) |
| Reset | 9 | 10,000 | Return to 13 |
| Read | 13 | at least 100,000 | (−0.05743, −0.05741) |

The [earlier numerical experiment](../2026-12-20-pulse/README.md) used a shorter reset of 3,000. The full proof here uses 10,000. A numerical guide locates a candidate trajectory. A separate C++ verifier encloses the true trajectory through all 32,132 pieces of the saved run. Each prescribed return reaches a region that cannot be left under a longer hold. The proof then allows the entire region as a new starting set. The number of repeats follows by induction.

**Failure test.** After calibrating time, current and voltage, classify readings by whether the magnitude exceeds 0.15. Absolute current error at most 0.09 permits this test at every covered read time. A wrong classification falsifies the combined model and calibration assumptions. A passing read alone cannot validate the path. The large internal temperatures, active power draw and long dwell are liabilities. Finite rise times, pulse tolerances, fluctuating currents, losses, loading and the cost of the control circuit need separate analysis.

## Reproduction

Use Python 3, NumPy, SciPy and a C++17 compiler with the [arithmetic conditions](tube.md). Retain the neighboring folders. The standard-library capture test supplies the contraction bounds. The guide is disposable and may vary across systems. Only the interval verifier can accept it.

~~~sh
python3 -B ../2026-12-20-pulse/capture.py
OPENBLAS_NUM_THREADS=1 python3 -B guide.py
g++ -std=c++17 -O3 -ffp-contract=off tube.cpp -o tube
./tube < guide.txt
~~~

Compare [tube.txt](tube.txt). To rebuild the documents use Pandoc and pdfLaTeX with TikZ, running `python3 -B paper.py` and `pdflatex -halt-on-error brief.tex`. This is an AI-assisted proposal for independent review. No physical measurements are claimed.

## Arithmetic stress test

A second build doubles the basic outward pad and the continuous Taylor tail allowance and enables the undefined behavior sanitizer. With the same generated guide this also passes all pieces. Compare [stress.txt](stress.txt).

~~~sh
sed -e 's/0x1p-61L/0x1p-60L/g;s/I(7)\*1e-15L/I(7)*2e-15L/' tube.cpp >stress.cpp
g++ -std=c++17 -O3 -ffp-contract=off -fsanitize=undefined -fno-sanitize-recover=all stress.cpp -o stress
./stress < guide.txt
~~~
