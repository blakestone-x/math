# Finite thermal oscillators with both probe temperatures inside the lead range

The [six-interval circuit and proof](engine.md) also give explicit heat engines whose two floating probes stay **strictly between the lead temperatures** on the attracting periodic orbit near onset. The probe potentials exceed the larger lead potential. There is one channel per terminal and no direct lead-to-lead route.

Use $T_C=1$ and the exact decimals below with the notation of Section 2 of the linked proof. All gates are fixed. Only the value of the constant hot potential changes between experiments.

| Parameter | $T_H=8$ | $T_H=20$ |
|:---|---:|---:|
| $\mu_C$ | 3.9955406813 | 7.9999056361 |
| $x$ | 42.25169959 | 48.514597695 |
| $p$ | 7.9481800203 | 10.530084256 |
| $a$ | 8.9781895815 | 13.600550153 |
| $y$ | 44.810010667 | 49.809863655 |
| $w_1$ | $3.8565428624\times10^{-5}$ | 0.00012857479292 |
| $w_2$ | $7.1145613373\times10^{-8}$ | $4.2066329058\times10^{-6}$ |
| $w_a$ | $2.768858595\times10^{-7}$ | $1.7833538869\times10^{-5}$ |
| $w_x$ | 0.00042037026633 | 0.0022335655262 |
| $w_y$ | 0.2 | 0.15 |

There is a supercritical Hopf crossing at $\mu_H=h_*$ within $10^{-14}$ of the listed value in each case. The attracting cycle coexists with an unstable equilibrium at constant $\mu_H$ slightly below $h_*$. The following table gives rounded limiting data as the attracting cycle shrinks onto the equilibrium. Both hot heat and output are strictly positive at all phases near onset, with nonconstant current.

| Quantity | $T_H=8$ | $T_H=20$ |
|:---|---:|---:|
| $h_*$ | $-8.336044350566753$ | $-15.480607417473344$ |
| $T_A$ | 2.103373 | 3.194328 |
| $T_B$ | 1.030011 | 1.031968 |
| Hot particle current | $7.355\times10^{-7}$ | $8.331\times10^{-5}$ |
| Hot heat input | $3.721\times10^{-5}$ | $5.332\times10^{-3}$ |
| Electrical output | $9.070\times10^{-6}$ | $1.956\times10^{-3}$ |
| Efficiency | 24.38% | 36.69% |
| Angular frequency | $2.584\times10^{-9}$ | $2.776\times10^{-7}$ |

Run `python3 warm.py` with [the additional circuits](warm.py) next to [the interval checker](engine.py). The [transcript](warm.txt) reports enclosures. For verification the code subtracts 26 or 30 respectively from **every** center and potential, keeping the energy arguments in the range used for the quadrature bounds. Adding these constants back preserves all occupation differences, currents, heat inputs, voltages and powers. Raw particle and energy inventories transform by an invertible affine change, the energy balance differs by a constant multiple of the particle balance, and the two probe temperature coordinates are unchanged. The proof of the linked note applies verbatim with rate scaling $10^6$ in both examples. The real part of the hot-current derivative in the normalized eigenvector direction is positive in the first example and negative in the second. Its nonvanishing proves the oscillatory signal in either case.
