# The optimal error with noisy current measurements

**27 December 2026 · Proposed extension.** The [measurement theorem](README.md) used exact arithmetic to locate isolated joins. There is a way to avoid that step entirely. With bounded readout noise, the optimal worst-case error for recovering the entire peak curve is

$$
 \boxed{\displaystyle \asymp D^{-2}+\epsilon .}
$$

Here $D\ge1$ is the number of scalar readings and $0\le\epsilon\le1/8$ bounds the absolute error in **each** end current. This holds separately for maximum and integrated absolute error over the total resistance interval $[0,1]$. The constants are absolute and are not intended for calibration.

## 1. Experiment class

Use the binary bars and spacing condition of the [main note](README.md), with the join count supplied. One experiment reports one end current. It may set $0\le\rho\le1$, a difference in end temperatures of magnitude at most one and any integrable heater with $|f|\le1$ almost everywhere. Measurements are selected in advance. The errors may be adversarial and correlated. The decoder need not be continuous and is given no extra geometry. The theorem also allows deterministic adaptive protocols whose noiseless transcripts are continuous in the widths. No uncertainty in the spatial heater, resistance settings or end temperatures is included.

The lower bound of order $D^{-2}$ remains valid by taking zero noise. For fixed controls the flux is continuous in the layer widths because the primitive of the heater is continuous. For adaptive protocols the noiseless continuity condition ensures exactly the same argument.

## 2. Stable interpolation without identifying a join

Use the same $2L+2$ end-current tests as in §5 of the main note, $h=1/L$, and first consider their noiseless values. At $y$ in a grid cell $[a,b]$ use the linear interpolant of $J_0$ for the bulk. For $W=J_1-J_0$ on an interior cell, use instead the maximum of the **extensions** to $y$ of the two secants on $[a-h,a]$ and $[b,b+h]$. On the first or last cell interpolate $W$ directly. To evaluate $J_\rho(y)$ add the bulk estimate and $\rho$ times this contact estimate.

Convexity keeps both extended secants below $W$. If $n<L/2000$ the join spacing exceeds $4h$. The first and last cells are free of joins. For every interior cell there is at most one join in the three cells together. When that join is in $[a,b]$, the adjacent secants give the two affine branches of $W$ there. Their maximum equals $W$. Otherwise at least one secant continues the exact affine piece across the cell. This argument includes joins on grid nodes.

When $n\ge L/2000$, a three-cell union has contact mass at most $1500h+1/n\le3500h$. Each individual hinge outside that union is represented exactly by either secant. Inside it, the error of each extended secant is bounded by $2h$, since both the hinge and its secant have slope in $[0,1]$ and agree at the adjacent node. The boundary-cell estimate obeys the same bound. Thus contact error is at most $7000h^2$. Bulk error is always at most $h^2$, by the bulk density bound. This proof uses the same estimator in both ranges of $n$.

## 3. Propagation of instrument error

Clip each no-source flux to $[1/2,2]$ before inversion, and clip the other fluxes to $[0,1]$. These intervals contain the true readings, so clipping costs nothing in the error bound. The recovered masses $P_0,P_1$ are in $[1/2,2]$ with errors at most $4\epsilon$. A recovered grid value $J_\rho(y)=P_\rho(y-\text{left flux})$ at $\rho=0,1$ has error at most $6\epsilon$. The grid error for $W$ is at most $12\epsilon$.

Extend the two secants at most one full cell. Each extended value is a linear combination with absolute coefficient sum at most three. Taking a maximum is 1-Lipschitz in the maximum norm. Thus for a given coordinate $y$ the added error in the combined estimate is at most $42\epsilon$. The possibly different limits at a grid node can be resolved by choosing the cell on the right, except at 1. The estimate holds on either side.

Interpolate the two masses and the two $J(1)$ readings affinely in $\rho$. Form $\widehat C$ by clipping $1-\widehat J_\rho(1)/\widehat P_\rho$ to $[0,1]$. Its error is at most $20\epsilon$ since $\widehat P_\rho\ge1/2$ and $J_\rho(1)\le P_\rho$. Evaluate the estimate in §2 at this recovered coordinate. The **true** hinge integral is 2-Lipschitz in $y$ by the mass bound. The total error is at most
$$
 7001 h^2+82\epsilon .
$$
As in the main note take $L=\lfloor(D-2)/2\rfloor$ when $D\ge4$ and a bounded trivial estimate otherwise. This proves the upper rate in both norms.

## 4. Why measurement error cannot be averaged away in this model

Use one join at $q$ with material 1 on the left, material 2 on the right. Compare $q=1/4$ and $q'=1/4+\delta$, where $\delta=\epsilon/4$. For any allowed test, the mass changes by $\delta/2$. In the flux formula the numerator changes by at most $3\delta/2$ since the source primitive is bounded by one and 1-Lipschitz. The signed left flux has absolute value at most three. Division by mass at least $1/2$ bounds the flux difference by $6\delta$. Either end current therefore differs by less than $2\epsilon$ for $\epsilon>0$. Reporting the midpoint for the two candidates is permitted at every reading. This also forces identical transcripts under adaptive control by induction.

In the target experiment, for $q\in[1/4,9/32]$ and $0\le\rho\le1/100$,

$$
 C=\frac{(1+q^2)/4+\rho q}{(1+q)/2+\rho},\qquad
 M=C^2/4+Cq/2-q^2/4+\rho(C-q).
$$

Indeed $C-q=(1-2q-q^2)/(2(1+q+2\rho))>0.13$ and $C\le1/2$. Differentiating gives

$$
 \frac{\partial M}{\partial q}=
 \frac{(C-q-2\rho)(1-C)}{2(1+q+2\rho)}>1/50 .
$$

Thus the two peak curves differ by at least $\delta/50$ on an interval of length $1/100$. The triangle inequality forces worst integrated error at least $\epsilon/40000$ and maximum error at least $\epsilon/400$. Combining with the information lower bound proves the claimed order. The noise example changes the inventory, unlike the noiseless obstruction.

See [noisy.py](noisy.py) for exact stress tests. The proof is uniform over the noise cube. Enumerating a finite subset of perturbations cannot replace it.

