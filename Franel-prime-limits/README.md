# A quadratic law for differences of Franel rows at odd primes

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

For an odd prime $p$ and $q\ge1$, put

$$
u_q(k)=(-1)^k\binom{p^q-1}{k}
=\prod_{i=1}^k(1-p^q/i),\qquad
B_q(z)=\sum_{k=0}^{p^q-1}u_q(k)^z,\qquad C_q(z)=B_q(z)/p^q.
$$

Each $u_q(k)$ belongs to $1+p\mathbb Z_p$, so the exponent $z$ ranges over $\mathbb Z_p$. For nonnegative even integers $z$ the sum is the ordinary generalized Franel number. For positive odd integers it is the alternating power sum. Write $v=v_p$, with $v(0)=+\infty$.

**Theorem.** The functions $C_q$ are integral restricted series and $C_q(z)\equiv1-z\pmod p$ coefficientwise. For all $q>s\ge1$,

$$
R_{q,s}(z):=\frac{C_q(z)-C_s(z)}{p^s}
=\frac{B_q(z)-p^{q-s} B_s(z)}{p^{q+s}}
\equiv z(z-1)\pmod p
\tag{1}
$$

coefficientwise in the same ring. In particular,

$$
v\big(B_q(z)-p^{q-s}B_s(z)\big)=q+s+v(z(z-1)).
\tag{2}
$$

For $r=1+p^m$ with $m\ge1$, the individual ordinary sums have orders $q+m$ and $s+m$. Their scaled difference in (2) has order **exactly** $q+s+m$. The two individual orders after scaling are equal, so they alone do not determine this cancellation.

**Shape of the difference.** Fix $q,s$ and write $R=R_{q,s}$. There is a unique critical point $c$ and an analytic isometric bijection $h$ of $\mathbb Z_p$ with analytic inverse such that

$$
R(z)=R(c)+h(z)^2,\qquad h(z)\equiv z-\tfrac12\pmod p.
\tag{3}
$$

The analytic involution $\phi(z)=h^{-1}(-h(z))$ interchanges 0 and 1, reduces to $1-z$ modulo $p$, and has $c$ as its only fixed point. For every $z,w\in\mathbb Z_p$,

$$
v(R(z)-R(w))=v(z-w)+v(w-\phi(z)).
\tag{4}
$$

Thus each value in the image has exactly two preimages except $R(c)$, which has one. The same conclusions (1), (3), (4) apply if $C_q$ is replaced by its limit as $q\to\infty$.

## Proof of the row congruence

Work in $\mathcal A=\mathbb Z_p\langle z\rangle$, the ring of series with coefficients tending to zero $p$-adically. All series congruences below are coefficientwise. For $x\in1+p\mathbb Z_p$ use

$$
x^z=\sum_{i\ge0}(x-1)^i\frac{z(z-1)\cdots(z-i+1)}{i!}.
$$

The estimate $v(i!)\le(i-1)/(p-1)$ for $i\ge1$ gives convergence. For $x,y\in1+p\mathbb Z_p$, the difference of the $i$th terms has order at least $v(x-y)+i-1-v(i!)$, so $x\mapsto x^z$ preserves congruences in this ring. Products respect exponentiation by the binomial identity, or by evaluation at nonnegative integers approaching zero and uniqueness of analytic expansion there.

Write

$$
H_k=\sum_{\substack{1\le i\le k\\p\nmid i}}\frac1i,\qquad
S_j=\sum_{a=0}^{p-1} H_{pj+a}.
$$

For any block of length $L=p^d$ starting at a nonnegative multiple $b$ of $L$, counting occurrences of each reciprocal gives

$$
\sum_{j=b}^{b+L-1}S_j
=pL H_{pb}+p(b+L)(H_{p(b+L)}-H_{pb})-(p-1)L
\equiv L\pmod{pL}.
\tag{5}
$$

Indeed a new reciprocal $1/i$ appears $p(b+L)-i$ times. For $q=1$ we have $u_1(a)^z\equiv1-pzH_a\pmod{p^2}$, since $i-v(i!)\ge2$ for $i\ge2$. Equation (5) with $b=0,L=1$ gives $B_1\equiv p(1-z)\pmod{p^2}$.

Now take $q\ge2$, $s=q-1$ and $x_j=u_s(j)$ for $0\le j<p^s$. We claim

$$
\sum_{j=0}^{p^s-1} x_j^z(S_j-1)\equiv0\pmod{p^{s+1}}.
\tag{6}
$$

Start with weight $x_0^z=1$ on the whole interval. The claim for constant weight follows from (5). Subdivide any aligned block $[b,b+pL)$ into $p$ blocks of length $L=p^d$, assigning to each the weight at its left endpoint. For $0\le a<p$ every denominator in the product for $x_{b+aL}/x_b$ has order at most $d$ since $pL$ divides $b$ and the product stops before $b+pL$. Thus the new weight differs from the old one by a multiple of $p^{s-d}$. By (5) the sum of $S_j-1$ on that child is divisible by $p^{d+1}$. Each refinement leaves the sum unchanged modulo $p^{s+1}$. Reaching singleton blocks proves (6).

Separating factors with $p\mid i$ gives

$$
u_q(pj+a)=x_j\!\!\prod_{\substack{1\le i\le pj+a\\p\nmid i}}(1-p^q/i).
$$

The product after $x_j$ is $1-p^qH_{pj+a}$ modulo $p^{2q}$. Its $z$th power is $1-zp^qH_{pj+a}$ modulo $p^{2q}$ since $iq-v(i!)\ge2q$ for $i\ge2$, including $p=3$. Summing and using (6),

$$
B_q-p B_s\equiv -zp^q\sum_j x_j^z S_j
\equiv -zp^q B_s\pmod{p^{2q}}.
$$

If $C_s\equiv1-z\pmod p$, this proves

$$
G_q:=\frac{B_q-pB_{q-1}}{p^{2q-1}}
\equiv-zC_{q-1}\equiv z(z-1)\pmod p.
$$

Since $C_q=C_{q-1}+p^{q-1}G_q$, induction gives the asserted integrality and reduction of every $C_q$. Telescoping gives $R_{q,s}=\sum_{j=s+1}^q p^{j-1-s}G_j$, proving (1) even for $q=\infty$ by convergence in $\mathcal A$.

Finally $B_j(0)=p^j$ and $B_j(1)=0$, so $R(0)=R(1)=0$. The error $(R-z(z-1))/p$ also vanishes at both points. Dividing by $z$ and then $z-1$ stays in $\mathcal A$ by translation and removal of a zero constant term. Hence $R=z(z-1)(1+pT)$ for $T\in\mathcal A$, proving (2). The same argument at 1 gives $v(B_q(z))=q+v(z-1)$.

## A single quadratic coordinate on the whole disk

Write $R(z)=z(z-1)+pE(z)$. Every integral restricted series is 1-Lipschitz by the difference of powers identity, and its derivative is again integral restricted. The equation $R'(c)=0$ has a unique solution by contraction of $x\mapsto(1-pE'(x))/2$. In particular $c\equiv1/2\pmod p$. Translation by $c$ and removal of the constant and linear terms yield

$$
R(z)-R(c)=(z-c)^2(1+pD(z)),\qquad D\in\mathcal A.
$$

The binomial series for $(1+pD)^{1/2}$ converges in $1+p\mathcal A$ since $p$ is odd. Set $h(z)=(z-c)(1+pD(z))^{1/2}$. Then $h(z)=z-c+pJ(z)$ for integral restricted $J$, so it preserves all distances. Its inverse is the limit of the iteration $x\mapsto y+c-pJ(x)$, starting at $x=y+c$ in $\mathbb Z_p\langle y\rangle$. Substitution preserves coefficientwise congruences, giving one more digit at every step. This proves (3) and analyticity of the inverse.

Factoring the difference of squares gives (4). More explicitly, the divided difference extended by the derivative on the diagonal has form

$$
\frac{R(z)-R(w)}{z-w}=z+w-1+pT_1(z,w)
=\frac{h(z)-h(w)}{z-w}(h(z)+h(w))
$$

with $T_1$ integral restricted by termwise division. The first factor on the right is 1 modulo $p$, so the unique zero in $w$ is $\phi(z)$. This also gives the contraction $w\mapsto1-z-pT_1(z,w)$ for computing it. The identity $R(0)=R(1)$ forces $\phi(0)=1$.

## Finite consequences and checks

Modulo $p^n$, the map $h$ is a permutation. Thus the number of solutions to $R(z)\equiv a$ equals the number of square roots of $a-R(c)$, with all congruences here modulo $p^n$.

- If $a\equiv R(c)$ there are $p^{\lfloor n/2\rfloor}$ solutions.
- For $v(a-R(c))=2d<n$ and square unit part modulo $p$, there are $2p^d$ solutions. Each of the two nonzero square roots lifts uniquely for the unit equation, leaving $d$ free digits after restoring $p^d$.
- Otherwise there are none.

As an example, for $p=3,q=2,s=1$, the companion of 2 is 212 modulo 243. At $w=104$ the factors in (4) have orders 1 and 3, giving order 4. Using only $\phi(2)\equiv-1\pmod3$ misses the higher cancellation.

Run `python3 check.py` with Python 3.9 or later. [Recorded output](checks.txt) covers 29 rows and 35 row pairs for 10 odd primes, 508 direct valuation checks, and 251,372 ordered pairs across four residue rings. The first routine reconstructs ordinary coefficients directly from signed binomials. The second evaluates integer powers independently, retaining extra digits when dividing by close exponent differences. On the diagonal it uses a step of $p^n$ and retains $2n$ digits before division. The tests also compare complete output multiplicities to translated squares. These checks are finite and the proofs have not been formalized.

## Context

- [Fabius Wiesner, MathOverflow 496222](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers) asks about individual ordinary sums at $r=1+p^m$. The [earlier project manuscript](https://github.com/blakestone-x/math/tree/main/Franel-prime-power-rows) treats single rows and differences in the exponent on one row. The present result compares two normalized rows.
- [Tamás Lengyel, *On the rate of p-adic convergence of alternating sums of powers of binomial coefficients*](https://www.mathstat.dal.ca/FQ/Papers1/55-5/Lengyel.pdf), Theorem 2.12, studies a related difference on rows $ap^n$ and $ap^{n-1}$.
- [Raf Cluckers and Adriaan Herremans, *The fundamental theorem of prehomogeneous vector spaces modulo* $p^m$](https://www.numdam.org/article/BSMF_2007__135_4_475_0.pdf), Lemma 3.3, gives a $p$-adic Morse lemma. Here the explicit reduction (1) permits a direct one-variable proof on all of $\mathbb Z_p$.

These references provide context. The literature check does not establish priority.
