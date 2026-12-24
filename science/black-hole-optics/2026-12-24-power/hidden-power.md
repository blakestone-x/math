# All-frequency reflection can lose the horizon at large angular degree

24 December 2026 · Candidate theorem

Fix an ADM mass $M>0$, any $K>1$, and a detector at any fixed areal radius greater than $3M$. There are two fixed smooth static spherically symmetric black hole exteriors obeying the dominant and strong energy conditions with nonnegative principal pressures, common ADM mass $M$, equal normalized surface gravity, identical free Maxwell response in the common exterior, and horizon areas in ratio $K$. Their stress tensors are prescribed anisotropic matter. No kinetic realization or stability is claimed.

For any fixed minimally coupled test scalar mass $\mu\ge0$, put $h=1/\sqrt{\ell(\ell+1)}$. Use the same passive boundary drive and complex reflected amplitude of [port.md](port.md) for both. For every $A<\infty$, $0<b_-<b_+<\infty$ and integer $n\ge1$,
$$
 \sup_{0\le a\le A,\ b_-\le b\le b_+,\ \omega>0}
 |r_1^{a,b}(\omega)-r_2^{a,b}(\omega)|\le C_n h^n
$$
for all sufficiently large degrees. The two backgrounds are independent of the chosen mass. The bounds hold simultaneously for any finite list of fixed masses by taking maxima of the constants. This controls the difference of absorbed fractions with another factor two. By the multiplier result of port.md and Plancherel it also controls the $L^2$ operator norm of the reflected trace difference for arbitrary finite-energy time drives with the same fixed port, including restrictions to finite observation intervals. The quantifier is uniform in frequency at high angular degree. It says nothing about ignoring low angular degrees in a complete inverse problem.

## Geometry

Use the first, inside-photon-sphere case of [the public construction](../v1/source/construction.tex). In its variable $s$ the plateau has $d\log J/ds=1/4$, $d\log R/ds=1/2$ and length $S=12+12\log K$. In the companion increase $d\log R/ds$ by $g/24$ where $g$ is the indicator of $[6,S-6]$ convolved with the uniform probability density on $[-2,2]$ and a smooth probability bump on $[-1,1]$. The bounds $0\le g\le1$, $|g'|\le1/4$ and $\int g=12\log K$ give the stated area ratio and meet the published pressure inequalities. The inner metric changes by a constant factor and the outer part is unchanged. The full pair is conformal with the same $J=N/R$ and the same optical coordinate $dx=ds/J$ up to alignment. The Hodge star on two-forms and the near-horizon connection are unchanged. The common exterior Schwarzschild region starts at $20M/7$. By the strict inner sign of $d\log J/ds$ in the reference and the outer Schwarzschild formula, $U=J^2$ has $U'>0$ up to the photon maximum $x_p$ at $3M$ and $U'<0$ afterwards. The maximum is nondegenerate. It belongs to the **outer** vacuum. This vacuum is separated from the horizon by matter.

Write $x=d$ at the detector, $E=h^2\omega^2$ and
$$
 -h^2v''+(U_{i,h}-E)v=0,\qquad U_{i,h}=U+h^2 V_i,\qquad
 V_i=R_i''/R_i+\mu^2 N_i^2 .
$$
Primes hereafter mean $x$ derivatives. Each horizon end is Schwarzschild with a constant clock multiplier, so $U,V_i$ decay exponentially with all derivatives, $U'$ is asymptotic to a positive constant times $U$, and $V_i,V_i'=O(U)$ there. Thus $U_{i,h}>0$ on $(-\infty,d]$ for small $h$. Both have the same unique nondegenerate maximum at $x_h=x_p+O(h^2)$ and strict derivative signs on the two sides. This follows from the tail bounds, compactness away from the peak and strict concavity near it. Choose a common cut $c<x_p$ in the outer vacuum with $U(c)<E_0<U(x_p)$ for some fixed $E_0$.

## Energies below $E_0$

For either background suppress the subscript $i$ and normalize the horizon-inward solution by
$$
 v(d)=1+r,\qquad h(v'+av)(d)=ib\sqrt E(r-1).
$$
The inward solution exists by the left Volterra equation in port.md. Its incoming coefficient cannot vanish because its conserved current $h\operatorname{Im}(\bar v v')$ is strictly negative. If its left asymptotic is $t\exp(-i\sqrt E\,x/h)$ then $|t|^2=b(1-|r|^2)$ and $|r|\le1$.

Let $F=|hv'|^2+(E-U_h)|v|^2$. At $d$ the bound $2h^2a^2<U_h(d)$ gives $F(d)\le(8b^2+4)E$, and $F(-\infty)=2E|t|^2\le2bE$. Choose a smooth nondecreasing odd function of $x-x_h$, denoted by $w$, equal to $x-x_h$ near zero and constant positive or negative outside a fixed small neighborhood, with $w'\le 2$ and $w'\ge0$. Keep this neighborhood inside the common vacuum and strictly to the left of $d$. Direct differentiation gives
$$
 (wF+h^2w'\operatorname{Re}(v'\bar v)-h^2w''|v|^2/2)'
 =2w'|hv'|^2-(wU_h'+h^2w'''/2)|v|^2 .
$$
The right side is nonnegative for small $h$. Indeed $-wU_h'\ge0$ and has a fixed positive lower bound on the compact transition regions supporting $w'''$. Integrating bounds the right side integral by $CE$. Choose fixed separated compact intervals of positive length on either side of $x_p$, within the common vacuum and so close that between and throughout them $U_h-E_0\ge\gamma>0$. On these flanks $-wU_h'$ is uniformly positive. Hence in each interval some point satisfies $|v|^2\le CE$.

Between those points $Y=|v|^2$ satisfies $Y''\ge2\gamma Y/h^2$. The sum of two exponentials of decay rate $\sqrt{2\gamma}/h$ from the endpoints, each with initial size $CE$, dominates $Y$ by the maximum principle. On a smaller fixed neighborhood of $x_p$, $|v|\le C\sqrt E\exp(-\eta/h)$ with $\eta>0$. Taylor's formula over distance $h$ and the differential equation give the same bound for $|hv'(x_p)|$. Both backgrounds satisfy these estimates. Their scaled bilinear Wronskian $h(v_1v_2'-v_2v_1')$ is constant from $x_p$ to $d$. Its detector magnitude is $2b\sqrt E|r_1-r_2|$. The peak bound gives
$$
 |r_1-r_2|\le C\sqrt E\exp(-2\eta/h).
$$
This avoids dividing an energy-independent error by arbitrarily small $\sqrt E$.

## Energies at or above $E_0$

Let $\varepsilon=h/\sqrt E$, $p=(1-U_h/E)^{1/2}$ on the left of $c$. Here $p$ has a uniform positive lower bound and $p-1$ and all its fixed derivatives have uniform $L^1$ and supremum bounds by the strict height gap and horizon decay. The equation is $\varepsilon^2 v''+p^2v=0$. Approximate the inward logarithmic derivative $\varepsilon v'/v$ by $Z=\sum_{j=0}^{n}\varepsilon^j Z_j$ using
$$
 Z_0=-ip,\qquad
 Z_j=-\frac{Z_{j-1}'+\sum_{u+v=j,\ u,v\ge1}Z_u Z_v}{2Z_0}.
$$
Indeed $\varepsilon Z'+Z^2+p^2$ has $L^1$ norm at most $C_n\varepsilon^{n+1}$ by matching coefficients and the uniform bounds, which carry over by induction to all derivatives of $Z_j$ for $j\ge1$. The field
$$
 v^a=\exp\left(-ix/\varepsilon+
                 \varepsilon^{-1}\int_{-\infty}^x(Z+i)\,dy\right)
$$
has modulus bounded above and away from zero, since $Z_0$ is imaginary. Its equation defect is the displayed residual times $v^a$. Take the exact left solution with unit horizon amplitude. For its difference $u=v-v^a$, the norm $(|\varepsilon u'|^2+p^2|u|^2)^{1/2}$ starts at zero at the left end. Differentiation bounds its growth by $|p'/p|$ times itself plus the absolute defect divided by $\varepsilon$. Gronwall gives $O_n(\varepsilon^n)$ Cauchy error at $c$. Thus $\varepsilon v'/v=Z+O_n(\varepsilon^n)$ there. The coefficients of $Z$ are local and coincide in the common cut neighborhood.

The two exact impedances $z_i=\varepsilon v_i'/v_i$ lie in the lower half-plane by negative current. At $c$ their imaginary parts are bounded away from zero and their difference is $O_n(\varepsilon^n)$. The real determinant-one transfer on $(v,\varepsilon v')$ from $c$ to $d$ acts on both by the same fractional linear map. It leaves
$$
 \frac{|z_1-z_2|}{|z_1-\bar z_2|}
$$
invariant by cancellation of denominators. Hence even arbitrarily large common barrier transfer cannot amplify this quantity. At $d$ the port sends $z$ to $r=(ib+z+\varepsilon a)/(ib-z-\varepsilon a)$. The invariant becomes $|r_1-r_2|/|1-r_1\bar r_2|$. The last denominator is at most two, proving the high-energy bound $C_n(h/\sqrt E)^n$. Combining the two ranges proves the theorem.

## Optional extension to scattering at infinity

For these Schwarzschild outer ends the same conclusion holds for the common exterior flux-normalized reflection coefficients at **all propagating frequencies** $\omega>\mu$, using the same incoming and outgoing phase origins for the pair. At high energy the common transfer argument applies to the asymptotic bases of [barrier.md](barrier.md). Indeed their conjugate columns preserve the same invariant by passage to the limit from a finite radius, at each fixed energy and degree. No uniform estimate on the size of this transfer is required.

At low energy normalize incoming flux to one in the current $h\operatorname{Im}(\bar v v')$, so $F(-\infty)\le2\sqrt E$. For $\mu=0$ the potential decreases from the maximum to zero, with $F(+\infty)\le4\sqrt E$. The same virial proof applies. For $\mu>0$ it is important that the potential can turn upward far out. Use the areal radius $r$ temporarily and $f=1-2M/r$. The exact tail is
$$
 U_h=f(r^{-2}+h^2\mu^2+2Mh^2/r^3).
$$
Up to $r_h=3/(4Mh^2\mu^2)$ its derivative remains negative beyond the peak. In fact $r^3\partial_r U_h=-2+6M/r+2Mh^2\mu^2 r+O(h^2/r)$ there for large $r$, and the bounded region is covered by strict slope and peak concavity as before. On $r\ge r_h$, $P=\sqrt{E-U_h}$ satisfies
$$
 P^2\asymp E-h^2\mu^2+h^2/r,\qquad
 |\partial_x^j P|\le C P r^{-j},\quad j=1,2.
$$
Indeed $1/r\le 4Mh^2\mu^2/3$ leaves a positive fraction of $2Mh^2\mu^2/r$ after subtracting the inverse square term. Differentiate the explicit tail, with $\partial_x=f\partial_r$. The flux columns $P^{-1/2}\exp(\pm i\int P\,dx/h)$ and their derivatives now give coefficient variation bounded in integral by
$$
 Ch\int_{r_h}^\infty\frac{dr}{P r^2}\le C\int_{r_h}^\infty r^{-3/2}\,dr=O(h),
$$
by the same variation formula as (3) of barrier.md in physical coordinates. This estimate is uniform down to the open propagation threshold. The coefficients have bounded limits at infinity by flux normalization and $|r_{\rm refl}|\le1$, so are bounded at $r_h$ by Gronwall. Thus $|v|\le C P^{-1/2}$, $|hv'|\le C P^{1/2}$ there, using $h/(rP)=O(r^{-1/2})$. Consequently $F(r_h)\le CP\le C\sqrt E$, allowing the virial proof to stop there. It gives flank integrals bounded by $C\sqrt E$ in both mass cases. The scaled Wronskian has magnitude twice the reflection difference in the common unit-flux basis at infinity, yielding $C\sqrt E \exp(-2\eta/h)$ as before. This argument does not cover evanescent exterior channels.

## Scope and precedent

The unique maximum here does not determine a vacuum path from it to the horizon. Scalar sensitivity at low angular degree, including the massless monopole, is compatible with this theorem. The claim is stronger than matching a power curve near its transition, but does not give exact equality at any finite angular degree. The constants can deteriorate with $K$. The proof needs the left slope or a replacement excluding resonant trapping. In particular a second maximum separated by a well would break the sign argument.

For related fixed-energy insensitivity to modifications behind a barrier under resonance assumptions see [L. Michel, Canadian Journal of Mathematics 56 (2004)](https://www.math.u-bordeaux.fr/~lamichel/publi/Mi_CanJMath.pdf). Uniform low-energy semiclassical scattering and applications to black holes have substantial prior literature, including [exponential tails](https://arxiv.org/abs/1105.4221) and [inverse-square tails](https://arxiv.org/abs/0804.2282). The multiplier, local logarithmic derivative expansion and flux geometry used here are classical tools. This argument does not establish priority.
