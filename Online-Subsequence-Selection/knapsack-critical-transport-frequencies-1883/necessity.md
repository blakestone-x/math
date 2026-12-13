# Excursions force the bridge test

Let $f$ satisfy (7) of [Profiles and time changes](profiles.md), with a fixed $M$. Suppose $\Pi_T^f$ tends weakly to $\rho$ on a sequence $T\to\infty$. We prove (2)–(3) of the [statement](theorem.md) with
$$
                              B=6M\sqrt{2M}.                            \tag{9}
$$
All estimates are independent of the chosen sequence. If $m=0$ take $\Lambda=0$; hereafter $m>0$.

## 1. Cutting time into blocks

On $[0,T]$ take consecutive closed blocks of length $H=\sqrt T$ with disjoint interiors, ignoring the last remainder of length $<H$. Replace the density $p r^{p-1}/T^p$ by its average on each complete block, discarding the remainder and renormalizing the retained weights. This changes the time law by $O(H/T)$ in total variation: the remainder has mass at most $pH/T$ and the sum of the block oscillations of the increasing density is at most $p/T$. Thus we can work with a convex combination of uniform time laws on blocks, with weights denoted $\lambda_J$. The resulting law of $f$ still tends to $\rho$.

In a block $J$ consider all complete open components of $f<C$ and $f>C$ whose closures are in the interior of $J$. They are countable, and both endpoint values are $C$. At most two boundary pieces of each sign have been omitted, each with absolute signed area at most $M$ by (7). For a complete negative component $i$ and a complete positive component $j$ write
$$
 \begin{array}{ll}
 x_i=\min_{\bar i}f<C, & A_i=\displaystyle\int_i(C-f)\le M,\\
 w_j=\max_{\bar j}f>C, & D_j=\displaystyle\int_j(f-C)\le M .
 \end{array}
$$

Assign each positive component a launch level $z_j$. At its left endpoint $b$ the right derivative is nonnegative. If it is zero, take $z_j=C$. If it is positive, the left derivative is at least as large by semiconcavity, so there is a negative component ending at $b$. Take $z_j$ equal to the minimum of that preceding component. If the predecessor is not complete in $J$, omit this positive component instead. This loses at most one further component in the block, since only a negative component at the left boundary can cause the omission. Each complete negative component serves as predecessor at most once.

## 2. The one-sided cost of a passage

For any nonnegative continuous test $h$ on a compact interval containing the range of $f$, we claim
$$
 \begin{aligned}
 \int_i h(f(r))\,dr &\ge \frac1{\sqrt{2M}}
                                 \int_{x_i}^C \frac{h(v)}{\sqrt{v-x_i}}\,dv,\\
 \int_j h(f(r))\,dr &\ge \frac1{\sqrt{2M}}
                                 \int_C^{w_j}\frac{h(v)}{\sqrt{v-z_j}}\,dv.
 \end{aligned}                                                        \tag{10}
$$
To see the first, take a differentiability point $r$ with slope $q=f'(r)>0$. At the start $s$ of the negative component the right slope is at most zero. Thus $q\le M(r-s)$, by concavity after subtraction of the quadratic. The backward supporting parabola gives
$$
 f(r-q/M)\le f(r)-q^2/(2M),
$$
and the left side is at least $x_i$. For the positive component, choose $s$ as its start if the launch slope is zero, and otherwise as the start of the preceding negative component. Again $q\le M(r-s)$ when positive, and now the left side is at least $z_j$. This step accounts for positive excursions entered at nonzero speed.

In the first case integrate from a minimum to the right endpoint, in the second from the left endpoint to a maximum. For the appropriate lower level $x=x_i$ or $z_j$ we have almost everywhere
$$
 h(f(r))\ \ge\
 \frac{h(f(r))\,f'(r)}{\sqrt{2M}\sqrt{f(r)-x+\eta}}\qquad(\eta>0).
$$
This also holds at negative slopes. Use the chain rule for the primitive of the regularized integrand and send $\eta\downarrow0$. This proves (10) without assuming monotone excursions or finitely many turning points.

## 3. Two weighted measures

Within each block form the following measures and sum over blocks, multiplying each by $\lambda_J/H$:
$$
 \begin{aligned}
  \alpha_T &=\sum_J\frac{\lambda_J}H\sum_i
        \int_i (C-f(r))\,\delta_{(x_i,f(r))}\,dr,\\
  \beta_T &=\sum_J\frac{\lambda_J}H\sum_j
        \int_j (f(r)-C)\,\delta_{(z_j,w_j,f(r))}\,dr .
 \end{aligned}
$$
Only retained components are used. The last-coordinate marginals differ from the corresponding negative and positive weighted block laws by at most $3M/H$ in total mass of omitted terms for either sign. On fixed compact products pass to simultaneous weak limits $\alpha(dx,dy)$ and $\beta(dz,dw,dy)$. Their last-coordinate marginals are $\rho_-$ and $\rho_+$; in particular the total masses are $m$. They are carried by
$$
              x\le y<C,\qquad z\le C<y\le w
$$
respectively, since the non-strict inequalities hold before the limit and the corresponding last marginals give no mass to $C$. All coordinates are in $I$: eventually the range lies within each neighborhood of $I$, and the blocks meeting any fixed initial time interval have vanishing total weight. The launch levels used here all come from the same block or are $C$.

Write $Q=M\sqrt{2M}$. For every nonnegative continuous $h$ we have
$$
 \begin{aligned}
  \int d\alpha\,\int_x^C\frac{h(v)}{\sqrt{v-x}}\,dv&\le Q\int h\,d\rho,\\
  \int d\beta\,\int_z^C\frac{h(v)}{\sqrt{v-z}}\,dv&\le Q\int h\,d\rho,\\
  \int d\beta\,\int_C^w\frac{h(v)}{\sqrt{v-z}}\,dv&\le Q\int h\,d\rho .
 \end{aligned}                                                        \tag{11}
$$
Before passage to the limit the first and third follow from (10) multiplied by the component areas at most $M$, with the time law on the right taken in the block mixture. The second uses the negative predecessor at most once and is zero for launches at $C$. The bounds pass to the limit, since for $x\le b$ the map
$$
                  (x,b)\mapsto 2\int_0^{\sqrt{b-x}}h(x+t^2)\,dt
                             =\int_x^b\frac{h(v)}{\sqrt{v-x}}\,dv
$$
is continuous; the upper part in the third is a difference of two such expressions. Tests on $I$ can be extended constantly beyond its ends.

## 4. Trimming and pairing

Keep the lower half of $\alpha$ by $x$ and the upper half of $\beta$ by $w$, splitting any boundary atom proportionally to obtain mass exactly $m/2$ in each. Double the resulting measures and denote them by $\alpha',\beta'$. Thus, for instance,
$$
 \alpha'\{x\le t\}=\min(2\alpha\{x\le t\},m)
                          \ \ge\ \min(2\rho_-([l,t]),m)\quad(t<C),
$$
by $x\le y$; the reverse tail holds for $w$ by $w\ge y$.

Push $\alpha'\otimes\beta'/m$ forward under
$$
                            (x,y;z,w,y')\mapsto(\min(x,z),w).
$$
This has the required mass, strict straddling of $C$, and tails (2). Below $C$, the kernel for the lower level $\min(x,z)$ is bounded by the sum of the two separate lower kernels, using the one attaining the minimum. Above $C$ its denominator is at least $\sqrt{v-z}$, so only the third kernel in (11) is needed. Since $\alpha'\le2\alpha$ and $\beta'\le2\beta$, the cost against $h$ is at most $6Q\int h\,d\rho$. Testing all nonnegative continuous functions is equivalent to (3) for these finite Borel measures. This proves (9) and necessity.
