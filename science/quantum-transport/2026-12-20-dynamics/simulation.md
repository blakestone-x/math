# A finite three-probe oscillation test

This is a numerical test of the [three-probe construction](ring.md) using the full six-dimensional inventory equations. The existence theorem uses successive limits. The following specific routing, its cycle and its stability estimates have not been certified by interval enclosures.

Fix $T_H=2,T_C=1,\mu_H=-37.5,\mu_C=112.5$ and use the notation of the construction with
$$
      s=1.5,\quad n=5,\quad N=25,\quad e=0.2,\quad
      \kappa=15,\quad h=0.004,\quad\epsilon=10^{-8}.
$$
Use all fifteen swaps. Each internal interval is centered at its designated energy and has width $\epsilon w_i$. At each external site, center the entire contact interval at the specified energy, give it width $\epsilon$ times the total mass and split it into the prescribed fractions, hot first and cold second. Reflect all untouched ports. The function **routing** in [oscillator.py](oscillator.py) constructs these intervals, with probes indexed from 0 to 2 in the code. The narrowest interval has physical width about $1.67\times10^{-8}$ in energy units.

Start at $a=a^*$ and $u=(0.4,-0.2,-0.2)$. Integrate in scaled time $\epsilon t$ through 220, using simultaneous balances as the rates of change of the inventories. In particular with $I_i$ the incoming net particle current divided by $\epsilon$ and $W_i$ the incoming net energy current divided by $\epsilon$, the integrator uses
$$
         \mu_i'=I_i,\qquad T_i'=\frac{3(W_i-\mu_i I_i)}{\pi^2 T_i}.
$$
A cycle is sampled between successive downward crossings of $T_3=1.5$. For the last of 57 sampled cycles the two integrations give the following results.

| Quantity | Approximate value |
|---|---:|
| Scaled period | 3.860803 |
| Period in the original unit-density time | $3.860803\times10^8$ |
| Temperature range across all probes | 1.18745 to 1.93872 |
| Hot particle current | $-7.78754\times10^{-5}$ to $-7.78326\times10^{-5}$ |
| Hot peak-to-peak variation | $4.2853\times10^{-8}$ |
| Largest modulus of a return-map eigenvalue | 0.721 |

![One simulated cycle at fixed bias](waveform.png)

The [trajectory log](oscillator.txt) compares BDF with four-point Gauss–Legendre integration per interval and Radau with eight points. Their maximum discrepancy over the period and 513 evenly spaced phase values of all physical probe variables and both scaled lead currents is below $2\times10^{-7}$ in this run. The [sample table](wave.csv) gives the latter run. Both integrations find a nearby equilibrium with largest linear growth rate $0.04868$ per scaled time unit.

The [return test](section.py) uses LSODA and two central-difference spacings in the five remaining physical coordinates, returning near the observed cycle time by solving $T_3=1.5$ on the bracket $[3.4,4.5]$. In the [saved return test](section.txt) the largest eigenvalue moduli are 0.72070 and 0.72074. The other computed moduli are below $10^{-5}$ and are too small for precise estimation with these settings. The matrix entries differ by up to $6.49\times10^{-5}$ between the two settings. These figures are numerical diagnostics. A physical cycle frequency or signal-to-noise estimate would require separate conductance, capacity and noise data.

Use Python 3 with NumPy and SciPy. Matplotlib is needed only for the figure. Run from this directory with assertions enabled.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B oscillator.py
OPENBLAS_NUM_THREADS=1 python3 -B section.py
python3 -B waveform.py
~~~

The first command writes wave.csv. The final command recreates the [vector plot](waveform.pdf) and the inline figure.
