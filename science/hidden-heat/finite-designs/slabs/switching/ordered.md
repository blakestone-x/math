# Exactly two peak reversals per inserted pair of contacts

**27 December 2026 · Proposed analytic proof.** A single resistance parameter can force exactly $2n$ changes of sign in the difference between two peak temperatures, even as the mean temperature always goes down. Both bars have the same number of contacts and their locations have identical first and second moments. All the crossings are simple and can be confined to an arbitrarily small neighborhood of $3/128$. A general counting argument below gives a linear upper bound in the number of contacts for piecewise constant bars.

## 1. Bar and profiles

Use a unit interval with steady uniform generation one and both ends held at zero. Every internal interface between unlike materials has the same nonnegative resistance $R$ per unit area. For conductivity $k$ let $\psi=dx/k$ and let $\mu$ put unit mass at every interface. Put $m=\psi+R\mu$. The signed gradient flux $ku'$ equals $C-x$, and the jump of temperature from left to right equals $R(C-x)$ at a join. Thus
$$
 C=\frac{\int x\,dm}{\int dm},\qquad
 M=\int(C-x)_+\,dm,\qquad
 A=\int(C-x)^2\,dm .
$$
The peak $M$ includes both traces at a junction. The formula for the mean $A$ follows from $\int(1-x)(C-x)\,dm$ and the zero net increment.

Take an integer $n\ge1$ and any $0<d\le 1/(1000n^2)$. Set
$$
 \ell=nd,\quad c_i=\tfrac12+(i-\tfrac12)d\quad(1\le i\le n),\qquad
 b=d/8,\quad a=d/4,\quad \delta=8n(a^2-b^2)=3nd^2/8.
$$
The conductivities are one except in the following regions, where they are two.

* In bar A use the $n$ intervals of radius $b$ about $c_i$ and the tail $[3/4,1]$ except for a gap centered at $7/8$ of width $1/8+\delta$.
* In bar B enlarge the $n$ radii to $a$ and narrow the gap to width $1/8-\delta$.

In particular $k_B\ge k_A$ everywhere up to immaterial endpoint choices. The intervals and the tail are separated. Each contact measure has total mass $N=2n+3$ and first moment $S=n+5/2+n^2d$. Their second moments agree because the cluster adds $2n(a^2-b^2)$ and the gap subtracts $\delta/4$. Write $\eta=\psi_A-\psi_B\ge0$. Then **the mean strictly decreases for every $R$**. Indeed $A$ minimizes $\int(y-x)^2dm$ over $y$, the contact integrals are equal for every $y$, and $\int(y-x)^2d\eta>0$ for every $y$.

## 2. A necessary condition at both flux zeros

At $R=0$ the peak strictly decreases. To see this, at any trial coordinate $y$ consider the increasing and decreasing functions $\int(y-x)_+dm$ and $\int(x-y)_+dm$. They meet at $C$ with common value $M$. The peak equals the minimum of their maximum and also the maximum of their minimum. If the resistance measure is decreased strictly on a set of positive length, at least one function falls at the old crossing. If necessary shift the trial coordinate slightly to make both smaller. This proves strict decrease in the purely bulk comparison.

For $R>0$ put $s=1/R$ and use normalized measures $\nu_j=\mu_j+s\psi_j$, $j=A,B$, with the same flux zeros $C_j$. Write
$$
 F_j(y)=\int(y-x)_+\,d\nu_j,\qquad
 T(y)=\int(y-x)_+\,d(\mu_B-\mu_A),\qquad
 D=\frac{M_B-M_A}{R}.
$$
If $L(y)=\int(y-x)_+d\eta$ and $Q(y)=\int(x-y)_+d\eta$, then for **either** $y=C_A$ or $y=C_B$ there is $0<\theta<1$ such that
$$
 D=T(y)-s\big((1-\theta)L(y)+\theta Q(y)\big).                 \tag{1}
$$
For $y=C_A$, the displacement $C_B-C_A=s(L-Q)/\int d\nu_B$ by equal contact mass and first moment. Use the secant slope of $F_B$ between the two coordinates, divided by $\int d\nu_B$, as $\theta$. For $y=C_B$ the same displacement formula holds with denominator $\int d\nu_A$, and use the slope for $F_A$. If the coordinates coincide then $L=Q$ and any interior $\theta$ works. Otherwise the normalized slopes are strictly between zero and one since the bulk densities are positive on both sides of the interior coordinates.

Each expanding pair at $c_i$ contributes the trapezoid
$$
 \min\{a-b,(a-|y-c_i|)_+\}
$$
to $T$. The shrinking gap contributes a nonpositive trapezoid supported on the old gap. The fixed contact contributes zero. Since $L+Q>0$, (1) implies that if $D\ge0$, **both** flux zeros must lie in the union of the open cluster intervals $(c_i-a,c_i+a)$.

## 3. Uniform estimates inside the cluster

Use $C=C_A$ as parameter on $I=[1/2,1/2+\ell]$. Put $P_j=\int d\psi_j$ and $H(C)=\int(C-x)d\psi_A$. Then
$$
 s(C)=\frac{S-NC}{H(C)},\qquad s'(C)=-\frac{N+sP_A}{H(C)} .
$$
Here $0.996\le S-NC\le1.001$. At $C=1/2$, the tail contribution to $H$ after subtracting the uniform bar is $(3/16)(1/8-\delta)$, and the cluster contribution lies between zero and $\ell^2/8$. Thus $0.023<H(C)<0.02444$ throughout $I$. Consequently $0<s<44$, $|s'|<2131n$, and every point in $I$ occurs exactly once as $R$ increases, with $0.0229<R<0.0246$. The bulk barycenter starts below $I$ and the contact barycenter lies above it. For fixed $n$, the formulas show $R=H(C)/(S-NC)\to3/128$ uniformly on $I$ as $d\to0$.

The bulk differences obey
$$
 V=\int d\eta=\ell/8+\delta<\ell/7,\qquad
 L(C)+Q(C)\le \ell^2/8+\delta/2\le5\ell^2/16=:J.
$$
Indeed the cluster changes sit within $I$, and the remaining changes are at distance at most $1/2$. Let $Z=C_B-C$ and $B=N+sP_B$. Then
$$
 Z=\frac{s(L-Q)}{B},\qquad
 |Z|\le 2.75\ell^2\le 0.00275d,\qquad
 B|Z'|\le sV+|s'|J<0.007 .
$$
For the last bound differentiate $s/B$ to get $s'N/B^2$ and use $(L-Q)'=V$. In particular $C_B$ increases strictly with $C$. If $D\ge0$ then the two flux zeros lie in the same cluster interval by their separation bound and (1).

Equation (1) now gives
$$
 T(C)-0.01375d < D < T(C)
$$
on $I$, since $sJ<13.75\ell^2\le0.01375d$. In particular the entire central portion $|C-c_i|\le a-0.014d$ has $D>0$.

## 4. Proof of unique crossings on both shoulders

Every possible root lies in one of the two outer strips of width $0.014d$ of each cluster interval. In each strip restrict to where $C_B\in(c_i-a,c_i+a)$. This restriction is an interval because $C_B$ increases strictly. Outside it $D<0$. Within the left restricted strip the number of contacts strictly to the left of $C_B$ in B exceeds the corresponding number to the left of $C$ in A by one. In the right restricted strip the difference is minus one. Here $C$ is outside the radius-$b$ interval and $C_B$ is inside the radius-$a$ interval. Neither coordinate crosses a contact in either restricted strip.

Differentiate $D=F_B(C_B)-F_A(C)$, remembering the dependence of both measures on $s$. With $m$ the difference of the two contact counts,
$$
 |D'-m|\le B|Z'|+s(V+|Z|)+|s'|(J+|Z|)<0.021.
$$
Indeed the cumulative bulk masses at the two coordinates differ by at most $V+|Z|$, and the bulk hinge integrals by at most $J+|Z|$ since the densities and total masses are at most one. The last inequality follows from $\ell\le1/(1000n)$ and the estimates in §3.

It follows that each restricted strip contains at most one root. The outer endpoints have strictly negative sign and the inner endpoints strictly positive sign. Thus each strip has exactly one root, necessarily interior to the restricted interval, and all roots are simple. Since $R$ is strictly increasing with nonzero derivative in $C$, the original peak difference has **exactly $2n$ sign changes**, even though $A_B<A_A$ for every resistance. The mean inequality here compares the two bars at the same resistance. It does not assert monotonic decrease with increasing resistance within one bar.

**Placing the reversals.** Any nonempty open resistance interval in $(0,\infty)$ can contain all $2n$ reversals. Fix an interior value $R_*$ and multiply both bars' conductivities by $\lambda=(3/128)/R_*$. All temperatures and means then become $1/\lambda$ times the original ones evaluated at $\lambda R$. Take $d$ sufficiently small and apply §3. The conductivity contrast remains two. This placement need not give large or well-separated signals. The construction allows progressively shorter material intervals.

## 5. A general upper bound for piecewise constant bars

Consider any two finite bars under the same loading and boundary conditions with $m_A,m_B$ internal contacts, exactly at the material changes, and one common resistance parameter per join. In either bar $C$ is fractional linear in $R$ with positive denominator. It is monotone or constant, hence crosses each contact at most once (a coordinate identically at a contact needs no partition). Split $R>0$ at these at most $m_A+m_B$ crossing values. On any resulting interval the peak in either bar is a quadratic in its coordinate $C$ plus $R$ times an affine function of $C$, by integrating the constant bulk densities and adding the contact hinges. Therefore it is a rational function with numerator degree at most three and denominator the square of a positive affine function. The difference after clearing both denominators is a polynomial of degree at most five.

Consequently there are at most $5(m_A+m_B+1)$ strict sign reversals. This counts a change across a zero interval at most once. Indeed, on the closure of each non-identically-zero piece the polynomial has at most five distinct roots, and each change can be assigned a distinct such root by choosing the first zero after a nonzero excursion. This yields the correct linear order in the number of contacts, although no optimal universal constant is claimed.
