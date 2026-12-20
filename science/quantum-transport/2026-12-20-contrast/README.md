# Current pulses at constant voltage

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Verified waveform](waveform.pdf) · [Count test](counts.md)

**Proposed computer-assisted result.** Keep the [same six swaps](../2026-12-20-oscillation/hopf.md) and change the constant lead potentials from $\pm6.01$ to $\pm11$, both lead temperatures 2. The current magnitude now swings by a factor **between 1,110 and 1,113** on an attracting periodic orbit. One mode per terminal suffices. The device consumes electrical power. These are model predictions for a static scatterer and instantaneous internal equilibration.

![Enclosed pulse and close-up](waveform.png)

## What survives observation?

* [Orbit](strong.md) and [tighter certificate](timing.md). The first trapping calculation gives a ratio above 1,105. The second bounds the peak magnitude in $[8333127,8333155]$ and the trough in $[7490,7507]$, both in units of $10^{-10}$. Its period is 1,142,805.4 to 1,146,170.2 in the original unit-density time. A current threshold of 0.0004 is exceeded for 1.0431% to 1.0464% of each turn.
* [Ideal detector](readout.md). Unknown initial phase and averaging over up to 0.1% of a turn allow a detected ratio above 727 with sufficiently frequent sampling and absolute error at most $10^{-7}$. The first 100 complex harmonic magnitudes have positive lower bounds under the stated continuous averaging test.
* [Raw counts](counts.md). Under independent occupations conditional on the past, the proposed test bounds the probability of falsely declaring the stated peak and trough thresholds below 0.00112. With positive mean currents these thresholds imply over 430-fold contrast. It uses 2,026 successive bins of 0.988 microseconds each, combining 400 bins to resolve the low current. On the fixed 1 kHz model waveform the probability of abstaining is also below 0.00112. The counting bounds assume perfect particle detection and the stated trial law. They give no probability that a fluctuating device will maintain the waveform.
* [Timing and capacity](diffusion.md). In a separate linear occupation model, with energy unit $k_B$ times 1 K and a 1 kHz target, at least 30,994 parallel channels are needed at bias parameter 6.01 for the joint phase and radial RMS requirements. At 11, even adding a rise-time requirement, [563 are necessary and 656 sufficient](timing.md) with the corresponding capacity. This compares two settings at different voltages. The interval estimate controls linear response. Long-time escape and detector jitter remain open.

The next test is to break the symmetry of the lead temperatures and voltages independently. A trial should separate state fluctuations from measurement noise and count losses. These analyses do not certify output loading, physical bandwidth, fabrication tolerances or operation of a laboratory circuit.

## Replay

Keep the neighboring oscillator directory. Use Bash, Python 3, NumPy, SciPy, Matplotlib and a C++17 compiler supporting signed 128-bit integers, arithmetic right shift and the undefined-behavior sanitizer. Leave assertions enabled. The numerical guides can vary by installation. Always check the actual integer outputs against [the orbit](strong.txt), [readout](readout.txt), [phase](diffusion.txt), [timing](timing.txt) and [count](counts.txt) bounds. The [linear](linewidth.txt) and [pulse](checktiming.txt) numerical calculations are cross-checks.

~~~sh
set -e
export OPENBLAS_NUM_THREADS=1
python3 -B ../2026-12-20-oscillation/annulus.py
python3 -B strong.py
for p in strong diffusion timing
do
    g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all "$p.cpp" -o "$p"
done
./strong < strong.dat
./diffusion < annulus.dat
./timing < strong.dat
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all -DSLICE_OUTPUT strong.cpp -o slices
./slices < strong.dat > wave.dat
python3 -B readout.py < wave.dat
python3 -B linewidth.py
python3 -B checktiming.py
python3 -B counts.py
python3 -B waveform.py < wave.dat
~~~

To screen a new integer count trace use the format in [the count test](counts.md) and run the screen option below. Rebuilding the paper and brief needs Pandoc and pdfLaTeX with TikZ.

~~~sh
python3 -B counts.py screen < counts.dat
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
