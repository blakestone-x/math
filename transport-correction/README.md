# Tighter bounds for the finite correction in stochastic heat transport

**12 December 2026 · AI-generated proof supplement for independent review**

[Original model](../stochastic-wall-transport/paper/Heat-Transport.pdf) · [Limit proof](../transport-extensions/asymptotics/limit.md) · [Degree-five update](degree5/README.md) · [Optimal weight proof](weight.md) · [Review and next steps](../notes/Heat-correction-2026-12-12.md) · [Unit compact-interior theorem](unit-interior-gap/README.md) · [Three-halves improvement](three-halves-interior-gap/README.md) · [Coefficient-two improvement](two-interior-gap/README.md) · [Universal Hermite continuation](hermite-complementarity/README.md)

## Statement

Take the slab, normalization and gradient budget of the original model. Write $S(B)$ for the optimal flux. Conditional on the companion existence argument, the constant

$$
 c_* = \lim_{B\to\infty}\left[\frac{B}{16\sqrt{S(B)}}-\log B+\tfrac12\log\log B\right]
$$

satisfies

$$
 \boxed{-2.529060670<c_*<-2.445.}
$$

The preceding enclosure was $(-2.581853,-2.4249)$; an earlier one was $(-2.629965,-2.2595)$. The new upper endpoint comes from the degree-five construction below. The endpoints bound a limit. Substitution into the asymptotic formula at a specified finite budget requires a separate remainder estimate.

The improvement uses both sides of the optimization. We change the weight in a two-wall inequality and prove the best possible lower estimate within a specified class. On the construction side we discard the first seven harmonics of a consecutive family, change each profile, adjust the energy at the center and retune the relation between the frequency cutoff and molecular floor. The gradient cost in this problem is distinct from the fixed-shape setting of [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078).

## Coefficient-two compact-interior lower update

The stronger [directed continuum certificate](two-interior-gap/README.md) proves

$
R_k(w)\ge2\int_{1/3}^{2/3}w^2\,dz
\qquad(k\ge1\text{ real}).
$

A strict projected low branch, 24-cell continuum bridge and exact high
multiplier argument cover every real frequency. The primary 300-digit
directed recurrence passes all 48 endpoint matrices; a structurally
independent explicit-Schur implementation replayed every endpoint and a
hostile audit separately checked the worst cells with outward arithmetic.
Conditional on correction-limit existence and physical identification, two
independent 65,536-band calculations give $c_*>-2.529060670$. External review
and formal verification remain pending.

The formerly inherited universal Hermite-complementarity step is now proved in a [standalone continuum theorem](hermite-complementarity/README.md). A fresh referee independently checked the negative-mass, singular-wall, zero-trace, density and fixed-space Loewner branches against the production matrices. The application still separately imports its exact wall-cell identification, potential envelopes, endpoint matrix certificates and transport normalization.

## Three-halves compact-interior lower update

The strengthened [directed continuum certificate](three-halves-interior-gap/README.md) proves

$
R_k(w)\ge\frac32\int_{1/3}^{2/3}w^2\,dz
\qquad(k\ge1\text{ real}).
$

A strict projected low branch, fifteen-cell continuum bridge and exact high
multiplier argument cover every real frequency. Two directed implementations
pass all 30 endpoint matrices at 160-digit precision; the hostile review
rejected an insufficient 100-digit draft before release. Conditional on
existence and physical identification of the correction limit, direct
pointwise minimization gives $c_*>-2.540391220$. External review and formal
verification remain pending.

## Unit compact-interior lower update

For the residual form associated with the frozen optimal weight, the
[new continuum certificate](unit-interior-gap/README.md) proves

$
R_k(w)\ge\int_{1/3}^{2/3}w^2\,dz
\qquad(k\ge1\text{ real}).
$

The proof combines a strict projected low branch, a thirteen-cell directed
Hermite-complementarity bridge and an exact high-frequency multiplier
argument. Two independent implementations replay all 26 endpoint matrices,
and a separate hostile audit checks the continuum transfer and both range
junctions. Inserting this theorem into the inherited 512-band correction
chain gives $c_*>-2.552682487$. The theorem itself remains conditional on its
listed analytic inputs; the endpoint also imports the complete insertion and
limit passage. No external review or formalization has occurred.

## Degree-five upper update

For every integer $k\ge5$, the new construction uses a reflected pair
$2kz^2(1-z)^2P(z)e^{-kz}$ with
$P(z)=1+11z/4-16z^2+136z^3-321z^4+330z^5$, plus a central profile
$2\sqrt6\,z^2(1-z)^2$ and molecular scale $9/(16n)$. The
[full derivation](degree5/README.md), [exact rational checker](degree5/certify_degree5.py),
[fresh adversarial reconstruction](degree5/degree5-fresh-audit.md) and
[second objection review](degree5/degree5-objection-review.md) support
$c_*<-2.445$. This remains conditional on the companion existence and
inner--outer limiting argument.

## Lower estimate and a failed stronger inequality

Use inward coordinate $t$ at each plate, $u=t(1-t)$, and let $a(t)+a(1-t)=1$. For the energy $E_k$ of a clamped profile the [weighted identity](weight.md) gives $E_k\ge8\int H_a^2w^2$ when $a$ is nonnegative, decreasing and concave on the left with the indicated symmetry. The signed derivative in

$$
 H_a^2=\sum_{t=z,1-z}\left(\frac{a(t)}{t^2}+\frac{a'(t)}{2t}\right)
$$

matters. For $a(t)=1-3t^2+2t^3$ the result is $z^{-2}+(1-z)^{-2}-7$. An early trial used the opposite derivative sign and predicted a constant of $-1$. This fails for $k=5$, $w=z^2(1-z)^2$, for which direct integration gives

$$
 E_k-8\int_0^1 [z^{-2}+(1-z)^{-2}-1]w^2\,dz=-157/5250.
$$

For an elementary replacement use $b=39/25$, $r_0=(1-1/b)/2$. Let $a$ equal one before $r_0$, decline linearly with slope $-b$ to zero at $1-r_0$, and remain zero. In the weighted identity $a''$ is then a pair of point masses. The combined contribution is nonnegative by $r_0^{-2}>(1-r_0)^{-2}$. Equivalently one may approximate the corners by symmetric smoothing. With $A=(2-b)/8$ and $D=1+5b/2$, the pointwise minimization in the [limit proof](../transport-extensions/asymptotics/limit.md) gives

$$
 c_*\ge -3\log2+\frac12\left[\log r_0+
 \int_0^{1/2-r_0}\frac{\sqrt{A+Dy^2}}{1/4-y^2}\,dy\right].
$$

The integrand is convex as a product of nonnegative increasing convex functions on this interval. A 512-cell midpoint sum rounded down by integer square roots suffices for the simple bound. The [optimal choice](weight.md) adds a short non-affine transition and improves the bound slightly. More importantly it proves a limitation. In that class no choice can make the lower estimate exceed $-2.581852$. The unit compact-interior theorem above supplies additional information from those discarded nonnegative terms.

## Earlier upper estimate from a modified family

Recall $P(T)=\inf(E/8+R_T)$ with $q=\sum_i w_i^2$, $E=\sum_i E_{k_i}(w_i)$ and $R_T=\int_0^1(q+e^{-T})^{-1}dz$. The companion argument identifies $c_*=\lim(P(T)-4T)/8-3\log 2$. Put $\lambda=9/16$, $T=\log(n/\lambda)$. For every integer $8\le k\le n$ use two copies, one reflected, of

$$
 w_k(z)=2kz^2(1-z)^2(1+3z)e^{-kz}.
$$

Add a single profile $2\sqrt{34}z^2(1-z)^2$ at $k=5$. These choices are feasible in every horizontal dimension by the phase-pair construction. Integrating $(w_k''/k-kw_k)^2/8$ gives

$$
 d_k=\frac{P_0(k)-e^{-2k}Q_0(k)}{2k^7},
$$

where the descending coefficient lists are

$$
 P_0=(2,6,-51,-180,3240,-13500,20250),\quad
 Q_0=(32,264,1569,6300,16740,27000,20250).
$$

This integration is also checked in [check.py](check.py). Thus $E/16=\log n+E_0+o(1)$, where

$$
 E_0=\frac{247\cdot34}{250\cdot36}
 +\lim_{n\to\infty}\left[\sum_{k=8}^n d_k-\log n\right].
$$

Define $S_8(r)=\sum_{k\ge8}k^2 e^{-2kr}$ and $G(t)=(1+2t+2t^2)e^{-2t}$. Write

$$
 V(r)=4r^3(1-r)^4[34+(1+3r)^2S_8(r)+(4-3r)^2 S_8(1-r)],
$$

$$
 A_0=\int_0^{1/2}(V^{-1}-1)\frac{dr}{r},\qquad
 I_\lambda=\int_0^\infty\left(\frac1{\lambda+t(1-G(t))}-\frac{\mathbf1_{t\ge1}}t\right)dt.
$$

On either half $q/r$ is $V_n$, obtained by truncating the two sums at $n$. For fixed $M>1$ the substitution $t=nr$ on $[0,M/n]$ gives the limiting integral of $1/(\lambda+t(1-G(t)))$ up to $M$. Indeed the same-wall density tends to $4\int_0^t x^2e^{-2x}dx=1-G(t)$ by Riemann summation. The finitely omitted terms, central profile and opposite-wall contribution vanish there. The integrand in $dt$ is bounded by $1/\lambda$.

On $[M/n,1/2]$, $V$ is bounded away from zero and $V=1+O(r)$ near zero. Geometric summation bounds $V-V_n$ by $O((1+(nr)^2)e^{-2nr})$. Thus for sufficiently large $M$ replacing $V_n+\lambda/(nr)$ by $V$ in the reciprocal costs $O(1/M)$ after integration against $dr/r$. This gives $\log n-\log(2M)+A_0+o_n(1)+O(1/M)$ for the outer contribution. Letting $n$ and then $M$ tend to infinity gives $R_T/2=\log n-\log2+A_0+I_\lambda+o(1)$. Therefore

$$
 c_*\le\frac{E_0+A_0+I_\lambda-\log2-2\log(16/9)}4-3\log2.
$$

The numerical diagnostic is about $-2.42545127$. The certified claim uses a less negative number to allow for directed error.

## Arithmetic verification

The following commands assume Python 3 with assertions enabled. The first two need only the standard library. The third needs python-flint 0.9.0. The last uses SymPy and mpmath and is a symbolic and numerical comparison.

~~~sh
python3 sharp.py
python3 second.py
python3 weight.py
python3 check.py
~~~

1. [First exact check](sharp.py) and [output](certificate.txt). Take $N=65536$ cells per unit. Enclose $e^{1/N}$ by Taylor expansion through degree seven and twice the first omitted term as an upper remainder, then round powers outward with denominator $10^{28}$. Bound logarithms by the atanh series with a geometric remainder. For the energy omit the negative exponential terms. Since $H_N-\log N>\gamma$ for harmonic numbers $H_N$, the remaining tail of $d_k-1/k$ costs at most $3/N+405/N^4+10125/(6N^6)$ by integrating the positive polynomial terms.
2. To bound $V$ below set $x=e^{-2r}$. Then $S_8=x^8[(8-7x)^2+x]/(1-x)^3$. In particular $4r^3 S_8=(r/\sinh r)^3 e^{-13r}[(8-7x)^2+x]/2$. The bracket decreases in $x$ and is at least 2. On the first cell $V\ge(1-r)^4e^{-3r^2-13r}$ by the series for $\sinh r/r$. Hence $\log(1/V)\le18r$ and $1/V\le1+20r$ there. Later cells use lower endpoints for the increasing positive factors and upper endpoints for the decreasing ones. Choose the denominator endpoint of $(1/V-1)/r$ according to the sign.
3. The integrand before subtraction in $I_\lambda$ decreases, so the left sum up to 8 is an upper bound. Above 8 compare it with $1/(\lambda+t)$. The difference is at most $G(t)$ since $G(t)<1/2$ and $t\ge8$. The resulting tail bound is $-\log(137/128)+(163/2)e^{-16}$.
4. [Second exact check](second.py) and [output](second.txt). Here $N=32768$ with a degree-eight exponential table. For the first cell $V\ge(1-r)^4(1-3r^2-560r^3)$ by removing seven terms from the full series, so $1/V\le1+6r$. On later cells use $4r^3 S_8=(\cosh r)/(\sinh r/r)^3\cdot S_8/S_1$. The ratio $S_8/S_1$ decreases in $r$ since under weights proportional to $k^2 e^{-2kr}$ its derivative is minus twice the covariance of $k$ with the upper-tail indicator. This different factorization gives a tighter bound. The code rounds the inner tail up using $82e^{-16}-18/265$ and sums the central energy separately.
5. [Optimized lower check](weight.py) and [output](weight.txt). The [derivation](weight.md) gives the exact sign tests and explains why interval verification and the intermediate value theorem suffice. The final two output lines report strictly positive lower limits for the margins. [Numerical cross-check](crosscheck.txt) is separate from all three certificates.

These calculations verify the numerical endpoints given the analytic reduction. They do not establish the convergence argument by computation or formally verify the proof.
