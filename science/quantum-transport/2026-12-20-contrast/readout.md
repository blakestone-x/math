# What a finite-time detector can see

Consider the [large oscillation](strong.md) at $M=11$. Write $\mathcal T$ for its period and $i(t)=-I_L(t)>0$ for the magnitude of the left current in model units. The short peak raises a practical question. Can averaging or an unknown sampling phase hide it?

**Proposed computer-assisted result.** At a sampling interval and integration time each at most one thousandth of a period, the contrast between two readings exceeds **727** even with absolute errors as large as $10^{-7}$. All of the first **100** harmonics have certified positive lower bounds. The hypotheses for these two conclusions are given below.

## 1. A pulse of guaranteed duration

The brackets below refer to the ideal orbit, with all averages taken uniformly in time. The mean input rate follows from the terminal currents being opposite by symmetry and the potential difference being 22.

| Quantity | Lower bound | Upper bound |
|---|---:|---:|
| Mean of $i$, in units of $10^{-6}$ | 10.964 | 11.141 |
| Mean electrical input rate, in units of $10^{-6}$ | 241.208 | 245.090 |
| RMS of $i$ after subtracting its mean, in units of $10^{-6}$ | 71.394 | 71.940 |
| Fraction of the cycle with $i<10^{-6}$ | 0.397214 | 0.412408 |
| Fraction of the cycle with $i>800\cdot10^{-6}$ | 0.002278 | 0.002312 |

Each lower time fraction holds on a **single continuous interval**. Suppose each reading averages $i$ with any nonnegative normalized weighting supported within the next $0.001\mathcal T$ after a sample start. Allow a different weighting for every reading, and add an arbitrary error of magnitude at most $10^{-7}$. Assume sample starts cover at least two periods with gaps at most $0.001\mathcal T$. These conditions allow unknown initial phase.

There is a full high interval and a full low interval in the record. A start occurs within $0.001\mathcal T$ of the beginning of each, so both corresponding averages stay entirely inside their respective intervals. One reading exceeds $799.9\cdot10^{-6}$ and another is below $1.1\cdot10^{-6}$. All readings are positive by the global lower bound $i\ge 0.7458\cdot10^{-6}$ in [the orbit proof](strong.md). This gives the claimed ratio. Integration lengths and start gaps of 1,000 original model time units, over a record of 2,310,000 such units, suffice without knowing $\mathcal T$ exactly.

## 2. Harmonic content

Define $c_k=\mathcal T^{-1}\int_0^{\mathcal T} i(t)\exp(-2\pi\mathrm{i}kt/\mathcal T)\,dt$. The bounds are on **complex coefficient magnitudes**. For a real signal the amplitude of the corresponding sinusoid is twice this magnitude.

| Harmonics $1$ through $K$ | Lower bound on $\min_{1\le k\le K}|c_k|$, in units of $10^{-9}$ |
|---:|---:|
| 1 | 9552 |
| 10 | 8111 |
| 25 | 5761 |
| 50 | 2003 |
| 75 | 590 |
| 100 | 391 |

A fixed, time-invariant nonnegative normalized averaging kernel of support length at most $0.001\mathcal T$ retains more than 95% of each of these magnitudes. Indeed the multiplier is an average of complex numbers of modulus one on an arc of angular length at most $2\pi k/1000$. Its projection onto the middle direction is at least $\cos(\pi/10)>0.95$. Even a subsequent pointwise error bounded by $10^{-7}$ leaves each one-period complex integral, normalized by the period, with magnitude above $271\cdot10^{-9}$. This calculation uses a continuous record. A discrete Fourier estimate would require control of aliasing and timing errors.

These bounds apply to passive observation of the specified deterministic orbit. The electrical input powers the oscillation. The analysis gives no guarantee of extractable AC power, implementation tolerances, stochastic phase stability or a physical time calibration.

## 3. Verification

Use the [large-orbit checker](strong.cpp) with the additional output flag and assertions enabled. Only use a trace from a successful run.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B strong.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    -DSLICE_OUTPUT strong.cpp -o strong-trace
./strong-trace <strong.dat >wave.dat && python3 -B readout.py <wave.dat
~~~

Compare the final 12 lines of the disposable trace with [strong.txt](strong.txt) and the [integer postprocessor](readout.py) output with [readout.txt](readout.txt). The numerical guide may vary with installation. The checker and the postprocessor compute bounds for the actual guide supplied.

As in the [annular chart](../2026-12-20-oscillation/annulus.md), time grows strictly with guide phase $\theta$. The trace has $N$ equal phase slices, here $N=131072$. Each row $(a,b,l,h)$ gives bounds with $D=2^{53}$,
$$
       \frac{dt}{d\theta}\in[a,b]/D,\qquad i\in[l,h]/D .
$$
The constant rescaling of time cancels from all normalized quantities. Set $P=\sum a,\ Q=\sum b$. Each slice has duration in $[a,b]/(ND)$ in scaled time. Positivity gives bounds for $p=1,2$,
$$
       \frac{\sum a l^p}{Q D^p}
       \ \le\ \overline{i^p}\ \le\
       \frac{\sum b h^p}{P D^p}.
$$
Use the square root of $\overline{i^2}-\bar i^2$ for AC RMS, rounding outward by integer square root. To bound either time fraction from below sum $a$ on the slices certainly inside and divide by $Q$. Repeating with the longest qualifying run by this weight proves the continuous duration. For an upper bound let $U$ sum $b$ over slices possibly inside, and let $O$ sum $a$ over those certainly outside. The fraction is at most $U/(U+O)$.

## 4. A rational lower bound on each harmonic

Rotate the rows to start at a slice with maximal $l$. This changes only the phases of the Fourier coefficients. Subtract the constant $d/D$ with $d=\min l$ from the current. The remaining signal is nonnegative and every nonzero harmonic is unchanged.

If $x,y$ are the running sums of $a,b$ over completed rows, the normalized time at that boundary satisfies
$$
      \frac{x}{x+Q-y}\le\frac{t}{\mathcal T}\le\frac{y}{y+P-x}.
$$
Indeed the elapsed time is bounded using the completed rows and the remaining time using the other rows. Round the starting lower and ending upper bounds of each slice outward to $[u,v]$ on a grid of spacing $2^{-40}$. Choose an integer $m$ nearest $k(u+v)/2$ and put $r=\max(|ku-m|,|kv-m|)$. The cosine on this slice is at least $\cos(2\pi\min(r,1/2))$.

Round $\min(r,1/2)$ up to $s$ on a grid of spacing $2^{-17}$. Use $z=710s/113\ge 2\pi s$. For $z\ge3.14$ the lower bound is $-1$. Otherwise $z<\pi$ and the degree-ten Taylor polynomial of cosine at zero gives a lower bound by the alternating remainder. The [checker](readout.py) takes the larger of this bound and $-1$, rounding down on a grid of spacing $2^{-25}$. Call the resulting lower bound $w$.

In units of $1/(ND^2)$ the real integral on the slice is bounded below by $w a(l-d)$ for $w\ge0$, and by $w b(h-d)$ otherwise. Summing gives a strictly positive number for each of the 100 harmonics. Divide it by $QD$ to get a lower bound on the normalized real part and hence on the magnitude.
