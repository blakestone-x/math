# A single equilibrium limits every direct spectrum

## 1. A converse for this orbit

Keep the six probe bands, lead temperatures and [certified orbit](cycle.md) fixed at $h=-.78,\ v=-1.48$. Allow **any** additional direct hot-to-cold transmission spectrum independent of the reservoir states. This includes arbitrary filters on the unused energies, extra lead modes and, more generally, a nonnegative measure for which both direct power integrals converge absolutely. The probe contacts, storage and equations remain fixed. For each spectrum let $P_c$ denote the resulting cycle power and $P_{\rm ss}$ the supremum of power at all positive-temperature equilibria over both lead potentials, using that same spectrum.

**Proposed computer-assisted theorem.** One pair of steady potentials works for all these spectra. At
$$
                H=-.7854612,\qquad V=-1.48224548
$$
there is an equilibrium with power
$$
            P(H,V)>.997819\, P_c +2.5\cdot10^{-14}.
$$
Here $H,V$ denote the hot and cold potentials respectively. Their difference $V-H$ is the voltage. For $P_c>0$ this implies
$$
               \frac{P_c-P_{\rm ss}}{P_c}<.002181 .
$$
The [two direct bands](strong.md) achieve more than $.0021484$ on this scale. Hence they achieve over $98.5\%$ of the supremal relative advantage possible by adjusting only the direct spectrum at this orbit. This concerns relative advantage over the same device's best steady setting, without requiring stability of the steady competitor. It does not bound other probe networks or other choices of the operating orbit.

## 2. A pointwise inequality at every energy

Write $\lambda=.997819$ and
$$
 s(E;h,v)=(v-h)\big[F((E-h)/2)-F(E-v)\big],
 \qquad F(t)=\frac{1}{1+\exp t}.
$$
We exhibit a pointwise comparison which works without information about where the direct transmission is located. Let
$$
 u=e^{E/2},\qquad
 a=e^{-h/2},\quad b=e^{-v},\quad A=e^{-H/2},\quad B=e^{-V}.
$$
The inequality $s(E;H,V)>\lambda s(E;h,v)$ is equivalent to strict positivity for $u>0$ of
$$
 \begin{aligned}
 R(u)={}&(V-H)(Bu-A)(1+au)(1+bu^2)\\
         &-\lambda(v-h)(bu-a)(1+Au)(1+Bu^2).
 \end{aligned}
$$
This follows by clearing the four positive Fermi denominators and dividing by $u$. For $R=\sum_{j=0}^4 c_j u^j$ the [checker](converse.py) finds $c_2,c_3,c_4>0$. Thus $R(u)-c_2u^2$ is convex on $[0,\infty)$. With $s=.159$ the supporting line at $s$ gives
$$
 R(u)\ge R(s)+R'(s)(u-s)+c_2(u-s)^2
        \ge R(s)-R'(s)^2/(4c_2)>8\cdot10^{-9}.
$$
Integrating against any permitted direct spectrum preserves the weak inequality. A strict advantage for the bare contribution below suffices even for the zero measure.

## 3. The same equilibrium for every filter

The direct contacts do not enter the four probe equations. At $H,V$ the checker gives an equilibrium with flank current $X_*$ satisfying
$$
    79.015327989679\le 10^9X_*\le79.015327989680 .
$$
Together with $78.824293<10^9\langle X_H\rangle<78.824295$ in the orbit proof this gives
$$
          (V-H)X_*-\lambda(v-h)\langle X_H\rangle>2.5\cdot10^{-14}.
$$
Adding the direct comparison proves the claim.

Use Python 3 with assertions enabled in the same directory as [the orbit checker](cycle.py).

~~~sh
python3 -B converse.py
~~~

The [transcript](converse.txt) uses outward integer endpoints. The checker uses the same interval arithmetic and 25-node quadrature as the orbit proof. The changed lead potentials preserve its quadrature bounds and the same state bounds are checked. Four Newton steps at the comparator potentials propose a center $y$ in the scaled state coordinates. For the field $f$ there and an approximate inverse $L$ of its derivative, on the closed maximum-norm box of radius $r=10^{-23}$ about $y$ it proves
$$
    \|Lf(y)\|_\infty<r/2,\qquad
    \|I-LDf\|_\infty<1/2 .
$$
Consequently $L$ is nonsingular and $z\mapsto z-Lf(z)$ contracts the box into itself, certifying the required equilibrium.
