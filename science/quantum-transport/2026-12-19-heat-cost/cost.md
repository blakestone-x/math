# The price of approaching the matched-heat maximum

**Proposed asymptotically sharp theorem.** A change in the way four ports are paired can cost four times as many resonances as adding or removing one exchange. We show this at the [strict local power maximum](../2026-12-19-local/README.md) with a common heat cap. Two such changes also force a peak delay proportional to at least the inverse power shortfall.

## 1. Model, optimum and result

Use $k_B=h=1$, $T_H=2,T_C=1$, $\mu_H=0,\mu_C=v$, $x=E-2v$, and $F(q)=(1+e^q)^{-1}$. The hot, probe A, probe B and cold occupations have arguments $v+x/2,a+bx,d+ex,v+x$ respectively. There is one mode per terminal. For symmetric transmission probabilities $T_{ij}=|S_{ij}|^2$ put $j_i=\sum_j T_{ij}(f_i-f_j)$. Require $\int (1,x)j_i\,dx=0$ separately at $A,B$. Maximize $P=v\int j_H\,dx$ with $Q=\int (2v+x)j_H\,dx\le Q_*$, where $Q_*=1.520925068455\ldots$ is the [direct maximum-power heat](../2026-12-19-local/frontier.md).

Fix the state box $\|y-y_0\|_\infty\le 3\cdot10^{-5}$ in $y=(v,a,b,d,e)$. The [certified stationary root](../2026-12-19-local/root.txt) gives the center and ideal power
$$
 \begin{aligned}
 y_0&\simeq(1.51406920,1.19473009,0.87075590,1.65639133,0.52779863),\\
 P_0&=0.37038077406153\ldots .
 \end{aligned}
$$
The exact root and heat are defined by the local theorem. We rely on its [joint curvature bound](../2026-12-19-local/review.md). It allows arbitrary measurable reciprocal probabilities with unit capacities. The unique optimal probabilities at the center are piecewise full swaps, including an eventual return to both contacts far above the bias. Global optimality outside the box remains open.

Now require a rational four-port $S$ analytic and contractive in the upper half energy plane, unitary on the real axis. Require reciprocal probabilities. Count the poles of $\det S$ with multiplicity. Let $d_*(\varepsilon)$ be the minimum count allowing $P\ge P_0-\varepsilon$ in the box. Measure peak proper delay $D$ by the maximum eigenvalue of $-i S^\dagger S'$ over all real energies at fixed reference planes. This uses physical energy in the stated units, with no profile-dependent normalization. Write $L=\log(1/\varepsilon)$. We obtain
$$
 \boxed{\displaystyle
 d_*(\varepsilon)\sim \frac{7}{2\pi^2}L^2,\qquad
 \inf_{P\ge P_0-\varepsilon}D=\Theta(\varepsilon^{-1}).
 }
$$
The [delay obstruction](speed.md) gives $\liminf D(P_0-P)>0.01168$ along every approaching sequence. The lower bounds allow arbitrary phases, and apply even to designs with $Q<Q_*$. Our upper constructions have symmetric amplitudes, fix $y=y_0$ and meet the heat cap exactly. Relative loss gives the same leading degree coefficient since $P_0$ is fixed. No bound at a prescribed finite order is implied by the equivalent.

## 2. Why a full change is expensive

Use the [eight endpoint neighborhoods and scores](speed.md) with affine prices given by the local proof at the actual state. Their nonnegative pointwise shortfall $\mathcal L$ integrates to at most $\varepsilon$, and the state tends to the center. All eight moving cuts therefore approach their indicated limits. At a single change, an edge $ij$ turns on or off and
$$
 \int |x-p|\,|T_{ij}-\mathbf1_{\text{edge active}}|\,dx=O(\varepsilon)
 \tag{1}
$$
in that neighborhood of its moving zero $p$. This uses the two capacity inequalities at changes of $AB$, since the other positive gains there cannot be ignored.

At a full change either $HB+AC$ or $HC$ wins. The other two ports reflect in the latter permutation. Put
$$
 w=T_{HC},\quad X=T_{HB},\quad Y=T_{AC},\quad u=T_{AB},
 \quad \alpha=1-w-X,\quad \mu=1-w-Y .
$$
Equation (1) of [the delay proof](speed.md) gives
$$
 \int(\alpha+\mu+u+T_{HA}+T_{BC})\,dx=O(\varepsilon),\qquad
 \int |x-p|\,|w-\mathbf1_{HC\text{ active}}|\,dx=O(\varepsilon).
$$
**Unitarity provides the stronger constraint.** Orthogonal rows $B,C$, separating columns $H,A$ and using Cauchy on the rest, give
$$
 \sqrt{wX}\le \sqrt{Yu}+\sqrt{(1-X-u)\mu},\qquad
 w(1-w)\le 2u+2\mu+\alpha.
$$
With $J=\mathbf1_{w>1/2}$ the integrated error $|w-J|$ is at most twice the integral of $w(1-w)$, hence $O(\varepsilon)$ **without a distance weight**. Choose the $HC$ permutation where $J=1$ and the contact permutation otherwise. The integrated absolute error from this selector is $O(\varepsilon)$ in every probability entry. Indeed for $J=0$ the shortages in the desired entries are $w+\alpha$ or $w+\mu$. For $J=1$ they are at most $1-w+u+T_{HA}+T_{BC}$. Row normalization controls every other entry.

An arbitrary convex combination of the two permutations would evade this argument. For example taking $w=1/2$ and $\alpha=\mu=u=T_{HA}=T_{BC}=0$ violates the displayed inequality. The selector above can switch many times. Assuming it has one jump would leave a gap in a pole lower bound.

## 3. Choose a harmonic midpoint at each height

For an entry $f$ of $S$ at $z=x+i\rho$, use
$$
 \log |f(z)|\le\int \log |f(q)|\,d\omega_z(q),\qquad
 d\omega_z(q)=\frac{\rho\,dq}{\pi((q-x)^2+\rho^2)} .
$$
This follows by removing upper half-plane zeros and applying the Poisson formula to the remaining logarithm, or directly by subharmonicity. If a set of harmonic measure $m$ has integrated squared modulus at most $\eta$ in this measure, Jensen gives $\log|f(z)|\le(m/2)\log(\eta/m)$, since the boundary modulus is everywhere at most one. Write $\rho=e^{-s}$ and $A=\sqrt L$.

At a single change set $x=p$ and $2A\le s\le L/2-2A$. Either side $\rho e^{-A}<\pm(q-p)<\rho e^A$ has harmonic measure $1/2-o(1)$. The harmonic integral of the probability error on either side is $O(\varepsilon e^A/\rho^2)$ by (1). In each of the two affected rows, the changing entry vanishes ideally on one side and every other entry vanishes ideally on the other. Thus every entry in those rows has negative log modulus at least $(L-2s)/4-o(L)$. Expanding the determinant gives
$$
 -\log|\det S(z)|\ge (L-2s)/2-o(L).
$$

At a full change use $2A\le s\le L-2A$. Pick two fixed centers inside the neighborhood, on opposite sides of the limiting cut. On a small fixed interval about each, $w$ has integrated error $O(\varepsilon)$ from the ideal value on that side by the strict sign gap. Its Poisson average at the corresponding center is therefore within $O(\varepsilon/\rho+\rho)$ of that value, including the tail. By continuity there exists an intermediate center $x=x(s)$ where the Poisson average of $w$ is $1/2$. The two selector sets within the neighborhood have harmonic measures $1/2+O(\varepsilon/\rho+\rho)$ there by Section 2. The two permutations differ in **every row**, so every entry vanishes ideally on at least one of the selector sets. Its integrated squared modulus there in harmonic measure is $O(\varepsilon/\rho)$. Jensen and determinant expansion now give
$$
 -\log|\det S(x(s)+i\rho)|\ge L-s-o(L).
$$
All small-order estimates here are uniform on the indicated ranges. A fixed center at the price crossing might miss a displaced or fragmented switching region.

## 4. No double counting of poles

The determinant is scalar rational inner. Each upper zero $\zeta=c+ih$ corresponds to one lower pole, with multiplicity. Its contribution to the negative logarithm at any center is
$$
 \frac12\log\frac{(x-c)^2+(\rho+h)^2}{(x-c)^2+(\rho-h)^2}
 \le \log\frac{\rho+h}{|\rho-h|}.
$$
The right-hand side integrates in $s$ over the whole line to $\pi^2/2$, by substituting $\rho/h$ and expanding in odd powers on either side of one. Crucially, the bound uses height alone. Enlarge the eight disjoint neighborhoods slightly while keeping them disjoint. Assign a zero to one enlarged neighborhood if it contains $c$. For every other neighborhood $|x-c|$ stays above a positive constant. There its cost is uniformly $O(\rho)$, by $\log(1+u)\le u$ and $h\le |h-\rho|+\rho$. Thus the total cost per zero across all eight integrations is at most $\pi^2/2+o(1)$. One can integrate these majorants directly against the deterministic lower bounds, without selecting the centers measurably.

Each single change requires $(1/8-o(1))L^2$ of integrated attenuation, each full change $(1/2-o(1))L^2$. Adding the eight lower bounds gives
$$
 d(\pi^2/2+o(1))\ge (6/8+2/2-o(1))L^2 ,
$$
which proves the lower coefficient. This extends the [separated-endpoint argument](../2026-12-19-second-order/rigidity.md) to a switching location that can move with scale.

## 5. Matching constructions

The [rational projection](sharp-delay.md) assigns different phase costs to the eight transitions. The [moment certificate](balance.md) corrects five locations to impose the two probe balances in both moments and heat equality. Together these give the matching pole limit and delay $O(1/\varepsilon)$ in the same family. The [four-gate product](product.md) has leading pole coefficient $9/(2\pi^2)$ and delay $O(1/\varepsilon)$. The [delay proof](speed.md) supplies the inverse-linear obstruction. Whether one can improve the numerical constant in that obstruction is a separate extremal problem.
