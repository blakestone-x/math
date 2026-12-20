# Autonomous power exceeds the best static power by over 114 parts per million

## 1. Device and proposed computer-assisted theorem

Use one mode per terminal and a fixed reciprocal scatterer with two leads and two floating probes. The lead temperatures are $2,1$ and the dynamics use the instantaneous unit flat-density law. Take the six probe bands in [the steady power lemma](cap.md) and two further hot-to-cold swaps,

| Center | Full width |
|---:|---:|
| $d=-4.64496725$ | $w=.000032$ |
| $d_2=-10$ | $w_2=.000001$ |

All centers and widths are exact. Every active pair exchanges its mode with probability one and all other modes reflect. Let $h,v$ be the hot and cold potentials and $V=v-h$. Electrical power is $V$ times the outgoing hot particle current. At the fixed potentials
$$
           h_0=-.78,\qquad v_0=-1.90000160 ,
$$
there is an attracting hyperbolic periodic orbit with mean power $P_c$ satisfying
$$
                   2.2777164 <10^6 P_c<2.2777167 .
$$
For **every equilibrium at every pair of real lead potentials** with positive probe temperatures,
$$
                    P\le b=2.277456630\cdot10^{-6}.
$$
Consequently
$$
    P_c-b>2.59\cdot10^{-10},\qquad \frac{P_c-b}{P_c}>.000114 .
$$
This is a separation of more than 114 parts per million of cycle power, with no heat constraint. Both polarities, unstable equilibria and all mixtures of such powers are covered. The comparison uses the same device throughout. The relative gap is larger than in the [first unrestricted power example](../2026-12-20-cycle-power/power.md) at a much smaller absolute output.

The [orbit certificate](cycle.md) does not need the direct swaps, which bypass both probes. For the mean outgoing hot current on the two flanks of $x$, it implies
$$
                    91.2163 <10^9\langle X\rangle<91.2165.
$$
Set $F(u)=1/(1+e^u)$ and $s(z,V)=V[F(z/2)-F(z-V)]$. Write $P_D$ and $P_2$ for the integrals of $s(E-h,V)$ on the two direct bands. The verifier checks the cycle bounds using
$$
                 P_c=(v_0-h_0)\langle X\rangle+P_D+P_2
$$
at the specified potentials. In particular the flank current subtracts power. Its reduction on the orbit allows the improvement. The principal direct band produces the bulk of the output. The second band suppresses the competing peak at the reflected potential pair. The smaller direct widths here make a global comparison more sensitive to the probe contribution.

## 2. Excluding distant operating points

Use $P=P_X+P_D+P_2$ with $P_X=VX$. By [the steady power lemma](cap.md),
$$
                          P_X<1.6\cdot10^{-6}.
$$
The direct entropy inequality and the hot heat density bound $|z|F(|z|/2)<.6$ of the first example imply $P_2<.31\cdot10^{-6}$. Thus $P\ge b$ requires $P_D>.36\cdot10^{-6}$.

Reflect both arguments of $s$ together, which preserves its value. Write $V=\sigma W$, $W\ge0$, $\sigma=\pm1$, and $Z=\sigma(d-h)$. Here $W$ denotes voltage magnitude, distinct from the cold contact current in the steady power lemma. Then $P_D$ is the integral of $s(Z+q,W)$ over $|q|\le w/2$. A positive integrand requires $z=Z+q>2W$. For $Z>20$ such an integrand is at most $z e^{-z/2}/2$ with $z>19.95$, so $P_D<1.6\cdot10^{-8}$. For $Z\le20$ positivity is impossible outside the rectangle
$$
                   -1\le Z\le20,\qquad 0\le W\le11 .
$$
The two reflected rectangles therefore suffice.

On each subrectangle recover $h=d-\sigma Z,\ v=h+\sigma W$. Set $r=x-h$ and $e_*=w_H(w_H+w_x)/2$. The entropy and occupation refinements in [Section 3 of the first example](../2026-12-20-cycle-power/power.md) give
$$
  (r-2V)X\ge-e_*,\qquad X\le w_H F((r-(w_H+w_x)/2)/2).
$$
Use the first to bound $P_X$ from above if $V<0,\ r>2V$, and the second if $V>0$. Only upper endpoints matter for these power bounds. Discard subrectangles where the main band cannot contribute positively, and defer boxes strictly inside the central square
$$
         |t|,|c|\le.08,\qquad t=h-h_0,\quad c=v-v_0 .
$$
Otherwise apply both direct-band interval enclosures of the first example, including the midpoint and gradient test for $P_D$. Discard any box with upper bound for $P$ below $b$.

### A necessary current interval

If the voltage is strictly negative and $r>2V$, **any equilibrium attaining $P\ge b$** must satisfy
$$
 -\frac{e_*}{r-2V}\le X\le
    \min\left\{w_H F((r-(w_H+w_x)/2)/2),\
                     \frac{P_D+P_2-b}{-V}\right\}.
$$
Use this test starting at depth 15. Bound the interval endpoints outwards across the whole control box. The routine `possible` rejects an empty range and tests remaining current intervals by the equilibrium projection of [Section 4 of the first example](../2026-12-20-cycle-power/power.md). It uses only necessary conditions on band moments, the affine logits and monotone occupations, including the upper bound on $e_Y$ from the cold occupation derivative. All widths and potentials are updated.

The projection can reject by an empty intersection. If an inverse Fermi argument is too near an occupation endpoint, the routine treats the result as **inconclusive**. Unless already rejected, split the current interval in two up to depth 11. A control box is excluded by this test only when every current subinterval is rejected. Any unresolved control box is bisected along its longer side. The two polarities together require 1758 control boxes and 5314 current projections. These tests exclude $P\ge b$ outside the central square.

## 3. Certifying the central square

Here $V<0,\ r>2V$ and the same entropy and occupation bounds imply
$$
                  P_X<10^{-9},\qquad -1<10^9 X<105 .
$$
Use $40\times40$ control cells of side $.004$. Bound $P_D$ by its midpoint and gradient using the original signed arguments, and $P_2$ by the interval range of the integrand times its width. Use the necessary current interval above with the coarser limits $-1<10^9 X<105$ and the same projection test. This leaves 305 cells.

For those cells cover the **entire** range $[-1,105]$ of $10^9 X$ by 106 unit intervals. Project each and apply three interval Newton intersections to the four probe center logits at $p,a,x,y$ with the two lead potentials as parameters. Every inverse occupation call in this pass must succeed. Projection leaves 356 boxes and the three intersections retain 356. Form a hull per cell and pad each logit by the binary64 literal $.001$.

Now use the strict inclusion and derivative checks in [Section 4 of the first example](../2026-12-20-cycle-power/power.md). Strict contraction on each padded box for every parameter value yields a unique smooth equilibrium there. Projection has enclosed every possible equilibrium in the cell. Differentiate the four balances in each independent potential, solve by the checked interval linear steps, and integrate the resulting derivative of hot power. Bound the value at the cell midpoint after four additional intersections and add both derivative intervals times the respective displacement intervals. If necessary, bisect the longer side, pad the contracted logit box by $.00001$ and repeat. All cells pass in 1617 tests. This proves the asserted global bound.

## 4. Replay

Run [nodes.py](nodes.py) and [gates.cpp](gates.cpp) alongside this note with Python 3 and C++17, binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow, assertions enabled and no excess precision or contraction. Outputs are [nodes.txt](nodes.txt) and [gates.txt](gates.txt). Printed decimals are diagnostic. The bound uses outward intervals and internal inequalities.

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  gates.cpp -o gates
./gates
~~~

The [arithmetic proof for two potentials](../2026-12-20-free-voltage/joint.md) and its [power-only extension](../2026-12-20-cycle-power/power.md) apply here. An inverse logit is used only after a forward interval check at both proposed endpoints. In the quadrature on the central boxes the absolute slope limit checked for probe $B$ is 48. On the complex disks of scaled radius 16 the logit imaginary part has modulus bounded by $48\cdot16\cdot.004/2=1.536<\pi/2$. This ensures the same unit modulus bounds on occupations and complements. The direct intervals are narrower than $.1$ and the other bounds on energies, interpolation coefficients and lead derivatives remain valid. Thus the same $10^5$ integrand bound gives total error per scalar
$$
                 2\cdot8\cdot.1\cdot10^5\,16^{-24}/(1-1/16)<10^{-23},
$$
covered by the added enclosures.

## 5. Persistence in finite passive devices

The strict relative advantage persists under sufficiently small reciprocal transmission perturbations in the weighted distance of [the rational transfer proof](../2026-12-20-steady-mixtures/rational.md). As in Section 6 of the first example, transverse hyperbolicity continues the orbit, while escaping lead potentials give limiting upper power at most zero. For a bounded sequence of lead pairs take simultaneous limits of the controls, band moments and band occupations. Each probe balance for the limiting band data holds because replacing perturbed transmissions by the limiting ones makes an error tending to zero uniformly in probe occupations. The probe-only entropy inequality also passes to the limit after deleting direct transfers.

Two details concern this stronger example. First, the power cap lemma still applies to limiting band data. Its moment bounds and balances pass directly. In the only case requiring a slope estimate, the limiting inequalities $V>0,\ X>w_a$ make the signs of $X,Y$ strictly positive along the tail of the sequence. The two average-occupation comparisons giving the bound on $\beta_B$ therefore hold before taking limits. Second, the extra current test uses only necessary inequalities. Whenever a logit is inverted the limiting occupation is strictly interior, and the corresponding slope and moment bounds pass by continuity. An inconclusive branch cannot exclude a current interval. In the final central projection every surviving branch yields interior occupation data at two separated energies for each probe. Their affine logits thus have finite limits with nonnegative slopes. The interval contraction and power checks cover these limits. This gives upper limiting steady power at most $b$.

The strict slack in $P_c-b>.000114 P_c$ proves persistence. In particular the eight-stage symmetric rational inner construction of the transfer proof gives finite reciprocal examples for every sufficiently large even order parameter $n$, with determinant degree $32n$. This is an existence result within the instantaneous dynamics. It does not estimate a required order or include delay from finite dwell times.


## 6. Bounding the actual gain from both sides

Let $P_*$ be the steady power supremum at arbitrary lead potentials without a heat constraint. Put $G=10^6(1-P_*/P_c)$, so the unit is parts per million of cycle power. Then
$$
                     114.111 < G <114.114 .
$$
This remains true if the voltage is held fixed at $-1.12000160$, allowing a common shift only. With an exact heat constraint $Q=Q_c$, or a cap $Q\le Q_c$, the following slightly wider range holds for either voltage rule,
$$
                     114.111 < G <114.367 .
$$
In each of these statements one may take the closed convex hull of steady outputs and the idle point before imposing any heat constraint. We require no attraction of the equilibria used for near matches.

### Same controls

The [witness check](witness.cpp) uses the [orbit transcript](cycle.txt), widening its flanking means in units of $10^{-9}$ to $[91.21639302,91.21639325]$ for current and $[1132.64878066,1132.64878089]$ for heat. Adding the two direct responses with the voltage and heat weights as in [the previous check](../2026-12-20-cycle-power/power.md) gives
$$
 \begin{aligned}
 2.27771654455&<10^6P_c<2.27771654482,\\
 9.39641728804&<10^6 Q_c<9.39641728829,\\
 .2424026599&<P_c/Q_c<.2424026600 .
 \end{aligned}
$$
For an equilibrium at exactly the cycle potentials the checker gives $10^6P>2.27745662715$, $Q>Q_c$ and a relative power shortfall between $114.1131$ and $114.1133$ parts per million. Since this is a feasible unrestricted steady point, the latter upper bound applies to the unrestricted optimum as well. For the opposite direction the global ceiling $10^6 b=2.277456630$ gives
$$
            G>10^6(1-2.277456630/2.27771654455)>114.111 .
$$


### Same heat

For both the above single point and the following comparison the initial box is suggested by a flanking current in $[90,94]\cdot10^{-9}$. After four intersections enlarge each logit range on both sides, by the binary64 value of $10^{-6}$ at the operating point and $10^{-5}$ in the matched-heat rectangle. The parametric interval contraction then gives a root with strictly increasing logits. For the second comparison let each lead shift range independently over the binary64 interval $[-.0010641,-.0010619]$. In this rectangle the solutions give one smooth branch by uniqueness in the common box.

Restrict both parameters to equal shifts $s$ and check the two endpoint pairs at $s=-.001064$ and $s=-.001062$, using five more intersections at each. The first steady heat is strictly below $Q_c$ and the second above it. Hence one steady setting matches heat exactly. Bound power along the segment by its value at the right endpoint plus the sum of the two enclosed partial derivatives times the displacement interval. This gives $10^6P>2.2774560499$ throughout, and
$$
              G<10^6(1-2.2774560499/2.27771654482)<114.367
$$
for each of the stated heat rules. The same spectral continuity argument as in Section 7 of the previous check applies to these strict brackets. The derivative and quadrature bounds in Sections 3 and 4 apply to this additional computation, including the heat weight at the direct contacts.

Run this check with the same compiler assumptions and compare the [output](witness.txt).

~~~sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  witness.cpp -o witness
./witness
~~~
