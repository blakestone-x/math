# Exact differences of even powers on binary Franel rows

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

Set $F_q(e)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^e$. For distinct **nonnegative even** integers $r,t$ put

$$
E_q=\frac{F_q(r)-F_q(t)}{r-t},
\qquad U_q=\frac{E_q}{2^{q+1}}.
$$

**Theorem.** For every $q\ge2$,

$$
E_q-2E_{q-1}\equiv 2^{2q-1}\pmod{2^{2q}}.
$$

Consequently

$$
v_2(F_q(r)-F_q(t))=q+1+v_2(r-t)
\quad(q\ge2),\qquad
v_2(U_q-U_p)=p-1\quad(q>p\ge1).
$$

Indeed $E_1=0$, and the increments $U_j-U_{j-1}$ have strictly increasing orders $j-2$ for $j\ge2$. The first increment is odd. Taking $t=0$ gives the exact order of $F_q(r)-2^q$ for each positive even $r$. For example $F_3(2)-8=3424=2^5\cdot107$.

The proof below uses only rational arithmetic. The [companion note](odd-audit.md) gives a finite-polynomial verification of the odd-exponent argument motivated by [Wiesner's question](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers). The even result is a separate statement. No priority claim is made.

## Proof

Work in the rationals with odd denominator. By symmetry take $r>t$. For odd integers $x$ put

$$
V(x)=\frac{x^r-x^t}{r-t},
\qquad W(x)=x^t+rV(x)=\frac{r x^r-t x^t}{r-t}.
$$

For odd $x,y$ and positive even $d$, factoring $x^d-y^d$ by repeated differences of squares gives
$v_2(x^d-y^d)\ge v_2(x-y)+v_2(d)$.
Each halving contributes an even sum. Writing $V(x)=x^t(x^{r-t}-1)/(r-t)$ therefore gives integrality and $v_2(V(x)-V(y))\ge v_2(x-y)$. Since $t$ and $r$ are even,

$$
v_2(W(x)-W(y))\ge 1+v_2(x-y).
\tag{1}
$$

### The first two terms of the split

Fix $s=q-1$ and $N=2^s$. The signed entries

$$
u_a(k)=(-1)^k\binom{2^a-1}{k}=\prod_{i=1}^k(1-2^a/i)
$$

are odd. Write $x_j=u_s(j)$, $A_j=\prod_{i=0}^{j-1}(1-2^q/(2i+1))$ and $H_j=\sum_{i=0}^{j-1}1/(2i+1)$. Separating odd and even factors gives
$u_q(2j)=x_jA_j$ and $u_q(2j+1)=x_jA_{j+1}$ for $0\le j<N$.

In $V(x(1+Y))$ the coefficient of $Y^i$ is

$$
c_i=\binom ri V(x)+
x^t\frac{\binom ri-\binom ti}{r-t}.
$$

The second summand has order at least $-v_2(i!)$ by polynomial division of the difference of falling factorials. Hence for $Y=A_j-1$, terms with $i\ge3$ have order at least $iq-i+1\ge2q$. We have $c_1=W(x)$ and $2c_2\equiv (r+t-1)x^t\equiv1\pmod2$. As $Y\equiv-2^q H_j\pmod{2^{2q}}$,

$$
V(x A_j)-V(x)
\equiv -2^q W(x)H_j+2^{2q-1}H_j^2\pmod{2^{2q}}.
$$

Sum over both children of every $x_j$. The quadratic terms disappear because each $H_j^2+H_{j+1}^2$ is odd and $N$ is even. With $S_j=H_j+H_{j+1}$, evenness of the exponents now yields

$$
E_q-2E_s\equiv-2^q\sum_{j=0}^{N-1}W(x_j)S_j\pmod{2^{2q}}.
\tag{2}
$$

### The weighted sum

On every aligned block $[a,a+L)$ with $L=2^d$ dividing $a$, counting each reciprocal gives

$$
\sum_{j=a}^{a+L-1} S_j
=2L H_a+2(a+L)(H_{a+L}-H_a)-L
\equiv-L\pmod{2L}.
\tag{3}
$$

Start with the constant weight $W(x_0)=1$. Bisect the whole interval recursively, assigning to each block the weight at its left endpoint. When a block $[a,a+2L)$ splits, only its right half changes weight. In the product for $x_{a+L}/x_a$, every denominator $a+i$ with $1\le i\le L$ has order at most $d$, as $2L$ divides $a$. Thus $x_{a+L}\equiv x_a\pmod{2^{s-d}}$. By (1) the weight changes by a multiple of $2^{s-d+1}$. The sum on that half is divisible by $2^d$ by (3), so the weighted sum is unchanged modulo $2N$.

At singleton blocks the weights are exact. Applying (3) to the initial interval gives $\sum_j W(x_j)S_j\equiv -N\pmod{2N}$. Substitution in (2) proves the theorem.

## Five bits of the unit

Writing $r=2a$ and $t=2b$ gives the refinement

$$
U_q\equiv A+B(a+b-1)\pmod{32}.
$$

| Row index $q$ | $A$ | $B$ |
|---|---:|---:|
| 2 | 1 | 4 |
| 3 | 11 | 12 |
| 4 | 31 | 28 |
| 5 | 7 | 28 |
| at least 6 | 23 | 28 |

To verify it, the theorem reduces all $q\ge6$ to $q=6$. For $2\le q\le6$ expand each $(x^2)^a$ by the binomial theorem with $x=\binom{2^q-1}{k}$. Then $U_q$ is a sum over $i\ge1$ of

$$
\frac{\sum_k(x^2-1)^i}{2^{q+2} i!}
\frac{(a)_{\underline i}-(b)_{\underline i}}{a-b},
\qquad
(z)_{\underline i}=\prod_{j=0}^{i-1}(z-j).
$$

The second factor is integral. The first has order at least $3i-(i-1)-q-2\ge5$ for $i\ge7$. The six remaining first factors reduce to $(A,B,0,0,0,0)$ by direct integer summation. The first two divided differences are $1$ and $a+b-1$, as required.

## Verification

Run `python3 check.py` with Python 3.9 or newer and compare the output to [checks.txt](checks.txt). The script uses Pascal addition for the finite certificates. A separate stress test evaluates literal binomial sums modulo $2^{200}$ through $q=11$, including exponents separated by $2^{128}$. The finite checks support the displayed tables. The induction and block argument are mathematical proofs for review and have not been formalized in a proof assistant.
