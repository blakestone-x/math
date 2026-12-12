# A degree-five envelope improves the heat-transport correction bound

**12 December 2026 · internally reconstructed proof supplement; external review pending**

[Parent correction](../README.md) · [Exact checker](certify_degree5.py) · [Symbolic check](check_degree5.py) · [Fresh adversarial audit](degree5-fresh-audit.md) · [Second objection review](degree5-objection-review.md)

## Result

Conditional on the existence and normalization proved in
[`transport-extensions/asymptotics/limit.md`](../../transport-extensions/asymptotics/limit.md), the constant

$$
c_* = \lim_{B\to\infty}\left[
\frac{B}{16\sqrt{S(B)}}-\log B+\frac12\log\log B\right]
$$

obeys

$$
\boxed{c_*<-2.445.}
$$

The current public internal endpoint is $-2.4249$.  The exact rational checker
`certify_degree5.py` gives the diagnostic upper enclosure
$-2.445492758\ldots$.  The independent symbolic and high-precision check
`check_degree5.py` evaluates the same trial as $-2.4457937219886\ldots$.

## Explicit construction

Let

$$
P(z)=1+\frac{11}{4}z-16z^2+136z^3-321z^4+330z^5.
$$

For every integer $5\le k\le n$, use a profile and its reflection,

$$
w_k(z)=2kz^2(1-z)^2P(z)e^{-kz}.
$$

Add $2\sqrt6\,z^2(1-z)^2$ at radius five and put the molecular floor at
$9/(16n)$, so $T=\log(16n/9)$.  Every profile is clamped.  The standard
sine-cosine quadrature pairs realize this scalar construction by smooth
incompressible fields in every allowed horizontal dimension.

For one reflected pair, direct integration gives

$$
d_k=\sum_{j=1}^{15}\frac{a_j+e^{-2k}b_j}{k^j},
$$

with

$$
\begin{array}{c|rrrrrrrr}
j&1&2&3&4&5&6&7&8\\ \hline
a_j&1&9/4&-3855/32&17169/8&54513/8&-12438495/8&938256525/16&-11661236685/8
\end{array}
$$

and

$$
\begin{array}{c|rrrrrrr}
j&9&10&11&12&13&14&15\\ \hline
a_j&53461495395/2&-369848472525&3840753048300&-29144301313050&152885090565900&-496093855257000&750967762545000.
\end{array}
$$

All $b_j$ are negative.  Their exact values appear in both checkers and in the
symbolically printed expression.  Therefore

$$
E_0=\frac{6\cdot247}{250\cdot36}
+\lim_{n\to\infty}\left(\sum_{k=5}^n d_k-\log n\right).
$$

The variance is controlled by

$$
S_5(r)=\sum_{k\ge5}k^2e^{-2kr}
=\frac{x^5[(5-4x)^2+x]}{(1-x)^3},\qquad x=e^{-2r},
$$

$$
V(r)=4r^3(1-r)^4\left[P(r)^2S_5(r)+P(1-r)^2S_5(1-r)+6\right],
$$

$$
A_0=\int_0^{1/2}(V^{-1}-1)\frac{dr}{r}.
$$

At $r=t/n$, $P(r)\to1$ and the finite omissions and central profile vanish.
Thus the inner limit remains $1-G(t)$, where
$G(t)=(1+2t+2t^2)e^{-2t}$.  With

$$
I_{9/16}=\int_0^\infty\left[
\frac1{9/16+t(1-G(t))}-\frac{\mathbf1_{t\ge1}}t\right]dt,
$$

the same inner-outer argument as the companion construction yields

$$
c_*\le\frac{E_0+A_0+I_{9/16}-\log2-2\log(16/9)}4-3\log2.
$$

The independent numerical components are

$$
\begin{aligned}
E_0-6\cdot247/(250\cdot36)&=-1.112186636152526\ldots,\\
A_0&=-0.098962945998652\ldots,\\
I_{9/16}&=1.424949664616377\ldots.
\end{aligned}
$$

## Certificate details

`certify_degree5.py` uses only Python integer and rational arithmetic.  It uses
$N=131072$ cells per unit and fixed denominator $10^{30}$.

1. A degree-eight Taylor enclosure for $e^{1/N}$ produces outward integer
   tables.  The negative exponential corrections in $d_k$ are retained through
   $k=50$ using lower bounds for $e^{-2k}$ and dropped thereafter.  The retained
   terms are rounded upward individually.
2. Since $H_N-\log N>\gamma$, the harmonic part has the required upper
   direction.  Beyond $N$, negative powers are discarded and positive powers
   are bounded by their integrals.
3. $P$ is positive and increasing on $[0,1]$.  Exact Bernstein coefficients of
   $P'$ on each of the eight intervals $[i/8,(i+1)/8]$ are positive.  The code
   can therefore combine the appropriate polynomial endpoints with a lower
   bound for the frequency tail.
4. It bounds

   $$
   4r^3S_5(r)=\left(\frac r{\sinh r}\right)^3e^{-7r}
   \frac{(5-4e^{-2r})^2+e^{-2r}}2
   $$

   as one factor, avoiding a nonvanishing cell loss at the plate.  On the first
   cell, $P\ge1$ and $V\ge(1-r)^4e^{-3r^2-7r}$, hence
   $V^{-1}-1\le14r$.
5. A left sum bounds $I_{9/16}$ through eight.  The tail uses comparison with
   $(9/16+t)^{-1}$, the exact integral of $G$, and the lower bound
   $18/265<\log(137/128)$.  Atanh series bound the remaining logarithms.

The certificate prints

```text
components -1.1121828178885527 0.16466666666666666 -0.09780366042367775 1.4249904159429378
certified upper diagnostic -2.44549275819726
```

The final assertion is the exact rational comparison with $-2.445$.

## How it was found and what remains

Floating-point searches over polynomial envelopes suggested the rational
coefficients.  The proof uses only the displayed profile and the directed
certificate.  Degree two, three and four searches produced weaker trials;
their scripts are retained as a failure and discovery record.

This improves only the upper endpoint.  It does not establish the limit,
validate the companion splicing rate, or improve the best lower endpoint
$-2.581853$.  The remaining interval has width below $0.137$.  External review,
priority assessment and formal verification are still absent.
