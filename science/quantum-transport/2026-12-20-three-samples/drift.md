# Sharp sampling counts with unknown gain and polynomial drift

## 1. Statement

Use the same hyperbolic suspension target and passive probe realization as in [the three-sample theorem](three.md), choosing a different scalar observable. Choose the device before the measurements. Suppose the readings have the form
$$
         y_j=gJ_H(\Phi_{jh}x)+\sum_{\ell=0}^d b_\ell j^\ell+\nu_j,
                \qquad j=0,\ldots,n-1 .                          \tag{1}
$$
Here $g$ is any nonzero real constant of **unknown sign**, the $b_\ell$ are arbitrary unknown real coefficients and $d\ge0$ is known. Time is in the chosen scaled units, so the spacing $h$ in (1) corresponds to constant spacing in physical time as well. The coefficients describe drift in the readout, not a change to the dynamics or the lead states.

**Proposed sharp count.** The required number of readings for exact identification at $\nu=0$ is
$$
                              n=d+5 .
$$
This includes **five** for unknown gain and offset, **six** for unknown gain and linear drift. For each $d$, one design suffices with fixed, equally spaced times, regardless of all the nuisance parameters. A normalized observation map has a Lipschitz inverse on the attractor. Fewer samples cannot identify every state there, even with an arbitrary choice of continuous scalar observables. The bound concerns this type of attractor. The design and the admissible noise level may depend strongly on $d$.

To define the gain used in the estimates, write the calibrated readout from [the realization theorem](../2026-12-20-dynamics/observer.md) as $F=a_0 J_H+b_0$. Equation (1) then has the same form with $J_H$ replaced by $F$, gain $\gamma=g/a_0$ and a changed constant term. Neither the gain nor the offset needs to be known by the decoder. A positive error guarantee in physical units does require a lower bound on $|\gamma|$.

## 2. Why fewer readings fail

Put $m=d+1$. With $n\le m$, polynomial interpolation can cancel any signal. For $m<n\le m+3$ quotient the measurement space by the $m$-dimensional space of degree-at-most-$d$ drift values. A zero quotient can occur at most once if states are to be identified. Everywhere else normalize the quotient to unit length in fixed Euclidean coordinates. Even allowing only **positive** unknown gain, identification forces this continuous normalized map to be injective. Its image lies in a sphere of dimension at most two.

The [uncountably many disjoint open rectangles](three.md) in the flow attractor remain after discarding the one that might contain a zero. A countable family of charts in the sphere suffices. A smaller nonempty open piece of each rectangle maps into one of them. Each chart embeds into the plane, and the images there of the chosen pieces would be open by invariance of domain. No chart accommodates uncountably many such disjoint pieces. This proves necessity. It only uses the nuisance structure, continuity and the topology of the set to be measured.

## 3. Removing drift by a fixed linear map

Represent $z$ in the radius-$R$ disk by a complex number, let $K$ be a large positive integer and take
$$
    h=\frac{2\pi}{5K},\quad u=e^{iK\phi},\quad p=e^{i\phi}+\epsilon z,
 \quad 0<\epsilon\le\frac{1}{2KR},\quad \omega=e^{2\pi i/5}.
$$
Use the autonomous target readout
$$
                     R_1=\Re\{u+(2+p)u^2\}.
$$
Freezing $\phi$ in $p$ and holding $z$ fixed gives the ideal samples
$$
       U_j=\Re\{u\,\omega^j+(2+p)u^2\omega^{2j}\}.
$$

Take the forward difference $m$ times, leaving four values. Append a fifth equal to minus the sum of the first four. For $l=1,2$, take the coefficient
$$
             \frac{2}{5(\omega^l-1)^m}
                  \sum_{j=0}^4 v_j \omega^{-lj}
$$
from the resulting five values $v_j$. Call this real-linear map $L$. It annihilates the polynomial drift. On the ideal samples the differenced signal is periodic of length five with zero mean, so the appended value is exact. The coefficients recover
$$
                         L(U)=(u,(2+p)u^2).
$$
In maximum norm a safe operator bound is $M=4\cdot 2^m$, since a forward difference costs at most two, the append step gives total absolute sum at most eight times the prior maximum, and $|\omega^l-1|>1$ for $l=1,2$.

## 4. Normalizing gain while preserving separation

Write $F_j$ for the actual calibrated samples as functions of the starting coordinates. Use
$$
 D(x,y)=a+b+\epsilon|z-w|,\qquad
 a=|e^{i\phi}-e^{i\psi}|,\quad b=|u(x)-u(y)|,
$$
for $x=(\phi,z)$ and $y=(\psi,w)$. Take $c=1/1024$. We first ensure that
$$
 L(F)=(A,B)=(u+\sigma,(2+p)u^2+\rho),\qquad
  \|\sigma\|_\infty,\ \|\rho\|_\infty,\ \mathrm{Lip}_D(\sigma),\
                   \mathrm{Lip}_D(\rho)\le c .                    \tag{2}
$$

Indeed set $t=(m+3)h$. For sufficiently small $t$, all increments $z(jh)-z$ and their derivatives in $(\phi,z)$ are bounded by $Ct$ with fixed $C\ge1$. The target error relative to $U_j$ is the real part of
$$
        u^2\omega^{2j}\left((e^{ijh}-1)e^{i\phi}
                                  +\epsilon(z(jh)-z)\right).
$$
Its supremum and Lipschitz constant in $D$ are both at most $2(1+C)t$. To see the latter, the change of the prefactor is at most $2b$, the bracket is bounded by $(1+C)t$, and its change is at most $ta+\epsilon Ct(\pi a/2+|z-w|)$. Take $K\ge4$ so large that $2M(1+C)t\le c/2$. After fixing $\epsilon$, take the physical realization sufficiently accurate to bound both the additional supremum error and the first derivative error of every sample by $c\epsilon/(4M)$. This is possible by $C^1$ dependence of the finite-time flow and the simultaneous realization. As in the three-sample theorem this contributes at most $c/2$ after applying $L$, proving (2).

For any input pair $(A,B)$ with $A\ne0$ define
$$
 s=A/|A|,\qquad v=\frac{B}{|A|}\overline{s}^{\,2},\qquad
 {\cal N}(A,B)=\left(\operatorname{sgn}(\Re v)s,\
                  \operatorname{sgn}(\Re v)v-2\right).
$$
We only need this expression when $\Re v\ne0$. The sign choice makes it invariant under common nonzero **real** multiplication. For the calibrated samples of (2) the sign is positive. In fact, writing $\alpha=\sigma/u$, $\beta=\rho/u^2$, obtain
$$
       s=u f(\alpha),\qquad v=(2+p+\beta)q(\alpha),
\quad f(z)=\frac{1+z}{|1+z|},\quad
       q(z)=\frac{\overline{1+z}^{\,2}}{|1+z|^3}.
$$
On the disk $|z|\le1/32$ one has $|q|\le2$, $\|Df\|\le2$, $\|Dq\|\le3$ by radial and angular differentiation. Both functions are one at zero. Thus $|v-(2+p)|\le12c$, using $|2+p|\le13/4$. Also $\Re(2+p)\ge3/4$.

The normalized coordinates differ from the desired pair $(u,p)$ by
$$
                         E(x)={\cal N}(L(F(x)))-(u,p).
$$
Their error has Lipschitz constant at most $30c$ in $D$. Indeed the Lipschitz constants of $\alpha,\beta$ are at most $2c,3c$ respectively. Use $u(f(\alpha)-1)$ for the first error, with constant at most $6c$. For the second error use $(2+p)(q(\alpha)-1)+\beta q(\alpha)$, giving at most $3c+(13/4)6c+6c+6c^2<30c$.

As in [the frozen-coordinate estimate](three.md), with $S=|p(x)-p(y)|$, the shorter angular distance at most $\pi/K$ gives $D\le S+(1+\pi/K)b\le S+2b$. Otherwise $D\le3S+b$. Therefore the ideal pair has maximum-norm separation at least $D/4$. The normalized observations have separation at least $(1/4-30c)D>D/5$ for distinct starts. At zero noise neither the polynomial nor the gain affects them. This proves sufficiency and the Lipschitz assertion.

## 5. Noise margin and explicit inverse

Let $r=M\|\nu\|_\infty/|\gamma|\le1/64$. For the proof only, divide both coordinates of $L(y)$ by $\gamma$. Then $\alpha,\beta$ acquire additional errors of magnitude at most $r$. Their magnitudes remain below $1/32$. The preceding bounds on $f,q$ give an error at most $12r$ on each normalized coordinate, using $2+(13/4+c)3<12$. In particular the sign remains correct. By gain invariance the algorithm need not actually divide by $\gamma$. Any state fitting the normalized data to this $12r$ tolerance lies within $120r$ of the true state in $D$.

The following iteration avoids a global search. From any starting guess $x_0$, at step $i$ compute
$$
               (U,P)={\cal N}(L(y))-E(x_i).
$$
Round the angle of $P$ to the nearest phase $\widehat\phi$ satisfying $K\widehat\phi=\arg U$ modulo $2\pi$. Use any angle at zero. Project $(P-e^{i\widehat\phi})/\epsilon$ to the disk to obtain $\widehat z$ and set $x_{i+1}=(\widehat\phi,\widehat z)$. This is the rounding rule of [the three-reading decoder](decode.md) with the given complex pair.

If $\delta$ is the maximum-norm error in $(U,P)$ relative to $(u,p)$ of the true state, normalization of $U$ gives $b\le2\delta$ for the new state. Among the allowed phases there is one within $\pi\delta/K$ of the true phase, so using that and the true disk coordinate would fit $P$ within $(1+\pi/K)\delta$. The chosen phase and disk projection minimize this error over the allowed phases, giving $S\le3\delta$ by triangle inequality. The two bounds in Section 4 therefore yield $D(x_{i+1},x)\le11\delta$. Since $\delta\le12r+30cD(x_i,x)$, we obtain
$$
      D(x_{i+1},x)\le132r+\tfrac13D(x_i,x),\qquad
      D(x_i,x)\le 3^{-i}D(x_0,x)+198r .                          \tag{3}
$$

The estimate assumes a known forward model in calibrated coordinates on the solid torus. Its constants may degrade rapidly with drift degree and the physical realization accuracy. Stability in the original probe units also involves $\epsilon^{-1}$ and the coordinate chart. Arbitrarily small gain relative to measurement error defeats any fixed resolution guarantee.

Run [drift.py](drift.py) with Python 3 and mpmath for a finite numerical test of (2) and (3) on rotating disks for degrees zero through four, with both gain signs and fixed synthetic noise. Compare the [output](drift.txt) with floating-point tolerance. This checks the extraction and decoding mechanism on test trajectories. The proof of chaos uses the independent hyperbolic construction in the three-sample paper.
