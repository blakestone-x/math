# A third band is necessary at the next order in voltage

## 1. The first correction from a third transmission band

Consider the direct two-terminal problem of the [temperature threshold](../2026-12-20-optimal-bias/voltage.md), with temperature ratio $r=T_C/T_H$ and normalized voltage $w=|\mu_C-\mu_H|/(T_H-T_C)$ at a **global** maximum of positive power over both potentials. Use the notation of the [first onset law](../2026-12-20-optimal-bias/onset.md). In particular $r\downarrow r_c$ from above,
$$
  t=(1-r)/r,\qquad \epsilon=1-c(r),\qquad
  L=\frac1t\log\frac{(1-d)e^{tw_0}}{r\epsilon},\qquad \tau=e^{-L}.
$$
The single-line optimum has offsets $x_*,y_*$ with $y_*=x_*+t(x_*-w_0)$. Use subscripts $c$ for evaluation at $r_c$, including $x_c,y_c,w_c$. Put
$$
   A=e^{-x_c},\quad B=e^{-y_c},\quad m=\frac{w_c}{(1+A)^2},
   \qquad \Phi(z)=F(x_c+z)-F(y_c+z/r_c).
$$
Here $F(s)=1/(1+e^s)$, $g=F(1-F)$ and $b_c=\tanh(y_c/2)$.

Let $W_2$ be the supremum of $w$ for spectra supported on at most two point masses of arbitrary positive weights. Alternatively allow up to two disjoint intervals of unit transmission and zero elsewhere. Let $W_3$ be the corresponding supremum with up to three components in the same class. Let $W_{\rm global}$ allow all the spectra in the first onset law.

**Theorem.** For all $r>r_c$ sufficiently close to $r_c$, $W_2$ is identical in the two classes. Two equal masses realize it, spaced by $L-x_*+o(1)$ in units of hot temperature. Moreover in either class
$$
 \boxed{\quad
 W_3-W_2\ \sim\ W_{\rm global}-W_2
       \ \sim\ \frac{A^{-2}+m}{\Phi(0)\,g(x_c)(2-d_c b_c)}
                                 \,\epsilon\tau^2 .
 \quad}                                                         \tag{1}
$$
In particular the third band gives a strict increase. The excess over the two-band optimum is of order $(r-r_c)^{(1+r_c)/(1-r_c)}$, substantially smaller than the first increase above $w_0$. Formula (1) determines the first benefit of admitting more than two bands. It does not assert that three give the exact unrestricted optimum.

## 2. The best pair of equal lines

Orient the spectrum by reflection so the voltage is positive, and use hot temperature units. In the hot offset $x$ put
$$
 \begin{aligned}
      V_w&=(1-r)w,\qquad y=x+t(x-w),\qquad f_w(x)=F(x)-F(y),\\
      B_w(x)&=g(y)-rg(x),\\
      A_w(x)&=c g(x)-d g(y)-f_w(x)+(1-r)(w-w_0)g(x).
 \end{aligned}
$$
The stationary equations are exactly the two zero integrals of $A_w,B_w$ against the transmission measure.

Use two equal masses with offsets $x$ and $X=L+z$, where $z$ is in a fixed neighborhood of zero. The stationary equations solve for $x,w$ close to $x_*,w_0$ as functions of $z$. Indeed at the first-line optimum
$$
 \begin{aligned}
 A_{w_0}(x_*)&=\partial_x A_{w_0}(x_*)=B_{w_0}(x_*)=0,\\
 \partial_w A_{w_0}(x_*)&=(1-r)g(x_*)(2-db),\\
 \partial_x B_{w_0}(x_*)&=g(x_*)(ra-b)\ne0 ,
 \end{aligned}                                                     \tag{2}
$$
where $a=\tanh(x_*/2)$ and $b=\tanh(y_*/2)$. All displayed $w$ derivatives hold $r$ fixed. The second line contributes $O(\tau)$ with every fixed number of derivatives in $z,w$ on this neighborhood. The implicit function theorem gives $x=x_*+O(\tau)$ and $w=w_0+O(\tau)$ with the estimates also in $C^2$ as functions of $z$. For example the parameters $e^{-L}$ and $e^{-L/r}$ can first be taken as independent small variables in the occupation formulas.

The tail formula in Section 4 of the first onset law and (2) give
$$
 \frac{w(z)-w_0}{\epsilon\tau}\ \longrightarrow\
 \frac{e^{-z}-r_c e^{-z/r_c}}
      {(1-r_c)g(x_c)(2-d_c b_c)}
                                                               \tag{3}
$$
in $C^2$ on the neighborhood. To see the derivative control, the Taylor remainders from the first line and from replacing $w$ by $w_0$ at the second are $O(\tau^2)$ there. In the tail formula the terms at $w_0$ are smooth rational functions of $\tau e^{-z}$ and $e^{-L/r}e^{-z/r}$, with denominators bounded away from zero. Expansion to first order leaves an $O(\tau^2)$ remainder with two derivatives. Here $\tau=o(\epsilon)$.

The limiting function has a strict nondegenerate maximum at zero. Choose the resulting critical point approaching zero and denote its solution by $\hat x,\hat X,\hat w$. Set $D=\hat X-\hat x$. The two equal masses at $0,D$ have a global maximum at $h=-\hat x$ and voltage $V_{\hat w}$. The following elementary localization also applies later with three lines.

For finitely many lines of masses tending to one and pairwise distances tending to infinity, every global maximum must approach a single-line optimum relative to one of the lines, in either polarity. Indeed the positive power density bound $|x|F(|x|)$ forces one hot offset to stay bounded, and the voltage to stay bounded too, whenever a power bounded below by a positive constant is earned. Such powers are obtained at any single-line optimum in the limit. Near one line the others vanish uniformly in $C^2$ for bounded controls relative to it. Thus all competing maxima must be near the two single-line optima there and each neighborhood has a unique nondegenerate maximum by the Hessian criterion of the threshold proof. A global maximum exists for each fixed finite spectrum by the same positive density bound at infinity. For the two equal masses, the positive optimum near the left line gains a strictly positive contribution from the right, whereas the opposite polarity near the left loses power to the right. Reflection about the midpoint gives the two alternatives near the right. This proves the claim about $\hat w$.

### A signed combination of the stationary equations

Define
$$
      e=-\frac{\partial_x A_{\hat w}(\hat x)}
                      {\partial_x B_{\hat w}(\hat x)}=O(\tau),
           \qquad J_w(x)= A_w(x)+e B_w(x),\qquad J=J_{\hat w}.
$$
At the two support points
$$
 J'(\hat x)=J'(\hat X)=0,\qquad
 J(\hat x)=-J(\hat X)=:J_0\sim(1-r_c)\epsilon\tau .
                                                                    \tag{4}
$$
The first derivative at $\hat X$ vanishes by differentiating the two-line stationary equations in $z$ at the critical point of $w(z)$. The values follow from (3), (2) and $e B_{\hat w}(\hat x)=O(\tau^2)$. Moreover
$$
 \partial_w J_w(x)=(1-r)g(x)+t g(y)
           [1-(d-e)\tanh(y/2)]>0                                   \tag{5}
$$
for all $x$ near the temperature threshold, since $d_c<1$.

The point $\hat x$ is a strict local minimum of $J$ with curvature bounded below on a fixed neighborhood by the threshold curvature of $A_{w_0}$. The point $\hat X$ is the unique global minimum of $J$. We record the tail estimates proving this for later use:
$$
 \frac{J(\hat X+z)}{\epsilon\tau e^{-z}}
       \longrightarrow -(1-r_c e^{-t_c z})
                 \quad\text{uniformly on }z\ge-M                    \tag{6}
$$
for each fixed $M$, with two derivatives on compact sets. This follows from the same tail expansion as (3), $\hat X=L+o(1)$ and the uniform bounds on $B_w/g$, $\partial_w A_w/g$ near $w_c$. The ratio $e/\epsilon$ tends to zero. Uniformity at $+\infty$ follows also from continuity of $e^{-t z}$ there for $t$ bounded away from zero. Thus the unweighted quotient $J(\hat X+z)/(\epsilon\tau)$ has its unique minimum on this region at zero by the strict nondegenerate minimum of $-(e^{-z}-r_c e^{-z/r_c})$, (4) and uniform convergence.

For a sufficiently large fixed $A_0$ and $A_0\le x<\hat X-M$, writing $z=x-\hat X$, one has
$$
       J(x)/g(x)\ge\epsilon[-2+(r_c/3)e^{-tz}] .                  \tag{7}
$$
Indeed use (4) of the first onset law, absorbing its $O(e^{-x})$ remainder in half the term proportional to $e^{-t x}$, and $e=O(\tau)$. This is positive for $M$ large. On $x\le A_0$ away from the neighborhood of $x_c$, $J/g$ stays bounded below by a strictly positive constant by the threshold inequality including its limit at $-\infty$. On that neighborhood $J\ge J_0$. These observations prove the global minimum assertion.

### Optimality for two components

Suppose along a sequence there is a two-component global maximum with $w>\hat w$. The weak convergence argument in Section 5 of the first onset law gives
$$
       d\mu=g(x)\,d\sigma/\int g\,d\sigma
                \ \Longrightarrow\ \delta_{x_c}.
$$
There must also be support tending to $+\infty$, since $A_{w_0}$ is nonnegative on each fixed left half-line for sufficiently close $r$, while $A_w>A_{w_0}$ for $w>w_0$. For two atoms one offset therefore tends to $x_c$ and the other to positive infinity. For two intervals the same holds for their centers, with the first width tending to zero and the left endpoint of the second tending to infinity. Indeed $\int g\,d\sigma\le1$ and every fixed compact interval away from $x_c$ has vanishing transmission length by the weak convergence. No interval can span between the two regions.

For the interval case the second width must tend to zero as well. Otherwise set the hot potential just below its left endpoint to put that endpoint at offset $x_*$ with voltage $V_{w_0}$. The second interval then gives power bounded below by a positive constant, and the first contributes $o(1)$. At the proposed optimum both contributions tend to zero by the first width and the integrable tail of $f_w$. This is a contradiction.

Reflect both potentials about the midpoint of the two centers, reversing polarity. This exchanges the roles of the two components, retaining their own masses or widths. At the first center the original power density is bounded below by a fixed positive constant and at the second it tends to zero, uniformly on both shrinking widths in the interval case. Thus a second mass or width larger than the first would strictly improve power after reflection. In the interval case this follows by subtracting the common inner intervals and comparing only the extra lengths.

Consequently $\int J\,d\sigma\ge0$ using the lower bounds $J_0$ on the first component and $-J_0$ everywhere. This contradicts $\int J_w\,d\sigma=0$ by (5). Hence $W_2=\hat w$ for two masses. Approximating the equal pair by two shrinking equal full intervals gives the same supremum, by the compactness and $C^2$ approximation in the threshold proof. Both tied maxima have the same voltage magnitude.

## 3. A joint bound using both polarities

In this section set $r=r_c$ and write
$$
       N(z)=e^{-z}-r e^{-z/r},\qquad
       \theta_*=\frac{1-m}{1+A^{-2}},\qquad
       \Phi_\theta(z)=(1-\theta)\Phi(z)+\theta\Phi(-z).
$$
The needed refinement of Section 3 of the first onset law is
$$
               \Phi_\theta(z)\ge m A N(z),
                      \qquad 0\le\theta\le\theta_* .             \tag{8}
$$
The only equality is at zero and the difference has strictly positive second derivative there. The constant $\theta_*$ is maximal, since
$$
    \lim_{z\to+\infty} e^z[\Phi_\theta(z)-m A N(z)]
                      = A(1-m)-\theta(A+A^{-1}).
$$

Here is a proof. By linearity and the earlier inequality, it suffices to prove (8) at $\theta_*$. For $z>0$ one has $\Phi(z)>\Phi(-z)$. Indeed the difference is
$$
   \frac{\sinh(z/r)}{\cosh y_c+\cosh(z/r)}
             -\frac{\sinh z}{\cosh x_c+\cosh z}.
$$
With $C=1+\cosh x_c$, $1+\cosh y_c=C/r$ by stationarity. The function $\sinh(kz)/(kC+\cosh(kz)-1)$ increases strictly for $k\ge1$ since with $u=kz$ the derivative numerator is
$$
           C(u\cosh u-\sinh u)-z(\cosh u-1)>0 .
$$
Use $u(\cosh u-1)\le\tfrac32(u\cosh u-\sinh u)$ by comparing power series. Hence for $z<0$ the mixture only improves the original bound.

For $z\ge0$ set $s=e^{-t_c z}$, $n=1/t_c$, $q=B/A$, and $\theta=\theta_*$. The threshold brackets give
$$
 \begin{gathered}
 .0991<A<.0992,\quad .082<B<.084,\quad .834<q<.835,\\
 .8600<r<.8601,\quad 6.14<n<6.15,\quad
 .9932<m<.9933,\quad .000065<\theta<.000067.
 \end{gathered}
$$
These use the full rational bounds on $e^{-x_c}$ in [the threshold check](../2026-12-20-optimal-bias/voltage.py). Dividing the difference in (8) by $A s^n$ gives
$$
 (1-\theta)\frac{1-qs}{(1+A s^n)(1+B s^{n+1})}
   -\frac{\theta}{A^2}
          \frac{1-s/q}{(1+s^n/A)(1+s^{n+1}/B)}
   -m(1-rs).
$$
On $0<s\le q$ this is bounded below by
$$
 s\left[
 mr-(1-\theta)q+\frac{\theta}{A^2 q}
       -(1-qs)(A+B s)s^{n-1}\right] .
$$
Indeed the constant terms cancel and $[(1+x)(1+y)]^{-1}\ge1-x-y$ for $x,y\ge0$. The first three terms in brackets sum to more than $.026$. The subtracted term increases up to $q$ since $(n-1)-nqs>0$ there, and its endpoint value is below $.022$. This proves the strict bound on this range.

On $.99\le s\le1$ let $R(s)=\Phi(z)/(m A N(z))$. From Section 3 of the first onset law,
$$
 (\log R)'=\frac{r-q}{(1-rs)(1-qs)}(1-U(s)),\quad
 U(s)=\frac{(1-rs)(1-qs)}{r-q}
   \left[\frac{n A s^{n-1}}{1+A s^n}
       +\frac{(n+1)B s^n}{1+B s^{n+1}}\right].
$$
We have $U(1)=1$ and
$$
      (\log U)'\le n/s-r/(1-rs)-q/(1-qs)<-4
$$
from the displayed brackets. Hence $U(s)-1\ge4(1-s)$ and $\log R(s)\ge1.8(1-s)^2$ by integration from one, since the prefactor in $(\log R)'$ exceeds $.9$. On this interval $m A N(z)>.012$ and $0\le z<7(1-s)$ for $s<1$. The correction in (8) is bounded by
$$
   \theta|\Phi(z)-\Phi(-z)|\le .6\theta z^2
                         <.0021(1-s)^2
$$
for $s<1$, using $\Phi'(0)=0$ and $|F''|\le1/4$. This proves strict positivity and positive curvature of the difference at zero. The same curvature applies at every $\theta$ by symmetry of the second derivative.

Finally for $q\le s\le .99$ we have $\Phi(-z)\ge0$. The minimum of $R$ on this interval is at an endpoint, since the sign analysis of $1-U$ in the first onset law allows only a maximum in the interior of $(0,1)$. At $s=q$ we already proved $(1-\theta)R>1$ because $\Phi(-z)=0$. At $.99$ the lower bound on $\log R$ gives the same strict inequality. This completes the proof of (8).

## 4. Upper bound for every spectrum

Fix $0<\theta<\theta_*$. At $r>r_c$, write
$$
 \Phi_r(z)=F(x_*+z)-F(y_*+z/r),\qquad
 T(x)=V_{w_0}\big[(1-\theta)\Phi_r(x-\hat X)+\theta\Phi_r(\hat X-x)\big].
$$
These are the two powers per unit mass at the single-line optimal controls in opposite polarities centered on $\hat X$, averaged with weights $1-\theta,\theta$. Their potentials are specified relative to the hot potential at the operating point being tested. At a positive global maximum of voltage parameter $w$,
$$
                     \int [T(x)-V_w f_w(x)]\,d\sigma\le0.
$$
Put
$$
 \lambda=\frac{(1+\tau^{3/2})J_0}
                  {V_{w_0}\Phi_r(0)-V_{\hat w} f_{\hat w}(\hat X)},
 \qquad M_w(x)=J_w(x)+\lambda[T(x)-V_w f_w(x)] .
$$
Thus $\lambda\sim (1-r_c)\epsilon\tau/[V_{w_c}\Phi(0)]$, with $V_{w_c}=(1-r_c)w_c$ here. At the proposed maximum $\int M_w\,d\sigma\le0$.

We now show for $M=M_{\hat w}$ the uniform estimate
$$
    \frac{M(x)}{g(x)}\ge
     -\left[\frac{(1-r_c)(1-\theta)(1+A^{-2})}
                        {\Phi(0)g(x_c)}+o(1)\right]\epsilon\tau^2 .
                                                                   \tag{9}
$$

**Around the distant line.** Put $z=x-\hat X$. On $z\ge -M_0$ for any fixed $M_0$, (6) gives uniform convergence
$$
        \frac{e^z M(\hat X+z)}{\epsilon\tau}
            \longrightarrow
          e^z\left[\frac{\Phi_\theta(z)}{m A}-N(z)\right].
$$
Indeed all translated terms after multiplication by $e^z$ are jointly continuous at the positive endpoint, including the reflected term. The contribution of $e^z f_{\hat w}(\hat X+z)$ vanishes uniformly. By (8) the limit is strictly positive, including at infinity, except at zero where the curvature is strictly positive. Near zero convergence holds with two derivatives. At zero $M(\hat X)=\tau^{3/2}J_0$ and $M'(\hat X)=-\lambda V_{\hat w} f'_{\hat w}(\hat X)=O(\epsilon\tau^2)$ by (4) and stationarity of $\Phi_r$ at zero. The scaled value is therefore a positive constant times $\tau^{3/2}(1+o(1))$ and the scaled derivative is $O(\tau)$. A fixed positive lower bound on the scaled second derivative in a small neighborhood shows the possible decrease is only $O(\tau^2)$. Hence $M$ is positive on this entire region for sufficiently small $\epsilon$.

**Between the lines and at the left end.** For $A_0\le x<\hat X-M_0$ use (7). Since $|f_{\hat w}(x)|/g(x)$ is uniformly bounded and $|T(x)|\le C e^z$ there, the added term divided by $g(x)$ costs at most $C\epsilon(\tau+e^{2z})$. Taking $M_0$ sufficiently large proves positivity throughout. On $x\le A_0$ we have $|T|/g=O(\tau)$, so strict positivity persists away from the neighborhood of $x_c$ used in Section 2.

**Near the first line.** The needed elementary expansions are
$$
 \begin{aligned}
 V_{\hat w} f_{\hat w}(\hat x)&= V_{w_0}\Phi_r(0)+o(\tau),\\
 f_{\hat w}(\hat X)&=\tau(1+o(1)),\\
 \Phi_r(-D)&=-A^{-2}\tau(1+o(1)),\qquad
 \Phi_r(D)=\tau(1+o(1)).
 \end{aligned}
$$
The first uses $\hat w-w_0=O(\epsilon\tau)$ and the stationary center of $\Phi_r$ at zero. The others follow by $D=L-x_*+o(1)$ and the faster cold tails. Substituting (4) and the formula for $\lambda$ gives
$$
 M(\hat x)=-\frac{(1-r_c)(1-\theta)(1+A^{-2})}{\Phi(0)}
                    \epsilon\tau^2+o(\epsilon\tau^2).
$$
Also $M'(\hat x)=O(\epsilon\tau^2)$ since $J'(\hat x)=0$, $T'(\hat x)=O(\tau)$ and $f'_{\hat w}(\hat x)=O(\tau)$. The quotient $M/g$ has second derivative uniformly positive in a fixed sufficiently small neighborhood of $x_c$ by convergence to the ratio at threshold and its strict curvature there. Its possible decrease from $\hat x$ is thus $O((\epsilon\tau^2)^2)$. This proves (9).

Consider any sequence of global maxima with $w>\hat w$. By the same weak convergence to $\delta_{x_c}$ used earlier,
$$
 \int \frac{M_w(x)-M_{\hat w}(x)}{(w-\hat w)g(x)}\,d\mu
           \longrightarrow (1-r_c)(2-d_c b_c).
$$
Indeed (5) divided by $g$ is jointly continuous through both infinities and the added derivative divided by $g$ is uniformly $O(\lambda)$ since $f_w/g$ and $g(y)/g(x)$ are bounded. Use $\int M_w\,d\sigma\le0$ and (9). It follows that
$$
 \limsup\frac{w-\hat w}{\epsilon\tau^2}
   \le \frac{(1-\theta)(1+A^{-2})}{\Phi(0)g(x_c)(2-d_c b_c)} .
$$
Taking $\theta\uparrow\theta_*$ gives the upper bound in (1), also for the supremum.

## 5. Three equally spaced lines

Take three lines at $0,D,2D$ with respective masses
$$
                   1,\qquad 1+\alpha\tau,\qquad 1 ,
   \qquad   0<\alpha<\frac{A^{-2}}{\Phi(0)} .
$$
At the positive maximum near the first line write $x_1,w$ for its offset and normalized voltage. We have
$$
            x_1-\hat x=O(\tau^2),\qquad w-\hat w=O(\tau^2).
$$
Indeed the added mass at the middle line contributes $O(\tau^2)$ to the power and its first two derivatives in this neighborhood, as does the third line. The uniformly nondegenerate first maximum persists and its displacement is of that order.

This maximum is global for sufficiently close $r$. The localization in Section 2 leaves only three neighborhoods with both polarities. The opposite polarity at the first line loses power to both other lines. Reflection covers the last line. At the middle line the optima in both polarities tie by symmetry. Their shift from the isolated optimum is $O(\tau)$ by the first derivative estimates, so the shift alters the power by $O(\tau^2)$. After dividing powers by $V_{w_0}$ the comparison is
$$
 \begin{aligned}
 \text{first line}\quad &\Phi_r(0)+\tau+o(\tau),\\
 \text{middle line}\quad &\Phi_r(0)+\tau[1-A^{-2}+\alpha\Phi(0)]+o(\tau).
 \end{aligned}
$$
The first strictly wins by the choice of $\alpha$.

Now use the exact stationary identity $\int J_w\,d\sigma=0$. The three offsets are $x_1$, $x_1+D$ and $x_1+2D$. From (4), the two original masses contribute $O(\tau^4)$ to the integral of $J=J_{\hat w}$, by their vanishing first derivatives and cancellation of their values. The added middle mass contributes $-\alpha(1-r_c)\epsilon\tau^2+o(\epsilon\tau^2)$. For the third line use (6) and $e^{-D}\sim\tau/A$ to obtain
$$
                  J(x_1+2D)=-\epsilon\tau^2/A+o(\epsilon\tau^2).
$$
The integrated $w$ derivative tends to $(1-r_c)g(x_c)(2-d_c b_c)$ by (5), since both distant terms vanish. Therefore
$$
 \frac{w-\hat w}{\epsilon\tau^2}\longrightarrow
    \frac{\alpha+1/[A(1-r_c)]}{g(x_c)(2-d_c b_c)} .
$$
Let $\alpha\uparrow A^{-2}/\Phi(0)$ and use $\Phi(0)=(1-r_c)m A$. This matches the upper coefficient exactly.

At each fixed $r$ sufficiently close to the threshold, approximate the three masses by unit transmission on disjoint intervals centered on the same points with widths proportional to the masses. On compact control ranges the powers divided by the common width scale converge in $C^2$. The positive power density bound as in the threshold proof excludes escaping maximizers for that fixed $r$. The two tied outer maxima are related by reflection and both have the same voltage magnitude, so this approximation preserves convergence of the maximizing voltage magnitude. Choose widths small enough that the voltage error is $o(\epsilon\tau^2)$, completing (1).

## 6. The available power at and above the two-band ceiling

The scale in (1) also controls the cost of imposing a voltage target on fully transmitting bands. Use one-channel transmission density $0\le f(E)\le1$ and write
$$
 S_2=\sqrt{\epsilon}\,\tau,\quad
 K=\frac1{g(x_c)(2-d_c b_c)},\qquad
 \Gamma=\frac{A^{-2}+m}{\Phi(0)},\qquad
 \chi=\frac{D_{w_c}''(x_c)}{24(1-r_c)},\quad V_c=(1-r_c)w_c .
$$
Here $D_{w_c}$ is the threshold function in the first onset law, differentiated in $x$. For fixed $0\le e_0<1$ let $P_{e_0}^{(2)}$ be the supremal power over devices whose **global** power maximum has
$$
                    w\ge W_2+e_0 K\Gamma S_2^2 .
$$
Then
$$
      P_{e_0}^{(2)}\sim
 V_c^2 g(x_c) S_2\sqrt{\Gamma(1-e_0)/\chi}.                       \tag{10}
$$
Three disjoint full-transmission intervals suffice. At $e_0=0$ this target is just the two-band ceiling itself. Relative to the [power scale for imposing the single-line voltage](../2026-12-20-optimal-bias/cost.md), the new power scale contains an additional factor $\sqrt\tau$.

To prove this, use (9) with the positive local curvature kept. Denote $G_H=\int g\,d\sigma$, $g_c=g(x_c)$, and $I_\eta=[\hat x-\eta,\hat x+\eta]$. On this interval
$$
 M(x)\ge M(\hat x)+M'(\hat x)(x-\hat x)
                   +[D_{w_c}''(x_c)/2-O(\eta)-o(1)](x-\hat x)^2.
$$
We have $M'(\hat x)=O(S_2^2)$ by Section 4. The mass $m_\eta=\int_{I_\eta} f(h+x)\,dx$ satisfies $m_\eta/G_H\to1/g_c$ by the same weak concentration used there, including when $w=\hat w$. The integral of the squared displacement against this density is at least $m_\eta^3/12$ by comparing with the full centered interval of that length. Outside $I_\eta$ the function $M$ is nonnegative for sufficiently close $r$ at fixed $\eta$ by Section 4.

Write $\Gamma_\theta=(1-\theta)(1+A^{-2})/\Phi(0)$ and $C_*=(1-r_c)(2-d_cb_c)$. Integrating as in Section 4 and retaining these terms gives
$$
 \begin{aligned}
 [C_*+o(1)](w-\hat w)
 &+[D_{w_c}''(x_c)/2-O(\eta)-o(1)]\frac{m_\eta^3}{12G_H}\\
 &\le[(1-r_c)\Gamma_\theta+O(\eta)+o(1)]\frac{m_\eta}{G_H}S_2^2 .
 \end{aligned}
$$
In particular $G_H=O(S_2)$. Since $P=V_w^2G_H$ at stationarity, on any subsequence with $P/(V_c^2g_c S_2)\to s$ we obtain
$$
        \limsup\frac{w-\hat w}{KS_2^2}+\chi s^2\le\Gamma
$$
by taking $\eta\downarrow0$ then $\theta\uparrow\theta_*$. This proves the upper bound.

For the lower bound keep the three centers of Section 5 and widths proportional to the indicated masses, with outer widths $\ell=s S_2$ for fixed $s>0$. Dividing powers by $\ell$ changes each line and its first two control derivatives by $O(\ell^2)$ on bounded relative control ranges. For lines displaced by at least $D-O(1)$ the corresponding errors are $O(\tau\ell^2)$. These estimates follow by midpoint Taylor expansion and the exponential tails. Thus the strict comparisons of order $\tau$ in Section 5 hold unchanged, and the positive optimum near the first band remains global. Its displacements from $\hat x,\hat w$ remain $O(\tau^2)$.

In the stationary integral of $J$ divided by $\ell$, the first band adds $D_{w_c}''(x_c)\ell^2/24+o(S_2^2)$ compared with its center value, while both distant averaging errors are $o(S_2^2)$. The computation there gives
$$
     \frac{w-\hat w}{KS_2^2}
                \longrightarrow\alpha+\frac1{A(1-r_c)}-\chi s^2,
           \qquad \frac{P}{V_c^2g_c S_2}\longrightarrow s .
$$
For $s<\sqrt{\Gamma(1-e_0)/\chi}$ take $\alpha$ sufficiently close to $A^{-2}/\Phi(0)$ from below. The target then holds strictly. Taking the supremum proves (10).
