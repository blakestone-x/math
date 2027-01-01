# Squarefree fixed points of A245211 through 300 prime factors

Blake Stone research repository · 1 January 2027 · AI-assisted research with Codex

Let $\tau(n)$ count the positive divisors of $n$, and write

$$ S(n)=\sum_{\substack{d\mid n\\d<n}} d\,\tau(d). $$

**Theorem (computer-assisted).** If $n$ is squarefree, positive, and has at most 300 distinct prime factors, then $S(n)=n$ if and only if $n=21$.

Consequently any other squarefree fixed point has at least 301 prime factors and at least **27,274 decimal digits**. The full [Krizek conjecture](https://oeis.org/A245211) remains open. The argument leaves squarefree numbers above this range and does not handle repeated prime factors.

The [November research note](../A245211-research.tex) reached 202. This proof adds all the remaining support sizes through 300. It also reruns the finite cases below 203. The main change is to bound how many steps can still occur in a partially specified cycle. A single small modulus frequently rules out a whole interval of gap lengths.

## 1. Reduction to a single prime cycle

For $n=1$ the sum is zero. At a prime it is one. For $n=\prod_{i=0}^{r-1}p_i$ squarefree with $r\ge2$, adding back $n\tau(n)$ gives the equivalent equation

$$ \prod_i(2p_i+1)=C\prod_i p_i,\qquad C=2^r+1. $$

The two different proper divisors $1$ and $n/p_i$ imply $n>(n/p_i)2^{r-1}$, so $p_i>2^{r-1}$ and $2p_i+1>C$. Mark one occurrence of each $p_i$ among the prime factors on the left. The remaining product is $C$. No factor $2p_i+1$ can be unmarked, since then it would divide $C$. There are exactly $r$ marks. Each factor gets one, giving a permutation of the primes with equations $2p_i+1=c_i p_{\sigma(i)}$. On a cycle of length $s$ the product of its coefficients equals $\prod(2+1/p_i)>2^s$ and is therefore at least $2^s+1$. Two or more cycles would give a product strictly larger than $C$.

Order the primes around this one cycle. Iterating the equation once around and using $C-2^r=1$ gives

$$ p_i=\sum_{j=0}^{r-1}2^{r-1-j}\prod_{t=0}^{j-1}c_{i+t}\ \ge\ 2^r-1. $$

The bound on decimal digits follows by raising this lower bound to the power $r$ and using $10^{27273}<(2^{301}-1)^{301}<10^{27274}$.

## 2. Counts excluded without a search

At $r=2$ the product equation reduces to $(p-2)(q-2)=5$. The primes are 3 and 7, and $S(21)=1+6+14=21$. For even $r\ge4$, reducing the product equation modulo 3 forces every prime to be $2$ modulo 3, since the right side is nonzero. The left side is then $1$ modulo 3 and the right side is $2$.

For an odd prime power $r=\ell^k$ the order of 2 modulo each prime divisor $t$ of $C$ is $2\ell^j$ for some $0\le j\le k$. Indeed it divides $2r$ but does not divide $r$. At $j=0$ we have $t=3$, and otherwise $t\equiv1\pmod\ell$.

If $\ell=3$, every coefficient is 0 or 1 modulo 3. At least one is 0, and at least one is 1 since $3^r>C$. On an edge with coefficient 1 both endpoints must be 2 modulo 3. The next coefficient must then be 1 as well. Going around the cycle contradicts the presence of a multiple of 3.

If $\ell\ge5$, the expansion of $(-1+3)^r+1$ modulo 9 gives $C\equiv 3r\pmod 9$. Thus exactly one coefficient is 3 modulo $\ell$ and the others are 1. Start at the prime $x$ immediately after that coefficient and let $y$ be the prime just before it. We have $y+1\equiv2^{r-1}(x+1)\equiv x+1\pmod\ell$, since $\ell-1$ divides $r-1$. The exceptional edge gives $3x\equiv2y+1$, whence $x\equiv1$. After $\ell-2$ ordinary edges the prime is $2^{\ell-2}(x+1)-1\equiv0\pmod\ell$, impossible by its size.

These arguments follow the [earlier cycle and prime-power proof](../A245211-research.tex). There remain exactly 78 odd counts with at least two different prime divisors between 3 and 300.

## 3. The exceptional small search at 15

Traverse the cycle in reverse, writing $2x_{i+1}+1=d_i x_i$ with $\prod_i d_i=C$. At $r=15$, $C=3^2\cdot11\cdot331$. Rotate one occurrence of 3 into position zero. Place the other three labelled factors independently in any of the 15 positions, including occupied positions. For each placement, starting at $s=0$, replace $s$ by $d_i s+2^i$ for $i=0,\ldots,14$. The result is $x_0$, by iterating the reverse recurrence and using $C-2^{15}=1$. Recover the other entries and check divisibility. The 3,375 placements have first obstructing divisors 3, 5, 7 and 11 in 3,330, 15, 20 and 10 cases respectively. Every entry is at least 32,767.

This direct calculation matters. The relaxed modular search alone admits a spurious candidate at this size.

## 4. Forcing the starting residue

For each of the other 77 counts, take the prime factors of $C$ with their multiplicities. Call their number $K$. A coefficient other than 1 consumes a nonempty submultiset, so at most $K$ such edges occur. If there are $k$ such edges, the $r-k$ unit edges fall into $k$ gaps. The longest length $L$ satisfies

$$ \left\lfloor\frac{r-1}{K}\right\rfloor\le L\le r-1. $$

The probes are $3,5,11,13,19,29,37,53,59,61,67,83$. All are smaller than the primes sought. The driver verifies that 2 has order $q-1$ for each probe $q$. Along a unit edge $x+1$ is divided by 2 modulo $q$. If $L\ge q-2$, the $L+1$ vertices along a longest gap must all have $x=-1\bmod q$. Otherwise $x+1$ runs through every nonzero residue, including 1, making one prime zero modulo $q$.

Partition the range of $L$ at each activation threshold $q-2$. In an interval $[a,b]$ take $M$ equal to the product of the active probes, those with $q-2\le a$. Start just after the longest gap. The walk starts at $x=-1\bmod M$, avoids zero modulo every active probe at each vertex, and returns to $-1$ immediately before the omitted gap. Every other unit run has length at most $b$. Its remaining length, excluding the omitted gap, lies between $r-b$ and $r-a$.

## 5. Bounding the remaining length

Write $y=x+1$. A legal residue has $\gcd(y-1,m)=1$ for any chosen divisor $m$ of $M$. A coefficient $d$ sends it to

$$ T_d(y)=\frac{d(y-1)+1}{2}\pmod m. $$

Let $A$ be the available multiset of prime factors. For every small projection modulus $m$ used in a search, define $F(A,y)$ to be the maximum number of edges in a legal completion that begins and ends with a nonunit edge, consumes exactly $A$, and ends at $y=0$. Let $D(A,y)$ additionally permit an initial run of up to $b$ units. No internal gap may exceed $b$. An impossible entry has value $-\infty$. Set $D(\varnothing,0)=0$ with no trailing run. All other empty entries used as continuations are impossible.

For $A\ne\varnothing$ the recurrence over nonempty submultisets $B$ is

$$ F(A,y)=\max_B \big(1+D(A\setminus B,T_{\prod B}(y))\big). $$

At $y=0$, $D=b+F$ because unit edges fix zero. At a legal $y\ne0$,

$$ D(A,y)=\max\{F(A,y),\,1+D(A,T_1(y))\}. $$

The last recurrence terminates within $b$ unit edges. Some active component is nonzero, and its orbit hits 1 within $q-2\le b$ steps. Illegal residues are always rejected. Processing those chains in order of increasing distance to failure therefore computes the maxima exactly. If $D(A,0)<r$ for the full multiset, even this projection cannot fit a cycle of $r$ edges. During the joint search, $F$ gives a necessary upper bound on the length still needed before the final gap.

## 6. Two implementations

**[Interval search](caps.cpp).** The state consists of $A$, the joint residue modulo $M$, and an interval of allowed remaining lengths. It starts with $[r-b,r-a]$. A step chooses a nonempty $B$, applies $T_{\prod B}$, and checks each legal subsequent unit run. Every extension subtracts its length from both interval endpoints. When the new residue is zero, it stays zero during any number of unit steps. The union of remaining intervals for runs from 0 to $b$ is a single integer interval, so only its lower endpoint needs the extra subtraction of $b$. With $h$ factors left at most $h+(h-1)b$ edges can be used, since both boundary edges must be nonunit. The final edge must return directly to zero with an allowed length of one. The search may admit extra cases by using $b$ in place of the actual $L$. It never loses an actual completion.

**[Second search](replay.cpp).** This implementation uses subsets of labelled prime occurrences with equal copies consumed in a fixed order. It works directly with $x$, chooses the unit run *before* each nonunit, and tests the weaker condition that a return can have length **at least** $r$. The first run represents the omitted longest gap. At $x=-1$ it always takes $b$ units, since this can only increase the attainable length without changing the residue. Other initial runs are enumerated separately until the residue becomes illegal. Projection bounds are computed recursively on demand. A successful exclusion also rules out length exactly $r$.

Neither search tests primality by a probabilistic filter. The [driver](verify.py) checks the full range of counts and verifies all 864 prime certificates and 78 factorizations in [the input](numbers.json). Each prime certificate gives a base with order $p-1$ modulo $p$, by checking the full power and one quotient power for each certified prime factor of $p-1$. The order is at most $\varphi(p)\le p-1$, with equality forcing primality. The smallest certificate is $p=2$. For the search itself, the full probe product is 46,386,460,035,477,705. The programs use 128-bit intermediates for large modular products. There are at most 15 prime occurrences, so even the loose length bound $15\cdot300$ fits the signed 16-bit tables.

## Reproduction

Run from this folder with Python 3.10 or newer and GCC or Clang with C++20 and 128-bit integers. Set the environment variable CXX to the compiler command if needed. Use normal Python with assertions enabled.

    python verify.py caps
    python verify.py replay
    python controls.py

The first two commands check every required count. The option --extension-only restricts the modular search to 201–300. The controls compare both programs with literal placements on 72 synthetic inputs and the real count 15. All 24 positive tests survived both filters, and both excluded the other 49.

| Run | Support sizes in modular search | Gap intervals | Nodes visited in joint search | Survivors |
|---|---:|---:|---:|---:|
| [Interval search log](caps.txt) | 77 | 569 | 49,458,408 | 0 |
| [Second search log](replay.txt) | 77 | 569 | 58,562,175 | 0 |

The [control log](controls.txt) records the small tests. Both runs use the same input, primality checker and direct calculation at 15. The searches over the 77 remaining sizes are implemented independently. Their node counts differ because their states and pruning conditions differ.

## Provenance and next question

The previous [gap search](../verification/gap_cycle.cpp) tested individual gap lengths with boolean completion tables. On the present machine that approach did not finish 231 or 255 within five minutes each. The length bounds, interval grouping and independent second search above address that bottleneck.

The [Left to Solve reduction tree](https://lefttosolve.com/p/OeisA245211.conjecture) supplied intermediate targets. In particular the result implies the [200–300 step](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2) without needing its extra assumptions, including its [remaining case of at least four breaks](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H4.R1.H4). The [Lean proofs](../squarefree-lean/README.md) cover specific cases and a separate unbounded family.

The arithmetic data draw on [the November verification](https://github.com/blakestone-x/math/tree/948d890882b880915411a5cea3e7a2dc0aff0da7/A245211/verification) and three merged Left to Solve files, the [first three-break case](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H1.lean), the [225 and 231 case](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H2.lean) and the [earlier support split](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H1.lean). We generated further factors and order witnesses as needed. The checks rely only on the recorded integers and verify each of them afresh.

The conclusion is a finite support bound. A natural next question is whether one can rule out every support size with exactly two distinct prime divisors, without enumerating the prime factors of $2^r+1$ separately for each $r$.
