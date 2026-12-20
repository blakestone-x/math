# Which bath receives the heat?

**Engineering stress test.** Strong thermal contact with each probe's *own* bath can help this architecture. Weak coupling to the wrong bath can erase the gain. A power-only test misses the difference. The calculations here are floating-point solutions of model equations with material scales taken from published experiments. No experimental data on the proposed engine are available.

## 1. Copper gives a useful scale, with a major caveat

[Viisanen and Pekola, Physical Review B 97, 115422 (2018), Fig. 3 and Table II](https://doi.org/10.1103/PhysRevB.97.115422) fitted the electron-phonon heat flow of metal wires at subkelvin temperatures. Their copper sample B had volume $0.43\pm0.03$ µm³ and fitted coefficient $\Sigma=2.0\pm0.1$ GW m⁻³ K⁻⁵. Sample D had volume $0.044\pm0.004$ µm³ and $\Sigma=2.1\pm0.3$ in the same units. Use the fifth-power law for a scale check only. **The extension to 1–2 K is an extrapolation.** Geometry, disorder, phonon escape and lead heat currents require independent measurement.

With electron temperature $tT_C$ and local lattice temperature $sT_C$ the model heat leaving the electrons in units $P_0=(k_B T_C)^2/h$ is
$$
 k(t^5-s^5),\qquad k=\Sigma\mathcal V T_C^3h/k_B^2 .
$$
The following are central-value conversions for the sample B coefficient. The last column is a scale for the model parameter used below. It does not specify an achievable device geometry.

| Cold bath | $k$ for sample B volume | Volume for $k=40$ |
|---|---:|---:|
| 1 K | 2,989 | 0.00575 µm³ |
| 0.2 K | 23.9 | 0.719 µm³ |
| 0.1 K | 2.99 | 5.75 µm³ |

For comparison, the [previous eight-channel full-contact example](https://github.com/blakestone-x/math/blob/fe145e80abdfadadbd365e54f1d5161a984912c9/science/quantum-transport/2026-12-20-steady-emulation/bridge/README.md) covered a *direct* bypass of $0.00017P_0$, about 48.9 aW at $T_C=1$ K. At the assumed copper coefficient this is the heat that **0.79 nm³** would conduct between imposed temperatures 2 K and 1 K. An extrapolated subnanometre volume has no claim to continuum accuracy. This comparison illustrates the discrepancy in scales. A thermal path affecting the probe temperature must enter the balances explicitly.

## 2. Model and independent numerical test

Use voltage 3.3, hot lead 2, cold lead 1 and a full electronic swap with each adjacent probe. With $n$ parallel channels take transmission $1/[1+(x^4-x^2+0.1)^2]$ per channel and $x=(E-m)/w$. The pairs $(m,w)$ are $(6.86572,.18487)$ for four channels and $(6.7893,.12759)$ for eight. Put $c=\pi^2/3$. At current $I$ the probe potentials are $-I$ and $V+I$. Write $T,U$ for the two probe temperatures, $J$ for the particle current across the filters and $K$ for their energy current. Both integrals weight the left minus right Fermi occupation by total transmission, with an extra factor of energy for $K$.

Let each probe couple to its adjacent lattice with coefficient $k$ and the opposite lattice with $r$. These lattice temperatures are held by the two lead baths. There is no third heat supply. Solve
$$
 I=J,\qquad K=\frac{c(4-T^2)-I^2}{2}+k(32-T^5)-r(T^5-1),
$$
$$
 K=VI+\frac{c(U^2-1)+I^2}{2}+k(U^5-1)-r(32-U^5).
$$
The heat actually drawn from the hot bath, including phonons delivered to **either** probe, is
$$
 Q_H=K+r\left[(T^5-1)+(32-U^5)\right].
$$
Thus the efficiency margin expressed as spare heat before any direct bypass equals $d=VI/0.475-Q_H$. The cross term is roughly $62r$ at the design temperatures. The two contact currents and $K$ also change with $r$.

| Channels | Local $k$ | Remote $r$ | Power | Efficiency | Spare heat $d$ |
|---|---:|---:|---:|---:|---:|
| 4 | 0 | 0 | 0.0162060 | 47.4046% | −0.0000687 |
| 4 | 40 | 0 | 0.0207278 | 47.5629% | 0.0000577 |
| 4 | 40 | 0.000001 | 0.0207278 | 47.4954% | −0.00000427 |
| 8 | 0 | 0 | 0.0153110 | 48.0826% | 0.0003906 |
| 8 | 40 | 0 | 0.0211070 | 48.2346% | 0.0006768 |
| 8 | 40 | 0.000010 | 0.0211058 | 47.5607% | 0.0000567 |

With $k=40$, the observed zero of the margin occurs near $r=9.31\times10^{-7}$ for four channels or $1.09\times10^{-5}$ for eight. These are ratios to local coupling of $2.33\times10^{-8}$ and $2.73\times10^{-7}$. This extremely demanding isolation applies to the stated symmetric two-lattice model. No universal maximum or uniqueness follows from the numerical root. Changing both probes to couple only to the cold lattice at strength 40 produces a power-consuming root in each case.

The [script](stress.py) uses adaptive integration on the full real line, with explicit splits at the two nominal band edges. It solves for three unknowns jointly and checks both terminal balances to an absolute residual of $2\times10^{-10}$ in normalized units. This independent calculation tests selected points and does not certify a box of parameters. Run `python3 -B stress.py` with NumPy and SciPy for [example output](stress.txt).

## 3. Electrical isolation alone does not rule out heating

[Partanen et al., Nature Physics 12 (2016), Fig. 3 and discussion](https://pmc.ncbi.nlm.nih.gov/articles/PMC4878655/) measured temperature responses of remote islands linked by a superconducting microwave line. Their full model inferred a conductance ratio to one quantum of 0.8–1.15 below 200 mK. A simplified fit near 150 mK gave 0.42 or 0.86 depending on the assumed electron-phonon coefficient. Those numbers illustrate sensitivity to calibration. The upper fitted value does not establish superquantum transmission.

For comparison, one matched photonic mode between $2T_C$ and $T_C$ carries $P_0\pi^2/2$, about 1.42 pW at $T_C=1$ K. A heat margin $dP_0$ therefore allows a summed Planck-weighted transmission of $2d/\pi^2$. At the nominal $k=40,r=0$ points this is about 11.7 parts per million for four electronic channels and 137 parts per million for eight, assuming no competing heat leaks.

As an example use a single lumped series capacitance $C$ between two frequency-independent resistors $R_H,R_C$. The photon transmission from [Pascal, Courtois and Hekking, Physical Review B 83, 125113 (2011), circuit A](https://arxiv.org/abs/1003.3217) is
$$
 \mathcal T(\omega)=\frac{4R_HR_C(\omega C)^2}{1+(R_H+R_C)^2(\omega C)^2}.
$$
Dropping the positive correction in the denominator and using $\int_0^\infty x^3/(e^x-1)\,dx=\pi^4/15$ yields
$$
 P_\gamma/P_0\le 4R_HR_C\left(2\pi k_B T_C C/h\right)^2\pi^4.
$$
With 50 Ω at each end and $T_C=1$ K, conservative capacitance values that fit inside the respective nominal margins are **0.0588 fF** and **0.201 fF**. These are sufficient values for this one ideal path with the full margin assigned to it. Frequency-dependent impedances, additional modes, resonances and other losses must share the heat budget.

**First experiment.** Characterize two isolated test islands before adding the filter assembly. Heat each side separately, reverse the thermal bias and repeat with the filter channels closed. Measure both electron and substrate temperatures, the off-state heat load, the microwave transfer function and calorimeter uncertainty. Fit diagonal and cross couplings from multiple temperature differences, retaining held-out calibration points. With the filters open, compare the total input from the hot bath against $VI/0.475$. A result derived only from the filter's energy integral $K$ would miss the loss illustrated in Section 2.
