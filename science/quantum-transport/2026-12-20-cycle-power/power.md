# An autonomous orbit exceeds the maximum steady power over both lead potentials

## 1. A comparison without a heat constraint

Consider the six fixed reciprocal probe swaps of [case A](../2026-12-20-engine-cycle/engine.md). Use the instantaneous unit flat-density dynamics, two floating probes and one channel per terminal. The hot and cold temperatures are $2,1$. Add two direct hot-to-cold swaps,

| Center | Full width |
|---:|---:|
| $d=-4.84580758$ | $w=.1$ |
| $d_2=-12.3$ | $w_2=.00005$ |

All inputs are exact decimals. The direct bands are disjoint and lie below the six probe bands. The scattering law is held fixed. Write $h=\mu_H,\ v=\mu_C,\ V=v-h$. Power $P$ is $V$ times outgoing hot particle current. Positive power is allowed at either polarity.

**Proposed computer-assisted theorem.** At the fixed lead potentials
$$
             h_0=-.78,\qquad v_0=-1.98466264
$$
the probe dynamics have a hyperbolic attracting periodic orbit with mean power $P_c$ satisfying
$$
            .007429506452<P_c<.007429506453 .
$$
At **every equilibrium of this device**, for every pair $(h,v)\in\mathbb R^2$ and every pair of positive probe temperatures,
$$
                       P\le b=.00742950644171 .
$$
Thus the orbit exceeds the steady supremum by more than $10^{-11}$, **without any restriction on steady heat input**. The comparison includes unstable equilibria and arbitrary mixtures of steady powers at different operating points. The origin may be added freely.

The guaranteed gap is small, about 1.47 parts per billion of cycle power by Section 7. The result concerns one fixed device. It does not compare different scattering designs, driven controls or power produced during transitions between operating points. A robustness argument in Section 6 gives a finite passive rational version within the same instantaneous model.

## 2. Reversing the voltage

The [negative-voltage orbit certificate](cycle.md) treats exactly these probe bands and lead settings. The direct bands change no probe equation. The flanks of the central probe band at $x=11.63716255$ are the only hot contacts in that certificate. Their outgoing hot particle current $X$ on the orbit satisfies
$$
                     102.6671 < 10^9 \langle X\rangle < 102.6673 ,
$$
where we have widened the certified interval. With $F(u)=1/(1+e^u)$ set
$$
              s(z,V)=V\,[F(z/2)-F(z-V)] .
$$
The [power verifier](gates.cpp) computes
$$
 P_c=(v_0-h_0)\langle X\rangle+
      \sum_{(a,l)=(d,w),(d_2,w_2)}
      \int_{a-l/2}^{a+l/2}s(E-h_0,v_0-h_0)\,dE.
$$
Both direct terms are positive. The flanking contribution is negative because $v_0-h_0=-1.20466264$. A reduction in that positive flanking current therefore raises output power. This is why the voltage choice matters. The total mean hot heat is positive by the entropy inequality averaged over the orbit. In fact the flanks have positive mean heat by the orbit certificate, and the two direct bands each have positive heat density.

The large direct band supplies most of the power. It is nearly optimal in the two lead potentials near the chosen operating point. Taken alone, reflection of both potentials about its center would preserve its power, since $s(-z,-V)=s(z,V)$. The small remote band penalizes that reflected region. The proof checks the entire power surface by bounds and uses no assumption about how many extrema exist.

## 3. Eliminating unbounded shifts and voltages

The argument is a zero heat price variant of [the two-potential comparison](../2026-12-20-free-voltage/joint.md). Write $P=P_X+P_D+P_2$ for the contributions from the six probe bands, the main direct band and the smaller direct band. The probe subsystem separately satisfies the entropy inequality $P_X\le Q_X/2$ at equilibrium since the direct bands bypass the probes. Each direct band satisfies the same inequality for its own power and heat.

With any incident occupation $0\le f\le1$, the hot heat density satisfies
$$
             z[F(z/2)-f]\le |z| F(|z|/2)<.6 .
$$
Indeed $1+e^u-(10/3)u$ is positive for $u\ge0$ by evaluating its minimum at $u=\log(10/3)<1.25$. Thus $P_X<17\cdot10^{-6}$ and $P_2<16\cdot10^{-6}$ by the corresponding hot widths $w_H=5.462084841\cdot10^{-5}$ and $w_2$.

For sign $\sigma=\pm1$ write $V=\sigma W$ with $W\ge0$, $Z=\sigma(d-h)$. The main band contributes
$$
           P_D=G(Z,W)=\int_{-w/2}^{w/2}s(Z+y,W)\,dy.
$$
A positive integrand requires $z=Z+y>2W$. If $Z>20$, positive values are bounded by $z e^{-z/2}/2$ for $z>19.95$, which after multiplication by $w$ is below $.00006$. Even adding both other upper bounds gives less than $b$. If $Z\le20$, there is no positive main contribution outside $-1\le Z\le20,\ 0\le W\le11$. It remains to bound this rectangle at both polarities.

### Exterior subdivision

Recover $h=d-\sigma Z$ and $v=h+\sigma W$ on each box. Discard boxes where the main band cannot contribute positively. Defer boxes strictly inside $|h-h_0|\le.08,\ |v-v_0|\le.08$ to Section 4. To bound $P_X=VX$ set
$$
 r=x-h,\qquad \delta=\tfrac12(w_H+w_x),\qquad w_x=7.688517052\cdot10^{-7},
$$
where $w_x$ is the width of the central probe band. Flanking heat is $rX+e$ with $|e|\le e_*=\delta w_H$. Entropy gives $(r-2V)X+e\ge0$. Two useful refinements of the universal power bound follow.
* When $r>2V$ and $V<0$, use $P_X\le |V|e_* /(r-2V)$.
* When $V\ge0$, use $P_X\le V w_H F((r-\delta)/2)$ by discarding incoming occupations on the flanks.

Only the upper endpoint of the bound on $P_X$ is used. Enclose the small direct contribution by its width times the interval range of $s(E-h,V)$ on that band. Bound the main contribution likewise, then if necessary use the value at the midpoint of the box plus derivative enclosures times the two displacements. For the latter integrate, with $f=F(z/2),\ g=F(z-W)$,
$$
  s_z=W[g(1-g)-f(1-f)/2],\qquad s_W=f-g-Wg(1-g).
$$
If the sum of upper bounds still reaches $b$, bisect the longer side and repeat. Both polarities together require 1722 tests.

## 4. Certifying the central region

Let $t=h-h_0,\ c=v-v_0$. Throughout the central square $|t|,|c|\le.08$ the verifier checks $V<0,\ r>2V$ and the resulting estimates
$$
          P_X<10^{-9},\qquad -10^{-9}<X<130\cdot10^{-9}.
$$
The lower bound on $X$ follows from entropy and the upper bound from the maximum hot occupation. Subdivide into $40\times40$ cells of side $.004$. The mean value bound on the main band, using its actual signed arguments $d-h,V$, and the above bounds on the other contributions already suffice outside 110 cells.

In each remaining cell divide the flanking current range into 131 panels of width $10^{-9}$. Use the projection in Section 4 of the [fixed-voltage proof](../2026-12-20-steady-mixtures/cap.md) with the present lead potentials. It uses only the particle and energy balances, occupation bounds and monotonicity. Two additional inequalities are used here.

* For the current $Y$ from probe $B$ to the cold lead on the band centered at $y=11.70074541$, its moment $e_Y$ centered at $y$ satisfies
$$
                  e_Y\le w_y^3\max_y f_C/12 .
$$
  Indeed $f_B$ is decreasing, so its contribution is nonpositive. Subtract the center value of $f_C$ and bound its derivative by the maximum cold occupation on this band. Use the total energy balance to tighten the upper bound on the current from $A$ to cold before inverting any logits.
* The average $A$ occupation on the band centered at $a$ is at least the average on the higher $x$ band. This follows from the strict ordering of the supports. Use this additional restriction before testing the lower $p$ band.

There are 134 boxes after projection. As in Section 5 of the two-potential proof, take three intersection steps in the four center logits with $(t,c)$ treated as parameters. Form the hull over the surviving current panels in each cell and pad each logit by the binary64 literal $.001$. Verify strict interior inclusion and contraction throughout. This proves existence of a unique smooth equilibrium in each such box for every control pair in its cell. The projection ensures that all equilibria in these cells are included.

Use the same two derivative solves as in the two-potential proof. For $\alpha=t,c$ integrate the following power derivative over all hot bands, with $f=F((E-h)/2)$ and $g=F(\ell_j)$ for the contacted terminal $j$,
$$
  (\partial_\alpha V)(f-g)
   + V\left[\tfrac12 f(1-f)\partial_\alpha h+g(1-g)\partial_\alpha\ell_j\right].
$$
For the probe use affine interpolation of the two relevant center logit derivatives, and for the cold lead use $\partial_\alpha\ell_j=-\partial_\alpha v$. At the midpoint control pair take four further intersection steps. Bound power there and add each derivative enclosure times the corresponding displacement interval. If the upper endpoint reaches $b$, bisect the longer side in the control plane. Repeat the strict inclusion, derivative and power tests on each child, using the contracted parent logit box padded by $.00001$. All cells pass after 2278 tests. This proves the asserted bound on every equilibrium.

## 5. Replay

Use Python 3 and C++17 with binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow, assertions enabled and no excess precision or contraction. The [node check](nodes.py) and [verifier](gates.cpp) produce [nodes.txt](nodes.txt) and [gates.txt](gates.txt). Decimal displays are for inspection, with the proof relying on internal comparisons to outward intervals.

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  gates.cpp -o gates
./gates
~~~

The [two-potential verifier's arithmetic and error bounds](../2026-12-20-free-voltage/joint.md) apply with one change. The absolute slope limit checked for $B$ is now 45. On the complex disks of radius 16 in the scaled energy variable, its largest logit imaginary part is bounded by $45\cdot16\cdot.004/2=1.44<\pi/2$. Thus the occupations and their complements still have modulus at most one. All direct intervals have width at most $.1$. The same bounds $|E|<13$, $|E-h|<15$ for the central proof and $|Z+y|\le21,\ |W|\le11$ in the exterior quadrature apply. With affine interpolation weights below 110 on incident probe contacts and checked derivative norms below 4, all integrands before width factors have modulus below $10^5$. The resulting error per scalar using the 12-node rule is bounded by
$$
             2\cdot8\cdot.1\cdot10^5\,16^{-24}/(1-1/16)<10^{-23}.
$$
This is covered by the added intervals.

## 6. Finite passive circuits

The strict power gap persists for all sufficiently small reciprocal transmission perturbations in the weighted distance in [the rational transfer proof](../2026-12-20-steady-mixtures/rational.md). Indeed the attracting cycle continues at $h_0,v_0$ by transverse hyperbolicity and its mean power converges. For the upper bound, take any sequence of equilibria for devices tending to the eight-band design. If the lead potentials escape to infinity, the upper power limit is at most zero by the escape lemma of Section 3 of that proof. Otherwise pass to a convergent subsequence of lead potentials.

As in Section 1 of that proof, replacing the transmission probabilities by the limits changes each current, moment and power by $o(1)$ independently of probe state. The six-band entropy inequality passes to the limit by deleting direct transfers before taking limits. Thus the exterior argument applies to all limiting data. For the central argument take simultaneous limits of the finitely many band averages and centered moments. The two additional tests in Section 4 use only monotonicity and a cold occupation derivative, so they also pass to the limit. The checker verifies strict interior occupation bounds at every call to the inverse Fermi logit. The argument of the rational transfer proof therefore applies unchanged. Each probe whose data survive has limiting finite logits at two separated energies, giving an affine logit with finite nonnegative slope. The contraction and power checks include zero slopes and in fact exclude them at roots. Hence the upper limit of steady powers is at most $b$. The cycle power bound has strict slack above $b+10^{-11}$, proving persistence of this margin.

In particular use the symmetric rational inner construction of Section 2 there, now with eight swap stages. Its determinant degree is $32n$ at even order $n$, and its transmission probabilities converge in the required weighted distance. Every sufficiently large even order therefore gives a reciprocal finite rational device with a strict power advantage over every equilibrium. This is an existence statement with no effective order or tolerance estimate. The model continues to evaluate currents instantaneously and does not include delay from finite dwell times.


## 7. How large can the advantage be?

There is a near match by **one** equilibrium, even when its heat must equal the mean heat of the cycle. Define $P_*$ using the same device and lead temperatures, choosing any combination of the following rules.

* Allow all equilibria individually, or take their closed convex hull with the idle point.
* Leave both lead potentials free, or fix their difference at $v_0-h_0$ and allow only common shifts.
* Impose no heat restriction, impose $Q\le Q_c$, or require $Q=Q_c$.

Here $P_*$ denotes the supremum and $Q_c$ the cycle mean hot heat. In every case
$$
 \begin{aligned}
  .007429506441697&<P_*\le .007429506441710,\\
  1.468\cdot10^{-9}&<\frac{P_c-P_*}{P_c}<1.471\cdot10^{-9}.
 \end{aligned}
$$
The lower bound on $P_*$ uses a formal equilibrium, with no requirement of stability. All upper bounds on the steady competitor remain valid if restricted to attracting states.

### A steady solution at the same heat

The [additional check](witness.cpp) uses the tighter bounds from the [orbit transcript](cycle.txt) and integrates the direct bands as in Section 2. The heat uses $E-h_0$ in place of the voltage weight. This yields
$$
 \begin{aligned}
 .007429506452619&<P_c<.007429506452622,\\
 .025077873563177&<Q_c<.025077873563184,\\
 .296257433226&<P_c/Q_c<.296257433228.
 \end{aligned}
$$
The verifier first encloses an equilibrium at the cycle's exact controls and another after lowering both potentials by $10^{-7}$. The former consumes more heat than the orbit and delivers less power. The second consumes less heat.


To connect the comparison points, use the common shift $s\in[-10^{-7},0]$. Enlarge this to a rectangle of independent shifts, both in $[-1.00001\cdot10^{-7},0]$ with the lower endpoint interpreted as a binary64 literal. Use the same projection on a candidate flanking current interval $[102,103]\cdot10^{-9}$. Its role here is only to suggest a box. After four intersections and padding the logits by $10^{-6}$ each, the strict parametric contraction test of Section 4 gives a unique smooth solution in the box over the whole rectangle. The strictly increasing logits give physical probe states.

Starting from this common enclosure, fix each endpoint pair separately, intersect five more times and test the two heats again. The signs persist on this single branch. Hence an intermediate common shift gives exactly $Q_c$. To bound its power, add the two implicit derivative enclosures from Section 4 to obtain an interval $J$ for $dP/ds$. Enclose power on the whole segment by $P(0)+J[-10^{-7},0]$ using the enlarged interval in the computation. The lower endpoint exceeds $.007429506441697$. Combining this attainable power with Section 1 and the tighter cycle bounds gives the asserted bracket.

Run with the same arithmetic assumptions as in Section 5 and compare the [transcript](witness.txt).

~~~sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  witness.cpp -o witness
./witness
~~~

The same strict comparisons persist for sufficiently small spectral changes as in Section 6. Indeed the endpoint inequalities have slack. On a compact neighborhood of this branch the balance residuals and their derivatives with respect to the probe logits converge uniformly by weighted spectral convergence. The inverse temperatures are bounded away from zero there, so differentiated occupations are bounded even with their affine logit weights. The invertible residual derivative and compactness let the branch continue along the whole segment. The same argument applies to its power and heat, giving the intermediate heat and the strict lower bound on competitor power. For a strict upper bound one can relax $b$ by an arbitrarily small amount, preserving the relative gap bounds. No minimum physical accuracy is specified.
