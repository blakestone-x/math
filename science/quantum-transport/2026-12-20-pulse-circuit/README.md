# A two-tone test for a proposed current pulse circuit

[Brief](brief.pdf) · [Paper](paper.pdf) · [RF test](rf.md) · [Simulated response](response.pdf) · [Resonator table](turns.csv) · [Alternative modules](modules.csv)

**Proposed theory and synthetic RF data.** A fixed reciprocal scatterer with two floating reservoirs produces recurrent current pulses in a Fermi transport model. Both leads have temperature 2. Their potentials are −11 and 11. The device **consumes electrical power**. Each terminal has one mode. The ratio of peak to trough refers to the magnitude of the current. A separate radio-frequency analog tests a necessary routing property.

## Check the loss budget before attempting a build

In a common damping model, even passing the two readings below requires a reference quality factor above **5.19 million** at 5 GHz. This [necessary condition](synthesis.md) applies to any order under the specified analytic shift assumption. If applicable measured losses already exclude it, stop there. The [first network](synthesis.md) uses 24 parallel LC resonators and four endpoint components with ideal transformers. A [second design](modules.md) uses equal nonzero winding magnitudes within each branch. The two have different spectra.

For the first test drive port 1, read port 2 and match all other ports, using a 50 Ω reference. Measure **linear power fractions**, with total frequency uncertainty and averaging contained in ±25 Hz, absolute error at most 0.001 and at most 1% of transmitted power returned incoherently to the input.

| Frequency in Hz | Predicted ideal power | Reject on a reading |
|---:|---:|---:|
| 5,000,000,000 | below $3.38\cdot10^{-10}$ | at or above 0.001001 |
| 5,000,008,256 | above 0.99996316 | at or below 0.98895 |

A rejection rules out the model and stated error budget together. Otherwise test two more bands in the [protocol](rf.md). The [exporter](rf.py) creates 2,815 four-port matrices for the first RF design, with 52 determinant poles and the symmetry required for real signals. The data have been [read back](rf.txt) with scikit-rf. No measurement has been made. Neither passing nor failing this test alone determines whether thermalizing probes oscillate.

## What has been proved in each model?

* [Six ideal intervals](tube.md) tolerate independent lead potential errors up to $10^{-4}$ and temperature errors up to $10^{-5}$, even varying measurably in time. From a specified region, every turn has contrast above 1,100 on both leads. At constant errors there is a unique attracting orbit in that region.
* [Two 26-pole designs](rational.md) separately give contrast above 1,109 at nominal settings. The [alternative contact law](modules.md) preserves this bound. In both designs the current magnitude ranges from about 0.75 to 833 millionths of the model unit. The lead-error guarantee above is for the rectangular intervals only.
* [Finite packet duration and memory](packets.md) retain this pulse for either scattering matrix when packet duration is at least $10^9$ and the probe storage density is at least $10^{30}$ times that duration in model units. These extreme sufficient scales make this an existence proof.
* [The entropy test](packet_entropy.md) limits that conclusion. Even static nominal Fermi labels can give an apparent cooling ratio above Carnot in the packet model. The preparation broadens the incident occupations. Applying equilibrium thermodynamics to the labels alone can therefore give a false verdict.

The next physical question is whether pulse contrast persists with independently measured loss, noise and probe relaxation. The original [rectangular pulse analysis](../2026-12-20-contrast/README.md) treats counting noise under separate assumptions. AI-assisted research for independent review.

## Replay

Use Python 3.11+, NumPy, SciPy, mpmath, Matplotlib and scikit-rf. Use C++17 with signed 128-bit integers, arithmetic right shift, assertions and UBSan. Keep the sibling project directories. The numerical guides can depend on library versions. The integer checkers test the guides they actually receive. Pandoc and pdfLaTeX rebuild the documents.

~~~sh
set -e
export OPENBLAS_NUM_THREADS=1
python3 -B ../2026-12-20-contrast/strong.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all tube.cpp -o tube
./tube < strong.dat
for p in tails moments guide independent tones
do
    python3 -B "$p.py"
done
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    rational.cpp -o verify
cat intervals.dat guide.dat | ./verify
python3 -B rf.py targets --skrf
python3 -B response.py targets/pulse52.s4p
for p in synthesis modules modtones modorbit packet_bounds
do
    python3 -B "$p.py"
done
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~
