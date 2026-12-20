# A fixed engine beats all its equilibrium powers by over one percent

## 1. Proposed computer-assisted theorem

Use the same two-lead, two-probe model as in [the previous power comparison](../2026-12-20-stronger/strong.md), with one mode per terminal, temperatures $T_H=2,\ T_C=1$, lead potentials $h,v$ and instantaneous flat inventory dynamics as specified in [the orbit proof](cycle.md). Ideal reciprocal swaps act on the disjoint bands below. All unused modes reflect. Every input decimal is exact. The last column fixes the orientation for particle currents.

| Pair | Center | Full width | Current |
|---|---:|---:|---:|
| $A\to B$ | $x=11.5790355$ | $w_x=7.84798\cdot10^{-8}$ | $U$ |
| $A\to B$ | $p=4.94734489$ | $w_p=3.96341\cdot10^{-11}$ | $L$ |
| $A\to C$ | $a=5.6047358$ | $w_a=2.07391\cdot10^{-10}$ | $J$ |
| $B\to C$ | $y=11.6537908$ | $w_y=.000760571$ | $Y$ |
| $H\to B$ | two flanks at $x$ | $w_H=1.13318\cdot10^{-6}$ combined | $X$ |
| $H\to C$ | $d=-3.29435295$ | $w=5.392920131\cdot10^{-8}$ | $I_D$ |
| $H\to C$ | $d_2=-8.77380515$ | $w_2=1.52478079\cdot10^{-8}$ | $I_2$ |

The two equal flanks immediately adjoin the central $x$ band. Each swap transmits the difference of the two Fermi occupations in the indicated direction. Set $V=v-h$ and $P=V(X+I_D+I_2)$.

At $h_0=-.78,\ v_0=-1.33$ there is a hyperbolic attracting periodic orbit with mean power $P_c$ satisfying
$$
                1.8218768<10^9P_c<1.821888.
$$
Every equilibrium for this same fixed scatterer, at every pair $(h,v)\in\mathbb R^2$ with arbitrary positive probe temperatures, satisfies
$$
                P\le b=1.80271626\cdot10^{-9}.
$$
In particular
$$
                       P_c-b>.01 P_c.
$$
This includes both polarities, unstable equilibria and mixtures of steady powers without a heat constraint. The relative advantage is larger than in the previous comparison while the absolute output is smaller.

The direct bands leave the probe equations unchanged. The orbit proof yields
$$
               2.26371<10^9\langle X\rangle<2.26373.
$$
Set $F(s)=1/(1+e^s)$ and
$$
                S(z,V)=V[F(z/2)-F(z-V)].
$$
The [verifier](gates.cpp) adds the two integrals of $S(E-h_0,v_0-h_0)$ to $(v_0-h_0)\langle X\rangle$ and checks the cycle bounds. The positive flank current subtracts power at this polarity. Reducing it raises the net output. The location of the main direct band is important because steady power can have competing peaks at different potentials.

## 2. Bounding the unrestricted steady power

Put $r=x-h$, $\delta=(w_x+w_H)/2$ and $e_*=\delta w_H$. The bounds in Section 2 of [the previous comparison](../2026-12-20-stronger/strong.md) apply to $P_X=VX$ with all centers and widths replaced by those in the table. They use the same ordering $p<a<x-\delta<x+\delta<y-w_y/2$ with disjoint intervals. In particular $(r-2V)X\ge-e_*$ and $X\le w_H F((r-\delta)/2)$. At negative voltage the comparison uses complementary occupations to bound negative $X$. At positive voltage it bounds positive $X$ by three applications of the centered cold moment estimate, using monotonicity on $p,a$ and an upper bound on the inverse temperature of $B$ whenever $X>w_a$.

### Unbounded controls

Write $V=\sigma W$, $W\ge0$, $\sigma=\pm1$, and $Z=\sigma(d-h)$. We need only
$$
                    |Z|\le48,\qquad 0\le W\le16.
$$
Indeed for $|Z|>48$ all hot energies have $|E-h|>32$. Entropy bounds power by half the hot heat, whose density is at most $|E-h|\exp(-|E-h|/2)$. The total hot width below $1.21\cdot10^{-6}$ then gives $P<b$. For $W>16$, positive direct power densities require $|E-h|>32$, so together they contribute below $2\cdot10^{-13}$. When $|r|\ge26$ the same heat bound at offsets above $25.99$ gives $P_X<4\cdot10^{-11}$. When $|r|\le26$ use $P_X\le W e_* /(2W-26)\le3e_*$. Either bound suffices.

### Subdivision and direct integrals

Recover $h=d-\sigma Z,\ v=h+\sigma W$ on each box, deferring boxes wholly inside $|t|,|c|\le.08$ with $t=h-h_0,\ c=v-v_0$. Test the upper bound on $P_X$ plus both direct powers. Bound each direct integral first by width times interval range and then by a midpoint and gradient estimate. For a direct band of center $e$ and width $l$ write $z=e-h$, with $m,s$ the midpoints of the intervals of $z,V$. At these midpoints use
$$
 \left|\int_{-l/2}^{l/2} S(m+q,s)\,dq-lS(m,s)\right|
       \le \frac{5l^3|s|}{16\cdot24}
$$
by Taylor's theorem, since $|F''|\le1/4$. Add the partial derivative enclosures times the displacements of both arguments. For these derivative intervals use the width times the full interval range on the band, with $f=F((z+q)/2),\ g=F(z+q-V)$ and
$$
               S_z=V[g(1-g)-f(1-f)/2],\qquad
               S_V=f-g-Vg(1-g).
$$

Whenever the power upper bound reaches $b$ at subdivision depth at least 17 and $V<0,\ r>2V$, test the necessary current interval
$$
           -\frac{e_*}{r-2V}\le X\le
              \min\left\{w_H F((r-\delta)/2),\
                    \frac{V(I_D+I_2)-b}{-V}\right\}.
$$
Use the recursive projection in Section 2 of [the narrow design](../2026-12-20-narrow-engine/narrow.md) with these parameters. This test excludes a box only when the necessary current interval is empty or all current subintervals are rejected. A logit too close to an occupation endpoint is inconclusive. Bisect any unresolved control box on its longer side. Both polarities together require 20532 control boxes and 238389 current projections.

### Central square

Here $V<0,\ r>2V$. The verifier uses $P_X<10^{-9},\ -1<10^9X<3$ from the entropy and hot occupation estimates. Test both direct powers and the necessary current interval on each of $40\times40$ cells. This leaves 955 cells. For each of these, cover the **entire** range $[-1,3]$ for $10^9 X$ by 200 intervals of width $.02$. Project and take three interval Newton intersections in the four probe center logits with the two controls as parameters. All logit inversions in this pass must succeed. This leaves 1170 boxes.

The remaining tests follow Section 3 of the previous power comparison. Form the hull per cell and pad each logit by $.001$. Strict inclusion and contraction verify a unique smooth equilibrium there for each control pair. Projection includes every possible equilibrium in the cell. Solve for both control derivatives and integrate the resulting derivatives of hot power. At the midpoint pair use four more intersection steps, bound power there and add the derivative intervals times the displacements. If the bound reaches the threshold, bisect the longer side, pad the contracted logits by $10^{-5}$ and repeat the strict contraction and power checks on both children. The 955 initial cells require 2,353 tests in all. This proves the global upper bound.

## 3. Replay and quadrature

Use Python 3 and C++17 with binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow, assertions enabled and no excess precision or contraction. The [node check](nodes.py) and [power checker](gates.cpp) give [nodes.txt](nodes.txt) and [gates.txt](gates.txt). Only internal interval comparisons enter the proof.

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
    -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
    gates.cpp -o gates
./gates
~~~

The arithmetic of the previous proof applies with a 20-node Gauss–Legendre rule. Distinct sign brackets of $P_{20}$ certify the nodes, and $\|P_{20}''\|_\infty\le20^4$ bounds the variation of the derivative for the weights. For the quadrature with $E=e+l z/2$ use disks $|z|\le6$. The verifier checks an absolute logit slope below 8 at $A$ and $3w_y|\beta_B|<1.56$ at $B$, where $w_y$ is the widest incident band. The lead slopes are at most one. Hence the logit imaginary parts have modulus below $\pi/2$, so occupations and complements have modulus at most one.

In this quadrature $|E|<13$ and $|E-h|<15$. Absolute interpolation weights are below 110 and each checked logit derivative is below 10 in modulus. With the central voltage magnitude below one, all scalar integrands before width factors are bounded by $10^5$. Positivity and exactness through degree 39 give total error for each scalar at most
$$
                 2\cdot8\cdot.001\cdot10^5\,6^{-40}/(1-1/6)<10^{-23}.
$$
The added intervals cover this error.

## 4. Robustness

Keep the probe contacts fixed and vary each direct center by at most $5\cdot10^{-6}$ and each direct full width by at most one part per million, independently. The orbit at the specified potentials still exceeds all steady powers of the changed device by more than **0.908 percent of its new mean power**. Indeed the probe motion and equilibrium states are unchanged. Apply the integral variation bound in Section 5 of [the previous comparison](../2026-12-20-stronger/strong.md). For $|V|\le16$ the sum of the absolute changes in both direct powers for cycle and steady operation is below
$$
        (16+.55)\cdot6.92\cdot10^{-8}
          \left[10^{-6}+\tfrac14(5\cdot10^{-6}+10^{-12})\right]
          <2.6\cdot10^{-12}.
$$
This leaves a margin above $1.656\cdot10^{-11}$ while the new cycle power is below $1.823\cdot10^{-9}$. The bounds for $|V|>16$ in Section 2 still hold.

For the nominal design, the strict one-percent gap persists under sufficiently small reciprocal transmission perturbations in the weighted distance of [the rational transfer proof](../2026-12-20-steady-mixtures/rational.md). Section 6 of the previous power comparison applies. Hyperbolicity continues the orbit. For upper limiting equilibrium power, escaping lead pairs give at most zero. For bounded leads the limiting band data satisfy the same balances and entropy inequalities. When a positive limiting flank power has $V>0$ and limiting $X>w_a$, both $X,Y$ have positive signs along the tail of the sequence, so the average occupation comparisons bounding $\beta_B$ remain valid before taking limits. All other necessary bounds in Section 2 pass to limits as in that proof. The central contraction argument covers the surviving data. The resulting upper limiting power is at most $b$.

In particular the eight-stage symmetric rational inner construction there supplies finite reciprocal examples of determinant degree $32n$ for all sufficiently large even order parameters $n$. The order estimate is nonconstructive. This transfer concerns instantaneous currents and does not include delay from finite dwell times.

## 5. Exact heat and an attainable upper bound on the advantage

For the [additional verifier](witness.cpp) use the same compiler settings with witness.cpp as input. The narrower cycle bounds follow from widening the last two intervals of the [orbit transcript](cycle.txt) to $[2.26371632,2.26371835]$ and $[27.97736185,27.97736388]$ in billionths before adding the direct powers and heat currents. This gives
$$
 \begin{aligned}
 1.82188326&<10^9P_c<1.82188439,\\
 43.45644718&<10^9Q_c<43.45644922,\\
 .04192434&<P_c/Q_c<.04192438 .
 \end{aligned}
$$
The heat weight preserves the scalar quadrature bound in Section 3.

The [three checks](witness.txt) use the following control displacements $t,c$ from the nominal potentials. The current suggestion serves only to start the interval contraction.

| Check | Hot displacement | Cold displacement | Initial $10^9 X$ |
|---|---:|---:|---:|
| Same controls | 0 | 0 | 2.2992 to 2.2994 |
| High power | $-.018068$ | $-.0201214$ | 2.2792 to 2.2794 |
| Heat match | $-.0218516$ to $-.0218504$ | $-.0235594$ | 2.2750 to 2.2752 |

After four intersections enlarge the four logit ranges by the binary64 value of $.0001$ on each side. A uniform contraction into this box proves existence and continuity of one equilibrium branch. Strict ordering of the logits gives positive temperatures. Intersect four more times at the first two points. At the original controls the resulting equilibrium falls short by 1.073348% to 1.073411% of cycle power. At the second point it delivers more than $1.8027162478\cdot10^{-9}$. Hence for the unrestricted steady supremum
$$
 \begin{aligned}
 1.052043
 &<100(1-1.80271626/1.82188326)\\
 &\le100(1-P_{\rm ss}/P_c)\\
 &\le100(1-1.8027162478/1.82188439)<1.052106.
 \end{aligned}
$$

At the third setting, holding $c$ fixed, take five additional intersections at $t=-.0218515,-.0218505$. Hot heat is below $Q_c$ at the first endpoint and above it at the second. Enclose power on this segment by using the power at the second endpoint plus the enclosed derivative with respect to $t$ times the displacement. It exceeds $1.8027063959\cdot10^{-9}$ throughout. Therefore the steady shortfall at **exact** mean heat, also allowing mixtures, is between 1.052043% and 1.052647% of cycle power. The same holds with a heat cap. The power margin at this scale is about $1.92\cdot10^{-11}$. Strict heat brackets and strict contraction give persistence of these comparisons for sufficiently close finite rational filters by the same continuation argument as before.
