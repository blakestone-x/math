# Four prime factors with at least two simple factors

Blake Stone research repository · 1 January 2027 · Developed with OpenAI Codex

Write $\tau(n)$ for the number of positive divisors and $S(n)=\sum_{d\mid n,\,d<n}d\,\tau(d)$. A prime is *simple* in $n$ if it occurs to exponent one.

**Theorem (computer-assisted).** If $n$ has exactly four distinct prime factors and at least two of them are simple, then $S(n)\ne n$.

The [November proof](../four-primes.tex) handles three or four simple factors. Its two programs were replayed for this note. They match [the original counts](../four-prime-checks.csv) and [independent check](../four-prime-crosscheck.txt). We prove the case of exactly two below. In particular, any fixed point on four distinct primes has **at least three repeated prime factors**. The [full question](https://oeis.org/A245211) remains open.

## 1. The equation and three levels of approximation

Write the exponents as $a,b,1,1$ with $a\ge b>1$, and put $D=4(a+1)(b+1)$ and $C=D+1$. For a prime power $r^e$ define

$$
 H_e(r)=\sum_{k=0}^e(k+1)r^k,\qquad
 F_e(r)=H_e(r)/r^e
 =e+1+\frac{e}{r-1}-\frac{1-r^{-e}}{(r-1)^2}.
$$

Adding $n\tau(n)$ and using multiplicativity gives the necessary and sufficient condition

$$
 \prod_{r^e\parallel n} F_e(r)=C. \tag{1}
$$

For every base $r$, the distinct proper divisors $1,n/r$ give $r>De/(e+1)$. All primes are odd. Since $C$ is odd, each $H_e(r)$ is odd and so is $(e+1)(e+2)/2$. Thus $e\equiv0,1\pmod4$, $b\ge4$, $D\ge100$. All bases exceed 50.

The idea comes from the partial products in the [three-prime proof](../three-primes.tex). Start each factor at $e+1$. Order the following changes by increasing **size**.

* At size $r$, a simple prime takes its exact value $2+1/r$. A repeated prime takes the value
$$
 G_e(r)=e+1+\frac e{r-1}-\frac1{(r-1)^2}.
$$
* At size $r^{e+2}$, a repeated prime changes from $G_e(r)$ to $F_e(r)$.

Call the first change a head and the second a tail. The six sizes are distinct. Every change is strictly positive. If $P$ denotes the current product just before a change of size $s$, then $C-P>0$. If the denominator of the product is at most $Q$, this gap is at least $1/Q$. The missing fraction in any factor is bounded by the reciprocal of its next change size. Indeed

$$
 1-\frac{e+1}{F_e(r)}<\frac1r,\qquad
 1-\frac{G_e(r)}{F_e(r)}
 =\frac1{r^e(r-1)^2F_e(r)}<\frac1{r^{e+2}} .
$$

The first bound follows from the finite geometric series. The second uses $e\ge4$. Since $1-\prod(1-u_i)\le\sum u_i$ for $0\le u_i\le1$,

$$
 \boxed{\ s<4 C Q.\ } \tag{2}
$$

At all times we can take $Q$ to be the product of $r$ for each simple head already taken, $r^2$ for each repeated head without its tail and $r^e$ for each completed repeated base. At a simple head or a tail, $4CQ$ increases by a factor at most $s$. At a repeated head the factor is $s^2$. Therefore an upper bound for $4CQ$ is squared or cubed respectively. With at most two heads of each kind before the first tail, this gives

$$
 \min(r_a^{a+2},r_b^{b+2})<(4C)^{36},\qquad
 \max(r_a^{a+2},r_b^{b+2})<(4C)^{72},
$$

where $r_a,r_b$ are the bases of the repeated factors. Here $36=2^2 3^2$ and the second bound allows one earlier tail. Since $4(D+1)<(D/2)^{8/5}$ at $D=100$ and the ratio of right to left is increasing, $b\le55$ and $a\le113$. More precisely

$$
 (4b(a+1)+1)^{b+2}<(4C)^{36},\qquad
 (4a(b+1)+1)^{a+2}<(4C)^{72}.
$$

Both repeated bases are at least $4b(a+1)+1$. These inequalities, the parity test and existence of four nonzero residues modulo 3 satisfying (1) leave **215 exponent pairs**. The largest $a$ is 81 and the largest $b$ is 37.

## 2. Locating a second prime

Let $x$ be the least prime factor. By (2), $x<4C$.

If $x$ is simple, $2x+1>C$ divides $Cn$ by (1), hence contains a prime factor of $n$. Every proper divisor of this odd number is at most $(2x+1)/3<x$. Thus $r=2x+1$ is itself a prime factor of $n$. We can use Section 4 below if $r$ is repeated. Otherwise $2r+1=4x+3$ is coprime to $xr$ and greater than $C$, so a prime divisor of $(2r+1)/\gcd(2r+1,C)$ supplies a third base. There is just one unknown.

Now let $x$ have exponent $i\ge4$ and let $t$ denote the other repeated base with exponent $j$. Write

$$
 g=C x^i-4(j+1) H_i(x)>0,\qquad
 R=\frac{H_i(x)}{\gcd(C,H_i(x))},\qquad L=\frac C{\gcd(C,H_i(x))}.
$$

The second smallest prime $y$ satisfies

$$
 \frac{g}{Cx^i}<\frac1t+\frac1{2p}+\frac1{2q}\le\frac2y,
 \qquad y\le U=\left\lfloor\frac{2Cx^i-1}{g}\right\rfloor,
$$

where $p,q$ are the two simple bases. This uses the exact fractional deficit $1/(2p+1)$ at a simple head. Keeping just the first correction at the repeated base $t$ gives

$$
 t>\frac{(C x^i-g)j}{(j+1)g}.
 \tag{3}
$$

The integer $R>1$ divides the product of the three as yet unknown prime powers, because $\gcd(H_i(x),x)=1$. Reject any case where $R$ has a prime factor at most $x$. In [heads.py](heads.py) this is done by requiring the full part of $H_i(x)$ supported on smaller primes to divide $C$.

### Reducing large second-prime bounds

Put $B=4Cx^2$ and $X=x^{i+2}$. If the first tail is $X$, (2) applied after the least head gives $X<B^{12}$. The remaining heads can at most cube, square and square the bound. If the first tail belongs to $t$, credit $t^2$ to the denominator from the start. The two simple heads can at most square the bound twice. Thus $t^{j-6}<B^4$ in that case.

There is a further test if $j>6$. Let $k$ be the number of simple heads before the $x$ tail, whether or not the $t$ tail has already appeared. For an upper bound on the $t$ tail use $Bt^2$ initially and square at simple heads. The $x$ tail multiplies the bound by $x^{i-2}$. If the $t$ tail occurs earlier, charging all these operations anyway only enlarges the bound. Hence

$$
 t^{j-6}<V_k=B^4 x^{(i-2)2^{2-k}},\qquad k=0,1,2. \tag{4}
$$

For $k<2$ and the $x$ tail first, one must also have $X<(Bt^2)^{2^k}$. If the $t$ tail comes first it suffices to take $k=2$ in (4), since then $t^{j-6}<B^4$. Thus test all three alternatives. If $t\ge T$ by (3) and $t>x$, require $T^{j-6}<V_k$, and for $k<2$ also

$$
 X^{j-6}<(B^{j-6} V_k^2)^{2^k}.
$$

Even when $g$ is tiny this keeps the ranges manageable. Every comparison is made with integers.

## 3. The search using a divisor of the first moment

The first proof uses [least.cpp](least.cpp) to find one prime factor of $R$ up to $2U+1$. For $s>x$ prime, the denominator $(x-1)^2$ in

$$
 H_i(x)=\frac{((i+1)x-(i+2))x^{i+1}+1}{(x-1)^2}
$$

is invertible modulo $s$. Test the numerator modulo $s$, or modulo $s^2$ when $s\mid C$. In the latter case $s=C$, since $x>D/2$. The program verifies this and checks $s\le20\,000$ in the exceptional case. Every modulus is at most $10^9$, so the product of two reduced residues fits in an unsigned 64-bit integer.

Any such factor supplies a second known prime. Try both possible exponents, $1$ and $j$. If the trial finds no prime, there are two possibilities.

1. **$R$ is a prime power.** Recover its possible base by all exact roots of orders $1,\ldots,j$. A simple factor can occur only if the root order is one. Composite roots may be retained as extra cases.
2. **At least two different prime factors divide $R$.** Both exceed $2U+1$. Since $y\le U$, the two largest primes must both divide $R$. By (1), if $y$ has exponent $k$, then $H_k(y)$ divides $Lx^i$ times the powers of the two largest primes left over after dividing by $R$. The factor $y$ itself is coprime to $H_k(y)$. If $k=j$, both large primes are simple and there are no powers left over. If $k=1$, $H_1(y)=2y+1\le2U+1$ is coprime to both. In either case
$$
 H_k(y)=u x^e,\qquad u\mid L,\quad 1\le e\le i .
$$
Here $H_k(y)>C$, as $y>D/2$. For $k=1$ solve directly. For $k=j$, the inequalities
$$
 (j+1)y^j<H_j(y)<(j+1)(y+1)^j
$$
determine $y$ by a single integer root. For the upper bound use $H_j(y)<(j+1)y^j(1+1/(y-1))$ and $1+1/(y-1)\le1+j/y$. Check the result by substitution.

This avoids a primality assumption on any unknown large cofactor. The root filters in [finish.py](finish.py) use only necessary power-residue tests at small primes and the fact that an odd square is $1\bmod8$.

## 4. Completing the remaining bases

After two primes are fixed, the remaining exponents are $j,1$ with $j\ge1$. Divide $C$ by the two known local factors and write the reduced result as $A/E$. By (1) it must equal

$$
 \frac AE=F_j(t)(2+1/q),\qquad t,q>x .
$$

Necessarily $0<A-2(j+1)E<3A/(2(x+1))$, by the deficit bound. Also $E\mid t^j q$. The remaining product lies strictly between $2(j+1)$ and $2(j+1)+1$, because it is $C$ divided by a product strictly greater than $D/(2(j+1))$. Thus $E>1$. A single last factor $F_e(s)$ in lowest terms has denominator exactly $s^e$ and numerator $H_e(s)$.

For **two simple primes**, $E$ equals one of them or their product. Put $b=A-4E$. In the first case the other must be $(2E+1)/(b-2)$. In the second case the primes have sum $(b-1)/2$ and product $E$. Solve the quadratic, retaining positive integer roots above $x$.

For **one repeated and one simple prime**, the possibilities are as follows.

* If $E=q$, solve $F_j(t)=A/(2E+1)$ by the one-factor rule.
* If $E=t^v$ with $1\le v\le j$, recover $t$ by an exact root. The only possible $q$ is
$$
 q=\frac{H_j(t)}{A t^{j-v}-2H_j(t)}.
$$
* Otherwise $E=t^v q$ with $1\le v\le j$. This requires
$$
 (2E+t^v)H_j(t)=A t^j. \tag{5}
$$
For each small prime $\ell\le\min(251,x)$ try every nonzero residue of $t$. A value of $v$ must be possible at every tested modulus. [finish.py](finish.py) stores compatible values as sets of bits. It may skip a modulus if $\ell\mid A$. All sets are empty after intersection in the actual search. A nonempty set would stop the program with an error.

[solve.py](solve.py) implements the cases above. No test assumes primality of an unproved large number. Extraneous integer possibilities would trigger a check, and no such unresolved case occurred.

## 5. Independent enumeration of the second prime

The [second program](independent.py) uses a weaker test modulo 3 and keeps 305 exponent pairs. For repeated minimum $x$ it never needs to choose a divisor of $R$ or use Section 3. It enumerates **every prime $y$** in the intervals

$$
 \max\left(x+1,1+\left\lfloor\frac{D x^i}{2g}\right\rfloor\right)
 \le y\le \left\lfloor\frac{2Cx^i}{g}\right\rfloor .
$$

The lower bound follows by keeping just the first correction of the $y$ factor, which contributes at least $D/(2y)$ to the deficit $g/x^i$. The analogous weaker bound $t>Dj x^i/((j+1)g)$ replaces (3).

* If $y$ is repeated the two remaining bases are simple. The program solves for them directly.
* If $y$ is simple, either $2y+1$ is prime and provides a third base, or it is composite. In the latter case all of its proper prime divisors are below $y$, so $2y+1\mid Cx^i$. In particular $x\mid 2y+1$, because $2y+1>C$. Apply the mixed case only when the full divisibility holds.

[screen.cpp](screen.cpp) sieves these intervals. It can reject a proposed local factor that is divisible by a prime below $y$ other than $x$ and not dividing $C$. It uses Horner evaluation of the defining sum modulo primes at most 499. If $x$ is simple, the second program checks every possible prime divisor greater than $x$ of $4x+3$ when $2x+1$ is also simple. These are among $4x+3$ and $(4x+3)/3$. It checks (5) by direct residue loops with odd primes up to $\min(257,x)$.

Both programs use the same mathematical reductions in Sections 1 and 2. Their implementations and completion paths differ. Thus agreement guards against many programming errors. The inequalities and completeness of the cases still need mathematical review.

## 6. Reproduction and scope

Run in this directory with Python 3.10 or later and a C++20 compiler. On Windows set `CXX` to `clang++` in the environment if the executable is not named `c++`. Use normal Python with assertions enabled. No Python packages or network access are required.

```sh
python -B driver.py
python -B independent.py
```

The complete outputs are in [first.txt](first.txt) and [second.txt](second.txt). The first driver runs 84 small divisor scans and exercises 624 simple and 3,120 mixed positive controls. Among the 598,852 ordered repeated-minimum candidates, 15,300 require a search for a prime divisor. Of those, 2,286 give a prime up to $2U+1$, whose largest tested value is 105,028,561. The remaining 13,014 use the prime-power and exceptional cases. The independent program checks 42,185,929 second-prime candidates in 19,436 intervals with endpoints at most 259,459,200. Its branch counts can overlap. Neither program leaves a possible completion.

The statement directly implies the [two-base step](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1) from the reductions of [@TheLittleOne1234](https://github.com/TheLittleOne1234). Indeed $m$ with exactly two prime factors is positive, the distinct primes $p,q$ coprime to $m$ are simple in $mpq$, and the forbidden equality is precisely (1) after multiplying by $mpq$. The other hypotheses of the step are unnecessary here. The same substitution covers its [next step](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1), the [shared-divisor case](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2), its [bounded](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.R1.H1) and [large](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.R1.H2) branches, and the latter's [first](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1) and [second](https://lefttosolve.com/p/OeisA245211.conjecture.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2) children. These are seven applications of one theorem. This is a research proof outside Lean. It does not give a formal closure on the board.

The main obstacle to enumerating bases directly was the very small gap after a repeated head close to its lower bound. Ordering the tail corrections as well as the prime bases makes the exponent bound independent of that gap. The next case is a single simple factor among four primes. There the final two unknown bases can both be repeated. A useful target is to replace (5) by a comparable test on a denominator of the form $s^u t^v$ when neither exponent of the unknown bases is one.
