# A heat engine beating every steady mixture even with both lead potentials free

## 1. The comparison

Consider one fixed reciprocal device with one channel at each terminal, hot and cold temperatures $2,1$, and two floating probes with unit flat storage density. Use the six probe swaps of [case A](../2026-12-20-engine-cycle/engine.md). Add **two direct hot-to-cold swaps**, with all inputs exact,

| Center | Full width |
|---:|---:|
| $d=3.44290897$ | $w=.1$ |
| $d_2=12.3$ | $w_2=.000005$ |

The first interval lies below all six probe bands and the second above them. No scattering parameter depends on the reservoir states. Let $h=\mu_H,\ v=\mu_C,\ V=v-h$. As before, $P$ is the voltage $V$ times outgoing hot particle current and $Q$ is outgoing hot heat.

**Proposed computer-assisted theorem.** At the fixed potentials
$$
         h_0=-.969815384814427,\qquad v_0=.8237215466
$$
the instantaneous inventory dynamics have a hyperbolic attracting periodic orbit. Its mean outputs satisfy
$$
 \begin{aligned}
 .00560526381747&<P_c<.00560526381749,\\
 .0137932738854&<Q_c<.0137932738855.
 \end{aligned}
$$
Set $\kappa=.29464028$. For **every equilibrium of the same device at any pair of real lead potentials** and positive probe temperatures,
$$
 P-\kappa Q\ \le\ .001541209737194
             \ <\ .00154120973776\ <\ P_c-\kappa Q_c .       \tag{1}
$$
In particular, throughout the closed convex hull of all equilibrium outputs and the idle point $(0,0)$,
$$
            Q\le Q_c\quad\Longrightarrow\quad
            P_c-P>5.66\cdot10^{-13}+\kappa(Q_c-Q).
$$
The comparator can use any voltage, including reversed polarity. It may mix stable and unstable equilibria obtained with different independent shifts of both potentials, without any switching cost. The heat cap applies to the mixture, so its constituents may individually exceed that cap.

This is a strict separation in an ideal model. The guaranteed gap at equal heat is only about $1.01\cdot10^{-10}$ of cycle power. The statement does not cover transient outputs during switching, other dynamic controls or optimization over different scattering laws.

## 2. Constructing the comparison

The direct swaps leave the probe equations unchanged, so the [certified finite orbit](../2026-12-20-gate/cycle.md) at $h_0,v_0$ persists with the same attraction and period. The [verifier](gates.cpp) starts from the mean output intervals there, slightly widened, removes that device's direct response and adds the two new direct responses. Each direct swap contributes the integral of
$$
          (V,z)\,[F(z/2)-F(z-V)],\qquad
             z=E-h,\quad F(u)=1/(1+e^u),
$$
over its physical interval in $E$. This gives the cycle bounds and the right side of (1).

Write $S=P-\kappa Q$ and call the left numerical threshold in (1) $b$. For a direct swap the integrand of $S$ is
$$
                  s(z,V)=(V-\kappa z)[F(z/2)-F(z-V)] .
$$
The main direct band and $\kappa$ were chosen numerically to place a steady maximum of $S$ very close to $h_0,v_0$. There is a symmetry problem with using a single direct band. Since $s(-z,-V)=s(z,V)$, reflecting both potentials about the center leaves that band's score unchanged. The small additional band near $12.3$ penalizes the reflected regime. Only the final global upper bounds matter for the proof.

## 3. From two unbounded controls to a rectangle

Separate the equilibrium contributions as $S=S_X+S_D+S_2$ from the six-band probe subsystem, the main direct band and the small direct band respectively. Each subsystem satisfies $P\le Q/2$ individually by the entropy calculation of [the fixed-voltage proof](../2026-12-20-steady-mixtures/cap.md). For any incident occupation $0\le f\le1$ the hot heat density obeys
$$
 z[F(z/2)-f]\le |z| F(|z|/2)<.6 .
$$
The second inequality follows by minimizing $1+e^u-(10/3)u$ for $u\ge0$, using $\log(10/3)<1.25$. Hence any subsystem with total hot-contact width $a$ has $S\le(.5-\kappa)\cdot.6a$. In particular
$$
                    S_X<7\cdot10^{-6},\qquad S_2<10^{-6}.
$$

For $\sigma\in\{-1,1\}$ write $V=\sigma W$, $W\ge0$, and $Z=\sigma(d-h)$. Reflection gives
$$
        S_D=G(Z,W)=\int_{-w/2}^{w/2}s(Z+y,W)\,dy .
$$
Its integrand can be positive only for $2W<Z+y<W/\kappa$. Thus we need only examine $-1\le Z\le20$ and $0\le W\le11$. Indeed, for $Z\le20$ points outside this rectangle give no positive main contribution. For $Z>20$, writing $z=Z+y>19.95$, each positive value is bounded by $(.5-\kappa) z e^{-z/2}$. This decreases there and, after multiplication by $.1$, is below $.00004$. The two other contributions cannot close the gap.

## 4. Excluding the exterior of the operating square

Let $x=11.63716255$ denote the central probe band with flanking hot swaps. Write $w_H=5.462084841\cdot10^{-5}$ for their combined width and $w_x=7.688517052\cdot10^{-7}$ for the central width. The outgoing flanking particle current $X$, flanking heat $rX+e$ and score $S_X$ satisfy
$$
 \begin{aligned}
 r&=x-h,\qquad |e|\le e_*=\tfrac12(w_H+w_x)w_H,\\
 (r-2V)X+e&\ge0,\qquad S_X=(V-\kappa r)X-\kappa e .
 \end{aligned}
$$
Hence whenever $r-2V>0$ and $V-\kappa r<0$, the verifier may use the sharper bound
$$
                 S_X\le \frac{(1-2\kappa)|V|e_*}{r-2V}.          \tag{2}
$$

For each polarity subdivide the $(Z,W)$ rectangle recursively. In each box recover $h=d-\sigma Z$ and $v=h+\sigma W$. Discard boxes where the main integrand is everywhere nonpositive. Defer to the central proof only boxes strictly inside
$$
                  |h-h_0|\le.08,\qquad |v-v_0|\le.08 .
$$

For every other box enclose $S_2$ by the width times the integrand range at the actual potentials. Use (2) when applicable and the universal bound on $S_X$ otherwise. Bound $G$ first by its width times the integrand range, then, if necessary, by a mean value estimate from the box midpoint. For the latter integrate the derivatives, writing $f=F(z/2)$ and $g=F(z-W)$,
$$
 \begin{aligned}
 s_z&=-\kappa(f-g)+(W-\kappa z)[g(1-g)-f(1-f)/2],\\
 s_W&=f-g-(W-\kappa z)g(1-g).
 \end{aligned}
$$
Add each derivative integral times the corresponding coordinate displacement interval to the midpoint value of $G$. If the resulting upper bound on $S$ is still at least $b$, bisect the longer side and repeat. The two exterior sweeps terminate after 3960 total box tests.

## 5. The central proof

Use independent shifts $t=h-h_0$, $c=v-v_0$ in the central square. Throughout this square the verifier checks the hypotheses of (2) and the resulting bounds
$$
                 S_X<10^{-9},\qquad -10^{-9}<X<110\cdot10^{-9}.
$$
The lower bound on $X$ is $-e_* /(r-2V)$, and the upper bound uses the maximum hot occupation. Divide the square into $40\times40$ cells of side $.004$. The above bounds on $S_X,S_2$ and the mean value bound on $G$ already suffice in all but 269 cells.

In each remaining cell use 111 current panels of width $10^{-9}$ and apply the logit projection in Section 4 of the [fixed-voltage proof](../2026-12-20-steady-mixtures/cap.md). The projection uses the actual lead logits $(E-h)/2,E-v$. The four probe logits are those at $p,a$ on $A$ and at $x,y$ on $B$ in the notation there. Their residual vector $R$ consists of outgoing particle and centered energy currents on both probes. The direct swaps affect none of these equations.

For clarity, write $L$ for the four logits, $C=(t,c)$, $B,D$ for boxes in $L,C$ with centers $m,n$. With numerical preconditioner $K$ enclose the images of $L\mapsto L-KR(L,C)$ by
$$
 m-KR(m,n)+(1-KR_L(B,D))(B-m)-K R_C(B,D)(D-n).
$$
Here $1$ denotes the identity. As in Section 5 of the same proof, intersect the logit box three times with these images. Both projection and contraction leave 321 boxes. For each control cell take the hull of the surviving logit boxes and pad the four coordinates by the binary64 literal $.001$. Verify strict inclusion for the above map and $\|1-KR_L\|_\infty<1$. The contracted logits increase with energy. This proves the existence of a unique smooth equilibrium in this box at each control pair, and every equilibrium in that cell is covered.

For $\alpha=t,c$ solve the two linear systems
$$
                       R_L L_\alpha=-R_\alpha
$$
by the same preconditioned enclosure as in the fixed-voltage proof. The checker verifies $\|L_\alpha\|_\infty<4$. The corresponding total derivative $S_\alpha$ along the branch is obtained by integrating over all hot swaps. Put $f=F((E-h)/2)$, $g=F(\ell_j)$ for the contacted terminal $j$. The integrands are
$$
 (\partial_\alpha V+\kappa\partial_\alpha h)(f-g)
 +(V-\kappa(E-h))
    \left[\tfrac12 f(1-f)\partial_\alpha h+g(1-g)\partial_\alpha\ell_j\right].
$$
For cold contacts $\partial_\alpha\ell_j=-\partial_\alpha v$. For probe contacts interpolate the two appropriate components of $L_\alpha$ affinely in energy.

At the midpoint control pair narrow the equilibrium box by four more intersections. Evaluate $S$ there, then add the derivative bounds times the respective displacement intervals. If the upper endpoint is below $b$, accept. Otherwise bisect the longer control side and repeat, starting with the parent contracted logit box padded by $.00001$. Every child repeats the strict inclusion and derivative checks. The 5875 tests, counting parents and descendants, establish (1).

## 6. Replay and quadrature errors

Use the [node check](nodes.py) and [verifier](gates.cpp) with Python 3, assertions enabled and a C++17 compiler with binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow and no excess precision or contraction. Compare [nodes.txt](nodes.txt) and [gates.txt](gates.txt).

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  gates.cpp -o gates
./gates
~~~

Use the [global gate proof](../2026-12-20-gate/global.md) for details of the outward interval operations, exponential enclosures, verified inverse logits and rational bracketing of the 12 Gauss–Legendre nodes and weights. Printed values are diagnostic. The numerical inequalities for the cycle and the steady threshold use the internal outward enclosures.

The new maximum full width is $.1$. On the disk of radius 16 in the interval coordinate, both lead logits on such a band have imaginary part of modulus at most $.8$. All probe bands retain their smaller widths, at most $.004$, with absolute slopes checked below 5 and 25 for the two probes before quadrature. Hence occupations and complements have modulus at most one throughout these disks. In the central proof $|E|<13$, $|E-h|<15$, and the affine interpolation weights at incident probes have modulus below 110. Thus $|\partial_\alpha\ell_j|\le880$. In the exterior quadrature only the main direct swap enters, with $|Z+y|\le21$, $|W|\le11$. All integrands before width factors, including both types of score derivative, have modulus below $10^5$. The combined absolute error for each scalar therefore fits the $10^{-23}$ pad, by positivity, exactness through degree 23 and the Cauchy bound
$$
             2\cdot8\cdot.1\cdot10^5\,16^{-24}/(1-1/16)<10^{-23}.
$$


## 7. Removing the sharp edges even with both potentials free

**Corollary.** The strict separation survives for every reciprocal device sufficiently close in the [weighted transmission distance](../2026-12-20-steady-mixtures/rational.md), with the same four terminals, inventory law and temperatures. In particular there are finite symmetric rational inner scatterers with this property. For all sufficiently close devices the power margin at the new cycle's own heat cap is greater than $5.66\cdot10^{-13}$.

To check the extra uniformity, suppose a sequence of nearby transmission matrices has equilibria whose scores exceed $b$ by a fixed positive amount. The escape lemma in Section 3 of the linked proof applies since $0<\kappa<1/2$ and the limiting transmissions have compact support off the diagonal. Thus both potentials are bounded, even for reversed polarity. Pass to convergent potentials and limiting band currents, energy moments and averages. Errors in both balances tend to zero uniformly in the probe states by the weighted distance.

At each equilibrium delete all direct lead exchange before applying the entropy inequality. Neither probe balance changes. In the limit this gives the inequality for $X,e$ of Section 4 without any bound on the probe logits. The direct terms converge separately to the two exact direct responses. The bound from the hot occupation, both exterior exclusions and the first cuts on the central square now apply to the limiting quantities. In the retained cells the [projection argument for limits](../2026-12-20-steady-mixtures/rational.md) applies verbatim to $B$ on the two hot flanks and the $y$ band, then to $A$ on the lower bands. The point of using the projection is that the verifier tests interior bounds on each average before taking any inverse logit. Hence every surviving limit has finite affine logits and satisfies the exact four residual equations. The central contraction and derivative bounds exclude every such violation.

This proves the required uniform upper limit of steady scores. Taking closed convex hulls and adjoining the origin changes no upper bound. At the fixed operating potentials the orbit and its pair of means persist by local hyperbolicity. The strict numerical separation in (1) leaves a positive margin even after subtracting $5.66\cdot10^{-13}$. Finally the same rational construction now uses eight factors and determinant degree $32n$ for even $n\ge4$, converging in the weighted distance. This is an existence result. A sufficient degree and timing budget do not follow from the argument.


## 8. A nearly matching steady mixture

The advantage against this broad comparator really is tiny. Let $P_*$ be the supremum of powers over its closed convex hull with $Q\le Q_c$. The [two-point certificate](bracket.py) gives
$$
           5.70\cdot10^{-13}< P_c-P_* <5.735\cdot10^{-13} .
$$
The upper bound persists if the steady mixture must have heat exactly $Q_c$.

Keep the cycle voltage but shift both lead potentials by $-10^{-8}$ in one trial and $+10^{-8}$ in another. Both equilibria are unstable, so their use requires precisely the generous mathematical comparator in Section 1. One draws strictly more than the upper heat bound there and the other strictly less than the lower bound. Both satisfy
$$
          P-\kappa Q>.00154120973719098.
$$
Thus some convex combination has exactly the cycle heat and the same strict lower score bound. Subtract it from the upper bound on $P_c-\kappa Q_c$ obtained using the separate endpoints in Section 1. This already gives an upper bound of $5.89\cdot10^{-13}$.

Run the following with Python 3 and assertions, keeping the neighboring proof directories. Compare the [output](bracket.txt).

~~~sh
python3 -B bracket.py
~~~

The calculation works directly in potentials and temperatures. It uses the [four-variable contraction proof](../2026-12-20-gate/cap_counter.md) with a fresh candidate center at each shift and radius $10^{-22}$. The third Hurwitz determinant is strictly negative with all polynomial coefficients positive. For both direct contributions the 32-node rule integrates in $E=e+wt/2$. On $|t|\le10$ the imaginary parts of the lead logits have modulus at most $.5$, so the occupations have modulus at most one. Also $|E-h|<15$. By the degree-63 exactness and Cauchy's estimate, the summed error in either direct observable before voltage multiplication and after scaling by $10^9$ is below
$$
  2\cdot10^9\cdot .101\cdot 30\cdot10^{-64}/(1-1/10)<10^{-25}.
$$
The checker pads the two scaled quantities by that last radius.


For the final tightening use the same rule to replace the direct contribution in the original cycle by the two new ones. Including the removed band still leaves total width below $.101$. The [original transcript](../2026-12-20-gate/cycle.txt) encloses both means with radius $1.5\cdot10^{-17}$. Increase this radius to $1.6\cdot10^{-17}$ in unscaled units to allow the additional integration errors, including the voltage factor. This gives
$$
 .00154120973776437 < P_c-\kappa Q_c < .00154120973776442 .
$$
Combining the left inequality with the steady ceiling $b=.001541209737194$ gives a gap above $5.70\cdot10^{-13}$. Combining the right with the attainable mixture gives a gap below $5.735\cdot10^{-13}$. The same upper bound holds against a cap because this mixture is eligible there too. This verifies both sides, without finding an optimizer or assuming its uniqueness.
