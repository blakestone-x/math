# A two-probe engine with a power margin above 0.21484 percent

## 1. Proposed computer-assisted theorem

Take two leads $H,C$ of temperatures $2,1$ with arbitrary potentials $h,v$, and two floating probes $A,B$. Use one mode per terminal and the instantaneous unit flat-density dynamics of [case A](../2026-12-20-engine-cycle/engine.md). Ideal reciprocal swaps act on the following disjoint bands. All unused modes reflect. Inputs are exact decimals. The last column fixes the orientation of each particle current.

| Pair | Center | Full width | Current |
|---|---:|---:|---:|
| $A\to B$ | $x=11.63716255$ | $w_x=9.6809\cdot10^{-7}$ | $U$ |
| $A\to B$ | $p=4.94734489$ | $w_p=1.2223\cdot10^{-9}$ | $L$ |
| $A\to C$ | $a=5.565449505$ | $w_a=4.7607\cdot10^{-9}$ | $J$ |
| $B\to C$ | $y=11.70074541$ | $w_y=.004$ | $Y$ |
| $H\to B$ | two flanks at $x$ | $w_H=4.1127\cdot10^{-5}$ combined | $X$ |
| $H\to C$ | $d=-3.63936017$ | $w=2.81544429\cdot10^{-6}$ | $I_D$ |
| $H\to C$ | $d_2=-10$ | $w_2=10^{-6}$ | $I_2$ |

The two equal flanks immediately adjoin the central $x$ band. Each swap transmits the difference of the two Fermi occupations in the indicated direction. Set $V=v-h$ and $P=V(X+I_D+I_2)$.

At $h_0=-.78,\ v_0=-1.48$ the probe equation has a hyperbolic attracting periodic orbit with mean power $P_c$ satisfying
$$
              128.34061<10^9 P_c<128.34063.
$$
At every equilibrium of this fixed device, for all $(h,v)\in\mathbb R^2$ and all positive probe temperatures,
$$
              P\le b=128.06488\cdot10^{-9}.
$$
Thus
$$
             P_c-b>2.7573\cdot10^{-10},\qquad
             P_c-b>.0021484\,P_c.
$$
This comparison includes both polarities, unstable equilibria and all mixtures of steady powers. There is no restriction on steady heat. We compare operating regimes of the **same** scatterer. The relative improvement is greater than in the [earlier narrow design](../2026-12-20-narrow-engine/narrow.md) while absolute output is smaller.

The [orbit proof](cycle.md) gives
$$
                78.824293<10^9\langle X\rangle<78.824295.
$$
Both direct bands bypass the probes and preserve that orbit. For $F(s)=1/(1+e^s)$ let
$$
                 S(z,V)=V[F(z/2)-F(z-V)] .
$$
The [verifier](gates.cpp) integrates $S(E-h_0,v_0-h_0)$ over both direct bands and adds $(v_0-h_0)\langle X\rangle$. This gives the stated cycle bounds. The positive flank current subtracts from output at this polarity. A small reduction in its mean therefore increases the total power.

## 2. Bounding the six probe bands at either polarity

Write $r=x-h$, $\delta=(w_x+w_H)/2$, $e_*=\delta w_H$ and $P_X=VX$. The direct bands contribute powers $P_D=V I_D$ and $P_2=V I_2$. Denote the centered energy moments of the probe-band currents by $e_U,e_L,e_J,e_Y,e_X$, centering the two flanks jointly at $x$. At equilibrium the probe balances give
$$
 \begin{aligned}
        Y&=X-J,\qquad L=-J-U,\\
   (y-a)J&=(y-x)X+e_Y+e_J-e_X,\\
        U&=-\eta J+\xi,\qquad
       \eta=\frac{a-p}{x-p},\qquad
       |\xi|\le\epsilon=\frac{w_x^2+w_p^2+w_a^2}{2(x-p)}.
 \end{aligned}
$$
Indeed the energy balance at $A$ uses the bound $w_i^2/2$ on each centered moment of an ordinary band. As in the [first power proof](../2026-12-20-cycle-power/power.md) the probe subsystem separately obeys the entropy inequality, which implies
$$
                   (r-2V)X\ge -e_X,\qquad |e_X|\le e_*.
$$
It also gives $P_X\le .3w_H$ by the universal upper heat density bound $|z|F(|z|/2)<.6$. The entropy bound sharpens to $P_X\le |V|e_*/|r-2V|$ if $V(r-2V)<0$.

Below, $H_-,H_+$ bound the hot occupation from below and above on the flanks, $C_{a,-}$ bounds the cold occupation below on the $a$ band and $C_{y,-},C_{y,+}$ bound it on the $y$ band. Only an upper bound on $P_X$ is needed. In particular nonpositive $P_X$ can always be bounded by zero.

### Negative voltage

Suppose $V<0,\ X<0$. The average of $f_B$ on the flanks exceeds the average hot occupation there. Monotonicity gives $f_B\ge H_-$ throughout the lower $p$ band, so $L\le w_p(1-H_-)$. Also the integral of $1-f_B$ on the flanks is smaller than that of $1-f_H$. Writing the flux in terms of these complements gives
$$
       -J\le M_-=\frac{w_p(1-H_-)+\epsilon}{1-\eta},
                \qquad |e_X|\le 2e_*(1-H_-).
$$
For $e_Y$ the decreasing $f_B$ term contributes a nonpositive centered moment. Subtract the center value of $f_C$ and use $|f_C'|\le\min(1/4,1-C_{y,-})$. The energy balance yields
$$
       -X\le\frac{(y-a)M_-+
            (w_y^3/12)\min(1/4,1-C_{y,-})+w_a^2/2+2e_*(1-H_-)}{y-x}.
$$

### Positive voltage

Suppose $V>0,\ X>0$. Then $X\le w_H H_+$ and $|e_X|\le2e_*H_+$. Monotonicity of $f_A$ orders its averages on the $p$ and $a$ bands. Consequently
$$
       C_{a,-}+J/w_a\le 1+L/w_p
                 \le 1+\frac{-(1-\eta)J+\epsilon}{w_p},
       \qquad J\le M_+=\frac{1-C_{a,-}+\epsilon/w_p}
                                      {1/w_a+(1-\eta)/w_p}.
$$
To lower the upper bound $D$ on $X$, consider only $X>w_a$. Then $Y>0$. The flank average of $f_B$ is below $H_+$ and the $y$-band average exceeds $C_{y,-}$. Each average occurs somewhere in the energy hull of its band. By the affine logit of $B$ this gives
$$
       0<\beta_B=\frac1{T_B}\le
       \beta=\frac{y+w_y/2-v-(r-\delta)/2}{y-w_y/2-x-\delta}.
$$
A negative upper bound leaves only $X\le w_a$.

For $m=\max_y f_B$ use $m\le H_+$ by monotonicity. The $y$-band average is at most $C_{y,+}+(D+w_a)/w_y$, and $|f_B'|\le\beta m$ there. Thus when $w_y\beta<1$ one may also use
$$
             m\le\frac{C_{y,+}+(D+w_a)/w_y}{1-w_y\beta}.
$$
Taking the resulting bound $m_*$ gives $-e_Y\le w_y^3\beta m_*/12$ by the centered moment argument with $B,C$ interchanged. Therefore we can replace $D$ with the smaller of itself and
$$
           \max\left\{ w_a,\frac{(y-a)M_+ +w_y^3\beta m_*/12
                                         +w_a^2/2+2e_*H_+}{y-x}\right\}.
$$
The verifier starts with $D=w_H H_+$ and takes three such steps.

## 3. Unbounded lead controls

Set $V=\sigma W$, $W\ge0$, $\sigma=\pm1$, $Z=\sigma(d-h)$. We restrict to
$$
                   |Z|\le40,\qquad 0\le W\le12 .
$$
Indeed if $|Z|>40$, all hot energies have $|E-h|>24$. The density bound $|E-h|\exp(-|E-h|/2)$ on hot heat, total hot width below $46\cdot10^{-6}$ and entropy imply $P<b$. If $W>12$, a positive direct power density requires $|E-h|>2W$ and is then at most $|E-h|\exp(-|E-h|/2)/2$. Thus the sum of both direct powers is below $10^{-9}$. For $|r|\ge20$ use the same heat bound at offsets above $19.99$ on the flanks to obtain $P_X<2.1\cdot10^{-8}$. For $|r|\le20$ the entropy inequality gives $P_X\le W e_* /(2W-20)\le3e_*$. Either bound suffices.

### Exterior subdivision

The verifier treats both rectangles, recovering $h=d-\sigma Z,\ v=h+\sigma W$ on each box. Defer boxes strictly inside $|t|,|c|\le.08$ with $t=h-h_0,\ c=v-v_0$. Else use the bounds of Section 2 for $P_X$ and the interval ranges of both direct integrands times their widths. As $S(-z,-V)=S(z,V)$, the main direct power is the integral of $S(Z+q,W)$ for $|q|\le w/2$. Refine its upper bound by the midpoint and gradient test of [the first example](../2026-12-20-cycle-power/power.md), Section 3.

When the resulting power upper bound reaches $b$, apply one further rejection test if $V<0,\ r>2V$ and subdivision depth is at least 15. A steady competitor attaining $P\ge b$ must have
$$
        -\frac{e_*}{r-2V}\le X\le
               \min\left\{w_HH_+,\,\frac{P_D+P_2-b}{-V}\right\}.
$$
Use the recursive current-interval projection of [the earlier narrow design](../2026-12-20-narrow-engine/narrow.md), Section 2, with these widths and controls. It can reject the box only when the necessary current interval is empty or all current subintervals have been excluded by necessary balance and occupation conditions. A logit too close to an occupation endpoint gives no rejection. Bisect any remaining control box along its longer side and repeat. Both polarities together use 24474 control tests and 380890 current projections.

### Near the operating point

The same central argument as in Section 3 of the earlier narrow design now applies. Entropy and hot occupations give $V<0,\ r>2V,\ P_X<10^{-9},\ -1<10^9X<105$ throughout the square. Subdivide into $40\times40$ cells, bounding both direct powers and testing the necessary current interval on each. This leaves 872 cells. For each of those, cover the entire interval $[-1,105]$ for $10^9X$ by 106 unit intervals, regardless of the earlier test. Project using each current interval and take three interval Newton intersections in the four center logits with $t,c$ as parameters. Each inverse logit argument used in this final pass must be strictly interior. This leaves 1000 boxes.

The hull over all surviving logit boxes in each cell is padded by $.001$. Strict interior inclusion and contraction give a unique smooth equilibrium there for all controls in the cell, and projection covers all possible equilibria. Solve the two differentiated systems of probe balances by the checked interval linear steps. Integrate the resulting hot power derivatives, bound power at the midpoint controls using four further intersections, and add derivative bounds times control displacements. If this upper bound reaches $b$, bisect the longer side and repeat with the contracted logit box padded by $.00001$, including strict contraction on each child. All cells pass after 1850 tests. This proves $P\le b$ globally.

## 4. Replay and scope

Use Python 3 and C++17 with binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow, assertions enabled and no excess precision or contraction. The [node check](nodes.py) and [power checker](gates.cpp) give [nodes.txt](nodes.txt) and [gates.txt](gates.txt). The proof uses internal interval comparisons. Printed endpoints are diagnostic.

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
    -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
    gates.cpp -o gates
./gates
~~~

The arithmetic and 12-node Gauss error bounds are those of [the earlier narrow design](../2026-12-20-narrow-engine/narrow.md), Section 4. The wider exterior controls affect only the main direct midpoint and gradient quadrature. There $|Z|\le40$, $W\le12$, and the integrands for the value and its derivatives use only occupations and their complements, constants and factors of $W$. On the same disks of scaled radius 16 both logits have imaginary part of modulus at most $16w/2<\pi/2$. Thus all occupations and complements have modulus at most one. The same $10^5$ bound before width factors and $10^{-23}$ total error per scalar apply. Values of the real Fermi function above argument 40 are enclosed by $[0,5\cdot10^{-18}]$.

## 5. Explicit tolerances for the two direct contacts

Keep all probe contacts fixed. For **each** direct band independently allow center error at most $5\cdot10^{-6}$ and relative full-width error at most $10^{-6}$. The orbit at the original lead settings still beats every equilibrium of the changed device by more than **0.128 percent of its new mean power**.

Neither probe equations nor equilibrium states at fixed leads change. Write a direct band as center $a$, width $l$, with changes $\Delta a,\Delta l$. The density obeys
$$
       |S(z,V)|\le|V|,\qquad |S_z(z,V)|\le |V|/4
$$
since $S_z/V$ for $V\ne0$ is a difference of two quantities in $[0,1/4]$. Change variables to $E=a+l q$ with $|q|\le1/2$. The power change of this band has modulus at most
$$
       |V|\left[|\Delta l|+\frac{l}{4}
                    \left(|\Delta a|+\frac{|\Delta l|}{4}\right)\right].
$$
Here the mean of $|q|$ is $1/4$. For $|V|\le12$ the sum of the two changes in steady power and the two changes in cycle power, in absolute values, is below
$$
       (12+.7)\cdot3.816\cdot10^{-6}
       \left[10^{-6}+\tfrac14(5\cdot10^{-6}+10^{-12})\right]
         <1.10\cdot10^{-10}.
$$
The remaining margin exceeds $1.657\cdot10^{-10}$, while the new mean cycle power is below $129\cdot10^{-9}$. The large-voltage bounds of Section 3 still hold for $|V|>12$ since the combined direct width remains below $4\cdot10^{-6}$. This proves the tolerance claim within the ideal swap model.

## 6. Finite passive devices

For the nominal eight-band design the strict relative gap persists for sufficiently small reciprocal transmission perturbations in the weighted distance of [the rational transfer proof](../2026-12-20-steady-mixtures/rational.md). The orbit continues by hyperbolicity. For upper limiting steady power, escaping lead pairs give at most zero. For bounded lead pairs pass to a subsequence with convergent controls, band occupations and moments. The balances and entropy inequality on the six probe bands pass to the limit as in Section 5 of the earlier narrow design.

The new bounds in Section 2 apply to those limits. When $P_X$ has strictly positive limit, the signs used for the occupation comparisons persist along the sequence. If $V>0$ and the limiting $X>w_a$, the same holds for $Y>0$. The two average comparisons therefore bound the actual probe slope $\beta_B$ along the tail before passing to limits. The remaining inequalities use only the limiting balances, bounds on band moments and monotonicity. The current projections and the final contraction tests apply to limiting data just as in the earlier design, yielding upper limiting steady power at most $b$. The strict slack above $.0021484P_c$ gives persistence of this margin.

In particular the eight-stage symmetric rational inner construction in the transfer proof supplies finite reciprocal examples of determinant degree $32n$ for all sufficiently large even order parameters $n$. This existence argument gives no effective order bound. Currents still obey the instantaneous model without any finite dwell time delay.

## 7. How close can steady operation come?

Write $G=100(1-P_{\rm ss}/P_c)$ for the steady shortfall in percent of cycle power. The [additional check](witness.cpp) uses the two narrower mean current and heat enclosures in the [cycle transcript](cycle.txt), widened to $[78.82429364,78.82429387]$ and $[978.77406831,978.77406854]$ in billionths. Integrate both direct bands as before. Including the hot heat weight $E-h$ in the integrand leaves the quadrature bounds unchanged. We obtain
$$
 \begin{aligned}
 128.3406211 &<10^9P_c<128.3406213,\\
 1789.8147954 &<10^9Q_c<1789.8147957,\\
 .0717060901 &<P_c/Q_c<.0717060903 .
 \end{aligned}
$$

A lower bound on the steady supremum needs just one equilibrium. As in the [earlier witness](../2026-12-20-narrow-engine/narrow.md), start with a current interval to suggest a box. Use $10^9X\in[78,81]$ and four intersections before padding the four logit coordinates. At the original controls use padding $10^{-6}$, and after verifying contraction intersect four more times. The strictly ordered logits give positive temperatures and power above $128.06486432\cdot10^{-9}$. Thus
$$
  .214850 <100(1-128.06488/128.3406211)
 \le G\le100(1-128.06486432/128.3406213)<.214864 .
$$
The equilibrium at the original controls uses slightly more heat than the cycle.

For exact heat, vary both potentials independently within shifts $[-.0067761,-.0067749]$ in binary64. Now use $10^{-5}$ padding. Strict box contraction for all parameter pairs gives a smooth branch with positive probe temperatures. Restrict it to a common shift $s$ from $-.006776$ to $-.006775$. At both endpoints use five further intersections. The first steady heat is strictly below $Q_c$, the second strictly above. The derivative of power along this segment is the sum of the two enclosed partial derivatives. Add its interval times the shift from the right endpoint to the power there. Power stays above $128.06300739\cdot10^{-9}$, in particular at some point with exactly the desired heat. This proves
$$
  .214850 < G < .216311
$$
also for the best equilibrium or steady mixture at exact heat or under the heat cap $Q_c$. Strict endpoint inequalities and the same continuity argument as in Section 6 transfer this comparison to sufficiently close finite passive filters.

Use the compiler flags of Section 4 with [witness.cpp](witness.cpp) in place of gates.cpp. The [output](witness.txt) reports the endpoint heats and derivative enclosures. The verifier uses internal interval comparisons, independently of print rounding.
