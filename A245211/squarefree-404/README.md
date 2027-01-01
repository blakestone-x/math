# Squarefree A245211 through 404 prime factors

Blake Stone research repository · 1 January 2027 · AI-assisted research with Codex

Let $\tau(n)$ be the number of positive divisors of $n$. The [Krizek conjecture](https://oeis.org/A245211) asks whether $21$ is the only positive fixed point of

$$S(n)=\sum_{d\mid n,\ d<n}d\,\tau(d).$$

**Theorem (computer-assisted).** For a positive squarefree integer $n$ with at most **404** distinct prime factors, $S(n)=n$ if and only if $n=21$. Every other squarefree fixed point would have at least **405** factors and at least **49,377** decimal digits.

This extends the [300-factor theorem](../squarefree-300/README.md) by 33 odd counts with two or more distinct prime divisors. The two expensive new counts are 315 and 385. For long gaps we split a hypothetical cycle at a multiplier that consumes the middle prime factor of $2^r+1$. At 315 the two partial searches give 19 residue matches. Every match requires using some prime more times than it is available.

The argument answers finite cases of the [Left to Solve problem](https://lefttosolve.com/p/OeisA245211.conjecture), including the [329-prime case](../squarefree-329-lean/README.md). The unrestricted conjecture and the general squarefree case remain open. The full finite computation here is outside Lean.

## 1. Cycle and size

The cases $n=1$ and $n$ prime fail directly. For $n=p_1\cdots p_r$ squarefree and $r\ge2$, multiplicativity after restoring the omitted term gives

$$\prod_i(2p_i+1)=C\prod_i p_i,\qquad C=2^r+1.$$

The two distinct proper divisors $1,n/p_i$ imply $p_i>2^{r-1}$, so every $2p_i+1$ exceeds $C$. Mark one copy of each prime $p_i$ in the product on the left. Unmarked factors multiply to $C$, so no term $2p_i+1$ can be wholly unmarked. There are $r$ terms for $r$ marks, giving a permutation. On any cycle of length $s$ the unmarked multipliers have integral product $\prod (2+1/p_i)>2^s$, hence at least $2^s+1$. Two or more cycles would give a total above $C$.

In reverse order, with indices read modulo $r$, we have

$$2x_{i+1}+1=d_i x_i,\qquad d_i\in\mathbb N_{>0},\qquad\prod_i d_i=C.$$

After a complete turn $C-2^r=1$ gives

$$x_i=\sum_{j=0}^{r-1}2^j\prod_{a=j+1}^{r-1}d_{i+a}\ge2^r-1.$$

The driver checks $10^{49376}<(2^{405}-1)^{405}<10^{49377}$ by integer arithmetic. This yields the digit bound once the support-size exclusion is established.

## 2. Elimination without a search

At $r=2$, $(p_1-2)(p_2-2)=5$, giving $3,7$ and $S(21)=1+6+14=21$. For even $r\ge4$ the right side of the product equation is nonzero modulo 3. Thus every $p_i$ is 2 modulo 3. The two sides would then be 1 and 2 respectively.

For $r=\ell^a$ an odd prime power, each prime divisor of $C$ has 2 of order $2\ell^j$ for some $0\le j\le a$, since the order divides $2r$ and does not divide $r$. At $j=0$ the divisor is 3. All remaining divisors are 1 modulo $\ell$.

* When $\ell=3$, the multipliers are all 0 or 1 modulo 3. Some are 0, and some are 1 since $3^r>C$. A 0 forces the next vertex to be 1 modulo 3, at which a multiplier congruent to 1 would give a forbidden zero. Hence every 0 would have to be followed by another 0.
* When $\ell\ge5$, the expansion of $(-1+3)^r+1$ modulo 9 gives $C\equiv3r\pmod9$. Exactly one $d_i$ is 3 modulo $\ell$ and the others are 1. Call the vertices just before and after that edge $y,x$. Along the remaining $r-1$ edges, $x+1$ is divided by 2 each time modulo $\ell$. Since $\ell-1\mid r-1$, $y=x\bmod\ell$. Now $2x+1=3y\bmod\ell$ forces $x=1\bmod\ell$, making the next vertex 0 modulo $\ell$. Each vertex exceeds $\ell$.

Exactly 111 odd sizes in $[3,404]$ remain. At 15, fix a factor 3 at edge zero by rotation and put the other factors $3,11,331$ independently at arbitrary edges, allowing coincidences. For all $15^3$ placements, compute $x_0$ from the sum in Section 1, recover the rest by the recurrence and check closure. The first probe in $3,5,7,11$ dividing any vertex rules out respectively $3330,15,20,10$ placements. Every vertex exceeds 11.

## 3. Gaps and starting residues

For the other 110 sizes, write $K=\Omega(C)$ counting prime factors with multiplicity. Each nonunit edge $d_i>1$ consumes at least one factor. The longest run $J$ of unit edges therefore satisfies

$$\left\lfloor\frac{r-1}K\right\rfloor\le J\le r-1.$$

Use primes $q\in\{3,5,11,13,19,29,37,53,59,61,67,83\}$. The driver checks $2$ has order $q-1$ for each one. All are smaller than any possible vertex. In a run of $J\ge q-2$ units we must have $x=-1\bmod q$ throughout. Indeed, the $J+1$ values of $x+1$ would otherwise encounter 1 as they are repeatedly divided by 2.

Partition the range into intervals $[a,b]$ at each threshold $q-2$. Write $M$ for the product of the probes with $q-2\le a$. Delete the longest gap, starting the remaining path just after it. This path goes from $-1$ back to $-1$ modulo $M$, begins and ends with a nonunit, has length in $[r-b,r-a]$, and has no unit run longer than $b$. All its vertices must be units modulo $M$.

## 4. Shorter gaps and smaller factorizations

For every interval except $[81,r-1]$ at $r=315,385$, both programs below use upper bounds on remaining length. Each such bound works in a projection to a divisor $m>1$ of $M$ and gives a necessary condition. Skipping any projection merely increases the search.

For an unused multiset $A$ and a legal residue $x$, let $D(A,x)$ be the largest length of an admissible continuation ending at $-1\bmod m$, consuming exactly $A$ and ending with a nonunit. Leading and internal unit runs have length at most $b$. The empty continuation has length zero at $-1$ with no unused factors. Other empty states and illegal residues have value $-\infty$. For nonempty $A$ take

$$F(A,x)=\max_{\varnothing\ne B\subseteq A}\left(1+D(A\setminus B,((\prod B)x-1)/2)\right).$$

Here the division is in $\mathbb Z/m\mathbb Z$. At $x=-1$, $D=b+F$. Otherwise

$$D(A,x)=\max\{F(A,x),1+D(A,(x-1)/2)\}.$$

A legal unit run away from $-1\bmod m$ hits a forbidden residue in at most $b$ more steps by the argument in Section 3. Thus this recursion terminates and respects the cap on each run.

* [caps.cpp](caps.cpp) works with $x+1$, mixed-radix digits for multiplicities and bottom-up tables. Its joint search begins at a nonunit with an interval of possible remaining lengths. It applies $F$ as an upper bound. At a fixed residue it lets a subsequent run consume any length from 0 through $b$.
* [replay.cpp](replay.cpp) works with $x$, bit subsets for prime copies, a canonical order for identical copies and top-down tables. It permits a run *before* the next nonunit and only demands total length at least $r$. This includes the omitted longest gap as the initial run. At a fixed residue the program takes all $b$ units, which preserves the residue and only helps the length requirement. It applies $D$ as an upper bound. Large projections can be omitted according to the remaining subset size.

Both searches test the full residue modulo $M$ at every actual move. If a failed state is kept for reuse, the key includes the unused factors, the residue and the remaining length requirement. Hash collisions are resolved by exact comparison.

## 5. Splitting a long path

Suppose $r=315$ or $385$, and $J\ge81$. Now

$$ M=3\cdot5\cdot11\cdot13\cdot19\cdot29\cdot37\cdot53\cdot59\cdot61\cdot67\cdot83=46386460035477705.$$

We have respectively $K=17$ or $15$. List the prime factors consumed by successive edges of the path, in any order within an edge. Cut out the edge containing factor number $(K+1)/2$. The forward prefix and the backward suffix each consume at most $(K-1)/2$ factors. Both can be empty. Neither search has to guess the number of nonunit edges, the size of the middle multiplier, or the exact length of the deleted run.

Call the endpoint of the prefix $x$ and the start of the suffix $y$. Write $w$ for the product of all factors left after the prefix and $u$ for the product consumed by the suffix. If $d$ is the central multiplier, then $w=du$ and

$$w x=u(2y+1).$$

**Forward search.** Start at $x=-1$ with $w=C$. A nonunit edge consumes a nonempty submultiset, giving $x\leftarrow(dx-1)/2$. The unused factors determine the new $w$. Follow zero or more units. Require $\gcd(x,M)=1$ and record $wx\bmod M$ at every allowed stop, including the initial one.

**Reverse search.** Start at $y=-1,u=1$. Store $z=uy\bmod M$. Taking a step backwards across multiplier $e$ gives the simultaneous update

$$(z,u)\longleftarrow(2z+u,ue)\pmod M.$$

This avoids division by $e$, which may share factors with $M$. Require $\gcd(z,M)=\gcd(u,M)$ at each step and record $2z+u\bmod M$ at every allowed stop. A unit edge fixes $z=-u$, so any number of such steps there gives the same state.

A real path must give equal residues and must use disjoint copies of the factors on the two sides. These are only necessary conditions. They already suffice to exclude both cases.

| $r$ | Forward records | Reverse records | Equal-residue pairs | Pairs with enough factors |
|---:|---:|---:|---:|---:|
| 315 | 425,853,649 | 392,160,884 | 19 | 0 |
| 385 | 5,974,757 | 23,909,957 | 0 | 0 |

The table counts records with multiplicity. Two independent implementations give exactly the same four columns.

* [bridge.cpp](bridge.cpp) assigns digits to prime multiplicities, explores whole gaps and uses the low eight bits of each residue to choose one of 256 temporary files per side. The remaining 48 bits and a 16-bit multiset identifier fit in one 64-bit word. The program reads each file back, checks the record count, sorts, and visits every pair having equal full keys. It tests the sum in each digit separately. The product of the radices is checked against $2^{16}$.
* [rebridge.cpp](rebridge.cpp) works with $x+1$ and $u(y+1)$ and traverses unit steps one by one. The forward update at multiplier $e$ is $(e(x+1)+1-e)/2$. In reverse the scaled, shifted coordinate $v$ becomes $2v+ue-u$ and the matching key is $2v-u$. Away from zero a unit-only path must fail at some prime probe. For the reverse direction, if $v$ is nonzero modulo a probe then legality forces $u$ nonzero there, and successive doublings encounter $u$. Equal prime copies are assigned low indices from the forward side and high indices from the reverse side. Thus a bitwise intersection is empty precisely when the combined multiplicities fit.

The latter checker makes three passes. The first sets bits for every forward key. The second saves reverse records whose keys pass this bit test and sets bits for those keys in a second array. The third repeats the forward walk, uses the second array to skip impossible matches, then searches the sorted reverse records for every occurrence of the exact key. Since inserting a key sets all of its tested bits, and no bit is cleared, an equal pair cannot be dropped. No probability estimate enters the proof.

All path computations are exact modular arithmetic. Products of full residues use unsigned 128-bit intermediates. Active moduli and the decimal recurrence $10x+c$ fit in 64 bits. A stored projected path length is at most $17\cdot404<2^{15}$. Indices in the small transition tables are below $407^2$ and entries are residues below 407. The largest joint length requirement is 403.

## 6. Validating the inputs

[numbers.json](numbers.json) records the factorizations and witnesses. The [driver](verify.py) generates the required support sizes independently by trial division of the counts. For every one of the 111 counts it verifies the exact product $2^r+1$ and proves every listed factor prime. Every probe is tested by trial division and its powers of 2 are enumerated. There are two forms of primality certificate.

* For 1,512 integers $p$, the complete prime factorization of $p-1$ has already been verified in increasing order. The witness $g$ has $g^{p-1}=1\bmod p$ and $g^{(p-1)/q}\ne1\bmod p$ for every prime $q\mid p-1$. Its order is $p-1$, which forces $p$ to be prime. The initial case $p=2$ has the empty factorization.
* For the remaining 28 certificate rows, let $N$ be the claimed prime and $q=(N+1-t)/s$ a smaller prime already proved. The data specify $P=(x,y)$ and $a$. Set $b=y^2-x^3-ax\bmod N$. The driver checks that $N$ is coprime to 6 and to $4a^3+27b^2$. Thus $Y^2=X^3+aX+b$ is nonsingular over every prime divisor field. Every affine addition requires an invertible denominator or verifies the exact vertical-line case. The checks $Q=sP\ne\infty$ and $qQ=\infty$ imply that $Q$ has order $q$ over **each** prime divisor field. The integer checks $v=(q-1)^2-N>0$ and $v^2>16qN$ give $q>(N^{1/4}+1)^2$. By Hasse's bound a prime divisor $p\le\sqrt N$ could not accommodate this order, since the curve would have at most $(\sqrt p+1)^2$ points. Hence $N$ is prime.

The new numerical inputs come from the [Cunningham Project, Table 2+](https://github.com/postvakje/Reformatted-Cunningham-Project-tables). [PARI/GP](https://pari.math.u-bordeaux.fr/dochtml/html-stable/Arithmetic_functions.html) supplied the curve certificates for the chains at 341, 377 and 403. The [previous result](../squarefree-300/README.md) records earlier data sources and credits. The replay needs neither a factorization service nor PARI.

## 7. Reproduction

Use Python 3.10 or later with assertions enabled and a C++20 compiler supporting unsigned 128-bit integers. In this folder use `python verify.py replay` for the disk-light calculation or `python verify.py both` to run both implementations and compare the long-gap counts. The compiler defaults to `c++` and can be selected with `CXX`. The `caps` calculation needs about 6.55 GB of temporary disk space in the 315 case. Supply `--scratch .` to use a temporary folder here. Allow at least 8 GB free there. Use `--extension-only` to skip the old joint searches. The driver always checks the full input, digit bound and 15-factor calculation.

Two clean Windows ARM64 runs with Clang verified all 1,540 primality certificates, 111 factorizations and 12 probes. Both covered all 761 intervals for the 110 counts after the direct calculation at 15. The bottom-up implementation visited 94,971,967 joint search nodes, the top-down implementation 108,698,581. These totals exclude the long-gap records in Section 5. The [bottom-up log](caps.txt) and [top-down log](replay.txt) show counts for each size.

Run `python controls.py` to exercise the failure paths. Both filters preserved all 24 positive controls among 73 small inputs checked by literal placement and excluded the remaining 49. For the long-gap search, give all 15 atoms residue 1 modulo $M$. All keys coincide. With a single label each side gives $1+\sum_{j=1}^7 2^{j-1}=128$ ordered compositions including the empty path. Both searches detected all 16,384 pairs. Giving one atom a distinct label adds $\sum_{j=1}^7\sum_{k=1}^j k\binom{j-1}{k-1}=448$ paths per side, by marking the part containing that atom. The programs each found $576^2=331{,}776$ equal pairs and precisely $576^2-448^2=131{,}072$ compatible ones. These are synthetic tests of the residue algorithms. The driver also rejected three deliberately damaged data files, one each for a Lucas witness, a curve certificate and a factorization.

The extension is finite. At $r=405$, $2^r+1$ has 23 prime factors counted with multiplicity. Directly expanding the same subset tables becomes expensive. A possible improvement is to exploit the forced adjacency of the multipliers divisible by 3. In the Cunningham factorization of $2^{405}+1$ the only occurrence of a prime that is 2 modulo 3 is the single factor 11. Every end of a consecutive block of 3-divisible multipliers requires a distinct next multiplier congruent to 2, so all the 3-divisible edges must be consecutive.
