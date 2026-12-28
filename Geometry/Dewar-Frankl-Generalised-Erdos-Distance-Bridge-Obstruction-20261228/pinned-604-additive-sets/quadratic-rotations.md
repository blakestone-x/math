# A uniform count for rotations in imaginary quadratic fields

**28 December 2026 · Proposed lemmas for independent review**

[Plane guide](README.md) · [Application to affine grids](affine-translates.md) · [Checks](check_quadratic_rotations.py) · [Output](quadratic-rotations-results.txt)

## 1. Two bounds for the same set of rotations

Let $K$ be imaginary quadratic with absolute discriminant $\Delta$ and full ring of integers $\mathcal O$. Let $u\in K$ satisfy $u\bar u=1$. Write $q=q(u)$ for the norm of its reduced denominator ideal. This is the least positive integer clearing $u$ into $\mathcal O$. Indeed valuations on inert and ramified primes are zero, and the valuations on the two sides of a split prime are opposite. Thus $q$ is a product of split prime powers, each with a sign specifying the denominator side. Put
$$
               A=A(u)=q\,N(1-u)\in\mathbb Z_{>0}\quad (u\ne1).
$$
Here $N$ on elements is the field norm. The denominator ideal of $1-u$ equals that of $u$ by the valuation rule for a negative valuation, and $A\le4q$. Write $\omega$ for the number of distinct rational prime factors.

For $U\ge 3$ let $\mathcal R(U)$ consist of the rotations $u\ne1$ with all prime factors of $q$ at most $U$. Use $v=1/\log U$. Two bounds needed in the [application](affine-translates.md) are, for any fixed $C\ge1$ and sufficiently large $U$,
$$
 \begin{aligned}
   \sum_{u\in\mathcal R(U)}\frac{C^{\omega(q)}}{q^{1-3v}}
                 &\ll_C (\log U)^{O_C(1)},                                \tag{1}\\
   \sum_{\substack{u\ne\pm1\\u\bar u=1,\ u\in K}}
     \frac{C^{\omega(A)}}{q^{1+v}}
                 &\ll_C \Delta^{-1/8}(\log U)^{O_C(1)}.                    \tag{2}
 \end{aligned}
$$
The second sum has **no** prime cutoff. Neither bound requires the denominator ideal to be principal. The field can vary.

For (1), at most six rotations have a given signed ideal since their ratios are units. The Euler product is bounded by six times
$$
               \prod_{p\le U}\left(1+2C\sum_{r\ge1}p^{-r(1-3v)}\right).
$$
Use $p^{3v}\le e^3$ and $3v<1/2$, then the reciprocal prime bound. Requiring a specified prime $p\le U$ to divide $q$ gains a further factor $O_C(1/p)$. These are the estimates of [Intermediate widths (8)](../pin-couplings/intermediate.md) in this setting.

## 2. The saving in the discriminant

For nonreal $u$ write
$$
      u=w/\bar w,\qquad w=a+b\tau\in\mathcal O,\qquad
      \mathcal O=\mathbb Z+\mathbb Z\tau,\quad
      \tau=(t+i\sqrt\Delta)/2,\quad t\in\{0,1\},
$$
with $\gcd(a,b)=1$. One may start with $1+u$, clear denominators and remove integer content. In particular $b\ne0$. The ideal $(w)+(\bar w)$ can contain in its factorization only ramified primes, each to exponent at most one. Indeed a common split factor forces both sides into $(w)$, an inert factor itself is rational, and the square of a ramified prime is rational. All three are excluded by primitivity. Consequently if $g$ denotes the norm of this common divisor, then
$$
 g\mid\Delta,\qquad g\mid(2a+tb),\qquad
 q=N(w)/g,\qquad A=\Delta b^2/g .                                         \tag{3}
$$
The trace divisibility follows by reducing $w+\bar w$ at every ramified factor. Also $q\ge\sqrt\Delta/2$ since the nonreal integer $qu$ has imaginary part of magnitude at least $\sqrt\Delta/2$ and modulus $q$.

In $q\le Z$, for a fixed $g\mid\Delta$, we have $1\le |b|\le2\sqrt{Zg/\Delta}$, and for each such $b$ there are $O(1+\sqrt{Z/g})$ choices of $a$ by the trace bound and divisibility. Use
$$
  \sum_{1\le j\le L} B^{\omega(j)}
                \ll_B L(\log(2L))^{O_B(1)}\qquad(B\ge1,\ L\ge1)
$$
by expanding over squarefree divisors. By (3) we can bound the weight $C^{\omega(A)}$ by $C^{\omega(\Delta)}C^{\omega(|b|)}$. Thus for every fixed $\xi>0$ the count with this weight is
$$
   \ll_{C,\xi}
      \Delta^\xi(\sqrt Z+ Z/\sqrt\Delta)(\log(2Z))^{O_C(1)},
$$
using the elementary divisor estimate on $\Delta$. If nonempty then $Z\ge\sqrt\Delta/2$. Taking $\xi=1/8$ gives an upper bound $O_C(\Delta^{-1/8} Z(\log(2Z))^{O_C(1)})$. Dyadic summation gives (2).

In particular Cauchy–Schwarz with (1) and (2) at $C^2$ gives
$$
 \sum_{\substack{u\in\mathcal R(U)\\u\ne-1}}
          C^{\omega(q)+\omega(A)}q^{-1+v}
           \ll_C \Delta^{-1/16}(\log U)^{O_C(1)} .                         \tag{4}
$$
The real rotation $-1$ can be included without the saving since $q=1,A=4$. This loss on the real term is necessary. For large $\Delta$ the saving in (4) allows us to leave primes through a small fixed power of $\Delta$ untested when the variation of the input probabilities is small.

## 3. Prescribed orders and congruences

Suppose we require signed denominator powers of total log norm $E$ and require $u\equiv1$ on both sides at other split primes through powers of product $f=e^F$. For $q\le e^P$ there are $O(1+e^{P-E-F})$ solutions. Indeed the quotient of two solutions has denominator norm at most $e^{2(P-E)}$ by cancellation. For distinct solutions its difference from one has norm at least $f^2 e^{-2(P-E)}$, since the numerator ideal is divisible by $(f)$. This gives separation at least $e^{E+F-P}$ on the circle.

It follows that [Drift (19)](../pin-couplings/drift.md) holds with $A$ in place of $N(\beta-\alpha)$. More explicitly, for $0<\lambda<1/2$, $P_0\ge0$, sum over the prescribed subset of $\mathcal R(U)$ with $\log q\ge P_0-\log4$. Then
$$
  \sum \frac{C^{\omega(q)+\omega(A)}}{q}
         \ll_{C,\lambda}(\log U)^{O_{C,\lambda}(1)}
                 \exp(-(1-\lambda)\min(P_0,E+F)).
$$
Indeed the sum of $q^{-1-v'}$, $v'=\lambda v/(1-\lambda)$, is $O(e^{-P_0}+(1+1/v')e^{-E-F})$ by separation in unit log bins. Interpolate by Hölder against (4) with $C$ replaced by $C^{1/\lambda}$, including the separate real term.

At an unchanged split prime the two orders of $1-u$ agree since the multipliers are reciprocal units there. Thus simultaneous singular prescriptions through powers of product $f$ require $f^2\mid A$. The determinant costs in the symmetric integral at nonsplit primes also use only the norm of $1-u$ there. Their product is bounded by a fixed power of $A$.

Run [the diagnostic](check_quadratic_rotations.py) and compare to [the recorded results](quadratic-rotations-results.txt). It tests the arithmetic and spacing, including examples with nonprincipal denominator ideals. These finite tests do not verify the asymptotic estimates.
