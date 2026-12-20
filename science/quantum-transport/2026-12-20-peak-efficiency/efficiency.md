# A sharp efficiency theorem at maximum power for arbitrary fixed spectra

## 1. Statement

Consider two-terminal elastic transport at fixed temperatures $T_H>T_C>0$. Maximize power in the two lead chemical potentials independently, keeping the nonnegative transmission spectrum fixed. We allow arbitrary measurable transmissions and positive measures with the required integrability. For example in hot-temperature units $\int(1+|E|)e^{-|E|}\,d\sigma(E)<\infty$ suffices. Assume transport heat and particle currents are those of the same elastic carriers.

**Theorem.** At **every positive-power stationary point** the efficiency $\eta$ satisfies
$$
              \eta\le\eta_*(r)=\frac{(1-r)w_0}{x_*},
                     \qquad r=T_C/T_H .
$$
Here $\eta_*$ is precisely the efficiency at maximum power of one sharp energy level, with the [single-line data](../2026-12-20-optimal-bias/voltage.md) given again below. Equality requires a single line and is attained there. The same bound is sharp as a supremum at unique global maximum power among single-channel filters, even for just two full intervals.

In particular the sharp voltage and efficiency comparisons differ. At high enough cold-to-hot temperature ratio a fixed spectrum can have higher maximizing voltage than the ideal line. No spectrum can have higher efficiency at such a maximum. The proof is analytic and uses no voltage ceiling for general spectra. We take the maximum over the two controls for each device. Changing the transmission with bias or fixing one of the controls changes the stationarity conditions used here.

## 2. Stationarity and a signed energy variable

Take $T_H$ as energy unit, and reflect energies and potentials if needed to make the cold potential larger. Put
$$
  s=1-r,\quad t=s/r,\quad w=(\mu_C-\mu_H)/s>0,\quad
  x=E-\mu_H,\qquad y=(x-sw)/r.
$$
Use $F(x)=(1+e^x)^{-1}$, $g=F(1-F)$ and $\phi=F(x)-F(y)$. In common units the particle current, power and hot heat are
$$
          I=\int\phi\,d\sigma,\qquad P=sw I>0,\qquad
                         Q=\int x\phi\,d\sigma .
$$
The two stationary equations are
$$
             \int sw g(x)\,d\sigma=I,\qquad
             \int (sw/r) g(y)\,d\sigma=I .                       \tag{1}
$$
These follow by differentiation of $P$ in the two chemical potentials.

Define $u=x/w-1$ so $x=w(1+u)$ and $y=w(1+u/r)$. The sign of $\phi$ is that of $u$. We seek a lower bound on the signed moment
$$
          \frac{Q}{wI}=1+\frac{\int u\phi\,d\sigma}{I}.
$$
For a single line the unique positive stationary point has $x=x_*,y=y_*$ and $w=w_0$. In terms of $a=\tanh(x_*/2)$ and $b=\tanh(y_*/2)$ these data satisfy
$$
       b^2=1-r(1-a^2),\qquad w_0=\frac{2}{a+b}=\frac{x_*-r y_*}{s},
                        \qquad \tfrac12<a<b<1.
$$
Existence, uniqueness and nondegeneracy follow in [Section 2 of the voltage theorem](../2026-12-20-optimal-bias/voltage.md). Set
$$
                       u_* = x_*/w_0-1>0.
$$
Our claim is $\int (u-u_*)\phi\,d\sigma\ge0$.

## 3. Two tangent inequalities

Where $u\ne0$ define the ratios of the two stationary kernels to the current kernel,
$$
           H_w(u)=\frac{sw g(x)}{\phi},\qquad
           C_w(u)=\frac{sw g(y)}{r\phi}.
$$
Both equal one at $w=w_0,u=u_*$. For $u>0$, put $z=y-x=twu$. Elementary identities give
$$
 \begin{aligned}
       H_w(u)&=\frac{sw}2\left[\coth(z/2)+\tanh(x/2)\right],\\
       C_w(u)&=\frac{sw}{2r}\left[\coth(z/2)-\tanh(y/2)\right].
 \end{aligned}                                                     \tag{2}
$$
At fixed $u>0$, $H_w$ strictly increases with $w$, since $v\coth v$ increases for $v>0$. In contrast $C_w$ strictly decreases. Indeed set $\alpha=tu/2$, $\beta=(1+u/r)/2>\alpha$. Up to a positive constant the cold ratio is
$$
                \frac{w\cosh((\beta-\alpha)w)}
                     {\sinh(\alpha w)\cosh(\beta w)}.
$$
Its logarithmic derivative is strictly negative since $\alpha\coth(\alpha w)>1/w$ and $\beta\tanh(\beta w)>(\beta-\alpha)\tanh((\beta-\alpha)w)$.

The cold ratio is strictly decreasing and strictly convex in $u>0$ by (2). For the hot ratio we need only a single supporting tangent.

**Lemma.** For every $0<w\le w_0$, $H_w'(u_*)<0$ and
$$
       H_w(u)\ge H_w(u_*)+H_w'(u_*)(u-u_*)\qquad(u>0),             \tag{3}
$$
strictly unless $u=u_*$.

**Proof.** Write $A(x)=\tanh(x/2)$ and $K=t/(4\sinh^2(z/2))$. Differentiating in $u$,
$$
       H_w'=sw^2[g(x)-K],\qquad
       H_w''=sw^3[t\coth(z/2)K-A(x)g(x)] .
$$
First suppose $0<t\le1$. Then $z=t(x-w)$ and
$$
    \frac{g(x)}K=\frac{\sinh^2(z/2)}{t\cosh^2(x/2)}
           <t
$$
by $\sinh(tv)\le t\sinh(v)$ for positive $v$. Thus $H_w'<0$, $H_w''>0$ everywhere on the positive half-line.

Now suppose $t>1$. The ratio $g(x)/K$ strictly increases in $u$ since its logarithmic derivative is $w[t\coth(z/2)-A(x)]>0$. At $u_*$ we have $z\le y_*-x_*$, and
$$
  \sinh^2((y_*-x_*)/2)
     =\frac{(b-a)^2}{(1-a^2)(1-b^2)}
     =\frac{s^2}{r(a+b)^2}< t .
$$
Here we used $b^2-a^2=s(1-a^2)$ and $a+b>1$. Hence $g(x)/K<1$ at $u_*$. From zero until the ratio reaches one, $H_w'<0$ and $H_w''>0$. Thereafter $H_w'\ge0$, so it stays strictly above the negative slope at $u_*$. This proves (3). $\square$


## 4. A supporting inequality that survives reverse current

For each $w>0$ there are $\theta\in[0,1]$ and $\kappa>0$ such that
$$
          \theta H_w(u)+(1-\theta)C_w(u)
                         \ \ge\ 1-\kappa(u-u_*)\qquad(u>0).        \tag{4}
$$
For $w\le w_0$, choose the convex combination to equal one at $u_*$. This is possible by the opposite monotonicities in $w$. Its slope there is strictly negative, so (4) follows by the lemma and cold convexity, taking the negative of this slope for $\kappa$. For $w>w_0$, take $\theta=1$ and the tangent for $H_{w_0}$ in (3), using $H_w>H_{w_0}$. In either case equality requires $u=u_*$.

Multiplication by $\phi$ yields the pointwise inequality
$$
     \theta sw g(x)+(1-\theta)(sw/r)g(y)
                      \ \ge\ [1-\kappa(u-u_*)]\phi.               \tag{5}
$$
For $u\le0$ this still holds, strictly, since the left side is positive and the right side nonpositive. This includes all lines carrying current in the opposite direction and any line exactly at the crossing.

Integrating (5) and applying (1) proves $\int (u-u_*)\phi\,d\sigma\ge0$, giving
$$
              Q\ge w I(1+u_*),\qquad
              \eta=\frac{P}{Q}\le\frac{s}{1+u_*}.
$$
Equality forces the spectrum to be supported entirely at $u=u_*$. Then (1) and strict monotonicity of $H_w(u_*)$ force $w=w_0$. This proves the theorem for all stationary points.


## 5. Sharpness with a unique global maximizer

At fixed $r$ put a unit line at zero and add a small mass $\epsilon>0$ at a fixed sufficiently high energy $D>0$. This selects a unique global maximum by the argument in [Section 4 of the voltage proof](../2026-12-20-optimal-bias/voltage.md), which for this selection needs only the opposite signs of the added line's power at the original two maxima. Indeed the added line contributes positively at positive voltage and negatively at negative voltage. Local nondegeneracy and uniform decay of the positive part of power outside compact sets give the conclusion for small enough $\epsilon$. As $\epsilon\to0$ the selected controls and the efficiency converge to the positive single-line values.

For each such $\epsilon$, replace the lines by two full intervals of lengths $h,\epsilon h$ about the same energies. After division by $h$, powers converge in $C^2$ and hot heats converge uniformly on compact control sets as $h\to0$. The positive-power tail estimate remains uniform. Thus the unique global maximum persists and its efficiency tends to that of the two lines. This establishes the stated sharpness. The limiting devices can have vanishing power.

The single-level benchmark is the familiar optimized energy-filter result, for example M. Esposito, K. Lindenberg and C. Van den Broeck, [“Thermoelectric efficiency at maximum power in a quantum dot,” *EPL* **85**, 60010 (2009)](https://doi.org/10.1209/0295-5075/85/60010). That reference concerns the quantum-dot model. The proof above compares general fixed elastic spectra with the single-level benchmark.
