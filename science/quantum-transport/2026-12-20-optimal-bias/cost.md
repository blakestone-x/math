# The power cost of a high optimal voltage

## 1. The frontier for a single channel

Use a fixed measurable two-terminal transmission $0\le f(E)\le1$ with no probes, and choose both potentials to **maximize power globally**. At what power can this maximum occur if its voltage must meet or exceed the voltage at maximum power of the ideal single line?

Use the notation of the [onset theorem](onset.md), including hot-temperature units for energy and a unit Landauer prefactor. The cold-to-hot temperature ratio $r$ approaches $r_c=0.860005510\ldots$ from above. Put
$$
 S=\sqrt{\epsilon\tau},\qquad
 g_c=g(x_c),\quad V_c=(1-r_c)w_c,\quad
 K=\frac1{g_c(2-d_c b_c)},\qquad
 \chi=\frac{D_{w_c}''(x_c)}{24(1-r_c)}>0 .
$$
The two derivatives in $D''$ are in the hot-offset variable at the threshold. For orientation $K\approx10.32$, $\chi\approx0.000599$. The scale $S$ is asymptotic to a positive constant times $(r-r_c)^{1/[2(1-r_c)]}$, with exponent approximately $3.572$. The largest available normalized voltage excess is asymptotic to $KS^2$.

**Theorem.** For fixed $0\le e<1$ let $P_e(r)$ be the supremum of positive power at global maximum-power settings of devices satisfying
$$
                 w=\frac{|\mu_C-\mu_H|}{T_H-T_C}
                     \ \ge\ w_0(r)+eKS^2
$$
at that maximum. The comparison to other potential pairs on each device includes **all** voltages, without this restriction. Then
$$
           \boxed{\displaystyle
                 P_e(r)\sim V_c^2 g_c S\sqrt{\frac{1-e}{\chi}} .}       \tag{1}
$$
Two disjoint full-transmission intervals suffice for the same leading coefficient. For $e=0$, the leading constant multiplying $S$ is about $.09464$. Thus even requiring the single-line voltage itself forces the optimal power to vanish in this limit.

At the frontier, the main spectral feature must be a full interval to leading order. A second concentration of equal leading mass must occur at a distance $L-x_*$, which grows logarithmically as the threshold is approached. The sense of these concentration statements is specified in Section 4.


## 2. Keeping the loss from the primary interval

Take any sequence of such global maxima, reflecting so the voltage is positive. Write
$$
    V=(1-r)w,\quad x=E-h,\quad y=x+\frac{1-r}{r}(x-w),
    \qquad G_H=\int g(x)f(h+x)\,dx .
$$
Use the two measures
$$
          d\nu(x)=\frac{f(h+x)}{G_H}\,dx,\qquad d\mu=g(x)\,d\nu .
$$
Stationarity gives $P=V^2G_H$. The proof in Section 5 of the onset theorem applies also when $w=w_0$. Specifically $\mu\to\delta_{x_c}$ on the compactified line, and
$$
     \int D_{w_0}(x)\,d\nu=-(w-w_0)\,[C_*+o(1)],
               \qquad C_*=(1-r_c)(2-d_c b_c).
$$
For $w=w_0$ this is the exact stationary identity. Set $B_0=(1-r_c)/\Phi(0)$ and use the translated current profile $\Phi_r$ there. Translation at fixed voltage gives $\int\Phi_r(x-L)\,d\nu\le V$. Consequently for sufficiently small fixed $\eta>0$,
$$
 \begin{aligned}
 \Psi_\eta(x)&=\frac{D_{w_0}(x)}{S^2}+(1+\eta) B_0\Phi_r(x-L),\\
 \int\Psi_\eta\,d\nu&\le
       (1+\eta)B_0 V-\frac{w-w_0}{S^2}\,[C_*+o(1)].
 \end{aligned} \tag{2}
$$
The pointwise inequality (6) there gives $\Psi_\eta\ge-O(\tau)g(x)$. We will retain its main positive term near $x_*$.

Fix a sufficiently small $a>0$ and put $I_a=[x_*-a,x_*+a]$. The translated term contributes $O(\tau)$ to the integral over $I_a$. On this interval
$$
  D_{w_0}(x)\ge
    [D_{w_c}''(x_c)/2-O(a)-o(1)] (x-x_*)^2 ,
$$
by Taylor expansion at the persistent double zero. The mass $m_a=\int_{I_a} f(h+x)\,dx$ satisfies $m_a/G_H\to1/g_c$ by concentration of $\mu$. Since $f$ is bounded by one, the sharp elementary moment inequality is
$$
          \int_{I_a}(x-x_*)^2 f(h+x)\,dx\ge m_a^3/12 .
$$
Indeed compare with the full centered interval of length $m_a$ by integrating the density difference against $(x-x_*)^2-m_a^2/4$.


These bounds and (2) give $G_H=O(S)$. Use $B_0 V_c=C_* K=(1-r_c)/g_c$. On any subsequence with
$$
        \frac{P}{V_c^2 g_c S}\longrightarrow s,\qquad
        \frac{w-w_0}{K S^2}\longrightarrow \omega ,
$$
we have $G_H\sim s g_c S$ if $s>0$ and $G_H=o(S)$ otherwise. The integrated bound is
$$
  \frac{1-r_c}{g_c}(1+\eta-\omega)
         \ \ge\ [D_{w_c}''(x_c)/2-O(a)]\,\frac{s^2}{12g_c}.
$$
Letting $a,\eta$ decrease to zero proves the tradeoff
$$
                         \omega+\chi s^2\le 1.                           \tag{3}
$$
Thus $\omega\ge e$ gives the upper bound in (1).

## 3. Two filters attain the frontier

Fix $s>0$ and $0<\alpha<1$. Use unit transmission on intervals with centers $0,L-x_*$ and widths $\ell=sS,\alpha\ell$. Divide all powers temporarily by $\ell$. As in Section 6 of the onset theorem, the global maximum is unique near the positive-voltage optimum of the first line. Here the first interval averaged per unit width converges with two derivatives to its center line on bounded sets, and the far interval contributes $O(\tau)$ in those norms. Competing settings escaping every compact set can contribute at most $\alpha$ times the best line power plus $o(1)$. The first interval alone has equal reflected maxima by exact symmetry. In their neighborhoods the second interval contributes strictly positive power at the positive-voltage setting and strictly negative power at the reflected setting. This selects the positive polarity even when the contribution is small.

The displacement in the two potentials from the single-line optimum is $O(\tau+\ell^2)=O(\tau)$, since the centered interval average has error $O(\ell^2)$ in the gradient. At the maximum integrate the stationary identity
$$
              D_w(x)+(1-r)(w-w_0)g(x)
$$
against the spectrum divided by $\ell$, obtaining zero. On the first interval the mean of $D_w$ is now
$$
 (1-r)g(x_*)(1-db)(w-w_0)
              +D_{w_c}''(x_c)\ell^2/24+o(S^2),
$$
where $d=2a/(1+ab)$ in this formula denotes the single-line coefficient of the threshold theorem. The displacement squared is $O(\tau^2)=o(S^2)$. The mean on the second interval is $-S^2(1-r_c)+o(S^2)$ by (5) of the onset theorem and the $O(\tau)$ derivative bounds near its center. Averaging about the interval center costs $O(\tau\ell^2)$ there by the exponential tails.


Restoring the true powers gives
$$
       \frac{w-w_0}{K S^2}\to \alpha-\chi s^2,\qquad
       \frac{P}{V_c^2g_c S}\to s .
$$
For each $s<\sqrt{(1-e)/\chi}$ we can take $\alpha<1$ with $\alpha-\chi s^2>e$. This proves (1).

## 4. Shapes forced by equality

For a sequence attaining (1) write $s=\sqrt{(1-e)/\chi}$, $\ell=s S$. The normalized voltage excess tends to $e$ by (3).

**Primary interval.** For any sufficiently small fixed $a>0$ one has
$$
       \mathbf1_{\{|\ell u|\le a\}} f(h+x_*+\ell u)
         \longrightarrow\mathbf1_{\{|u|<1/2\}}\quad\text{in }L^1(du).
$$
Indeed the left side has limiting mass one. Its second moment is bounded by (2) and the lower curvature estimate, giving tightness. Any weak limit has density at most one. On each fixed bounded $u$-range, using the exact limiting curvature in (2) bounds the second moment there by $1/12$ after $\eta\downarrow0$, since (3) is an equality. Taking increasing ranges gives the same bound on the full moment. The unique probability density bounded by one with moment at most $1/12$ is the full centered interval. Convergence of mass inside and outside this interval gives the asserted $L^1$ convergence.

**Remote concentration.** With $z=x-L$ one also has weak convergence of finite measures on the line,
$$
       e^{-|z|}\frac{f(h+L+z)}{\ell}\,dz\ \longrightarrow\delta_0 .
$$
In particular for each fixed $b>0$ the transmitted area within $b$ of the second center is asymptotic to $\ell$. This statement does not determine its internal shape at scale $\ell$.


To prove this, the retained lower bound on the primary contribution in (2) and equality in (3) imply
$$
                 \int \Phi_r(x-L)\,d\nu\longrightarrow V_c .
$$
Indeed the upper bound $V$ in (2) came from replacing this integral by $V$. A fixed shortfall would contradict equality by taking $\eta,a$ sufficiently small.

We spell out the remaining tightness argument. Fix $b>0$ and choose $A$ large. For $x\le A$ we have $e^{-|z|}=O(\tau g(x))$. For $x>A$ and $|z|\ge b$ there is $c_b>0$ independent of sufficiently small fixed $\eta$ such that eventually
$$
                         \Psi_\eta(x)\ge c_b e^{-|z|}.
$$
For $z\ge-R$ this is the strict comparison (2) in Section 3 of the onset proof away from zero, after multiplication by $e^z$ and compactification at $+\infty$. For $z<-R$ and $x>A$ its Section 5 gives the lower bound $[-1+(r/2)e^{-tz}]e^{-z}/4$ on $D_{w_0}/S^2$ for large $R$, dominating the bounded translated term.

By (2) the limiting upper bound on $\int_{x>A}\Psi_\eta\,d\nu$ is at most $\eta B_0V_c$, since the lower bound on the primary contribution reaches $B_0V_c(1-e)$ as $a\downarrow0$, and elsewhere $\Psi_\eta\ge-O(\tau)g$. Letting $\eta\downarrow0$ shows that the mass of $e^{-|z|}d\nu$ outside $|z|<b$ tends to zero. Since $\Phi_r(z)e^{|z|}$ stays bounded everywhere and is bounded away from zero near $z=0$, the translated current limit fixes the concentrated mass to be $V_c/\Phi(0)=1/g_c$. Finally $G_H/\ell\to g_c$, giving the claim.
