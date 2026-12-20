---
title: "Sharp rational filters for weighted transitions on the line"
date: "20 December 2026"
geometry: margin=0.80in
fontsize: 11pt
---

## 1. Result

The logarithmic location law in [transition.md](../2026-12-19-polarization/transition.md) extends to every fixed step exponent $\beta\ge0$. In fact it holds for $\beta>-1$, including integrable singularities. We give a scalar filter theorem with a two-port rational inner realization. The loss in this paper is an integrated probability error. Its relation to any thermodynamic objective would require separate balance and reward estimates.

Take a piecewise constant binary target $b$ on the real line with finitely many distinct jumps, at least one. Let $\omega$ be a nonnegative integrable weight. At each finite jump $p_i$ assume
$$
 \omega(x)\asymp |x-p_i|^{\nu_i-1},\qquad \nu_i>0
$$
on a fixed punctured neighborhood. Here $\asymp$ means upper and lower bounds by positive constants times the indicated function, almost everywhere. If the two tails of $b$ agree, no tail assumption beyond integrability is needed. If they differ, allow either of the following.

* For $\omega(x)\asymp |x|^{-1-\sigma}$ on both tails with $\sigma>0$, include one extra jump at infinity with $\nu_\infty=\sigma$.
* If $\int_{|x|>R}\omega(x)\,dx=O_N(R^{-N})$ for every fixed $N>0$, omit infinity from the list. This includes a compact observation window and exponentially decaying weights.

Write
$$
 \mathcal A=\sum_i\frac1{\nu_i},\qquad
 L=\log(1/\varepsilon),\qquad
 G(\rho)=\frac{\rho}{\sum_{j\in\mathbb Z} f((j+1/2)/\rho)},\qquad
 f(s)=\log\coth(|s|/2).
$$
Set $G(0)=f(0)=+\infty$. For a rational inner two-port with exchange probability $w$, require
$$
                 \int_{\mathbb R}\omega |w-b|\,dx\le\varepsilon .
$$
Let $d_k$ be the least determinant degree with at most $k$ distinct determinant poles. The convention is analyticity in the upper half-plane, poles below, and multiplicities counted in degree.

**Proposed theorem.** If $k/L\to\lambda\in(0,\infty)$, then
$$
 \boxed{\displaystyle
 \lim_{\varepsilon\downarrow0}\frac{d_k}{L^2}
    =\mathcal A\min_{\int_0^1\rho(t)\,dt=\lambda/\mathcal A}
          \int_0^1 tG(\rho(t))\,dt
    =\frac{\mathcal A}6 C\left(\frac{6\lambda}{\mathcal A}\right).}    \tag{1}
$$
Use positive measurable densities up to null sets and the function $C$ of [transition.md](../2026-12-19-polarization/transition.md). The construction simultaneously attains peak proper delay
$$
       D=O\!\left(\max_{i\ {\rm finite}}\varepsilon^{-1/\nu_i}\right),
                                                                    \tag{2}
$$
which is optimal in order. The same degree law holds for scalar rational $0\le w\le1$ with poles counted in one half-plane.

For one finite jump and an exponentially decaying envelope, $\mathcal A=1/(1+\beta)$. For the single step weighted by $|x|^\beta/(1+x^2)^r$ with $2r>\beta+1$, the extra term is $1/(2r-\beta-1)$. A pure power $|x|^\beta$ on the whole line with $\beta>-1$ would give infinite error for a single step. Every bounded rational probability has the same limit on both tails.

## 2. A single local gate

We first construct a bounded rational probability for the increasing step at zero, at any fixed $\nu>0$. Use a working error $\xi$, $\ell=\log(1/\xi)$, $a=\xi^{1/\nu}$ and $W\ge\ell^2$ with $\log W=o(\ell)$. For $a\le |x|\le W/2$ write $u=\log(|x|/a)$. Our wrong probability will satisfy
$$
 h(x)\le C_\nu e^{-\nu u}(2+u)^{-12}+C_\nu \xi^2 .                 \tag{3}
$$
On every fixed neighborhood this implies $\int |x|^{\nu-1}h(x)\,dx=O_\nu(\xi)$, by splitting at $a$ and using $|x|^\nu=\xi e^{\nu u}$. Constants may also depend on the observation neighborhood. Away from any fixed collar it gives $O(\xi)$ error up to $W/2$.

Choose a finite partition of $0\le t\le1$ with one periodic covering on each interval as in [periodic.md](../2026-12-19-polarization/periodic.md). Thus a period $T$ contains $n$ sites of total mass $M$, giving a periodic measure $\mu$ with $f*\mu\ge1$. We use at most
$$
 \frac{\ell}{\nu}\int_0^1\frac nT\,dt+o(\ell)
 \quad\text{locations},\qquad
 \frac{\ell^2}{\nu}\int_0^1 t\,\frac MT\,dt+o(\ell^2)
 \quad\text{degree}.                                             \tag{4}
$$
The reciprocal widths, counted with multiplicity, sum to $O_\nu(1/a)$. The constants for this sum and (3) are independent of the finite patterns and partition once $\ell$ is sufficiently large for those fixed choices.

### Widths and integer multiplicities

Set
$$
 q=\left\lfloor\frac{\nu+1}{2}\right\rfloor,\qquad
 r=\max(q,1),\qquad \delta_0=2q-\nu\in(-1,1].
$$
We will divide each multiplicity by $r$ before forming a product. Use Section 2 of [periodic.md](../2026-12-19-polarization/periodic.md) on $0\le v\le V=\log(W/a)$ with required potential
$$
 \Psi(v)=\sum_j m_j f(v-v_j)\ge
            \nu v+14\log(2+v)+B,\qquad \gamma_j=a e^{v_j}.
                                                                    \tag{5}
$$
Here $B\ge1$ will be fixed depending only on $\nu$. Scale the partition by $\ell/\nu$, extend its last interval to $V$ and start with the fixed lattice override on $[0,\sqrt{\ell}]$. The changes to that proof are to replace the Lipschitz bound 8 by $\nu+7$ and round upward to multiples of $2r$. For clarity, extend the right side $F$ of (5) constantly to $v<0$. In a block $[b,c]$ with periodic measure $\mu$, multiply each repeated mass at $w$ by
$$
 F(w)+(\nu+7)\sup_s\int |s-y| f(s-y)\,d\mu(y).
$$
The potential then dominates $F$ by the Lipschitz bound. Collapse all exterior points to the nearest endpoint with masses discounted by the exponential of minus their displacement. This preserves domination since $f(t+s)\le e^{-s}f(t)$ for $s,t\ge0$. Round up, and merge coincident sites.

The linear part of $F$ gives the degree integral in (4) by period averaging. The logarithm, rounding and finitely many endpoint masses cost $O(\ell\log\ell)$ for fixed patterns, and the extension of length $\log W=o(\ell)$ costs $o(\ell^2)$. The initial override costs $O_{\nu,B}(\ell)$ degree. Just as in [periodic.md](../2026-12-19-polarization/periodic.md), the multiplicity in each unit interval is bounded by a pattern-dependent constant times $1+B+v$. Discounting by $e^{-v}$ makes every pattern after the initial override negligible for fixed choices. The endpoint site at zero and the initial override give
$$
              1/a\le P:=\sum_j\frac{m_j}{r\gamma_j}
                 \le C_\nu (1+B)/a .                              \tag{6}
$$

### The power in the rational factor

Put
$$
 R(x)=\prod_j\left(\frac{x-i\gamma_j}{x+i\gamma_j}\right)^{m_j/r},
 \qquad A(x)=
 \begin{cases}
    \big((2-R-R^{-1})/(4x^2)\big)^q,&q\ge1,\\
    (2+R+R^{-1})/4,&q=0 .
 \end{cases}
$$
Then $A$ is even real rational with denominator $D_0(x^2)=\prod_j(x^2+\gamma_j^2)^{m_j}$ and numerator $N(x^2)$ of degree at most $\deg D_0$ in $x^2$. All exponents in $R$ are even, so the apparent singularity at zero is removable. For real $x$ the phase derivative of $R$ is at most $2P$. Consequently
$$
          0\le A(x)\le\min(P^{2q},|x|^{-2q})
$$
with upper bound one for $q=0$. For $t>0$ and $v=\log(t/a)$ we have $R(it)=e^{-\Psi(v)/r}$ and
$$
 B_0(t)=1/A(it)=
 \begin{cases}
     t^{2q}/\sinh^{2q}(\Psi(v)/(2q)),&q\ge1,\\
     1/\cosh^2(\Psi(v)/2),&q=0 .
 \end{cases}                                                     \tag{7}
$$
Take continuous values at the widths and at zero. In particular $N(-t^2)$ never vanishes for $0\le t\le W$, since each pole of $A$ at a width has full order. For $t<a$ use $\Psi(v)/r\ge 2Pt$ from the logarithm series to get $B_0(t)\le P^{-2q}$. For $a\le t\le W$, (5) gives
$$
          B_0(t)\le C_\nu e^{-B} a^{2q}
                         e^{\delta_0 v}(2+v)^{-14}.               \tag{8}
$$
The factor $e^{\delta_0 v}$ can grow. We enforce boundedness after integration.

### Integrated compensation

Define
$$
 H_0(x)=\frac{2x}{\pi}\int_0^W
       \frac{1-A(x)B_0(t)}{x^2+t^2}\frac{dt}{\sqrt{1-t^2/W^2}},
 \qquad g(x)=\frac{W}{\sqrt{x^2+W^2}}.
$$
Division of $D_0(y)-N(y)B_0(t)$ by $y+t^2$ is exact, leaving degree at most $\deg D_0-1$ and coefficients continuous in $t$. Thus $H_0$ is odd rational with denominator $D_0(x^2)$, even when $q=0$. For $x>0$ the term with numerator one integrates to $g(x)$.

Write $E=g-H_0\ge0$. The contribution to $E$ from $t<a$ is at most $g(x)$, since $A(x)B_0(t)\le1$ there. For $a\le x\le W/2$ it is also at most
$$
          C e^{-(2q+1)u}\le C_\nu e^{-\nu u}(2+u)^{-12},
$$
using (6), $A(x)\le x^{-2q}$ and $2q+1>\nu$.

We claim that the contribution $E_+$ from $a\le t\le W$ satisfies
$$
 E_+(x)\le C_\nu e^{-B}(1+B)^{2q}
 \begin{cases}
  1,&0<x<a,\\
  e^{-\nu u}(2+u)^{-12},&a\le x\le W/2,\\
  g(x),&x>W/2 .
 \end{cases}                                                     \tag{9}
$$
To check the middle range, use $x\,dt/(x^2+t^2)\le e^{-|u-v|}dv$ below $W/2$. After extracting $e^{-\nu u}$ from (8) times $x^{-2q}$ the remaining integral is bounded by
$$
 \int_0^V e^{-|u-v|+\delta_0(v-u)}(2+v)^{-14}dv
                  \le C_\nu(2+u)^{-13}.
$$
For $v\le u/2$ this uses $1+\delta_0>0$, and above $u/2$ the exponential is at most one. On $[W/2,W]$ the kernel with its square-root weight integrates to $O(x/W)$, so the remaining factor is at most $C_\nu e^{-(1-\delta_0)(V-u)}(2+V)^{-14}$. For $x<a$, (6) replaces $x^{-2q}$ by $C_\nu(1+B)^{2q}a^{-2q}$. The kernel below $W/2$ is at most $(x/a)e^{-v}dv$ up to a constant, and the same endpoint bound applies, proving the first case. For $x>W/2$ use $A(x)\le (2/W)^{2q}$ and $e^{\delta_0 v}\le e^{2q V}$ in (8), then integrate the full kernel. This proves (9), including the borderline $\delta_0=1$.

Choose $B$ large enough for $E_+\le g$ everywhere, using $g\ge2/\sqrt5$ on $[0,W/2]$. Then $0\le E\le2g$ and hence $|H_0|\le g$ on the real line. Also $E\le C_\nu e^{-\nu u}(2+u)^{-12}$ in the middle range.

As in [periodic.md](../2026-12-19-polarization/periodic.md), take $N_0=\lceil4\ell\rceil$ and put
$$
 H=H_0\sum_{j=0}^{N_0}\frac{\binom{2j}{j}}{4^j}
                 \left(\frac{x^2}{x^2+W^2}\right)^j,\qquad
 w=(1+H)/2 .
$$
The partial sum never exceeds $1/g$ and differs from it by $O(5^{-N_0})$ for $|x|\le W/2$. Thus $0\le w\le1$ globally and (3) holds by oddness. The extra degree $N_0$ at width $W$ respects (4) and (6) up to constants. Complementing $w$ reverses the step.

## 3. Combining the cuts and accounting for infinity

View the real line with one point at infinity as a circle, in angle $\theta=2\arctan x$. At each finite jump take a gate from Section 2 in $x-p_i$, with orientation chosen to match $b$. For an algebraic tail jump use an additional gate in $y=-1/x$. Under this increasing chart through infinity the tail measure has density comparable to $|y|^{\sigma-1}$ on the two sides. Every lower pole of the infinity gate at $-i\gamma$ becomes $-i/\gamma$ with unchanged multiplicity. The apparent point $x=0$ is removable because the original gate is bounded at infinity. Use $W=\ell^2$ throughout in this case.

For rapidly decreasing tails with different target values choose $W\ge\ell^2$ with $\log W=o(\ell)$ such that $\int_{|x|>W/3}\omega\le\xi$. Indeed for each positive integer $j$, $W=\exp(\ell/j)$ has this property eventually by the tail estimate with $N=2j$. Increasing $j$ sufficiently slowly gives both requirements. The gate for the leftmost finite jump then has the right orientation for the two tails as well, because the number of finite jumps is odd. Reuse this same gate near infinity. Its error there is $O(\xi)$ up to $|x|=W/3$, and beyond that the weight alone suffices. When the tails agree use a constant near infinity.

Here is a positive rational partition that avoids any additional leading degree. Split the circle into small closed arcs about the jumps, also one about infinity, and the finitely many complementary arcs, ignoring shared endpoints. Attach the indicated gate to each jump arc and the appropriate constant to each other arc. Choose the arcs so that every attached function $w_j$ has integrated error $O(\xi)$ on a fixed angular enlargement by $\eta>0$ of its own arc $I_j$. This is possible by (3) and the preceding tail treatment, with the enlargements small enough that no additional jump enters. Repeated use of a gate requires just one copy of its denominator.

Use the positive kernel
$$
 K_n(\theta)=c_n\cos^{2n}(\theta/2),\qquad
 \int_{-\pi}^{\pi}K_n\,d\theta=1 .
$$
Then $c_n=O(\sqrt n)$ by integration on $[-1/\sqrt n,1/\sqrt n]$. The functions $\pi_j=K_n*\mathbf1_{I_j}$ with periodic convolution are nonnegative, sum to one and have trigonometric degree at most $n$. For $n=\lceil C_\eta\ell\rceil$ with sufficiently large fixed $C_\eta$ each is $O(\xi)$ outside the corresponding enlargement by the exponential bound on $\cos^{2n}(\eta/2)$. Thus
$$
              w(x)=\sum_j\pi_j(2\arctan x)w_j(x)
$$
belongs to $[0,1]$ and costs $O(\xi)$ in weighted error by integrability. The $\pi_j$ share denominator $(1+x^2)^n$, adding at most one location and $O(\ell)$ degree in the common lower denominator.

Take $\Delta$ to be the product of these lower denominators, using each gate once, and clearing the coordinate substitutions first. The real polynomials $w|\Delta|^2$ and $(1-w)|\Delta|^2$ have degree at most $2\deg\Delta$ and are nonnegative on the line. Factor them respectively as $|V|^2$ and $|U|^2$ by splitting conjugate roots and halving real multiplicities. With coefficient conjugation denoted by $\#$, the rational matrix
$$
             \frac1{\Delta}
             \begin{pmatrix}U&V\\-V^\#&U^\#\end{pmatrix}
$$
is unitary on the line, analytic and contractive above it by the maximum principle. Its determinant is $\Delta^\#/\Delta$. This proves the claimed realization without extra poles. The same factorization with the actual pole list works for any scalar candidate.

The delay matrix $-iS^*S'$ is positive semidefinite by contractivity and boundary unitarity. Its trace is bounded by twice the sum of reciprocal widths with multiplicity. By (6) this gives (2) for the finite gates, and the partition adds $O(\ell)$. The inverted gate costs at most $O(\ell^2 W)=O(\ell^4)$ in this sum since its original widths are at most $W=\ell^2$. This is negligible compared with any finite gate's scale $1/a$.

Conversely $|w'|\le 2D$ follows from $\|S'\|\le D$ on the line. At a finite jump $w(p_i)$ errs by at least $1/2$ from one of the two limiting values. On that side the error is at least $1/4$ through distance $1/(8D)$ or the end of the local neighborhood, whichever comes first. The neighborhood lower weight gives $D\gtrsim\varepsilon^{-1/\nu_i}$ for sufficiently small $\varepsilon$, proving optimality in order.

## 4. Sharp coefficient

For the upper bound use the same density profile $\rho(t)$ at every listed cut. First choose positive step functions with $\mathcal A\int_0^1\rho<\lambda$. At each step a lattice of spacing $1/\rho$, with equal mass $1/S(1/\rho)$ per site in the notation of [lattice.md](../2026-12-19-polarization/lattice.md), gives $n/T=\rho$ and $M/T=G(\rho)$. Equations (4) and the partition construction bound count and degree by
$$
       \mathcal A\ell\int_0^1\rho\,dt+o(\ell),
   \qquad \mathcal A\ell^2\int_0^1tG(\rho)\,dt+o(\ell^2).
$$
Choose $\xi$ a sufficiently small fixed multiple of $\varepsilon$, so $\ell=L+O(1)$. The uniform constants established above permit the approximation of the optimal profile by positive step functions with strict slack and a diagonal choice as in [transition.md](../2026-12-19-polarization/transition.md), Section 3. Indeed the optimal profile for mean $\lambda/\mathcal A$ increases continuously from zero, and sampling each interval at its right endpoint gives dominated convergence of the cost. Reduce the profile slightly on the second half to obtain slack. This yields (1) from above with (2).

For the lower bound let the actual degree be $O(L^2)$ by passing to subsequences. The determinant poles reflected above the line with their multiplicities give a common upper list for the analytic extension of $w$ by the cofactor identity, as in the [semicircle theorem](../2026-12-19-repeated-poles/semicircle.md). In the infinity chart replace each upper pole $\zeta$ by $-1/\zeta$. Assign disjoint small neighborhoods of the finite jumps and a neighborhood $|\zeta|>R_0$ of infinity if needed. A pole outside a given neighborhood has distance bounded below from that cut in its own chart.

For the extension of the semicircle estimate to $0<\nu<1$, write $\beta=\nu-1$, $A=\sqrt L$, and use
$$
        2A\le s\le L/\nu-c_\nu A,\qquad c_\nu\nu>|\beta|+2 .
$$
On the band $e^{-A}<|u|<e^A$ in the rescaling $x-p_i=e^{-s}u$ (or the corresponding infinity chart), the ordinary error integral is at most $C\exp(-L+\nu s+|\beta|A)$. Thus the exceptional length is $O(e^{-A})$ with threshold $\tau=\exp(-L+\nu s+(|\beta|+1)A)$. This tends uniformly to zero. The bad endpoint radii still have total log length $O(e^{-c_\nu\nu A})$ by the weighted integral. All derivative and pole-clearance estimates of that proof are unchanged. This justifies the same conclusion for every fixed $\nu>0$.

Specifically put $u=L/\nu_i-s$ and $u_j=L/\nu_i+\log|\zeta_j-p_i|$ in the local chart, taking $p_\infty=0$ there. For a log interval of length $L/\nu_i-o(L)$ between these margins, apart from an exceptional set of length $o(1)$, the assigned poles satisfy
$$
           \sum_j(m_j+1) f(u-u_j)\ge \nu_i u-o(L).              \tag{10}
$$
Apply the gap contraction and padded block periodization of [transition.md](../2026-12-19-polarization/transition.md), Section 2. In brief, contract the omitted gaps to zero length, moving the centers by the same nonexpanding map. Split into whole blocks of length $\sqrt L$ and include sites from another $5\log L$ on each side. Omitted sites cost $o(1)$ in potential by exponential decay. Averaging grid origins makes the total excess count $o(L)$ and excess weight $o(L^2)$. Periodization only increases each block potential.

Let $t=\nu_i u/L$ and for any price $\eta>0$ set
$$
            J_\eta(t)=\inf_{\rho>0}\big(tG(\rho)+\eta\rho\big).
$$
On a block with $n_b$ sites, total weight $M_b$, length $H=\sqrt L$, use (10) and the lattice bound. They give
$$
              M_b/(HL)+\eta n_b/H\ge J_\eta(t_b),
$$
with $t_b$ its left $t$ coordinate reduced by a uniform $o(1)$ and floored at zero. Multiplying by $H/L$ and summing gives
$$
      \liminf d/L^2+\eta\lambda\ge
                          \mathcal A\int_0^1 J_\eta(t)\,dt .
$$
Here each axis contributes $1/\nu_i$ times the same integral and $\sum(m_j+1)\le d+k$. Choose the unique price imposing mean $\lambda/\mathcal A$ as in [transition.md](../2026-12-19-polarization/transition.md), Section 1. This proves (1).

In particular, at leading optimality the fraction of locations and of degree spent at each listed cut is $1/(\nu_i\mathcal A)$. Indeed the limiting density and mass profiles there are $\rho(t)dt/\nu_i$ and $tG(\rho(t))dt/\nu_i$ in units of $L$ and $L^2$ respectively. The block deficit argument of Section 4 there applies verbatim with $t=\nu_i u/L$, including the infinity chart.

## 5. Diagnostics

Run [weighted_check.py](weighted_check.py) under Python 3 with SymPy, NumPy and SciPy. The [saved output](weighted_check.txt) starts with exact rational polynomial checks of the division used in $H_0$ and of the numerator at zero for $q=0,1,2,3$. It then tests eight exponents using $\ell=180$ and $W=\ell^2$. Each finite test pattern uses a grid on $[0,V]$ of spacing $h\le2$. On grid interval $i$ it suffices to use the eight consecutive sites $i-3,\ldots,i+4$. Their unweighted potential is minimized at the midpoint by convexity and symmetry. At each site the code uses enough mass for the largest end demand among intervals using that site, then moves exterior sites to the nearest endpoint. These are tests of the gate formulas, with no claim of optimal finite counts.

The program evaluates $E/g$ by positive quadrature in the log coordinate and in the endpoint angle at two quadrature orders. It tests boundedness and reports the maximum sampled error multiplied by $e^{\nu u}(2+u)^{12}$ in the middle range. This quantity need not be small uniformly in $\nu$, particularly just below an odd integer where $2q+1-\nu$ is small. The $\nu=1$ example illustrates why the integrated compensation is useful. The sampled $\log(A(0)B_0(t))$ reaches about $98$ while the sampled $E/g$ stays below one. The numerical checks after the polynomial tests are floating-point diagnostics. The proof uses no numerical thresholds.

This is an AI-assisted mathematical derivation for independent review.
