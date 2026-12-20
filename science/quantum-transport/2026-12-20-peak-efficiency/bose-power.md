# A different small-power law for Bose occupations

Use [the below-support model](statistics.md) with Bose occupations $F(x)=1/(e^x-1)$, hot temperature one, unit common current prefactor and a single channel. For every fixed measurable transmission $0\le f\le1$ with finite lower support edge, both chemical potentials vary strictly below that edge. As in the [Fermi comparison](efficiency-power.md), first maximize power over the two potentials. At each prescribed positive peak power $P$, take the supremum $\eta_{\rm sup}(P)$ of efficiencies at those maxima over all such spectra.

**Proposed theorem.** Fix $0<r<1$ and put $q=\sqrt r$. Near zero power the sharp envelope is analytic in $P$ and satisfies
$$
    \boxed{\displaystyle
       \eta_{\rm sup}(P)=1-q-\frac1{12q}
               \sqrt{\frac{1+3q}{1-q}}\,P+O(P^2).}                \tag{1}
$$
For every sufficiently small positive $P$ no spectrum attains this supremum. Two disjoint full-transmission intervals approach it, even with the **exact prescribed power** at global maximum. The same envelope applies if competitors may use arbitrary positive-power stationary points.

The second interval can have arbitrarily small width at fixed $P$. It keeps the cold potential below a threshold while contributing asymptotically negligible current. The limiting main interval alone achieves the envelope only with an imposed upper constraint on the cold potential. The conclusion depends on the chosen domain of allowed chemical potentials. No extension through the Bose singularity is assumed.

## 1. A one-constraint bound

Use $s=1-r,\ t=s/r$, voltage $V=sw>0$ and $u=x/w-1$, so $x=w(1+u)$ and $y=w(1+u/r)$ with $u>-r$ on the spectrum. Write $z=w^2$, $\phi=F(x)-F(y)$ and
$$
       D(z,u)=sw\phi,\qquad H(z,u)=\frac{swg(x)}{\phi},
                  \qquad g=-F'.
$$
Write $f$ in the $u$ coordinate at the selected setting, extended by zero off the spectrum. Use the products by continuity at $u=0$. If $Q$ is hot heat and $M=sQ-P$, the moments and hot stationarity condition are
$$
 \begin{aligned}
     P&=w\int D f\,du,\qquad M=w\int uD f\,du,\\
     0&=\int (H-1)D f\,du,\qquad
                         \eta=\frac{s}{1+M/P}.
 \end{aligned}\tag{2}
$$
Hot stationarity means differentiating power in the hot potential at fixed cold potential. Our upper bound will use no cold stationarity condition.

For $u>0$, the Bose formula of the statistics proof gives
$$
   H(z,u)=\frac{sw}{2}
       [\coth(twu/2)+\coth(w(1+u)/2)]>H(0,u)=\frac r u+\frac{s}{1+u}.
$$
It is strictly increasing in $w$. The functions $D,H$ are analytic in $(z,u)$ near $(0,q)$ by the Laurent expansions at zero. At this point put
$$
 \begin{aligned}
  D_*&=(1-q)^2,\qquad H_*=1,\qquad H_u=-\frac2{1+q},\\
  H_{uu}&=\frac{2(1+3q)}{q(1+q)^2},\qquad
                 H_z=\frac{s(1+q)}{12q},\\
  \beta_*&=-1/H_u,\qquad
        k_*=\frac{H_{uu}}{24H_z}
                 =\frac{1+3q}{(1-q)(1+q)^4}.
 \end{aligned}                                                   \tag{3}
$$
These follow from $\coth(v)=1/v+v/3+O(v^3)$.

As in the statistics proof, $H(0,u)$ is strictly convex with supporting line at $u=q$. Thus $M/P\ge q$ for every hot-stationary positive-power setting. Also $M/P\to q$ requires $w\to0$. Indeed for $w\ge c>0$,
$$
               R=H(z,u)-1+(u-q)/\beta_*
$$
has strictly positive infimum on $u>0$ by comparison to $w=c$, strictness and divergence at both ends. For $-r<u<0$, $RD>0$ by signs. Thus $\int w RD f=(M-qP)/\beta_*$ gives a positive lower bound on $M/P-q$ since $\int_{u>0}wD f\ge P$.

## 2. The supporting interval for the relaxed problem

For small $d>0$ seek an interval $U_d=[m-d/2,m+d/2]$ in $u$ with $z=k d^2$. Use the supporting function
$$
              L(z,u)=u-b+\beta(H(z,u)-1).
$$
For $k$ near $k_*$ first solve
$$
       \int_{U_d} (H-1)D\,du=0,\qquad
                     L(z,m-d/2)=L(z,m+d/2)=0.                   \tag{4}
$$
Divide the first equation by $d$. At $d=0$ this determines $m=q$ with nonzero derivative $D_*H_u$. The average and divided difference of endpoint equations then determine $b=q,\ \beta=\beta_*$ by a nonsingular linear system. Thus $m,b,\beta$ are analytic in $(k,d^2)$ near the given point.

Finally impose
$$
       \frac1d\int_{U_d}\left[\partial_z(DL)+\frac{DL}{2z}\right]du=0,       \tag{5}
$$
where the derivative holds the interval and the multipliers fixed. This makes the integral of $\sqrt z\,DL$ stationary in $z$. After (4) the expression in (5) is analytic in $(k,d^2)$ at $d=0$ and its value there is
$$
                D_*\beta_*\left[H_z-\frac{H_{uu}}{24k}\right].
$$
Indeed at $u=m+dv$ for $|v|\le1/2$, subtract linear interpolation of the two zero endpoint values to get
$$
       L(z,m+dv)=\frac{\beta_* H_{uu}}{2}d^2(v^2-1/4)+O(d^3).
$$
Integration against $D$ in $v$ is analytic and even in $d$. This proves the asserted continuation. Equation (5) therefore determines $k=k(d^2)$ analytically with $k(0)=k_*$ and positive for small $d$, by the nonzero derivative. From now on use the resulting $b_d,\beta_d$ and denote the selected $z$ by $Z_d$, the interval's moments by $P_d,M_d$.

## 3. Global support and coefficient

For any hot-stationary competitor
$$
           M-b_d P\ge\Psi(z,d)=\sqrt z\int_{-r}^\infty \min(0,DL)\,du.
$$
For small $d$ and small positive $z$, the negative part can occur only near $u=q$. On negative $u$, $L<0$ and $D<0$. On positive $u$ the function at $z=d=0$ is strictly positive off $q$ by strict convexity of $H(0,u)$. This remains true outside any fixed neighborhood of $q$ by $H(z,u)\ge H(0,u)$ and the uniform divergence at zero and infinity.

Let $c(z,d)$ be the analytic local minimizing coordinate of $L$ near $q$ and set $a(z,d)=-L(z,c)$. Then $a(0,0)=0$ and $a_z(0,0)=-\beta_*H_z<0$. As in the [Fermi supporting argument](efficiency-power.md),
$$
                   \Psi(z,d)=-\sqrt z\,[a(z,d)]_+^{3/2}T(z,d),
                        \qquad T>0
$$
with analytic $T$ near zero. In detail the coordinate $v=(u-c)\sqrt{(L+a)/(u-c)^2}$ has positive derivative near $c$ and gives $L=v^2-a$. For $a>0$ put $v=\sqrt a\,y$. The factor $T$ integrates $(1-y^2)D\,\partial_v u$ on $[-1,1]$ and extends analytically in $a,z,d$ by the even terms of its series in $v$, with positive value at the origin.

For fixed $d$ the region $a>0$ in this neighborhood is an interval in $z$ by the negative derivative. There $\log(-\Psi)$ is strictly concave in $z$. Indeed its second derivative is
$$
         -\frac1{2z^2}+\frac32\,\frac{a a_{zz}-a_z^2}{a^2}
                  +(\log T)_{zz}<0
$$
by taking the neighborhood sufficiently small. At $z=Z_d$ the distinct roots in (4) enclose exactly the negative part by strict local convexity, and (5) gives $\Psi_z=0$ since the moving endpoint terms vanish. Thus $\Psi$ has a strictly negative unique minimum there within the neighborhood. For all larger $z$ bounded away from zero, Section 1 gives $M-b_dP>0$ for small $d$. Consequently
$$
                M-b_d P\ge M_d-b_d P_d,
$$
with equality only at $z=Z_d$ and exactly the interval transmission up to null sets.

The moments are analytic in $d^2$ with
$$
 \begin{aligned}
    P_d&=D_*\sqrt{k_*}\,d^2+O(d^4),\\
    M_d/P_d-q&=\beta_*\left[k_*H_z+\frac{H_{uu}}{24}\right]d^2+O(d^4).
 \end{aligned}
$$
Indeed use (2) and average $u-q+\beta_*(H-1)$ against $D$ on the interval. Its value and $u$ derivative vanish at $(0,q)$ and $m-q=O(d^2)$. Hence $P_d$ parametrizes every sufficiently small positive power analytically in $d^2$ with analytic inverse. Substitution into $s/(1+M_d/P_d)$ gives (1) as an upper bound. We next show it gives the exact supremum.

## 4. The constrained global maximum of the main interval

Translate the interval to be centered at energy zero. Its width is $h=\sqrt{Z_d}\,d$. Use $B=-\mu_C$ as the cold distance from the center and put
$$
             B_d=\sqrt{Z_d}\,(m+r),\qquad V_d=s\sqrt{Z_d}.
$$
We claim that with $B\ge B_d$ imposed, the power of this interval has its unique global maximum at $(B_d,V_d)$, with strictly negative derivative in $B$ at fixed $V$ there. In particular it is **not** stationary in both controls.

Write $e=\sqrt h,\ B=e b',\ V=cB$ and $c_*=(1-q)/q$. Then
$$
             B_d/e\ \longrightarrow\
                 q\left(\frac{1+3q}{1-q}\right)^{1/4}>q,
                 \qquad V_d/B_d\to c_* .
$$
At energy $E=e^2 y$, $|y|\le1/2$, the power density is
$$
      V\,[F(E+B+V)-F((E+B)/r)].
$$
Let $J$ be its average over the interval. Uniformly on compact positive ranges of $b',c$ we have
$$
 J=c[1/(1+c)-r]
   +\frac{e^2 c}{12}\left[
       \frac{(1+c)^{-3}-r}{(b')^2}+(b')^2(1+c-1/r)
      \right]+O(e^4).                                           \tag{6}
$$
This follows by averaging $F(x)=1/x-1/2+x/12+O(x^3)$. After cancellation and centered integration the result is analytic in $e^2$ and the two controls, hence the expansion also holds for their first two derivatives.

We justify the compact ranges for all possible competing maxima as $d\downarrow0$. For each fixed $d$ a positive maximum under $B\ge B_d$ exists by exponential decay and vanishing power at zero voltage. The trial $(B_d,V_d)$ gives $J\ge(1-q)^2-O(e^2)$ by (6) and analyticity in $d^2$. By the pointwise bound in Section 4 of the statistics proof, some energy has power density at least this high, so $V/(E+B+V)\to1-q$. Since $|E|/B=O(e)$, necessarily $c\to c_*$. Also $B\to0$. Otherwise the density stays below the strict scalar maximum by a fixed amount on compact positive ranges, and tends to zero or below for $B\to\infty$.

For small $B$ and such values of $c$, the pointwise difference between the classical bound $V[1/(E+B+V)-r/(E+B)]$ and the Bose power is bounded below uniformly by a positive constant times $B^2$. Indeed the linear Laurent correction costs
$$
          \frac{V}{12}\left[(E+B)/r-(E+B+V)\right]
$$
with $O(B^4)$ error, and $1/r>1+c_*$. This forces $B=O(e)$, proving compactness since $B\ge B_d$.

For these ranges the leading function of $c$ in (6) is strictly concave at its unique maximum $c_*$. Thus for each $b'$ the nearby maximizing choice in $c$ is unique and analytic, equal to $c_*+O(e^2)$ uniformly. The resulting profile is
$$
     (1-q)^2-\frac{e^2(1-q)^2}{12}
          \left[\frac{q}{(b')^2}+\frac{(b')^2}{q^3}\right]+O(e^4)
$$
also in first derivative. Since $b'\ge B_d/e$ stays strictly above $q$, the profile is strictly decreasing on the entire compact range of interest.
 Therefore the unique optimum has $B=B_d$. At this value hot stationarity in (4) gives stationarity in $V$ and hence in $c$, selecting $V=V_d$. The profile derivative gives the strict derivative at fixed $V$ as well. This proves the claim, and the equality condition of Section 3 now excludes attainment of the relaxed bound by any stationary spectrum.

## 5. Approaching the bound at exact power

Add a second full interval $[-B_d,-B_d+\xi]$ with $\xi>0$ tending to zero, disjoint from the main interval. Physical positive-power settings now require $B>B_d$. We show convergence of global maxima to the constrained optimum, uniformly with $d$ in any sufficiently small closed neighborhood of a fixed small positive $d_0$.

For every such $d$, each energy contributes at most $(1-q)^2$ in power. The added interval can thus increase peak power by at most $(1-q)^2\xi$. Testing at $B=B_d+\sqrt\xi,V=V_d$ gives a lower bound converging uniformly to $P_d$ since the added power is $O(\sqrt\xi)$ by $F(x)\le1/x$. The controls of any competitor of comparable positive power stay bounded, with $V$ bounded away from zero, by the main interval's uniform positive-power tail bound and its continuity at zero voltage. Here the main interval stays a fixed distance above the new lower edge since $d$ ranges in a compact positive interval.

For fixed $\xi>0$ the added cold current diverges in magnitude at the lower boundary $B\downarrow B_d$, uniformly for the indicated $d,V$ since it contains $\int_0^\xi F((B-B_d+y)/r)\,dy$. Thus global maxima exist in the interior, with peak power continuous in $d$ by compactness and continuity in the shifted coordinate $B-B_d$. As $\xi\to0$, the main-interval power at any such optimum must converge to its constrained maximum, uniformly by the bounds above. Uniqueness in Section 4 and compactness imply uniform convergence of the maximizing controls to $(B_d,V_d)$. Also the added interval contributes vanishing heat. Its net power tends to zero and its positive power integral is $O(\xi)$, so its absolute power integral vanishes. The ratio $(E+B+V)/V$ converting power density to heat density is uniformly bounded there.

Finally put $P=P_{d_0}$. On either side of $d_0$ the limiting peak powers bracket $P$ strictly by Section 3. Continuity for fixed small $\xi$ therefore gives $d(\xi)$ with peak power exactly $P$. Uniform convergence and strict increase imply $d(\xi)\to d_0$. The heat convergence now gives efficiencies tending to $s/(1+M_{d_0}/P_{d_0})$, as required. This proves all assertions.
