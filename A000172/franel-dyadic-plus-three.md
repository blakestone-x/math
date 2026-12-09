# Franel irreducibility three past a power of two

Let $f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2\binom{2n-2j}{n}X^j$ be Sun’s polynomial. The exponents $t$ for which $f_{2^t+3}$ is irreducible have lower natural density at least
$$
 D_3=\frac{13817209}{29937843}>0.4615.
$$
On the same exponent scale, the rows for which **both** $f_{2^t+2}$ and $f_{2^t+3}$ are irreducible have lower density at least $68829863/179627058>0.38318$. The exact local replay also proves irreducibility of $f_{2^t+3}$ for every $11\le t\le120$, so with the earlier row certificate this is a consecutive verification through $t=120$ on the plus-three ray. The two rays are both certified consecutively through $t=100$. Neither density is a claim about density among ordinary row indices $n$, and no all-exponent theorem is asserted.

## 1. Exact width-one complement

Set $N=2^t$ and $M=N/2$. The $2$-adic polygon of $f_N(1+X)$ has the single edge $(0,1)$ to $(M,2)$. Indeed the constant coefficient of $f_N$ has valuation one, and for every positive index the two central binomial factors in
$$
 [X^j]f_N=\binom{N}{2j}\binom{2j}{j}\binom{2N-2j}{N-j}
$$
already contribute at least two; the leading valuation is exactly two. Translation preserves all of these bounds.

For the offset 3, use $P(X,z,w)=A^2+A(w+Xw^{-1})$, with $A=z+z^{-1}$, so $f_b=\operatorname{CT}_{z,w}P^b$. Put $Q=P(1+X,z,w)$. Frobenius modulo two followed by $t-3$ squarings gives
$$
 Q^N\equiv Q(X^8,z^8,w^8)^{N/8}\pmod{2^{t-2}}.
$$
Every Laurent exponent of the extra factor $Q^3$ has absolute value at most six, so only its constant Laurent coefficient survives in the product with the substituted expression. Thus, as in the [fixed-offset method](dyadic.tex),
$$
f_{N+3}(1+X)\equiv f_3(1+X)f_N(1+X)\pmod{2^{t-2}}.
$$
The factor $f_3(1+X)=56+36X$ has valuations 3 and 2 at its ends and contributes a width-one edge of slope $-1$, opposite to the other edge's slope $1/M$. The product polygon has vertices
$$
 (0,4),\quad(1,3),\quad(M+1,4).
$$
For $t\ge7$ all heights at most four are preserved by the congruence, so these are exactly the vertices for the translated row. The usual Newton polygon product rule then forces one rational irreducible factor to have degree at least $M$: the width on the slope with reduced denominator $M$ cannot be split. The row is irreducible if it has no rational root, without invoking a prime-gap bound.

## 2. Obstruct possible roots over $\mathbb Q_3$ at even $t$

In the remainder of the density proof take $t$ even, $n=2^t+3=2d+1$, $d=2^{t-1}+1$, and $a_j=[X^j]f_n$. Then $d\equiv0$ and $n\equiv1\pmod3$. The published [digit law](digits.tex) makes the reduction of $f_n$ modulo 3 a nonzero monomial (the digit polynomials are $1,2,X$ modulo 3). Hence a root over $\mathbb Q_3$ is not a unit. We bound the congruences necessary for its positive or negative integer valuation.

### Positive valuation

If the root has valuation $e\ge1$, some $j\ge1$ must have $v_3(a_j)-v_3(a_0)\le-ej$; otherwise the constant term is the unique term of minimum valuation at the root. At a scale $q=3^h$, write $r=n\bmod q,\ s=j\bmod q$. The Legendre-floor contribution for $a_j$ is
$$
 2\mathbf 1_{s>r}+\lfloor2(r-s)/q\rfloor-\lfloor(r-2s)/q\rfloor,
$$
while the one for $a_0$ is $\lfloor2r/q\rfloor$. A decrement can occur only from 1 to 0. This forces $s\le r$, $2s\le r$ and $2r-2s<q$, hence $q\mid 2n-m$ for an odd $m=2r-q$ in $[1,2j-1]$.

The scale 3 does not contribute a decrement, since $n\equiv1\pmod3$. Also this forces $m\equiv2\pmod3$, so $j\ge3$. Put $Q=\lfloor\log_3(2j)\rfloor$. The scales through $Q$ contribute at most $Q-1$ decrements. Since $ej>Q-1$, there is a higher decrement, and all higher decrements use the same $m$ (their moduli are nested and $>2j$). The highest such scale must therefore satisfy $h\ge ej+1\ge j+1$. Writing $m=5+6r_0$, the minimal possible $j$ is $3+3r_0$. Hence a positive-valuation root requires
$$
 3^{4+3r_0}\mid 2n-(5+6r_0)
 \qquad\text{for some }r_0\ge0.                                  \tag{1}
$$

### Negative valuation

Write $R_s=a_{d-s}/a_d$ for the reciprocal coefficients. Directly dividing the defining binomials gives
$$
 R_0=1,\qquad
 \frac{R_s}{R_{s-1}}=\frac{(d-s+1)^2(2d+2s+1)}{s(d+s+1)(2s+1)}.      \tag{2}
$$
For a root with valuation $-e\le-1$, some $s\ge1$ must satisfy $v_3(R_s)+es\le0$. At any scale $q=3^h$, the loss from the leading coefficient to $a_{d-s}$ is at most two. Indeed
$a_d=(2d+2)\binom{2d+1}{d}^2$. If the factor $2d+2$ contributes one at this scale, then $d+1$ is a multiple of $q$ and the binomial has no carry at that scale. Otherwise only the binomial can contribute, at most two. At scale 3 the leading contribution is zero because $d\equiv0\pmod3$.

Set $Q=\lfloor\log_3(2s+1)\rfloor$. There are at most $2(Q-1)$ units of loss at scales through $Q$. Since $3^{(s+2)/2}>2s+1$ for $s\ge1$ (start at $s=1$ and compare successive ratios), $s>2(Q-1)$. Thus there is a loss at some $q>2s+1$. In the product (2), the only possible denominator divisible by such a $q$ is $d+m$ with $2\le m\le s+1$, and all high losses must use the same $m$ because the powers are nested and exceed the size of this index interval. Each high scale can lose at most one. Therefore some multiple $m$ of 3 in this range satisfies
$$
v_3(d+m)\ge es-Q+2\ge s-Q+2.                                    \tag{3}
$$

Two small refinements sharpen this necessary condition. If $m=3$, the exponent in (3) is already at least 4 for $s\ge3$. The only other possible case is $s=2$, when (3) asks for exponent at least 3. If $v_3(d+3)=3$, then $v_3(d)=v_3(2d+3)=1$ and (2) gives $v_3(R_1)=2,\ v_3(R_2)=2-3=-1$, contradicting $v_3(R_2)+2e\le0$. Thus $m=3$ always needs $3^4\mid d+3$. Next, if $m\ge6$ and $m\equiv0,6\pmod9$, the high scale gives $d\equiv0,3\pmod9$, respectively. The leading coefficient then has no contribution at scale 9 either (since $d$ and $d+1$ add without a carry, and $9\nmid d+1$). This removes two more units of potential low-scale loss in (3).

For $m=3r_0$, $r_0\ge2$, use $s\ge m-1$ and monotonicity of $s-\lfloor\log_3(2s+1)\rfloor$. The final necessary congruences are
$$
\boxed{\ 3^4\mid d+3\quad\text{or}\quad
 3^{\,3r_0-\lfloor\log_3(6r_0-1)\rfloor+1+2\mathbf1_{r_0\not\equiv1\bmod3}}
 \mid d+3r_0\quad\text{for some }r_0\ge2.\ }                     \tag{4}
$$

## 3. Density count with controlled infinite-family error

For even $t=2k$, $2n-m=2\cdot4^k-(m-6)$ and $d+m=4^k/2-(-1-m)$. The multiplicative order of 4 modulo $3^h$ is $3^{h-1}$, by $v_3(4^b-1)=1+v_3(b)$. Each congruence with exponent $h$ therefore cuts out at most one class of $k\bmod3^{h-1}$.

Only a bounded polylogarithmic number of these classes is needed for roots at $t\le T$. Indeed a witness has $j\le v_3(a_0)$ or $s\le v_3(a_d)$, both $O(t)$ by the preceding layer bounds; the constants $c=m-6$ or $-1-m$ are nonzero 3-adic units with $|c|=O(t)$, and the exponential differences do not vanish. More concretely $|c|\le5t+5<2^{t-1}$ for $t\ge7$. [Yu’s bound for multiplicative forms, Theorem 1](https://doi.org/10.4064/aa-89-4-337-378), over $\mathbb Q$ at 3 with bases $2,c$ and exponents $t\pm1,-1$, gives
$$
 v_3(2^{t\pm1}-c)=O(\log^2(2t)).
$$
The constant is uniform because the base $2$ is fixed, the modified logarithmic height of $c$ is $O(\log(2t))$, and the logarithm of the exponent bound is $O(\log(2t))$. All bases are units and the field condition in that theorem is satisfied by $3\equiv3\pmod4$. Thus the linear-minus-logarithm exponents in (1) and (4) imply $r_0=O(\log^2(2T))$ for actual root witnesses with $t\le T$. Counting residue classes over this many candidates incurs a total additive $o(T)$ error. This step avoids an invalid countable union bound on upper natural densities.

Conditional on even $t$, the positive-valuation loss is at most $\sum_{r_0\ge0}3^{-3-3r_0}=1/26$. For the negative loss, use the first class in (4), the next three terms exactly, and $3^{\lfloor\log_3(6r_0-1)\rfloor}\le6r_0$ afterwards. The conditional upper bound is
$$
 B_-=\frac1{27}+
 \sum_{r_0=2}^{4}3^{-3r_0+\lfloor\log_3(6r_0-1)\rfloor-2\mathbf1_{r_0\not\equiv1\bmod3}}
 +\sum_{r_0\ge5}6r_0\,27^{-r_0}
 =\frac{2303939}{59875686}.
$$
After subtracting these losses, the certified rows have no root over $\mathbb Q_3$ and hence none over $\mathbb Q$. The exact dyadic polygon gives irreducibility. Since even exponents have density $1/2$, this yields $(1-1/26-B_-)/2=D_3$ as stated.

For the joint claim, the [plus-two theorem](https://github.com/blakestone-x/math/blob/403bc8f52d59e109fe4f2253490e0fa8fb961672/A000172/franel-dyadic-plus-two-density.md) gives a conditional lower bound $75740138/89813529$ **in the same even class**. Intersect the two sets within that class by subtracting the sum of their exceptional proportions, then multiply by $1/2$. The bound among all exponents is
$$
 \frac{75740138/89813529+2D_3-1}{2}
 =\frac{68829863}{179627058}.
$$
This uses only the shared even-class estimates, with no independence assumption.

## 4. Exact consecutive exponents $11$ through $120$

The [standalone checker](verify_franel_dyadic_plus_three.py) specifies a prime $p\le163$ for each exponent in this block. For each, it excludes roots of nonzero valuation by the bounded endpoint-minimum tests: for positive valuation all possible ties satisfy $e,j\le v_p(a_0)$, and for negative valuation use the reciprocal and $v_p(a_d)$. The replay confirms no tied minima at any tested integer slope. For unit roots use the digit law to list the possible nonzero residues $r$; where there are candidates, check $f_n'(r)\equiv0\pmod p$ by the derivative of the digit product and evaluate $f_n(r)\pmod{p^2}$. Every such evaluation is nonzero. Since all lifts of a stationary residue keep its value modulo $p^2$, there is no unit root. The [digit-state method](franel-dyadic-plus-two-dp.md) evaluates these rows without constructing the coefficients; the checker compares its generic computation with 3,000 direct-binomial test cases.

The earlier ambient certificate through row 2048 covers every $t\le10$ on this ray. Thus this gives all exponents through 120 for the plus-three ray, and the [plus-two checks](https://github.com/blakestone-x/math/blob/b17865c2307a627160b630b37d86f85010570ab2/A000172/franel-dyadic-plus-two-dp.md) give both rays through 100. Outside those finite blocks, only the stated density bounds are claimed.
