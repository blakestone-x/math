# What changes at the first index?

**13 December 2026 · Addendum to [The exact recurrence frontier for five-cell derangements](proof.pdf) · AI-assisted proof proposal**

[Exact certificate](variants.py) · [Recorded output](variants.txt)

Use the notation of the manuscript. Write $y=D_0(z)=\sum d_n z^n$ and $\theta=z\,d/dz$. Consider polynomials $p_0,\ldots,p_s$ of degree at most $m$, not all zero. Set

$$
F(z)=\sum_{a=0}^s p_a(\theta)z^a y,\qquad
[z^{n+s}]F=\sum_{a=0}^s p_a(n+s)d_{n+s-a}\quad(n\ge0).
$$

The following table gives necessary and sufficient conditions. In every row $s\ge70$. Allowing complex coefficients gives the same answer as rational coefficients. The second row fixes the index range $0,\ldots,s$ in the displayed formula. It allows zero endpoint coefficients. It does not require the coefficient of the newest term to be nonzero at each step.

| Requirement | Minimum $m$ allowed | Further condition | Least $m$ at $s=70$ |
|---|---:|---|---:|
| $F$ is polynomial, equivalently the recurrence holds eventually | 10 | $(s-69)(m-9)>593$ | 603 |
| $\deg F<s$, equivalently the recurrence holds for all $n\ge0$ | 10 | $(s-69)(m-9)>594$ | 604 |
| $F=0$ identically | 11 | $(s-69)(m-10)>655$ | 666 |

The [main theorem](proof.pdf) gives the first row and the span lower bound for all three. In particular an eventual recurrence automatically holds for $n\ge1$. The other two rows follow by modifying the same proof.

## One more coefficient

First take $70\le s\le662$, $m\ge11$, and set $k=s-69$, $d=m-9$. For a polynomial output of $\sum_j a_j(z)\theta^j y$ with $\deg a_j\le s$, its coefficient of $z^s$ is

$$
-\frac{13}{3}[z^s]a_0(z).
$$

In fact, only the first coordinate can contribute to a polynomial output. The rational coordinate of $y$ has limit $-3744/864=-13/3$ at infinity. Every positive Euler derivative of that coordinate has limit zero.

As in Sections 5–6, take each input $\theta^{j-10}(z^a\theta^{10}y)$, $70\le a\le s$, $11\le j\le m$, and form its unique remainder modulo polynomial outputs. Write $w_i$ for the coefficient of $\theta^i y$ there. Augment the original record $[z^{s+1}]w_{10},\ldots,[z^{662}]w_{10}$ by the single entry $[z^s]w_0$. A dependence of the original records determines the actual relation by subtracting the combined remainder. The inputs here have no term of order zero. Thus a dependence gives $\deg F<s$ precisely when it also annihilates the new entry.

There are $k(d-1)$ rows and $594-k$ columns. This guarantees a dependence if $kd>594$. The first theorem excludes $kd\le593$. For $kd=594$ the 15 choices of $k$ dividing 594 with $1\le k\le297$ give square matrices. The [certificate](variants.txt) gives a nonzero determinant for every one modulo $1000000007$.

At $m=10$ the operator $U$ is the only choice up to scalar at width 663, and its output $z^8H$ has degree 663. For widths at least 664 it suffices as is. For $s=663$ and $m\ge11$, the first theorem supplies a relation already at width 662, whose output therefore has degree at most 662. These cases finish the second row.

## Zero output

Now retain all eleven coordinates. Write $U,C,G,H,J,W,V_*$ as in Section 4. Set

$$
K=(J-WH)/G,\qquad A=(HC-JU)/G=HV_*-KU.
$$

Then $Uy=z^8 H$, $V_*y=z^8 K$ and $Ay=0$. Here $A$ denotes a scalar operator, independent of the first-order matrix in Section 2. It is primitive by the definition of $G$. Its leading coefficient $A_{11}=Hg$ has degree 725, the maximum among its coefficients. All zero-output relations through order eleven are polynomial multiples of $A$, by the independence of the first eleven rows.

The certificate checks $\gcd(K,H)=1$ by reduction modulo the same prime, with $\deg H=655$ preserved. This suffices because $K$ has coefficients integral at that prime and multiplication by $K$ on the quotient by $H$ has invertible reduction. Set

$$
R=8K+\theta K,\qquad L=R/K\bmod H,\qquad T=(R-LK)/H.
$$

The order-twelve operator

$$
E=\theta V_*-L V_*-TU
$$

has zero output and leading coefficient $g$ of degree 70. This follows by applying $\theta$ to $z^8K$.

Use $E$ and its Euler derivatives for division from order twelve upward and $A$ at order eleven. The remainders have coefficient degrees below 70 from order twelve upward and below 725 at order eleven. They are unique by the argument of Section 5. Indeed any additional relation at a higher order with leading coefficient of degree below 70 would let the number of free coefficients at each sufficiently high order drop below 70. The lower-order remainder coefficients stay bounded in degree on inputs of bounded width since the first eleven rows form a basis, and $A$ expresses order eleven in that basis by rational functions bounded at infinity. This contradicts the independence in Section 3, which holds even modulo polynomial outputs.

For $70\le s\le724$, $m\ge12$, use $\theta^{j-11}(z^a\theta^{11} y)$ for $70\le a\le s$, $12\le j\le m$. Record coefficients of $z^{s+1}$ through $z^{724}$ in the order-eleven remainder. As before, vanishing of their combination is sufficient because it forces the lower coefficients to have degree at most $s$ as well. Put $k=s-69$ and $e=m-10$. There are $k(e-1)$ rows and $655-k$ columns. If $ke>655$ we have a relation. For $ke\le655$ the [program](variants.py) checks full row rank at all 49 maximal pairs with $e\ge2$. These have $e=\lfloor655/k\rfloor>\lfloor655/(k+1)\rfloor$. The ranks lift since the leading coefficients used in the divisions remain nonzero and the modular inverses exist. The cases $m=11$ or $s\ge725$ follow from $A$. This proves the third row.

The thresholds distinguish three questions. The separate [forward-solvability addendum](forward.md) determines every rational zero of the leading coefficient and proves that the primitive recurrence computes forward at every $N\ge71$.
