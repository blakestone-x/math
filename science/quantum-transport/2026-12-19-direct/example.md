# A quantitative time-sharing gain with no probes

**Computer-assisted example.** Keep one elastic channel, temperatures 2 and 1, heat budget **0.185**, total variation at most one, and $k_B=h=1$. Here use the original power and heat units, four times the normalized values in the general theorem. The bias $v$ in this example is also the physical potential difference because $T_H-T_C=1$. Write $P_{\rm one}$ for the best static power and $P_{\rm mix}$ for the best average under this budget. Then

$$
\begin{aligned}
 0.06762751549 &< P_{\rm one}<0.06762751553,\\
 0.06812326819 &< P_{\rm mix}<0.06812326822,\\
 0.733063 &<100(P_{\rm mix}/P_{\rm one}-1)<0.733064.
\end{aligned}
$$

The positive difference is about 0.000495753 power units. This is the available margin for average extra electrical costs at unchanged heat. The heat constraint applies to the average. The two instantaneous heat inputs are about 0.14502 and 0.25090, so an instantaneous cap of 0.185 would rule out this strategy.

## Two settings

* At bias $v=2.43934474$ transmit one half for $2v<E<2v(1.5611037105)$ and zero elsewhere.
* At bias $b=3.71756353$ transmit fully for $E>2b$ and zero elsewhere.

Use the second setting for fraction $(0.185-Q_1)/(Q_2-Q_1)$, about **37.75661809%** of the time. This exactly matches average heat without rounding the fraction. Each setting is realized by a two-port symmetric unitary with diagonal $\sqrt{1-\tau}$ and off-diagonal $i\sqrt{\tau}$. These ideal thresholds have no specified rational realization. In hardware the cost of changing bias, replacing the filter response, buffering heat and waiting to equilibrate would matter.

## Certifying the static comparison

The [checker](example.py) uses the rational [Fermi integral bounds](../2026-12-19-matched-heat/heat_intervals.py). It brackets the optimal bias separately for each filter type by 60 bisections, with derivative signs certified at both endpoints and at every cut. Uniqueness and the derivative signs outside those brackets come from the [direct result](direct.md). For the finite window put $A=1/(2c)$ and $B=1/c-1$. In the units used here the full-height currents are
$$
\begin{aligned}
 P&=v(L(v)-2L(Av)+L(Bv)),\\
 Q&=2vL(v)+3D(v)-(v/c)(2L(Av)-L(Bv))-4D(Av)+D(Bv).
\end{aligned}
$$
Divide by two for the variation-limited boxcar. For the full step keep just $vL(v)$ and $2vL(v)+3D(v)$. These expressions follow from integrating the Fermi functions as in the [break-even study](../2026-12-19-loss/break_even.md).

A single price bounds every time-sharing policy. It cannot give the sharp static upper bound here. Instead use five separate prices for static settings. In each bias interval, bound both curves $P-cQ$ by their interval maxima, using the respective optimizers clipped to that interval, then add $0.185c$. This bounds all allowed transmissions by the three-interval argument of the [variation theorem](variation.md).

| Bias range | Price | Power upper, rounded up |
|:---|---:|---:|
| 0 to 2.67 | 0.295932366224 | 0.06762751553 |
| 2.67 to 3.03 | 0.31 | 0.06758119 |
| 3.03 to 3.35 | 0.32 | 0.06739633 |
| 3.35 to 3.70 | 0.33 | 0.06744729 |
| 3.70 to infinity | 0.3355871873 | 0.06762750 |

At the first price the maximizing half-height window has heat just above the cap. Multiplying that transmission by $0.185/Q$ makes it feasible and gives the static lower bound. The alternating strategy gives the other lower bound. For its upper bound apply the same price $c=1/(2\cdot1.5611037105)$ to the entire bias range.

The same checker brackets the crossover by opposite signs at $Y=0.5611037105$ and $0.5611037106$. The heat endpoints lie between 0.14502256584 and 0.14502256588 for the window and between 0.25090449021 and 0.25090449031 for the step. They increase with $Y$ by the respective support derivatives. [Numerical quadrature](diagnostic.py) also reproduces the power and fraction directly from the two Fermi functions.
