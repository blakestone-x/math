# A thin direct contact gives a larger relative power gap

Keep the six probe bands, temperatures, voltage and shift convention of the [heat-cap proof](cap.md). Replace only the direct hot-to-cold band by one of center $4.00878415$ and full width $4.5\cdot10^{-6}$. Write $\kappa=.23$. The new band lies below all probe bands, so the one-channel constraint is unchanged.

**Proposed computer-assisted theorem.** At $t=0$ the attracting cycle gives
$$
\begin{aligned}
4.652000130\cdot10^{-7}&<P_c<4.652000131\cdot10^{-7},\\
2.0039392181\cdot10^{-6}&<Q_c<2.0039392183\cdot10^{-6},\\
P_c-\kappa Q_c&>4.2939928\cdot10^{-9}.
\end{aligned}
$$
For every equilibrium at every real gate shift $t$ and positive probe temperatures, stable or unstable,
$$
             P-\kappa Q\le 4.293664\cdot10^{-9}=:b .
$$
This holds on their closed convex hull, including an idle point. In particular at any $Q\le Q_c$ in this hull,
$$
      P_c-P> 7.06\cdot10^{-7}\,P_c+\kappa(Q_c-Q).
$$
The guaranteed power difference is over **0.706 parts per million** of the cycle power, more than 100 times the relative guarantee for the wider direct band. The absolute mean powers are also much smaller in this example. Both comparisons use a fixed scattering law and voltage and omit transitions between steady operating points.

## Bounding the exterior

The smaller width reduces the penalty for moving away from the best steady gate. The following refinements to [the wider-band argument](cap.md) make its global bound usable here. We retain its symbols, in particular $V=v-h$ for the voltage, $r=x-h$, $X$ for the hot particle current on the flanks and $e$ for its energy moment centered at $x$. Write
$$
 b_H=(w_H+w_x)/2,\quad e_*=w_H b_H,\quad
 S_X=(V-\kappa r)X-\kappa e.
$$
The direct contribution $S_D$ is the integral over the new band of
$$
           (V-\kappa z)[F(z/2)-F(z-V)],\qquad z=E-h .
$$
The [checker](thin.cpp) bounds each such integral by multiplying the full width by the interval value of the integrand over the band.

For $3\le r\le8$ use monotonicity of $f_B$. Its average on the flanks exceeds its average on the $y$ band. For $X>0$ the latter average is at least $\min_y f_C-w_a/w_y$ by $Y=X-W$, giving
$$
      X\le w_H\big(\max_{\rm flanks} f_H-\min_y f_C+w_a/w_y\big).
$$
For $X\le0$, the bare entropy inequality $(r-2V)X+e\ge0$ gives $S_X\le(1-2\kappa)V X\le0$. Using $|e|\le e_*$, these alternatives bound $S_X+S_D$ strictly below $b$ on every $r$ panel of length $.001$.

Outside this $r$ interval, the same entropy inequality gives
$$
                S_X\le\frac{(1-2\kappa)V e_*}{|r-2V|}<3\cdot10^{-9}.
$$
The direct integrand can be positive only for $2V<z<V/\kappa$, impossible outside $-4\le t\le2$. Throughout this last shift range $r>8$. Divide it into panels of width $.001$ and set aside $|t|\le.16$ for the central proof. For each remaining panel omit it if $S_D+3\cdot10^{-9}<b$ by intervals. Otherwise use
$$
\begin{aligned}
 X&\ge X_{\min}=-e_* /(r-2V),\\
 |e|&\le M=b_H(2 w_H\max_{\rm flanks} f_H-X_{\min}).
\end{aligned}
$$
The second inequality follows by integrating $|f_H-f_B|\le f_H+f_B$. Any equilibrium with $S_X+S_D\ge b$ must now satisfy
$$
            X\le (S_D-b+\kappa M)/(\kappa r-V).
$$
Apply the logit projection of the wider-band proof to this range of $X$, bisecting $X$ as needed. Before projecting, improve the upper bound for $W$ via the total energy balance using
$$
            e_Y\le w_y^3 \max_y f_C/12 .
$$
Indeed $f_B$ is decreasing and contributes a nonpositive centered moment. The contribution from $-f_C$ is bounded by subtracting its center value and applying the derivative bound. This first refinement also keeps the lower bound on the $B$ occupation at $y$ positive at large negative shifts. Every exterior cell is excluded.

## Central proof and replay

For $|t|\le .16$ the bare current bounds, 320 shift panels, 242 current panels and interval contraction are those of [Sections 4–5 of the heat-cap proof](cap.md). The projection also includes the initial moment bound above. There are 363 cells after projection and 360 after contraction. Those tests do not depend on the direct contact. Use $\kappa$ in place of $1/4$ in both the score and its derivative. All panels pass with 348 tests. The attracting cycle and its averaged probe readouts are unchanged, so subtracting the former direct pair and adding the new one gives the claimed mean bounds.

The disk and quadrature bounds in Section 6 of the same proof apply unchanged as the new width is smaller, the direct energies remain below 5 and $\kappa<1/4$. With the same binary64 assumptions and assertions enabled, replay the [rational check](thin_nodes.py) and [verifier](thin.cpp) using

~~~sh
python3 -B thin_nodes.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
  thin.cpp -o thin
./thin
~~~

Compare the [node check](thin_nodes.txt) and [full transcript](thin.txt). The proof uses the internal assertions with outward bounds. Printed endpoints are for inspection.
