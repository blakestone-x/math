# Consequences of the multiplier theorem

Keep the assumptions and normalization of [multipliers.md](multipliers.md).
Write $Z$ and $Z_M$ for the ordinary and modified spin sums,
and $K,K_M$ for the sets of nonnegative angles at which the
corresponding radial segment from zero is free of zeros.
Put
$$
 \mathcal M_j(y)=-\partial_{y_j}\log Z(iy),\qquad
 \mathcal M^M_j(y)=-\partial_{y_j}\log Z_M(iy)
$$
in their respective first regions.

**Individual imaginary magnetizations.** For $y\in K_M$
we have $y\in K$ and
$$
 \mathcal M^M_j(y)\ge \mathcal M_j(y)\qquad(j\in V).
$$
The inequality is strict at every site for $y>0$ if $M$
is nonconstant.

Inclusion follows from the theorem. The strict closed-polydisc
property in Section 1 there implies that all first-zero derivatives
are strictly negative, exactly as in [W, Lemma 2.13]. Thus both
regions are downward closed and their first-zero functions
are continuous, strictly decreasing in each positive coordinate.
From $y$ increase only $y_j$ by $\theta\ge0$. The first zero
along this path is reached at
$\theta=\operatorname{arccot}\mathcal M_j(y)\in(0,\pi)$,
using the ratio $\cos\theta-\mathcal M_j(y)\sin\theta$.
The same holds for $M$. These two zeros lie on the respective
radial first boundaries. Indeed, along either interval the
radial first-zero time cannot move past one without an earlier
zero of the indicated ratio. For $y=0$ use the one-coordinate
cosine directly. The inclusion orders the two coordinate
extensions, and under full support the strict comparison
at the modified boundary gives the strict order.
Integrating along a ray also gives
$$
 0<\frac{Z_M(iy)}{Z_M(0)}
 \le\frac{Z(iy)}{Z(0)}
 \quad(y\in K_M),
$$
again strict for full support and a nonconstant multiplier.

**Positive-field phase comparison.** Let $r\ge0$, $r\ne0$ and
$y\ge0$. Suppose the continuous argument
$\beta=\arg Z(r+iy)$ from $y=0$ satisfies $\beta\le\pi/2$.
Then $\arg Z_M(r+iy)\ge\beta$ on the same branch.
If $y>0$, $\beta<\pi/2$ and $M$ is nonconstant, the inequality
is strict.

Adjoin one vertex $o$ with ferromagnetic couplings $r_j$ to
the positive entries, give it angle $a=\pi/2-\beta$,
and extend $M$ independently of the new spin. At directions
$(a,y)$ both sums can be expressed as
$2\operatorname{Re}(e^{isa}Z_{\bullet}(r+isy))$ for real $s$.
The pinned sums are nonzero and their arguments increase
strictly along any nonzero angle direction by the strict
closed-polydisc property, just as in the gluing proof.
The ordinary first zero occurs at $s=1$. Therefore the modified
argument including $sa$ has reached $\pi/2$ by $s=1$.
Here positivity at the initial real fields follows from the
nonnegative spin Fourier coefficients. This proves the phase
comparison and the full-support strict case.

**Ordinary ferromagnetic marginals.** All these comparisons
and the first-zero theorem hold with the starting weight
replaced by a marginal on any set of visible vertices of a
connected ferromagnetic graph. Extend the direction by zero
on the hidden vertices and extend $M$ independently of their
spins. This is again a Lee–Yang multiplier by the factored
activity polynomial. If the visible directions are all positive,
any nonempty Fourier support of $M$ uses only marked vertices,
so its parity projection in the equality criterion stays nonempty.
Thus the strict conclusions stated above also hold for these
marginals.
