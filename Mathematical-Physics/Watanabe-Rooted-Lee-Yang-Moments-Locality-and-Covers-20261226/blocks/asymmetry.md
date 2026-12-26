# The two factors cannot be interchanged

The comparison in [the multiplier theorem](multipliers.md) is
asymmetric. A positive Lee–Yang weight may have a **later** first
zero after multiplication by just one ordinary ferromagnetic
edge. Three spins suffice, even with a strictly positive direction.

For $0<a<1/2$ and $0<b<1$ put
$$
 N=1+a(\sigma_1\sigma_2+\sigma_1\sigma_3),\qquad
 B=1+b\sigma_1\sigma_3.
$$
Both weights are positive, and $B$ is a ferromagnetic bond up to
a positive constant, with coupling $\operatorname{arctanh} b$.
The activity polynomial
$$
 \Xi_N(z)=\prod_{i=1}^3(1+z_i)\big(1+a x_1(x_2+x_3)\big),
 \qquad x_i=\frac{1-z_i}{1+z_i},
$$
is nonvanishing for $|z_i|<1$ because both $x_1$ and $x_2+x_3$
have positive real parts, and their product cannot be negative
real. The product $NB$ is Lee–Yang by contraction.

Take the integer direction $(12,12,1)$ and $a=1/3$. For
$0<t<\pi/24$ put $u=\tan(12t)$ and $v=\tan t$. Divide the
two sums by their respective values at zero and by the common
positive factor $\cos^2(12t)\cos t$. The resulting functions are
$$
 P=1-a u^2-a uv,\qquad
 Q=1-\frac{a u^2+(a+b+ab)uv}{1+ab}.
$$
Both decrease strictly from one to $-\infty$ on this interval.
But
$$
 Q-P=\frac{b}{1+ab}\big(a^2u^2-(1+a-a^2)uv\big)
     =\frac{bu}{9(1+ab)}(u-11v)>0
$$
since strict convexity of the tangent gives $u>12v$. Thus
multiplying by the edge delays the first positive zero for every
$b\in(0,1)$. The mechanism is visible already in the normalized
pair moment at $1,2$, which decreases from $a$ to $a/(1+ab)$
because the initial $2,3$ moment vanishes.

This is minimal in vertex number. For two spins, a positive
spin-symmetric weight is proportional to $1+c\sigma_1\sigma_2$
with $|c|<1$. The Lee–Yang condition forces $c\ge0$, as follows
by taking $x_1=x_2=1/\sqrt{-c}$ in the analogous activity formula
if $c<0$. Thus it is an ordinary nonnegative bond and the usual
monotonicity applies. One site has no bond.

## Exactly when can a bond delay the first zero?

Let $N$ be any strictly positive, spin-symmetric Lee–Yang weight.
Fix a nonnegative nonzero direction $y$, let $F(t)$ be its spin
sum and $T$ its first positive zero. Write $D(t)$ for the same
sum restricted to $\sigma_i\ne\sigma_j$.

**Criterion.** Multiplying by $1+b\sigma_i\sigma_j$ for **any**
$0<b<1$ delays the first zero if and only if $D(T)<0$.
In particular the answer is independent of the strength of the bond.

Indeed the modified sum is
$$
 F_b(t)=(1+b)F(t)-2bD(t).
$$
If $D(T)\ge0$ the value at $T$ is nonpositive. Otherwise
$F_b$ is positive on $[0,T]$ for all sufficiently small $b>0$,
by negativity of $D$ near $T$ and compactness on the rest of the
interval. This persists throughout $(0,1)$. All zeros are real
by the Lee–Yang property, the endpoint values are strictly
positive and the number of zeros on the interval is locally constant
by continuity and the argument principle. The one-coordinate
bound in the [multiplier proof](multipliers.md) ensures the first
zero exists. This proves both directions.

## Five spins are necessary and sufficient in a uniform field

Put $a=\sigma_1,b'=\sigma_2$ and write $r,s,t'$ for the other
three spins. Take the positive integer weight
$$
 N_5=150+147ab'+10(a+b')(r+s+t')+2(rs+rt'+st').
$$
For $a=-b'$ its minimum is one. For $a=b'$ positivity follows
even by subtracting all remaining absolute term bounds.
Divide its activity polynomial by $150\prod_i(1+z_i)$. In the
right-half-plane variables $x_i$ above this is symmetric and
multiaffine in each of the groups of sizes two and three.
On the two group diagonals it is
$$
 1+c X^2+uXY+vY^2,\qquad
 c=\frac{49}{50},\quad u=\frac25,\quad v=\frac1{25}.
$$
Since $u^2>4cv$, the quadratic part is a product of two linear
forms with strictly positive real coefficients. Their product
cannot be negative real when $\operatorname{Re}X,\operatorname{Re}Y>0$.
Polarize in the first group and then in the second by
[Grace's theorem, Ruelle Appendix A5](https://arxiv.org/abs/0811.1327v1),
taking the closed left half-plane as the excluded region.
In the second polarization the univariate degree is at most two
and there are three slots. Appendix A5 allows a root at infinity
for this noncompact excluded region.
This proves the Lee–Yang property on the whole open polydisc.

Set $x=\tan^2 t$ for the uniform field of angle $t$. Divide the
spin sum by its zero-field value times $\cos^5 t$. The result is
$1-(c+u+v)x=1-71x/50$, so the first zero has $x=50/71$.
In the same normalization the part with $a=-b'$ is
$$
 \frac{1+x}2(1-c-vx).
$$
This is strictly negative at that zero. The criterion proves a
delay for **every** positive finite added coupling on sites 1 and 2.
The [integer check](verify_asymmetry.py) reconstructs both polynomials
from the 32 assignments. As an independent check, group the weights
of those assignments by the absolute value of total spin. At
frequencies $1,3,5$ the coefficients of the unnormalized sum are
$2148,1926,726$, and those on disagreement are $12,36,0$.
Thus with $C=\cos t$ the sums are
$$
 F(t)=96 C^3(121C^2-71),\qquad D(t)=48 C(3C^2-2).
$$
At the first zero $C^2=71/121<2/3$, so the sign is visible directly.

The computation gives a continuous family as well. Replace the
coefficients of $N_5/150$ by $1,c,u/6,v/3$ respectively, with
$c,u,v>0$. It suffices to require
$$
 u^2\ge4cv,\quad 1-c>v/3,\quad 1+c>u+v/3,\quad
 v>(1-c)(c+u+v).
$$
These ensure the same factorization, positivity and negative
disagreement sum respectively. All four inequalities are strict
at the displayed rational example.

**Minimality.** For any such $N$ the uniform first zero is at
most $\pi/2$ by the one-coordinate bound. Through three sites
the disagreement sum of a pair is nonnegative until then, since
the two spins cancel in the field and there is at most one spin left.
Suppose there are four sites and label the added bond 12.
Let $c,v$ be the normalized pair correlations $12,34$ respectively,
$u$ the sum of the other four pair correlations, and $d$ the
four-spin expectation. These are nonnegative by the Fourier argument
of the multiplier proof. Strict positivity of $N$ gives $c<1$.
Dividing by $F(0)\cos^4 t$ now gives
$$
 P(x)=1-(c+u+v)x+d x^2,\qquad
 D_{\rm norm}(x)=\frac{1+x}2\big(1-c-(v-d)x\big).
$$
If $T=\pi/2$, delay is already impossible. Otherwise put
$\lambda=\cot^2 T$. It is the larger root of
$z^2-(c+u+v)z+d$. Also $\lambda\ge v$. Indeed turning on the
angles at sites 1 and 2 cannot increase the first zero from its
value on sites 3 and 4 alone, which has squared cotangent $v$.

Here is justification for this last direction monotonicity for
general $N$. First multiply it by a connected ordinary ferromagnet
of small positive couplings. The strict polydisc property proved
in §1 of [the multiplier proof](multipliers.md) makes the angular
partials at any zero nonzero with common sign. Implicit
differentiation therefore makes the first zero nonincreasing as
coordinates of a nonzero nonnegative direction increase. Its
continuity follows by isolation and real-rootedness. Let the
couplings tend to zero and apply the same continuity argument,
now allowing multiple zeros.

A delay would require $H=(v-d)/(1-c)>\lambda\ge v$ by the criterion.
But $H$ is the conditional expectation of $\sigma_3\sigma_4$ given
disagreement at 12, so $H<1$. We would have $d-cH=v-H<0$ and
$$
 H^2-(c+u+v)H+d=(1-H)(d-cH)-uH<0.
$$
This contradicts $H$ lying above the larger root and proves
minimality. $\square$

The reversal concerns a hypothetical extension of ordinary
ferromagnetic monotonicity to arbitrary positive Lee–Yang starting
weights. It does not contradict the classical theorem for pair
ferromagnets or any of Watanabe's conjectures.
