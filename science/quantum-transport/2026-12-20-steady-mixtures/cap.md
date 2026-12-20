# An attracting heat engine outside the closed convex hull of all steady outputs

## 1. A separating inequality

Use the six fixed reciprocal probe swaps of [case A](../2026-12-20-engine-cycle/engine.md), with one mode per terminal, constant unit storage density, $T_H=2$ and $T_C=1$. Add a single direct hot-to-cold swap of center $d=3.60862386$ and **full width $w_D=.001$**. This lies entirely below all other bands. The scattering law remains fixed and independent of every reservoir state. Let
$$
  h=\mu_H=-.969815384814427+t,\qquad
  v=\mu_C=.8237215466+t,\qquad
  V=v-h=1.793536931414427.
$$
Here the common shift $t$ is measured from the operating point of the [certified cycle](../2026-12-20-gate/cycle.md), whose shift convention differs by $.12$. Use outgoing hot heat $Q$ and power $P$ equal to the voltage $V$ times the outgoing hot particle current. All inputs are exact decimals.

**Proposed computer-assisted theorem.** At the fixed setting $t=0$ a hyperbolic attracting periodic orbit has means satisfying
$$
  6.0922227262\cdot10^{-5}<P_c<6.0922227263\cdot10^{-5},\qquad
  1.5626879624\cdot10^{-4}<Q_c<1.5626879625\cdot10^{-4}.
$$
A single linear functional separates its mean output from the entire steady output set,
$$
 \boxed{\quad
 P-\tfrac14 Q\ \le\ 2.18550279\cdot10^{-5}
       \ <\ 2.1855028201\cdot10^{-5}\ <\ P_c-\tfrac14 Q_c .
 \quad}                                                        \tag{1}
$$
The first inequality holds for **every equilibrium**, stable or unstable, at every real $t$ and all positive probe temperatures. Hence it also holds on their closed convex hull. For any such point with $Q\le Q_c$,
$$
            P_c-P>3\cdot10^{-13}+\tfrac14(Q_c-Q).
$$
This includes arbitrary time fractions spent at steady states and even permits an idle point $(0,0)$. The result supplies a strict gap under a heat cap. Its guaranteed magnitude is small, about five parts per billion of cycle power at equal heat. The comparison holds the device, temperatures and voltage fixed. It gives no bound on power extracted during transitions, on externally driven strategies or on alternative filters.

## 2. Why move the direct band?

Direct transmission between leads changes neither probe equation. The attracting orbit and its period are identical to those in the [cycle proof](../2026-12-20-gate/cycle.md). To compute the new means, subtract the former direct band (center $2.73725848$, width $2.35362\cdot10^{-6}$) and add the new one. Each contributes a constant pair
$$
 \int_{d-w_D/2}^{d+w_D/2} (V,E-h)\,[F((E-h)/2)-F(E-v)]\,dE,
 \qquad F(z)=(1+e^z)^{-1},
$$
using the corresponding center and width. The [verifier](gates.cpp) slightly widens both input intervals from the cycle proof before doing this calculation.

The design exploits two energy scales. With only the six probe bands, the hot current is confined near $x=11.63716255$. Its power per unit heat near $t=0$ is approximately $V/(x-h)=.142\ldots$. A small reduction in this current can therefore raise $P-Q/4$. The direct channel converts heat to power at a higher ratio, near $.392$. Its center was tuned numerically so that the steady value of $P-Q/4$ has a maximum very near zero shift. The proof below bounds the value directly, with no assumption about the location or uniqueness of the maximum.

## 3. Removing the unbounded shifts

Write $X$ for the outgoing hot particle current from the two flanks adjacent to $x$, $w_H=5.462084841\cdot10^{-5}$ for their combined width and $w_x=7.688517052\cdot10^{-7}$ for the central probe-to-probe width. Set $r=x-h$. Heat on the flanks is $rX+e$, where
$$
 |e|\le e_*=\tfrac12 w_H(w_H+w_x)<1.6\cdot10^{-9}.
$$
The six-band subsystem by itself has balanced probes at every equilibrium of the full device. Therefore
$$
              (r-2V)X+e\ge0.                                  \tag{2}
$$
Indeed for each swap the product of the occupation difference and the opposite logit difference is nonnegative. Integrate and sum. The probe terms vanish by both balances, leaving half the hot heat minus the power. No sign assumption is needed on either current.

Write $S_X=(V-r/4)X-e/4$ for the contribution of the flanks to (1). If $r\le3$ or $r\ge7.2$, the coefficient of $X$ and $r-2V$ have opposite signs. By (2),
$$
                  S_X\le \frac{V e_*}{2|r-2V|}<3\cdot10^{-9}.
$$
If $3\le r\le7.2$, all direct contributions are nonpositive because $E-h<2V$ on the direct band. Using $|X|\le w_H$ and also $X\le w_H F((3-(w_H+w_x)/2)/2)$, one obtains
$$
 S_X\le (V-3/4)w_H F\big((3-(w_H+w_x)/2)/2\big)+e_*/4 .
$$
For a negative coefficient of $X$ this follows since $7.2/4-V<.007$ while $(V-3/4)F(3/2)>.18$. This already gives the first bound in (1).

The direct contribution integrates
$$
              (V-z/4)\,[F(z/2)-F(z-V)],\qquad z=E-h .
$$
It can be positive only for $2V<z<4V$, inside $[3,8]$. For $|t|\ge .16$ test the scaled integrand, multiplied by the full width $w_D$, on intervals of length $.0001$ covering $[3,8]$. Omit only cells strictly inside the gap
$$
      d-h(0)-.16+w_D/2 < z < d-h(0)+.16-w_D/2 ,
$$
which are unreachable for those shifts. In all retained cells even adding $3\cdot10^{-9}$ leaves the bound in (1) strict. This completes the exterior estimate.

## 4. Finding every relevant equilibrium

For $|t|\le .16$, (2) and the maximum hot occupation bound
$$
 -10^{-9}< X <120\cdot 10^{-9}.
$$
The checker divides this rectangle into 320 shift panels of width $.001$ and 242 particle-current panels of width $.5\cdot10^{-9}$. It projects each cell to the four probe logits by the method of the [global equilibrium proof](../2026-12-20-gate/global.md), with $X$ supplied directly. For clarity the equations are given here. Let $U,L$ denote currents $A\to B$ on the $x,p$ bands, $W$ the $A\to C$ current at $a$, and $Y$ the $B\to C$ current at $y$. Let $e_Z$ denote the corresponding energy moment relative to the center of the band, with $e_X=e$. Then
$$
 \begin{aligned}
 Y&=X-W,&L&=-W-U,\\
 (y-a)W&=(y-x)X+e_Y+e_W-e_X,&
 (x-p)U&=-(a-p)W-e_U-e_L-e_W.
 \end{aligned}
$$
The first line is particle balance. The second is total energy balance and the energy balance of $A$ about $p$.

For the hot flanks bound $|e_X|$ by $(w_H+w_x)/2$ times $2w_H\max f_H-X$, using $|f_H-f_B|\le f_H+f_B$. For $U,L,W$ use half the squared full width. Start with $|W|\le w_a$ and infer the average $B$ occupations on the flanks and the $y$ band from the corresponding lead averages minus $X/w_H$ and plus $Y/w_y$, respectively. Each average occurs at some point of the associated energy hull. Thus inverse logits, monotonicity and affine interpolation enclose the inverse temperature $\beta_B$ and the center logits at $x,y$. On the $y$ band use
$$
 e_Y\ \in\ \frac{w_y^3}{12}
         \left[f_C(1-f_C)-\beta_B f_B(1-f_B)\right]
$$
with interval values throughout the band. This follows by subtracting the center value and applying the mean value theorem. The difference between each mean occupation and its center value is at most $w_y^2\beta_i^2\max f_i/24$, by the second derivative. Use these bounds to improve the center logit at $y$ and enclose $W,U,L$.

The average $A$ occupations on the $x,p,a$ bands equal those of $B,B,C$ plus $U/w_x,L/w_p,W/w_a$ respectively. If the estimated upper bound at $p$ exceeds $.98$, first use the $x,a$ averages to refine it by affine interpolation of logits. Use the $p,a$ averages to bound the two center logits there and test the $x$ occupation for consistency. Repeat the projection from the $W$ interval three times, narrowing $W$ by intersection. Empty intersections discard the cell. No initial bounds on either probe temperature or potential are used.

## 5. A rigorous bound along the entire steady branch

Let $z=(\ell_A(p),\ell_A(a),\ell_B(x),\ell_B(y))$ denote the four center logits. Let $R(z,t)$ contain outgoing particle and first moment residuals of $A,B$, using energies relative to $a,y$ respectively. Apply the parametric contraction from the global proof. For a box $B\times I$ in $(z,t)$, centers $m,\tau$ and numerical preconditioner $K$, enclose the images of $z\mapsto z-KR(z,t)$ by
$$
 m-KR(m,\tau)
 +(1-KR_z(B,I))(B-m)-K R_t(B,I)(I-\tau).
$$
Here $1$ is the identity matrix. Every root in the original box belongs to this image. Intersect the logit box with the enclosure three times. Of the original 77,440 cells, 363 survive projection and 360 survive this contraction.

For each shift panel take the rectangular hull of all surviving logit boxes and pad each component by $.0001$ (the binary64 literal). Check strict inclusion and $\|1-KR_z\|_\infty<1$ on this larger box. This also ensures $K$ and $R_z$ invertible. The resulting logits increase with energy. It follows that each panel carries a unique smooth equilibrium for each shift, and every equilibrium on the panel is covered.

To enclose the derivative $u=z'(t)$ solve $R_z u=-R_t$ on the box. With $M=1-K R_z$ verify $\|M\|_\infty<1/2$. Start from a cube of radius $2\|K R_t\|_\infty$ around zero and apply $u\mapsto -K R_t+Mu$ ten times by intervals. Each image contains the solution.

Write $S(t)=P(t)-Q(t)/4$ along this branch. On every hot band take $f=f_H,\ g=f_j$, where $j=B$ or $C$, and use the total derivative $\ell_j'$ of the contacted logit. This is the affine interpolation of the last two components of $u$ at $E$ for $B$ and equals $-1$ for $C$. Integrate
$$
   \tfrac14(f-g)
     +\big(V-(E-h)/4\big)
            \left(\tfrac12 f(1-f)+g(1-g)\ell_j'\right)
$$
to bound $S'(I)$, including the direct band.

At $t=\tau$ narrow the logit box by five further intersections and evaluate $S(\tau)$. Then
$$
                   S(I)\subseteq S(\tau)+(I-\tau)S'(I).
$$
Accept if the upper endpoint is below $2.18550279\cdot10^{-5}$. Otherwise split the shift interval at its midpoint and repeat on each child, using the parent's contracted logit box padded by $.00001$. Each child repeats the strict inclusion test. All panels pass after 352 total tests. This proves (1).

## 6. Replay and error control

Use Python 3 and a C++17 compiler with binary64 round-to-nearest arithmetic, correctly rounded literals, gradual underflow, no excess precision or contraction and assertions enabled. Run the [node check](nodes.py) and [verifier](gates.cpp), comparing [nodes.txt](nodes.txt) and [gates.txt](gates.txt).

~~~sh
python3 -B nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  gates.cpp -o gates
./gates
~~~

The interval operations, Fermi bounds, inverse-logit verification and 12-node Gauss–Legendre brackets are those of Section 4 of the [global proof](../2026-12-20-gate/global.md). The checker independently brackets every listed node and weight with rational arithmetic. Printed endpoints are for inspection. The proof uses assertions, including strict comparisons to the lower endpoint of the enclosure of the separating threshold.

The only changed band has width $.001<.004$ and is incident to the two leads alone. On the same scaled complex energy disks of radius 16 the probe slopes are below 5 and 25, and every logit has imaginary part of modulus below one. Thus the occupations and their complements have modulus at most one. The bounds $|E|<12$, $|E-h|<23$ and 110 on the affine interpolation weights of incident probes continue to apply. The derivative test checks $\|u\|_\infty<4$, so $|\ell'_B|\le880$. The integrands, including those for $S'$ before the width factors, have modulus below $10^5$. Cauchy estimates, positivity and exactness through degree 23 bound the combined quadrature error for each scalar by
$$
        2\cdot7\cdot.004\cdot10^5\,16^{-24}/(1-1/16)<10^{-23}.
$$
This radius is added separately to the residuals, derivative entries, observables, score derivative and each direct-band calculation.
