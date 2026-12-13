# Exponential stabilization of the clamped wall action

**AI-assisted proof proposal for independent review, 13 December 2026.** The proof pairs opposite exponential weights and uses one integral operator on two different inputs. It requires no inverse Fourier multiplier. The comparison is finite in the variation parameter and applies to near minima, so the radius set need not be closed. The [Fourier reconstruction](FOURIER-RECONSTRUCTION.md) develops the same weight and pairing by a separate argument for lattice radii.

## Theorem

Let $\mathbb N_{>0}\subseteq\Lambda\subseteq[1,\infty)$, and allow arbitrary finite lists of radii $k_i\in\Lambda$ and real profiles $w_i\in H^2_0(0,1)$ with clamped endpoints. Repeated radii are allowed. Define
$$
 E_i=\int_0^1(k_i^{-2}|w_i''|^2+2|w_i'|^2+k_i^2|w_i|^2),\quad
 J_T=\tfrac18\sum_i E_i+\int_0^1\frac{dr}{e^{-T}+\sum_i w_i(r)^2},\quad
 P(T)=\inf J_T .
$$
Then there are a finite $C_*$ and a constant $c>0$ such that
$$
 P(T)=4T+C_*+O(e^{-cT})\qquad(T\to\infty).
$$
The exponent is existential. No equality of $C_*$ between different radius sets is asserted.

For the stochastic transport problem in [the earlier action proof](../action-rate/PROOF.md), §7, take $\Lambda$ to be the lengths of nonzero horizontal lattice vectors. Write $M(B)$ for the optimal flux with conductivity $I+\frac12\sum_j u_j\otimes u_j$ and total integrated squared gradient at most $B^2$ on the normalized periodic slab of unit height. Put
$$
 b_{\rm phys}=B^2/2,\qquad Ue^U=b_{\rm phys}\exp(C_*/4-1)/16,\qquad U>0 .
$$
For some $\epsilon>0$ the theorem gives
$$
 \frac{b_{\rm phys}}{M(B)}=32U(U+2)+O(B^{-\epsilon}),\qquad
 \frac{B}{16\sqrt{M(B)}}=\tfrac12\sqrt{U^2+2U}+O(B^{-\epsilon}).
$$
This remainder compares to the full Lambert expression. A finite expansion of that expression in logarithms introduces its own larger truncation error.

## The interior estimate

We use [the earlier action proof](../action-rate/PROOF.md), §§1–2, for the definitions and preliminary bounds, §§3–4 for the comparison between two lengths, and §§6–7 for the convergence and fixed-budget arguments. The following estimate replaces §5.

For any finite list satisfying $J_T\le P(T)+e^{-T}$, let
$y_i=\log k_i$ and use the preceding $E_i$. On either wall use $x=-\log r$,
$\ell=\log 2$, $I=[\ell,T]$, $p=(1-2e^{-x})^2$, $v_i=w_i^2/r$,
$v=\sum v_i$ and $a=v+e^{x-T}$. Extend $p^2v_i$ by zero below $\ell$.
Put
$$
 d_i=E_i/8-\sum_{\rm walls}\int_\ell^\infty p^2v_i\,dx .
$$
We show, with absolute positive constants,
$$
 \sum_{T/4\le y_i\le 3T/4} d_i+
 \sum_{\rm walls}\sup_{T/4\le x\le 3T/4}|v(x)-1|
 \le Ce^{-cT}.                                                   \tag{A}
$$
The same proof gives this estimate on $[\theta T,(1-\theta)T]$ for
each fixed $0<\theta<1/2$, with constants depending on $\theta$.

The input estimates are $d_i\ge0$, $\sum d_i\le C$,
$\sup_j\sum_{j\le y_i\le j+1}E_i\le C$, $v_i\le CE_i e^{-|x-y_i|}$,
$v\le C$, a uniform positive lower bound on $a$ on the half-line, and
uniform $C^{0,1/2}$ bounds on $v,a$ on $I$. In addition, for
$z=k_i r$, $f_i(z)=\sqrt{k_i}\,p w_i$ extended by zero and
$u(z)=z^2e^{-z}/\sqrt2$, the half-line energy projection coefficient
$\gamma_i$ satisfies
$$
 \mathcal E(f_i)+\gamma_i^2\le CE_i,\qquad
 \mathcal E(f_i-\gamma_i u)\le C d_i .
$$
Here $\mathcal E(f)=\int_0^\infty (|f''|^2+2|f'|^2+|f|^2)$ and $\gamma_i=\langle f_i,u\rangle_{\mathcal E}$ may differ between the walls. The second bound follows by summing the half-line gap over the two walls and using that localization cannot increase their combined energy. This is (3)–(4) of the earlier action proof.

On each wall define
$$
 \begin{split}
 K(s)&=4e^{-3s-2e^{-s}},\qquad
 \lambda=\sum_i(\gamma_i^2/8)\delta_{y_i}-dy,\\
 h_i(s)&=(p^2v_i)(y_i+s)-\gamma_i^2 K(s)/8,\qquad
 W=p^2v-1=K*\lambda+\sum_i h_i(x-y_i).
 \end{split}
$$
Here $\int K=1$. Set $M_i=\sqrt{E_i d_i}$. Then
$$
 |h_i(s)|\le C M_i e^{-|s|},\qquad |h_i'(s)|\le C M_i .           \tag{B}
$$
Indeed $h_i=b_{f_i-\gamma_i u}b_{f_i+\gamma_i u}$ for
$b_f(s)=f(e^{-s})e^{s/2}$. Clamping gives
$|b_f|+|b_f'|\le C\sqrt{\mathcal E(f)}e^{-s}$ for $s\ge0$.
For $s<0$, the uniform one-dimensional Sobolev bounds for $f,f'$ give
$|b_f|\le C\sqrt{\mathcal E(f)}e^{s/2}$ and
$|b_f'|\le C\sqrt{\mathcal E(f)}e^{-s/2}$.

## Finite variation

Let $S=T/2$, $0<\beta\le1/32$, $\rho=e^{-\beta S}$, and
$$
 m(x)=\frac{1}{e^{\beta(x-S)}+e^{-\beta(x-S)}},\qquad
 m_i=m(y_i),\qquad D=\sum_i m_i d_i .
$$
In particular $m(y)\le m(x)e^{\beta|y-x|}$. On each wall take
$$
 G=K*(m\lambda)+\sum_i m_i h_i(x-y_i)=p^2 v_m-K*m,\qquad
 v_m=\sum_i m_i v_i .
$$
On $I$ put $A=(a+1)/a^2$ and extend it constantly at either end.
Then $A\ge c_0>0$ and $\|A\|_{C^{0,1/2}}\le C$ uniformly. We claim
$$
 D+\sum_{\rm walls}\int_{\mathbb R} A W G\le C\rho/\beta .          \tag{C}
$$

Multiply each old square by $1-\tau m_i$, $0<\tau\le1/2$. Add on
each half the profiles $\sqrt8e^{-y/2}u(e^y r)\chi(r)$ with squared
amplitude measure $\tau m(y)\,dy$ for $y\ge0$, rounding the cost
radius to a nearest positive integer. Take $\chi$ smooth, one up to
$1/4$ and zero near $1/2$. Each added profile costs $O(e^{-y})$ in
$d$ by the exponential cutoff tail, the relative rounding error, and
$\int e^{-s}K(s)\,ds<\infty$. Thus the new cost in $d$ is
$O(\tau\rho)$ since $m(y)\le\rho e^{\beta y}$. The continuum is a
valid upper comparison at fixed $T,\tau$ by truncation and finite
quadrature of the profiles and costs, splitting at rounding jumps.
The energy tail is integrable. The density in the original $r$ variable
converges in $L^1$ by the energy bound and the reciprocal there is
Lipschitz for fixed molecular floor.

Write $\widetilde G=v_m-\chi^2K*(m\mathbf1_{[0,\infty)})$. The new
denominator on the wall is $a-\tau\widetilde G\ge a/2$. Also
$|G|+|\widetilde G|\le Cm$ on $x\ge\ell$ by the unit energy
bound and exponential envelopes, and $|G|\le Cm$ on all of $\mathbb R$.
The energy change is
$-\tau D-\tau\sum_{\rm walls}\int_\ell^\infty p^2\widetilde G+O(\tau\rho)$.
For the reciprocal use
$$
 (a-\tau\widetilde G)^{-1}=a^{-1}+\tau\widetilde G/a^2+
 \tau^2\widetilde G^2/(a^2(a-\tau\widetilde G)).
$$
The reciprocal change is
$\tau\sum_{\rm walls}\int_\ell^\infty a^{-2}\widetilde G+O(\tau^2/\beta)$
by the floor and $\int m^2\le C/\beta$. Near optimality therefore gives
$$
 D+\sum_{\rm walls}\int_\ell^\infty(p^2-a^{-2})\widetilde G
 \le C\rho+C\tau/\beta+e^{-T}/\tau .
$$
Choose $\tau=e^{-T/2}$. For $x\ge\ell$ one has
$|\widetilde G-G|\le Ce^{-x}m(x)$ by the omitted left tail of the
convolution and the cutoffs. On $I$,
$$
 p^2-a^{-2}-AW=p^2-1+A[(1-p^2)v+e^{x-T}] .
$$
The resulting errors cost $O(\rho)$ by integrating against $m$.
The complement of $I$ costs $O(\rho/\beta)$ since $W$ is bounded
and $\int_{\mathbb R\setminus I}m\le C\rho/\beta$. This proves (C).

## One operator, two inputs

Write $K_\pm(s)=e^{\pm\beta s/2}K(s)$ and
$h_{i,\pm}(s)=e^{\pm\beta s/2}h_i(s)$. For each sign $\sigma=\pm1$ put
$$
 d\nu_\sigma(y)=e^{\sigma\beta(y-S)/2}m(y)\,d\lambda(y),\qquad
 c_{\sigma i}=e^{\sigma\beta(y_i-S)/2}m_i ,
$$
$$
 F_\sigma=K_+*\nu_\sigma+\sum_i c_{\sigma i}h_{i,+}(x-y_i),\qquad
 H_\sigma=K_-*\nu_\sigma+\sum_i c_{\sigma i}h_{i,-}(x-y_i).
$$
These signed measures have finite total variation. Direct multiplication
gives the four identities
$$
 F_+=e^{\beta(x-S)/2}G,\qquad H_-=e^{-\beta(x-S)/2}G,\qquad
 W=e^{\beta(x-S)/2}H_+ + e^{-\beta(x-S)/2}F_-,
 \qquad WG=F_+H_+ + F_-H_- .                                   \tag{D}
$$
The third uses $m(y)(e^{\beta(y-S)}+e^{-\beta(y-S)})=1$. The two
pairings in the fourth have exactly the same form.

Let $b=3-\beta/2$, and define
$$
 C_\beta=\left(\int_0^\infty (1-e^{-2u})u^{-1-\beta}du\right)^{-1},
 \qquad
 Lf(x)= C_\beta\int_0^\infty
 \frac{f(x)-(1+u)^{-b} f(x-\log(1+u))}{u^{1+\beta}}\,du .
$$
Integration by parts gives $C_\beta=2^{-\beta}\beta/\Gamma(1-\beta)$. Splitting the normalizing integral at one also shows $C_\beta\asymp\beta$.
Since $(1+u)^{-b}K_+(x-\log(1+u))=K_+(x)e^{-2ue^{-x}}$,
rescaling $u$ gives exactly
$$
 L K_+=K_- .                                                    \tag{E}
$$
For estimates set $\tau_s f(x)=f(x-s)$. Then
$$
 L=a_\beta I+\int_0^\infty \kappa_\beta(s)(I-\tau_s)\,ds,\quad
 \kappa_\beta(s)=C_\beta e^{-(b+\beta)s}(1-e^{-s})^{-1-\beta},
$$
where the jump kernel is a scaled Lamperti-stable density as described in [the prior-art note](PRIOR-ART.md). The factor $2^{-\beta}$ comes from the 2 in the profile exponential. The constant term is $a_\beta=C_\beta\int_0^\infty(1-(1+u)^{-b})u^{-1-\beta}du
=1+O(\beta)$. For this estimate subtract the normalizing
integrand, using $O(u)$ near zero and $O(u^{-2})$ at infinity
for the difference of the numerators. In particular
$$
 \int_0^\infty \kappa_\beta(s)e^{s/4}\min(\sqrt{s},1)\,ds\le C\beta .
                                                                    \tag{F}
$$

By (B), for $0<s\le1$,
$$
 |h_{i,+}(x)-h_{i,+}(x-s)|
 \le CM_i\min(e^{-(1-\beta/2)|x|},s e^{\beta|x|/2})
 \le CM_i \sqrt{s}\, e^{-|x|/4}.
$$
For $s\ge1$ the same difference is at most
$CM_i e^{s/4}e^{-|x|/4}$ by (B). Therefore (F) and
$|h_{i,-}-h_{i,+}|\le C\beta M_i e^{-|x|/4}$ imply
$$
 |h_{i,-}(x)-L h_{i,+}(x)|\le C\beta M_i e^{-|x|/4}.             \tag{G}
$$
These bounds also justify all operator integrals in $L^2$. Indeed
the $L^2$ translation increments of $h_{i,+}$ are $O_i(\sqrt{s})$
at zero. Those of $K_+*\nu_\sigma$ are $O_\sigma(s)$ by
$K_+'\in L^2$ and finiteness of $\nu_\sigma$. Thus $L$ commutes
with this convolution by absolute integrability in $L^2$.

Consequently $H_\sigma=L F_\sigma+R_\sigma$, where (G) gives
$$
 |R_\sigma(x)|^2\le C\beta^2
 \left(\sum_i E_i e^{-|x-y_i|/4}\right)
 \left(\sum_i c_{\sigma i}^2 d_i e^{-|x-y_i|/4}\right).
$$
The first sum is uniformly bounded by the unit energy bounds,
and $c_{\sigma i}^2\le m_i$ since $e^{\sigma\beta(y_i-S)}m_i\le 1$. Thus $\|R_\sigma\|_2\le C\beta\sqrt D$.

For real $f=F_\sigma$, completing the square gives
$$
 2\int A f(f-\tau_s f)
 =\int A|f-\tau_s f|^2+\int(A(x)-A(x+s)) f(x)^2\,dx .
$$
By Hölder continuity and (F),
$$
 \int A f Lf\ge (c_0-C\beta)\|f\|_2^2 .
$$
Using (C), (D) and $N^2=\sum_{\rm walls,\sigma}\|F_\sigma\|_2^2$
now gives $D+(c_0-C\beta)N^2\le C\rho/\beta+C\beta\sqrt D N$.
The constants in the two error terms containing $N$ are independent of the length, the profile count and $\beta$. Fixing a sufficiently small positive $\beta$ and absorbing the mixed term yields
$$
 D+N^2\le C_\beta' e^{-\beta T/2}.                              \tag{H}
$$

## From the pairing to the actual density

For any smooth compactly supported test $\varphi$ one has
$\|L^*\varphi\|_2\le C\|\varphi\|_{H^1}$ by the translation
formula and $\|\varphi-\tau_{-s}\varphi\|_2\le
\min(s\|\varphi'\|_2,2\|\varphi\|_2)$. Hence (H) bounds
$|\langle H_+,\varphi\rangle|\le C_\beta' e^{-\beta T/4}
\|\varphi\|_{H^1}$. The same bound holds for $F_-$.
For a nonnegative unit-integral smooth bump of radius $\delta\le1$
centered at $x_0\in[\theta T,(1-\theta)T]$, multiplication by
either exponential in (D) gives an $H^1$ norm bounded by
$C\delta^{-3/2}e^{\beta(1/2-\theta)T/2}$. Uniform Hölder
continuity of $W$ on $I$ therefore implies
$$
 |W(x_0)|\le C_\beta'(\delta^{1/2}
                +\delta^{-3/2}e^{-\beta\theta T/2}) .
$$
Choose $\delta=e^{-\beta\theta T/4}$. Since $1-p^2=O(e^{-\theta T})$
here, this controls $v-1$ exponentially. Also
$m_i\ge\tfrac12 e^{-\beta(1/2-\theta)T}$ on the given band.
This proves (A) and its extension.

## Passing to the value and budget

Let $\Delta_T$ denote the measure called $D$ in [the earlier action proof](../action-rate/PROOF.md), §§2–6. It is the sum of the half-line residual energies placed at $y_i$ over both walls, plus the two densities $\mathbf1_I(a-1)^2\,dx$. Its total mass is bounded. Since the residual energy is at most $C d_i$ at either wall and $e^{x-T}$ is exponentially small on the band, (A) with $\theta=5/32$ gives
$$
 \Delta_T([5T/32,27T/32])\le C e^{-cT}.
$$
The factor $T$ from integrating the squared uniform bound is absorbed by reducing $c$. This improves (15) of that proof.

For any target length $T'\in[T/2,2T]$, take cuts $Z=T/5$ and $V=4T/5$ in its comparison (11), writing $V$ for the second cut. The translated cut $V'=T'-T/5$ satisfies $V'-Z\ge T/10$. Both original cuts are at distance $7T/160$ from the complement of this band. Hence, for either $q=Z$ or $q=V$,
$$
 \int_{\mathbb R}\exp[-(|x-q|-10\log T)_+/8]\,d\Delta_T(x)
 \le C e^{-cT}
$$
by the improved interior estimate and the total mass bound. Drop the nonpositive term in the comparison to obtain
$$
 P(T')-4T'\le P(T)-4T+O(e^{-cT}).
$$
Reverse using a near minimizer at $T'$ to get the absolute difference estimate, with a possibly smaller exponent. Chaining along successive doublings and a last partial step yields the same bound uniformly for all $T'\ge T$, proving convergence and the stated action rate.

For completeness, take $T=U-C_*/4+1$ so $b_{\rm phys}=16Ue^T$. By the Fourier reduction and scaling in §7 of the earlier action proof,
$$
 b_{\rm phys}/M(B)=16U\inf_{X=2U}R_T,\qquad
 X=\sum E_i/8,\quad R_T=J_T-X .
$$
Let $\eta=C e^{-cT}$ bound the action remainders on $[T-1,T+1]$ and the error of a near minimizer at $T$. Since $P(T)=4U+4+O(\eta)$, the constrained infimum is at least $2U+4-O(\eta)$. For a near minimizer with cost $X$ and resistance $R$, rescale the squares by $e^{-s}$ to get $P(T+s)\le e^{-s}X+e^sR$. Testing both signs of $s=\sqrt{\eta/T}$ and using $X+R=O(T)$ gives $|R-X-4|\le C\sqrt{T\eta}$. Hence $X=2U+O(\sqrt{T\eta})$, $R=2U+4+O(\sqrt{T\eta})$. Rescaling the squares by $2U/X$ gives resistance at most $R\max(1,X/(2U))$. This proves the asserted fixed-budget estimate after reducing the exponent, since $T\sim2\log B$. The normalized expression follows by taking a square root.
