# Why the heat equality matters

Keep the original direct band of center $2.73725848$ and full width $0.00000235362$. Move both chemical potentials down by $0.08$ from the [certified cycle](cycle.md), giving $\mu_H=-1.049815384814427$, $\mu_C=.7437215466$. There exists a locally exponentially attracting equilibrium with

$$
207.24852460 < 10^9 P <207.24852461,\qquad
1236.46952431 < 10^9 Q <1236.46952432.
$$

It draws less heat and produces more power than the cycle. The comparison at exactly matched heat does not persist if unused heat is allowed.

Run the [checker](cap_counter.py) with Python 3 and assertions enabled. It uses [the engine proof library](../2026-12-20-engine-cycle/engine.py) and the same interval arithmetic and integration bounds. Two Newton steps produce a candidate center $y$ in $(\mu_A,T_A,\mu_B,T_B)$. For the four scaled particle and energy balances $f$, an approximate inverse $L$ of their Jacobian, and $r=10^{-22}$, the checker proves

$$
\|Lf(y)\|_\infty<r/2,\qquad
\sup_{\|u-y\|_\infty\le r}\|I-LDf(u)\|_\infty<1/2 .
$$

The map $u\mapsto u-Lf(u)$ contracts the closed box into itself and $L$ is nonsingular. Throughout the box the scaled inventory Jacobian's monic characteristic polynomial has positive coefficients $1,a_1,a_2,a_3,a_4$ and $a_1a_2a_3-a_3^2-a_1^2a_4>0$. The quartic Routh–Hurwitz criterion gives strict stability. The direct band contributes only to readout. For that band the occupations are analytic and bounded by 1 in the complex energy disk of radius $1/2$ about the center, where $|E-\mu_H|<5$. The 32-point positive Gauss rule and the integral both reproduce degree 63, so the error per scaled direct current or heat is at most $2\cdot10^9 w\cdot10\, w^{64}/(1-w)<10^{-26}$ with $w=0.00000235362$. The [output](cap_counter.txt) gives outward integer endpoints times the printed power of ten.
