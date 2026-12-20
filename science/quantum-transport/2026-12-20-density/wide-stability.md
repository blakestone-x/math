# Attraction with an opposite lead of large capacity

The [moving opposite probes construction](wide-column.md) can be recorded as an externally programmed schedule with local exponential attraction. Keep its notation and regard all interval endpoints as functions of the prescribed time only. The constructive direction when the simpler unit-density bound already suffices has [its own attraction proof](../2026-12-20-programmed/programmed.md).

Use the periodic metric of [the earlier stability proof](../2026-12-20-programmed/relay-stability.md). For inventory variations $v_i$ per unit density in $dz$, let $A_i=G(x_i)^{-1}$ along the orbit and write
$$
      a_i(z)=(1,z)A_i v_i,\qquad
                 \mathcal V=\tfrac12\sum_i N_i v_i^T A_i v_i .
$$
Variations at leads are zero. The contribution of each reciprocal contact of multiplicity $m$ is
$$
      -m\int(a_i-a_j)\big(w(x_i)a_i-w(x_j)a_j\big)\,dz .
$$
There is also the metric term $\sum_i N_i v_i^T\dot A_i v_i/2$. All active energies and states stay in fixed compact ranges with temperatures bounded below, so the matrices and their inverses are uniformly bounded. The argument below treats each piece at the times where derivatives exist.

## 1. Productive parts of the schedule

These include both long arcs, the larger-slope connecting segments, the upper turn and both radial growth and contraction. In these parts the two probes beside $J$ each have an internal contact to $J$ at a center bounded away from zero and of width at least a positive constant times $t$. They each have a productive contact of width comparable to $t$ to $L$ near zero. Thus the sum of the integrals of their affine squares on these lead contacts controls
$$
                       t(|v_{B_1}|^2+|v_{B_2}|^2).
$$
Indeed the integral on an interval is at least its width times the squared midpoint value, and the two midpoint coordinates are uniformly separated.

The singleton has its contact to $L$ near $U$ of width at least a constant times $t$, and a productive contact to each $B_j$. For each such cross interval,
$$
        \int a_A^2\le 2\int(a_A-a_{B_j})^2+C t|v_{B_j}|^2 .
$$
Hence we may use the midpoint value of $a_A$ on either of these cross intervals in a lower bound on the total integral of squared differences. On the long arcs and connecting segments, $|U|$ exceeds the magnitudes of these cross centers and all relevant widths by a factor tending to infinity. During growth and contraction, the displaced centers have sign opposite to $U$ and are separated from it by at least a constant times $b$. On the upper turn they remain at distance at least a constant times $b$ from $U$ by the large resting offsets, including when the two direct-to-$J$ contacts are disabled. The widths there are $o(b)$.

Using the two-point affine inverse for $a_A$, the total integral of squared differences is therefore bounded below by
$$
             c_0 t b^2\sum_i |v_i|^2 .
$$
On the long arcs one may replace $b$ by $t/R$, since $|U|\gtrsim t/R$ there.

The logit gaps on all these productive and internal bands are $O(t)$. For the upper turn this uses $P_* l=O(\sqrt{P_* v_a})=O(t)$ on the internal band, where $v_a$ is the turn speed. Indeed $P_* v_a/t^2=O(t^2/(W_*\sqrt b))=o(1)$. Completing a square in the contact formula as in the earlier stability proof therefore costs at most $O(t^2)\sum_i|v_i|^2$ even using just bounded total widths. For the metric terms, $N_i\|\dot A_i\|=O(t^2)$ whenever particle and moment rates are $O(t^2)$ by the smooth inventory coordinates. This covers all probes here except possibly $A$ in the upper turn, where the bound is $O(v_a)$. Both errors are $o(t b^2)$ since
$$
       \frac{v_a}{t b^2}\asymp\frac{t^2}{W_* b^{3/2}}\to0,
        \qquad W_*\ge t^{37/28},\qquad b\gtrsim t^{5/39}.
$$

Thus $\mathcal V$ is nonincreasing during these parts. On the long arcs,
$$
         \dot{\mathcal V}\le -c_1 t(t/R)^2\mathcal V
                             =-c_1\mathcal V/T_*,
$$
using $N_i\le1$. Their total duration is comparable to $T_*$, so they give a fixed strict contraction independent of small $t$.

## 2. The remaining parts

On the lower turn only $A$ is active against a lead. The contact term is nonpositive and the metric derivative is bounded by a constant times $|\dot\alpha|\mathcal V$, since $|\dot y|=O(|\dot\alpha|)$. Its integrated growth exponent is $O(t)$.

On each short rotation only one opposite probe is active against $J$. Again the contact term is nonpositive. The metric growth exponent is bounded by a fixed constant times the total variation of that probe's state, regardless of density. This is $O(r)$ at resting scale $r$ by the bounded angle change, $\rho_j=O(r)$ and the relative radial derivative bound in Section 4 of the construction. Summing over the fixed number of rotations gives $O(b)=o(1)$.

The complete period therefore contracts $\mathcal V$ strictly for all sufficiently small parameters. The periodic return map is continuously differentiable locally at the recorded orbit by the piecewise time prescription and smooth flux dependence on states. Its derivative is strictly contractive in the metric at the initial phase. This proves local exponential attraction with the clock fixed.

This is an AI-assisted mathematical derivation for independent review.
