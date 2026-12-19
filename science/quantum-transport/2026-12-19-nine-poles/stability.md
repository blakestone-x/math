# One globally attracting state for each directional engine

**Proposed computer-assisted theorem.** For each of the three fixed filters with degree 9, 11 or 13, fix the operating bias selected for the reference heat. Include any of the specified uniform self-return levels with its corresponding bias. The two probe balances in particle and energy have exactly one joint solution among all positive temperatures and all real potentials. The same holds for the twelve cuts of the [ideal directional optimum](../2026-12-19-directional-maximum/README.md) frozen at its optimum bias. There is no heat or power restriction on the other candidate steady states.

Under the [instantaneous inventory model](../2026-12-19-stability/steady.md), the state is globally exponentially attracting. Use fixed, measurable probe densities of states between constants $0<m\le M<\infty$ on the whole line. There are no thermal links here. Currents depend only on the current equilibrated occupations at fixed transmission probabilities and fixed lead conditions. This model does not include propagation delays or feedback by a bias controller.

## 1. Directional currents

Take $x=E-2v_0$ in the fixed filter, using $v_0=v$ for the ideal optimum. Put $u=(1,x)^\top$, $z_i=(x-\nu_i)/T_i$, $\nu_i=\mu_i-2v_0$ and $f_i=1/(1+e^{z_i})$. Denote the balanced reference by stars. Its existence and location are supplied by the power certificates. Set
$$
 p_i=z_i-z_i^*=d_i^\top u,\quad h_i=f_i^*-f_i,\quad
 \tau_i=\|d_i\|_\infty,\quad L(\tau)=\min(\tau^2,4\tau).
$$
Consider first the unscaled probabilities $T_{ij}$, with outgoing probe moment vector $\mathcal F_i=\int u(f_i-\sum_j T_{ij}f_j)\,dx$. A fixed self-return fraction $z$ multiplies every current by $1-z$, so at its selected bias the same reference still balances the unscaled currents.

Define
$$
       W_0=\max(T_{AB},T_{BA}),\qquad E_i=1-T_{ii}-W_0.
$$
Both the row and the column sums are one, so $E_i\ge0$. Subtract the reference and form $D=-\sum_{i=A,B}d_i^\top\mathcal F_i$. Its integrand is
$$
  \sum_{i=A,B}(1-T_{ii})p_i h_i-T_{AB}p_A h_B-T_{BA}p_B h_A .
$$
For equal signs of $p_A,p_B$, both cross products are nonnegative. Replacing the two coefficients by $W_0$ gives the lower bound
$$
          E_A p_A h_A+E_B p_B h_B+W_0(p_A-p_B)(h_A-h_B).
$$
For opposite signs, simply retain the two external terms. Thus the [reciprocal dissipation test](../2026-12-19-stability/radial.md), Sections 3–4, applies directly with these effective external coefficients. That test only bounds the **negative part** of the last term and uses none of its favorable contribution. This argument does not impose symmetry on the measured probabilities.

## 2. Integer replay

Run [stability.py](stability.py) from the directory of the design files with Python 3.11 or later, assertions enabled, and GNU C++17 supporting signed 128-bit arithmetic and undefined behavior sanitization. Keep the neighboring stability project. It provides the [Fermi table](../2026-12-19-stability/radial.py) and [integer subdivision](../2026-12-19-stability/radial.cpp).

~~~sh
python3 -B stability.py
~~~

The input boxes in $(a,b,d,e)$, the intercepts and slopes of $z_A,z_B$, have radii $.018(.95,.16,.23,.04)$ about the file values. This encloses the full [self-return continuation boxes](cutoff.md) as well. For the ideal case center the same box at $(1.228237,.874635,1.683161,.528975)$.

* For the ideal case the [root certificate](../2026-12-19-directional-heat/verify.log) supplies the thirteen permutations and cut enclosures rounded out to thousandths. Include all possible permutations on a cell straddling an uncertain cut.
* For a degree $n$ filter use [the exact gate recurrence](certify.py). Recover polynomials with one common positive denominator for $1-T_{AA},1-T_{BB},T_{AB},T_{BA}$ by Newton forward differences through degree $2n$. The input integer variable is $160x$, and clearing the common factorial does not affect any ratio. The checker evaluates at three points as a consistency check.
* On each cell $[j/50,(j+1)/50]$ transform to $x=(2j+1+t)/100$, $|t|\le1$. For a ratio $N/D_0$, let $v$ be its center value times $10^9$ rounded down. Bound the scaled error by the sum of absolute coefficients of $10^9N-vD_0$ divided by the constant denominator coefficient less the sum of all other absolute denominator coefficients. This last difference is checked positive. Form lower bounds for $E_i$ and an upper bound for $W_0$.
* At each tail $x=\pm(64+t)$, $t\ge0$, coefficient comparisons give $W_0\le.12$, $E_A\ge.22$, $E_B\ge.32$. Keep $.02$ of each external term for the decay proof and allocate $.20$ to the other probe's loss. This gives the same ratio $.12/.20=.6$ as the earlier $.18/.30$. All adverse tail estimates of the reciprocal test remain valid, in particular the bound $.0005 L(\tau_i)$ for the integrated charge to probe $i$ on the two tails.

The temporary copy of the integer checker takes four devices in order of degree 9, 11, 13 and ideal. The other change moves the start of the unused thermal reserve from 16 to 64, outside the cell calculation. Every external coefficient from 7 to 64 in absolute energy can go to reducing the other probe's charge. The thermal penalties still subtracted in the code are nonnegative and unnecessary. The [log](stability.txt) covers 613 accepted boxes, each with certified normalized dissipation at least $.002$ before the tail charge. An initial test using the old thermal reserve at 16 failed its input condition for the degree-13 filter. None of these conclusions allow an extra heat link.

## 3. Uniqueness and return

We obtain for the unscaled currents
$$
 D\ge .001\sum_{i=A,B}L(\tau_i)+.02\sum_{i=A,B}\int_{|x|\ge64}p_i h_i\,dx .
$$
Every additional stationary state would have $D=0$ and hence coincide with the reference. The inventory law is $\dot n_i=-(1-z)\mathcal F_i$ for
$n_i=\int\rho_i(x)u(f_i-\mathbf1_{x<0})\,dx$. The binary relative entropy storage of Section 5 of the reciprocal test differentiates to $-(1-z)D$. Its comparison with the unit-density divergence uses only the last inequality and the same reference boxes. The continuation argument applies because the actual external transmission in each row is at least $E_i$ on the tails, every probability is nonnegative and the row sums are one. Thus a probe approaching zero temperature receives a strictly positive heat inflow from the leads at bounded potential. The equilibrium attracts every initial state with positive finite temperatures and finite potentials. The Euclidean distance in those four variables is at most
$$
          \sqrt{8M/m}\,\exp\!\left(-10^{-9}(1-z)t/(2M)\right)
$$
times its initial value. This intentionally conservative bound is not an estimate of the typical settling time.
