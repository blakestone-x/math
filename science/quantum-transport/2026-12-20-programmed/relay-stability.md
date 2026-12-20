# Attracting operation of the alternating three-probe circuit

The [alternating construction](relay.md) can be made locally exponentially attracting for its programmed periodic schedule, with the same square-root order. We use the quadratic inventory method of [the programmed cycles](programmed.md), with a metric that changes during the fast motion of the auxiliary probe.

## 1. Extra damping during transitions

On each transition interval in energy, $[2,3]$ or $[4,5]$ in $z$, the construction requires a signed current density of order $O(t^2)$ constant in energy. Add a density $+t^{3/2}$ on the first and last quarters of that interval and $-t^{3/2}$ on the middle half. The addition has zero particle and $z$-moments at every instant. The auxiliary trajectories and all exact returns are unchanged. The magnitude everywhere on the intervals is between $t^{3/2}/2$ and $2t^{3/2}$ for small $t$. This is still available since the occupation margins exceed $c_0 t$. Using the same sign choice of lead as before, the transmission probability is now bounded below by $t^{3/2}/2$ on these intervals, since an occupation difference has magnitude at most one. All performance estimates and continuity in $t$ persist.

## 2. Contraction for the recorded schedule

Once the orbit is found, prescribe all contacts as functions of time, with no response to perturbations. Use the inventories per unit density in coordinates conjugate to $(1,z)$, integrating in $dz$ with the fixed reference subtracted. Let $y_i$ be a variation of these two inventories, with $y_i=0$ at leads, and $N_i$ the density. Put $A_i=G(x_i)^{-1}$ along the orbit, $u=(1,z)^T$ and $a_i=u^T A_i y_i$. The variation of occupation is $w(x_i)a_i$ by the differentiated inventory formula. Consider
$$
                 V=\frac12\sum_{i=A,D,B} N_i y_i^T A_i y_i .
$$
All matrices and their inverses are uniformly bounded on the compact orbit range. Each reciprocal contact contributes
$$
              -\int \mathcal T_{ij}(a_i-a_j)
                    \big(w(x_i)a_i-w(x_j)a_j\big)\,dz
$$
to $\dot V$ besides the metric terms $\sum_i N_i y_i^T\dot A_i y_i/2$.

During operation all active energies stay in a fixed compact set, $w(x_i)$ is bounded below there and each active logit gap is $O(t)$. For fixed positive constants $c,C$ one therefore has
$$
       (a_i-a_j)\big(w(x_i)a_i-w(x_j)a_j\big)
          \ge c(a_i-a_j)^2-C t^2(|y_i|^2+|y_j|^2)
$$
by completing a square. The total active width is $O(\sqrt t)$, so the error after integration is $O(t^{5/2})\sum |y_i|^2$. Each probe has its own internal band to its group's lead of width comparable to $\sqrt t$. On any such band of width $L$, the integral of $a_i^2$ is at least $c' L^3 |y_i|^2$ since it is $L$ times the squared midpoint value plus $L^3/12$ times the squared slope, and the map to these two coefficients has uniformly bounded inverse. The metric derivative terms are $O(t^2)\sum |y_i|^2$ since $B$ is fixed and the other states move at speed $O(t^2)$. We obtain
$$
               \dot V\le -c''t^{3/2}\sum |y_i|^2
$$
for small $t$.

On a transition only $B$ moves. It communicates exclusively with leads. On the two fixed intervals of length one the transmission lower bound and the same affine integral estimate give total contact contribution at most $-c'''t^{3/2}|y_B|^2$. Since $\dot A_B=O(t^{-4})$ and $N_B=t^6$, its metric term is $O(t^2)|y_B|^2$. Hence $\dot V\le0$ there as well.

The metric is continuous and periodic, including the switching times. Over one full period $V$ contracts strictly. The local return map for the prescribed contacts is continuously differentiable since on each of the finitely many time pieces the flux law is smooth in the states with locally bounded derivatives at fixed $t>0$. Its derivative at the cycle is strictly contractive in the initial metric. This proves local exponential attraction at fixed schedule phase for every sufficiently small $t$. There is no uniform convergence rate as $t$ tends to zero.

This is an AI-assisted mathematical derivation for independent review.
