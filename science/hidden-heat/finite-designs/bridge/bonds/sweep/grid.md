# A peak bound from central square averages

**27 December 2026 · Proposed analytic lemma.** Tile a rectangle by congruent axis-aligned squares of side $h$. Let $u$ solve the steady conduction problem at unit generation, with constant scalar conductivity $k_i\ge1$ in each tile. Interior edges may be perfectly bonded or have any finite nonnegative contact resistance, varying from segment to segment. Assume an insulated, zero-temperature or nonnegative Robin exterior with reference temperature zero and sufficient cooling for existence. Use the usual nonnegative solution with finite essential supremum $M$. Assume the contact energy form as in the plate proof. Arbitrary artificial cuts within a material have perfect contact.

If $L$ is an upper bound for the **average over the concentric square of side $h/2$ in each tile**, then
$$
 M\le L+0.384 h^2 .
$$
The coefficient does not depend on contact quality or the maximum conductivity.

## 1. Turning one average into a bound on a circle

Divide lengths by $h$ and temperatures by $h^2$. We may use $h=1$. Suppose $M-L>0.384$ and take coordinates $z=x+iy$ centered on any tile. For $s=|z|<1/2$ the function
$$
 H(z)=M-u(z)+\frac{1/4-s^2}{4k_i}
$$
is positive harmonic. Its average over $S=[-1/4,1/4]^2$ is at least $M-L+5/(96k_i)$.

We claim $\operatorname{avg}_S H\le(28/27)H(0)$. Apply the Poisson formula on a circle of radius $r$ between $\sqrt2/4$ and $1/2$. In the normalized variable $\zeta=2z$ the square has side one. Its complex moments vanish except at multiples of four by quarter-turn symmetry. Integrating the monomial in both coordinates gives
$$
 \operatorname{avg}_S\zeta^{4m}=\frac{2(-1)^m4^{-m}}{(4m+1)(4m+2)} .
$$
The Poisson kernel expansion is $1+2\Re\sum_{n\ge1}(z e^{-i\theta}/r)^n$. The boundary distribution is positive with average $H(0)$. Bound the averaged nonconstant terms by absolute values and pass to $r\uparrow1/2$, using uniform geometric convergence near that limit. The resulting factor is at most
$$
 1+4\sum_{m\ge1}\frac{4^{-m}}{(4m+1)(4m+2)}
 \le 1+\frac1{30}+\frac1{270}=\frac{28}{27}.
$$

The disk Harnack inequality (or the minimum Poisson kernel) gives $H(z)\ge(3/7)H(0)$ for $s\le1/5$. On the circle $s=1/5$ this yields
$$
 M-u(z)>
 \frac{81}{196}\left(0.384+\frac{5}{96k_i}\right)-\frac{21}{400k_i}
 \ge \frac{100131}{784000}>0.1277.
$$
Inside the circle, the same calculation with $1/(16k_i)$ in the last subtraction gives $M-u>0.117$.

## 2. A common barrier outside the circles

On the part of each tile outside its central circle put
$$
 W(z)=\frac16\log s-\frac{s^2}{4}-\frac18\Re z^4 .
$$
We have $-\Delta W=1$, and the traces on adjoining tiles match by reflection. On $x=1/2$, writing $t=1/4+y^2$, the outward normal derivative is
$$
 \frac1{12t}-\frac14-\frac{2-6t}{8}=\frac{(3t-1)^2}{12t}\ge0.
$$
The other edges have the same property by symmetry. The upper radial envelope $\log(s)/6-s^2/4+s^4/8$ is increasing, since $1-3s^2+3s^4>0$. Write $B$ for its value at the corner radius $1/\sqrt2$. On the central circle,
$$
 B-W\le\frac16\log(5/\sqrt2)-\frac18+\frac1{100}+\frac1{32}+\frac1{5000}
 <0.12695.
$$
Here $\log(5/\sqrt2)<1.263$ follows by squaring the degree-eight positive Taylor sum for $\exp(1.263)$ and comparing to $25/2$.

Use $V=M-0.0005+W-B$ outside the circles. It dominates $u$ on their boundaries and is at most $M-0.0005$ everywhere. Moreover $-k_i\Delta V=k_i\ge1$ on each punctured tile. Its exterior normal derivative on every tile side is nonnegative. The barrier has zero jump, so the contact term vanishes for $V$ regardless of the resistances. Test with $(u-V)_+$ extended by zero into the holes. It has the requisite exterior zero trace on isothermal faces because $u\ge0$ gives $L\ge0$, and $V>0$ by the same radial bounds (the lower envelope $\log(s)/6-s^2/4-s^4/8$ has its minimum at an endpoint). On Robin faces the term from the solution has sign $u(u-V)_+\ge0$. The bulk comparison and monotonicity of the positive part at each contact give zero energy of the test. Its trace vanishes on each hole, so it vanishes throughout. Thus $u\le M-0.0005$ outside the circles as well. This contradicts the definition of the essential supremum and proves the assertion.

Only the rotationally averaged Poisson kernel and the explicit quartic correction are special to this estimate. No coefficient regularity across the tile sides is used.
