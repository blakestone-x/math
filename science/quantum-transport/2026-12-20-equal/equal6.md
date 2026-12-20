# Six resonances also suffice at equal heat

A constant coherent lead mixer permits the [equal-heat reversal](equal.md) with six simple determinant poles. The two stable probe solutions still have temperatures strictly between the lead temperatures. In this version their chemical potentials exceed both lead potentials. The seven-pole design gives strict interiority for all four probe parameters.

## Data and result

Use $s=10^{-12}$, $T_H=2$, $T_C=1/32$ and $\mu_C=1.12$. Define the unrotated four-port $S$ as in [the rational proof](../2026-12-19-bistability/rational.md), with internal rows at 4 and 8 unchanged and just these four additional rows. All decimals are exact.

| Probe | Energy | $p$ | $q$ |
|:--|--:|--:|--:|
| $A$ | $-0.04$ | 2547.054836 | 163485.773277 |
| $A$ | $0.04$ | 1011.341345 | 173098.501539 |
| $B$ | $0.96$ | 75.854893 | 3434.980914 |
| $B$ | $1.04$ | 655.441056 | 1768.457790 |

The probe entry is $p+q$, the other probe entry zero and the lead entries $p,q$ respectively. Put $k=34187$, $\delta=ks/4$ and
$$
  R=I_2\oplus\begin{pmatrix}
  \sqrt{1-\delta}& i\sqrt\delta\\
  i\sqrt\delta&\sqrt{1-\delta}
  \end{pmatrix},
     \qquad \widehat S=R S R.
$$
The constant matrix is symmetric and unitary with determinant one. The realized circuit $\widehat S$ remains reciprocal and inner with exactly the same determinant. The probabilities include the coherent interference from this mixer.

There exists a shared $\mu_H\in(1.20752176177685,1.20752176177686)$ giving two equilibria with the same positive heat
$$
     227877.1752148<Q_H/s<227877.1752150.
$$
The first gives $0.0359193<P/s<0.0359195$ and the second $-0.0237960<P/s<-0.0237958$. Both are locally exponentially attracting with either of the two storage laws in [the band example](../2026-12-19-bistability/roots.md). The equality is at the bias defined by the root. Roundoff of that bias can break the exact equality.

## Certificate

Run `python3 -B equal6.py` with the same dependencies as [equal.py](equal.py). The [checker](equal6.py) runs the same nine-variable contraction with the following changes.

* In the pole calculation $M=D-iVV^\top$ is unchanged. In the residue numerator replace $V^\top u$ by $R V^\top u$, and use $R^2$ as the constant amplitude term at infinity.
* The constant background probability $|R^2|^2$ entrywise has lead exchange $4\delta(1-\delta)$, with both probes reflecting. Thus in addition to the residue terms for scaled hot currents one includes
$$
   k(1-\delta)
   \left(\mu_H-\mu_C,\
      \frac{\mu_H^2-\mu_C^2}{2}
        +\frac{\pi^2}{6}(T_H^2-T_C^2)\right).
$$
These expressions follow from the Fermi particle and energy integrals with the filled sea subtracted. Differentiate them also with respect to $\mu_H$. Use $\log 32=5\log 2$ in the cold residue terms.

The [log](equal6.txt) checks preconditioned displacement below $10^{-17}$ and Lipschitz bound below $10^{-9}$ on a box of radius $10^{-16}$. The ninth residual imposes equality of hot heats. The two fixed-bias quartic tests for each equilibrium give strictly positive eigenvalues before multiplication by $-s$. For a numerical diagnostic, the [real-axis replay](equal6_mesh.py) evaluates the rotated matrix directly with NumPy and SciPy, giving [consistent currents](equal6_mesh.txt). No minimum degree or performance guarantee is inferred.
