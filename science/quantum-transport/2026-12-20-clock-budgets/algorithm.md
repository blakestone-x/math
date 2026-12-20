# Constructing the three integer slowdowns in polynomial time

Assume rational positive transition rates on the present edges of a finite irreducible continuous-time Markov chain violating detailed balance. Let $0<\eta<1$ be rational. The input may also specify a finite list of rational starting laws and, as in [the holding-time theorem](../2026-12-20-three-clocks/clocks.md), either one state to be slowed or a nonconstant rational observable to be detected.

**Proposed algorithmic theorem.** One can construct integer multipliers on three states with all the simultaneous conclusions of that theorem in deterministic polynomial time in the **binary input length**. The strictly leading pair has coherence ratio at least $(1-\eta)$ times the best trace optimum (2) there, maximizing over triples satisfying the request if any. In the observable option we optimize over triples on which the observable is nonconstant. The construction does not enumerate subsets of the state space, although the guarantee holds for every ordered pair of nonconstant binary observations. The integers may be large. The [sharp order result](integers.md) addresses magnitude under different assumptions.

The key is to avoid **all** low-degree polynomials with a common coefficient bound which would hide a mode from a specified measurement. Three variables suffice. We then use a resolvent comparison to certify the rate and frequency. No eigenvalue solver or algebraic-number output is needed.

## 1. Choosing the ray of slowdowns

Multiply all rates by a common positive integer to clear denominators. This merely changes the time unit. Use $-K$ for the resulting generator. Compute its stationary probabilities $\pi$. Compute the trace on every allowed triple by rational elimination. Select a triple $I$ maximizing the square of the trace optimum among the nonreversible traces. Such a trace exists by §2 of the holding-time theorem and its optimal squared ratio $q^2>0$ is rational by §3 there. One has $q\le 1/\sqrt3$ by the quadratic formula in that section. Let $J=I^c$.

Write $M$ for the selected trace and take the optimal positive diagonal scaling $L$ on the triple, multiplied by a common integer to make its entries positive integers. Put $T=L^{-1}M$ and $s=\operatorname{tr} T>0$. Its eigenvalues are $0,s(1\pm i q)/2$. The scaling is unique up to a common factor and computed rationally. We will use
$$
                  H_i=t L_i+x_i\quad(i\in I),\qquad
                  H_j=1\quad(j\in J)
$$
for positive integers $t,x_i$. The three entries of $x$ and a first lower bound on $t$ will ensure visibility of all desired projections. A second lower bound on $t$ will force the visible pair to be strictly leading.

## 2. Avoiding invisible modes without enumerating observations

Use the moving irreducible factor $P(z,H_I)$ of §4 of [the bounded-intervention proof](bounded.md). Compute it by expanding $\det(K-zH)$ in the three multiplier variables and dividing out the polynomial greatest common divisor in $z$ of its at most eight coefficients, then clearing denominators. Thus $P$ has integer coefficients, degree at most $n$ in $z$ and degree at most one in each multiplier. The removed factors divide $z^3\det(K_{JJ}-z I_J)$ up to a constant, with determinant one when $J$ is empty.

For any of the specified observations the corresponding numerator is
$$
                   N=a\,\operatorname{adj}(K-zH)\,H b .
$$
Here $a$ is an initial distribution or the stationary row pairing of a real observable with diagonal weights $\pi_i H_i$. The column $b$ is a set indicator or a specified observable. We can multiply $a,b$ separately by positive integers so their entries are polynomials in the multipliers with integer coefficients. Take $U\ge1$ an integer bounding the absolute entries of $K$ and all resulting row and column coefficients. This is immediate from the explicit starting laws, stationary weights and optional observable after clearing denominators. All set indicators have entries zero or one.

Use $\|\,\cdot\,\|_1$ for the sum of absolute polynomial coefficients in all variables, a submultiplicative norm. Determinant expansion gives
$$
               \|N\|_1\le V=n^2 U^2 (n-1)!(U+1)^{n-1}.
$$
Each entry of $a$ or $b$ is a single monomial up to a scalar. By the generic visibility argument in the cited §4 each polynomial $R_N=\operatorname{Res}_z(P,N)$ is nonzero. By the Sylvester determinant each has
$$
   \deg_{H_i}R_N\le D=4n,\qquad
           \|R_N\|_1\le W=(2n)!\max(\|P\|_1,V)^{2n}.
$$
Indeed $N$ has degree at most $n-1$ in $z$ and at most three in each multiplier. These bounds hold for all the observations without forming any of the resultants.

Choose $B=W+2$ and
$$
                  x=(B,B^{D+1},B^{(D+1)^2}).
$$
Then $R_N(x)\ne0$ simultaneously for every observation. Each monomial gives a distinct power of $B$ by base-$D+1$ encoding of its exponents. The largest such power with nonzero coefficient dominates the sum of all lower powers with their integer coefficients, by the norm bound. Now $R_N(tL+x)$ is a nonzero univariate polynomial in $t$ by its constant term. Its coefficient norm is at most
$$
           W'=W(1+\max_i L_i+\max_i x_i)^{3D}.
$$
Thus every integer $t\ge W'+2$ avoids all these roots by the same dominance argument.

## 3. A rational lower bound on the common factor

For matrices use the maximum absolute row sum norm $\|\cdot\|_\infty$. Set
$$
 \begin{aligned}
 C&=\max(1,\|K_{JJ}^{-1}\|_\infty),&
 A&=2\,\frac{\max_{i\in I}\pi_i L_i}{\min_{i\in I}\pi_i L_i},\\
 D_1&=2 C^2\|K\|_\infty^2+\max_i x_i,&
 r&=\eta s q^2/8 .
 \end{aligned}
$$
Use $C=1$ and omit all eliminated blocks for empty $J$. Choose an integer
$$
                t\ge W'+2,\qquad t>4Cs+4 A D_1 s/r .
$$
All these operations are rational.

Consider the region $\Re z\le t/(2C)$. Here
$$
                    \|(K_{JJ}-z I_J/t)^{-1}\|_\infty\le2C .
$$
Indeed for real $a=1/(2C)$, the geometric series in $a K_{JJ}^{-1}$ gives the bound and nonnegativity at $a$. The spectrum of $K_{JJ}$ lies strictly to the right of $a$. For instance $K_{JJ}^{-1}\mathbf1>0$ gives a positive diagonal similarity with every row sum at least $1/C$ and nonpositive off-diagonal entries, so Gershgorin applies. The inverse for $z/t$ is therefore the convergent Laplace integral of the nonnegative killed semigroup against $\exp(uz/t)$ in time $u\ge0$. Its absolute entries are bounded by those of the inverse at $a$.

The reduced equation at decay rate $z/t$, after left multiplication by $L^{-1}$, has matrix
$$
      T-z I_3+E(z),\qquad \|E(z)\|_\infty\le D_1 |z|/t.
$$
Use the resolvent identity on the eliminated block, $\|L^{-1}\|_\infty\le1$ and the additional diagonal $-z L^{-1}\operatorname{diag}(x)/t$.

By [normality at the optimum](integers.md) §1, unchanged by common scaling of $L$,
$$
                \|(T-z I_3)^{-1}\|_\infty\le
                  A/\operatorname{dist}(z,\operatorname{spec}T).
$$
This follows by diagonal similarity in the stationary weights and $\|\cdot\|_\infty\le\sqrt3\|\cdot\|_2$ in dimension three. Outside the three open disks of radius $r$ about the eigenvalues, still in the stated half-plane, we have
$$
      \|(T-zI_3)^{-1}E(z)\|_\infty<1 .
$$
Use $|z|\le2s$ or, for $|z|>2s$, distance at least $|z|/2$. Thus there are no zeros outside the disks. They are disjoint and inside the half-plane. On their boundaries the same estimate holds on replacing $E$ by any multiple in $[0,1]$. The argument principle gives exactly one zero in each disk.

One root is the stationary zero. The other two form a simple strictly leading nonreal pair after division by $t$. Their coherence ratio is at least
$$
                   \frac{s q/2-r}{s/2+r}\ge(1-\eta)q.
$$
They cannot be roots of the removed factors in §2 since they are nonzero and lie strictly to the left of the eliminated spectrum. Nonvanishing of all the resultants now proves simultaneous visibility as in the bounded-intervention argument.

## 4. Bit complexity

The number of candidate triples is at most $\binom n3$. Elimination, inversion and stationary weights use rational linear algebra on matrices of order at most $n$, with polynomial bit lengths by determinant bounds after clearing denominators. For $P$ one can evaluate the determinant at each of the eight binary multiplier triples and at $n+1$ integer values of $z$, then interpolate in $z$ and use multiaffinity in the three multipliers. The univariate greatest common divisor is computed in polynomial bit time, for instance by subresultants. There are only eight coefficient polynomials. Primitive factors have polynomial bit lengths by the standard univariate factor bound or directly by bounding all their roots with the input polynomial's coefficient norm and their leading coefficients by its leading coefficient in modulus. Hence $P$ and the constants through $W$ have polynomial bit length.

The exponents used for $x$ and $W'$ are polynomial in $n$. The additional bound on $t$ uses rational operations on quantities of polynomial bit length as well. Taking the least integer meeting both displayed bounds on $t$, or one larger, proves the same size bound on the output. All steps therefore take polynomial bit time. This calculation selects the mean holding times. It does not estimate the cost of observing the resulting late-time oscillations.

## 5. Exact reference implementation

Run the following commands with Python 3.11 or later. The script uses the standard library.

```sh
python3 -B construct.py | diff -u construct.txt -
python3 -B construct.py four.json
```

[The implementation](construct.py) takes integer rates or strings for rational entries. See [the sample input](four.json) and the module docstring for optional fields. With no input path it runs four deterministic checks, including a fixed factor shared by all clock choices. The default JSON result represents the multipliers by a compact formula and reports their actual bit lengths. Add `--hex` to write complete hexadecimal values, which exceed three million bits per changed clock even in the four-state example. The calculation demonstrates a worst-case guarantee and makes no claim of practical efficiency at these sizes.

This is an AI-assisted mathematical derivation for independent review.
