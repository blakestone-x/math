# A rational selector with sparse internal connections

Use the [matched reciprocal model](../2026-12-19-support/matched_saddle.md). Fix one mode at each lead, temperatures 2 and 1, lead potentials 0 and $v$, and $k_B=h=1$. Use at most $N$ one-mode equilibrium probes, separately balanced in particles and energy. Work on the full real axis. Require the scattering matrix to be rational, analytic and contractive in the open upper half-plane, symmetric and unitary on the real axis. Draw an internal edge whenever a probe-to-probe transmission is nonzero as a function of energy. The maximum internal degree $k$ counts distinct probe neighbors, excluding the leads.

**Proposed theorem.** For upper budgets $N,k$ tending to infinity at arbitrary relative rates, the infimum power shortfall from the unrestricted ceiling $P_m=0.43162296413\ldots$ satisfies
$$
          \boxed{\Delta^{\rm rat}_{N,k}\asymp\max(N^{-2},k^{-4}).}
$$
This holds at the direct maximum-power heat $Q_*=1.520925068455\ldots$ and under that cap. The upper construction keeps $v=v_m$, the unique limiting positive voltage. No order, delay, temperature, internal bandwidth or lower bound on the strength of a nonzero link is imposed. The graph is a constraint on entries of the scattering matrix, not the graph of microscopic circuit components.

With ideal measurable switches, [two neighbors suffice](../2026-12-19-ring/ring.md) to attain order $N^{-2}$. The present theorem requires order $\sqrt N$ neighbors to attain that rate with passive rational scattering. Every reduction below preserves exact probe balances. Simply approximating a sparse scattering matrix entrywise would generally destroy the zero pattern.

## 1. Packing lead contacts

Every nonzero rational entry is nonzero at almost every real energy. Take one common energy at which all such entries are nonzero. Any set of probes pairwise at internal graph distance greater than two has columns supported on disjoint probe rows, since each column can use only its own row and its neighbors there. Consequently their projections onto the two lead rows are pairwise orthogonal. At most two have nonzero projection. Symmetry identifies these with the probes contacting the leads.

Take a maximal such separated subset of the probes contacting the leads. Its radius-two balls cover all contact probes. A ball has size at most $1+k+k(k-1)=1+k^2$, so the total number of contact probes satisfies
$$
                       K\le\min(N,2+2k^2).
$$
Apply the [contact-count obstruction](../2026-12-19-ring/ring.md), which gives loss at least a constant times $(K+1)^{-2}$ independently of the number of probes without external contacts. This proves the lower bound. The packing argument works for any common support pattern present almost everywhere.

## 2. A grid of selectable ports

There are $m^2$ internal points in each of two identical grids, one grid for each lead. On one grid take real unit vectors $a,b\in\mathbb R^m$ and define
$$
 P=aa^\top\otimes I_m,\quad Q=I_m\otimes bb^\top,\quad u=a\otimes b .
$$
These commuting projections satisfy $PQ=uu^\top$. For a unit complex scalar $\zeta$ with $\operatorname{Re}\zeta\in[1/2,1]$, put
$$
       A=I+(\zeta-1)P+(\bar\zeta-1)Q,\qquad
       r=\zeta+\bar\zeta-1\in[0,1].
$$
On the simultaneous eigenspaces with labels $00,10,01,11$ the symmetric matrix $A$ acts by $1,\zeta,\bar\zeta,r$ respectively. Only $u$ has the last label. In the physical basis $A$ connects a point only to others in its own row or column. The potentially dense term $PQ$ is absent.

Let $D$ be the $2m^2$ by 2 real isometry with one copy of $u$ in each grid, $U$ any two-by-two unitary, and $s$ complex with $|s|^2=1-r^2$. Define
$$
 S_0=\begin{pmatrix}
 -r\alpha UU^\top & sUD^\top\\
 sDU^\top & I_2\otimes A
 \end{pmatrix},\qquad \alpha=s/\bar s .
$$
At $s=0$ use any limiting phase. This is symmetric. On the active four-dimensional subspace, remove the unitary congruence by $\operatorname{diag}(U,I_2)$. What remains is the two-by-two block with scalar entries $-r\alpha,s,s,r$, tensored with the identity. Its column inner product vanishes since $\bar\alpha s=\bar s$, and each column has norm one. The orthogonal complement is unitary by the eigenvalues above.

Use the following settings. With $J$ denoting the two-port swap, write $R=(I-J)/2$ and $W=I+(i-1)R$. Then $W W^\top=J$.

* To connect the two leads to a selected pair of ports at grid coordinates $(i,j)$ take $a=e_i$, $b=e_j$, $\zeta=\exp(i\pi/3)$, $U=I$. Then $r=0$, $|s|=1$, the two selected exchanges are complete, and all other grid points reflect.
* To exchange the leads directly, take $\zeta=1$, $U=W$. Then $r=1$, the lead block is a scalar phase times $J$, and every grid point reflects with amplitude one.
* To reflect the leads and all probes take $\zeta=1$, $U=I$.


## 3. Adding internal exchanges

Connect the $2m^2$ probes in a cycle and color its edges alternately red and blue. Assume $m\ge2$. On the probe rows let $V$ be the product of two unitary layers, one per color, acting separately on each pair by $I+(\omega-1)R$, where $\omega$ has unit modulus and may be chosen independently on every edge. Use the congruence
$$
               S=\operatorname{diag}(I_2,V)\,S_0\,\operatorname{diag}(I_2,V^\top).
$$
Whenever all probes initially reflect with amplitude one, switching any matching of cycle edges from $\omega=1$ to $\omega=i$ implements exactly the prescribed full swaps, because the active blocks commute and $W W^\top=J$. Return all these factors to the identity on lead-contact bands.

Each row and column of $V$ has at most four possible nonzero positions independent of the parameter values. Thus an internal row of $S$ has at most $16(2m-1)$ possible probe positions including its own, since an initial probe row has at most $2m-1$. This estimate holds even when every selector is partway between settings. The congruence leaves the lead rows outside the internal mixing layers, which is essential for the degree bound.

## 4. A rational implementation

First fix any finite energy schedule of the indicated types, with internal swaps restricted to the region where the base grid block is identity. Allow the internal swap endpoints to vary continuously on a compact parameter ball, preserving these conditions. External endpoints stay fixed. All schedules used here have a common finite bound on the number and locations of their endpoints. Such bounds may grow with $m$.


Use a scalar control $q\in[0,1]$ for each binary setting. For $\omega$ and the lead factor $U=I+(\omega_{\rm lead}-1)R$ take
$$
                 \omega=(1+iq)/(1-iq).
$$
Generate each of $a,b$ from $e_1$ by a product of real coordinate-plane rotations between coordinate 1 and each other coordinate, with cosine $(1-q^2)/(1+q^2)$ and sine $2q/(1+q^2)$. Only the desired rotation is on at a selected port. For the grid use
$$
                    \zeta=(1+iq/\sqrt3)/(1-iq/\sqrt3),
$$
with the control on exactly in the external probe-contact bands. All these parameterizations are rational and bounded for every control value in the interval.

Map energy to the circle by $(E-i)/(E+i)$. Replace each binary control by its Fejér mean of order $n$. These are rational functions of real energy taking values in $[0,1]$, since the kernel is nonnegative of integral one in normalized measure. They depend continuously on the moving endpoints. Their errors tend to zero in circle $L^1$ uniformly in the parameters. Indeed translation by angle $h$ changes a bounded-step control in $L^1$ by at most a fixed multiple of $|h|$, and the kernel mass outside any fixed neighborhood of zero tends to zero. This gives uniform $L^1$ convergence on every bounded energy interval, where the Jacobian is bounded in both directions.


An extra rational parameterization eliminates the need for a spectral factor of unknown phase. In the formula for $\zeta$ replace $q/\sqrt3$ by
$$
       y=\frac{2w}{1+w^2},\quad w=(\sqrt3-\sqrt2)q .
$$
Then $0\le y\le1/\sqrt3$ with the same endpoints as before. Use
$$
 r=\frac{1-3y^2}{1+y^2},\qquad
 s=\frac{2\sqrt2\,y(1-w^2)}{(1+y^2)(1+w^2)},\qquad
 \alpha=1 .
$$
The identity $s^2=1-r^2$ follows from $1-y^2=((1-w^2)/(1+w^2))^2$. The matrix entries are now rational functions with no real poles and finite limits at infinity. On real energy, conjugated scalars are represented by conjugated rational functions. All operations are Lipschitz in the scalar controls for fixed grid size. Thus the scattering probabilities converge in local $L^1$ uniformly in the parameters. This applies also to products of many simultaneous control factors as their number stays fixed at this stage.

Finally multiply the entire matrix by a scalar product of factors $(E-z)/(E-\bar z)$, one per upper-half-plane pole $z$ with the maximum multiplicity needed over the entries. This cancels every such pole, changes no real-axis probabilities or structural zeros and preserves symmetry. The maximum principle applied between arbitrary unit vectors gives contractivity in the upper half-plane. The scalar correction need not vary continuously in the parameters. Probabilities, and hence all equilibrium residuals, are independent of it. This yields an admissible rational realization for each parameter choice.


## 5. Exact balance after approximation

Let $n=2m^2$ be the number of probes. We give the details because the small transmissions introduced when a selector changes position could otherwise unbalance any of these probes.

Use the constant-logit approximation of [the resource theorem](../2026-12-19-resource-rates/resources.md), Section 4, at the limiting bias $v_m$. In that paper use mesh parameter $L$ of order $m^2$ and reserve $\rho=L^{-2}$. Use a common mesh at the two leads, inserting the two endpoints of the direct interval. Outside that direct interval in the mesh there is one contact portion per lead on each cell. Keep both contacts even if a cell average particle demand vanishes. Use separate private probes on opposite leads. The four shifts on fixed groups of intercepts give the targets
$$
 (n_{\rm ext},w_{\rm ext},R,Q)=(0,0,\rho,Q_*) .
$$
Here the first two variables are the total particle and $x=E-v_m$ moments from the two leads, $R$ is minus the lead-to-probe particle current weighted by the receiving logit and integrated, and $Q$ is the hot heat including direct exchanges. The derivative with respect to the four shifts is invertible. Power differs from $P_m$ by $O(L^{-2})$.

Split each cell at every interior zero of either lead's particle current density. There are at most two such cuts since each private logit is constant and both lead logits are strictly increasing. Use separate labels on the pieces, keeping each old intercept value and shift group. The four data and their derivatives stay exactly the same. Both leads now have nonzero particle demand on every used piece. Take the constant of proportionality in $L$ sufficiently small that there are at most $m^2$ pieces. Subdivide further within strict-sign pieces, again duplicating intercepts, to obtain exactly $m^2$ paired cells. Assign one distinct grid coordinate per paired cell.

Apply [the circulation argument](../2026-12-19-ring/ring.md) on any ordering of these $n$ probes. It continues the four shifts at sufficiently small fixed positive slope scale $\theta$, attaining the same targets with all slopes strictly positive. Each internal edge has a swap interval away from all external intervals and from the intervals of adjacent edges. The edge's two moments have an invertible derivative in its width and scaled center. Indeed at zero scale the map is $(w,u)\mapsto w g_i(u)(1,u)$ with $w,g_i(u)>0$, and its determinant $w g_i(u)^2$ stays nonzero after continuation. Choose $\theta$ small enough for the power estimate to persist. This is an ideal schedule of precisely the types in Sections 2 and 3.

Hold the slopes and external endpoints fixed. Use the four shifts and the width and center of every internal edge except one as variables. Impose the four external targets and zero particle and energy imbalance on all probes except one. The derivative is block triangular. The four targets do not depend on the internal edges in the ideal schedule. At fixed shifts the internal block is a product of the invertible two-moment derivatives and the reduced incidence matrix of a spanning path tensored with $I_2$. The latter is invertible by leaf elimination. The last probe balances by conservation since both totals vanish. This argument works for the last probe in the rational device too.

Take a sufficiently small closed ball about this solution, retaining all strict interval separations required above. Every current integral, including the one defining $R$, is continuous there. The rational residuals and the power converge uniformly to the ideal ones. For fixed $m,\theta$ the tails are dominated by a common integrable polynomial times a decaying exponential, since the slopes are fixed positive and all intercepts remain bounded. On compact energy intervals use the uniform integrated error from Section 4. For clarity let $J$ be the nonsingular ideal derivative at the center. By shrinking the ball, the ideal residual $f$ in centered coordinates satisfies $\|t-J^{-1}f(t)\|\le\|t\|/2$. For all sufficiently large orders the rational map $t\mapsto t-J^{-1}f_{\rm rat}(t)$ sends this ball into itself. Brouwer's theorem gives a zero. Choosing the ball and approximation small enough also makes the power change less than $m^{-4}$. No uniform conditioning in $m$ is needed.

We have attained exact heat and loss $O(m^{-4})$. Take the largest integer $m$ with $2m^2\le N$ and $16(2m-1)\le k$. This proves the asserted upper bound and completes the theorem.
