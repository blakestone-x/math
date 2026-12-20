# More than a thousandfold current swing at constant voltage

Keep every swap interval, temperature and density in the [reciprocal path](../2026-12-20-oscillation/hopf.md) unchanged. Set the lead chemical potentials to $-11,+11$ and hold them fixed. Use the same time and current conventions as in the [first annulus proof](../2026-12-20-oscillation/annulus.md).

**Proposed computer-assisted theorem.** In the annulus below the symmetric-plane dynamics have exactly one periodic orbit. It is hyperbolic and attracting in all four variables. Over a cycle the ratio of the largest to the smallest current magnitude exceeds **1,105**. The modulation depth exceeds **99.81%**. Neither input voltage nor the scattering probabilities vary with time.

| Quantity | Lower bound | Upper bound |
|---|---:|---:|
| Scaled period | 76.214594 | 77.266736 |
| Period in original model time | 1136724.8 | 1152417.3 |
| Minimum common probe temperature | 0.464269 | 0.464363 |
| Maximum common probe temperature | 1.692008 | 1.692068 |
| Minimum $\mu_B=-\mu_A$ | 0.694451 | 0.694462 |
| Maximum $\mu_B=-\mu_A$ | 3.035374 | 3.035380 |
| Minimum left current | $-0.0008333253$ | $-0.0008333030$ |
| Maximum left current | $-0.0000007540$ | $-0.0000007458$ |

Indeed the ratio is at least $8333030/7540$, and the modulation depth is at least $(8333030-7540)/(8333030+7540)$. These are extrema, without averaging over a detector response. The device consumes electrical work throughout. The circuit has the same six intervals as at $M=6.01$, where the certified ratio is below 1.281. The larger modulation at $M=11$ comes with over 21 times the period. The two enclosures are independent and do not assert continuity of one branch between these biases.

## 1. Check the certificate

Use Python 3 with NumPy and SciPy for the [guide generator](strong.py) and a C++17 compiler with assertions, signed 128-bit integers and arithmetic right shift for the [interval verifier](strong.cpp).

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B strong.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    strong.cpp -o strong
./strong < strong.dat
~~~

Compare [the integer enclosures](strong.txt). The numerical script only proposes a periodic guide. It uses a phase rate proportional to $\sqrt{|f|^2+0.025^2}$ to resolve the fast part of the orbit, and an auxiliary width equation $\dot G=LG+1$ with $L$ as in [the first proof](../2026-12-20-oscillation/annulus.md). Both derivatives here are in scaled model time. The disposable guide can vary with the numerical system. The verifier needs no assumptions about these choices or about any errors in the numerical solve.

## 2. Changes to the annulus proof

Use the definitions, arguments and interval arithmetic of [Sections 2–5](../2026-12-20-oscillation/annulus.md) with the modifications below. Set
$$
 C=(0.886298,1.449995),\qquad \delta=10^{-5}.
$$
Decode the guide data in units of $2^{-50}$. The saved test has 32,768 cubic panels, each split into four equal slices for the time, derivative and observable bounds. The direction of $P-C$ rotates strictly forward. The verifier bounds the **integral** of its angular speed in $[6.281952,6.284419]$ by summing interval bounds times slice lengths. Thus it winds once. The phase speed of the field is strictly positive, and the signed boundary determinants $H_\sigma$ are strictly positive by the next section. This gives the same trapping and return argument.

The divergence integral in the symmetric plane is bounded in $[-157.248335,-153.963857]$. The transverse estimate uses $\max(|v_1|,|v_2|/3)$ and bounds
$$
             \int\max\{A_{11}+3|A_{12}|,\ A_{22}+|A_{21}|/3\}\,dt
                            \ \le\ -8.912296 .
$$
Here $A$ is the transverse block and $t$ is scaled model time. Some intervals allow positive growth. The strictly negative integral suffices by the differential inequality for the active signed coordinate, integrated through a full turn. These tests give uniqueness in the annulus and attraction in all variables exactly as before.

## 3. Analytic bounds for the larger excursion

Write $z$ for the local affine panel coordinate, and subscript zero for the values at the start of the panel. On $|z|\le16$ the verifier checks componentwise
$$
 |P_i-P_{0i}|<0.0039,\quad |P'_i|<9,\quad |G|<6,\quad |G'|<240,\qquad
 |P_{0i}-C_i|<3 .
$$
Primes still refer to the full phase $\theta$. It also checks $|2+P_{01}|<3.1$ and $T_0^2>0.21$ at $P_0$. Hence the boundary $Z=C+(1+\rho G)(P-C)$ has $|Z_i-P_{0i}|<0.0041$ and $|Z'_i|<10$ on this complex disk. The temperature formula gives
$$
 \left|\frac{T^2}{T_0^2}-1\right|
  \le \frac{0.0041(2+6.2+0.0041)}{0.21c}<0.05,
 \qquad \left|\frac{T_0}{T}-1\right|<0.027 .
$$
Consequently the arguments $(m+E)/T$ have imaginary part bounded by $(0.0041\cdot1.027+13.2\cdot0.027)/\sqrt{0.21}<\pi/2$ on all real bands. As before the two components of the analytic field have modulus below 21000 and 100 respectively. Thus $|H_\sigma|<10^6$. The tail beyond degree 16 on the unit interval is below $10^6\,16^{-17}/(1-1/16)<10^{-14}$. Use 17 nodes $(1+\cos(j\pi/16))/2$ and interpolation norm bound 32 by the same cosine argument. For maximum sample deviation $b$ from the first value $H_0$, the verified lower bound is $H_0-32 b-33\cdot10^{-14}$.

For integration over the bands at real states, $0.45<T<1.75$ is verified. Take disk radius 7 and degree 20 at centers $\pm10$, and disk radius 512 and degree 6 at the external bands. The logit imaginary parts are bounded by $0.1\cdot7/0.45$ and $0.000917\cdot512/0.45$ respectively, both below $\pi/2$. The tails $7^{-21}/(1-1/7)$ and $512^{-7}/(1-1/512)$ fit within the same $2^{-53}$ pads. Scalar exponentials now admit argument magnitudes below 32 and use reduction by 64 followed by six squarings. All other operations use the previous interval rules.

No physical time calibration, noise margin or external loading is included in these bounds.
