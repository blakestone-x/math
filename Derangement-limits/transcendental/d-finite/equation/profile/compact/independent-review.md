# Independent review of the compact five-cell recurrence

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking error in the [manuscript and implementation](../Derangement-limits/transcendental/d-finite/equation/profile/compact/README.md). The common constant-coefficient right divisor is maximal, the minimum span is $70-\deg\gcd(H,R)$ for every nonzero complex polynomial $H$, and the degree frontier translates as stated for divisors of $R$. For arbitrary filters outside this divisor family, the minimum degree at the shortest span remains open.

## Independent construction of the rank and divisor

I compared the underlying equation, input coefficients, arithmetic, block transformation, recurrence pencils, moment expansion and prior proof sources with the current repository. The tested sources matched. I used those block data, but rebuilt the restricted ansatz directly in rational functions. For each coordinate I used $z^i$ from its lower through upper Laurent bound and added the single period vector $(5,4,0,0)/(4z+5)$. For basis row $w$ the two sets of columns were $\theta w+wA$ and $-w$. The shared input columns were $z^a Rr$ for $0\le a\le27$. I cleared denominators separately in each target coordinate, without the manuscript's polynomial gauge or its selected tail rows.

| Block | Auxiliary columns | Coefficient rows | Exact rank of combined constant, slope and input columns |
|---|---:|---:|---:|
| Radical 0 | 72 | 73 | 73 |
| Radical 1 | 72 | 76 | 76 |
| Radical 2 | 72 | 76 | 76 |
| Radical 3 | 72 | 75 | 75 |
| Cubic | 145 | 159 | 153 |
| Periods | 291 | 309 | 298 |

The rank sum is 751 for 724 auxiliary variables and 28 shared inputs. This is an upper bound over $\mathbb Q(t)$ because the columns of each block lie in the span of its constant, slope and input columns. My $768\times752$ stack at $t=271828$ modulo $998244353$ had rank 751. Normalizing its kernel by the last lag gave first lag 785551971. All 28 entries agreed with the expanded polynomials up to scale. This specialization verifies the generic lower rank and a nonzero lag part independently.

For a separate maximality test, I solved the older $886\times886$ system at $74,100,512,1024$ and took the gcd in the lag variable of the resulting primitive vectors. Already the first two had gcd exactly the primitive rational denominator $R$ of degree 43, with endpoints 16 and 288. Each vector divided exactly by $R$ and its quotient agreed projectively with the expanded 28 entries. Any common constant factor must survive all nonzero specializations. The gcd therefore supplies an independent upper bound on that factor.

## Objections checked

1. **A restricted solution might disappear in elimination.** The restriction on the period block embeds injectively into the unrestricted row space. The 727 triangular auxiliary columns are independent over $\mathbb Q(t)$. Thus the nonzero solution has a nonzero lag part. A nonzero signed minor in the selected subsystem forces its lag direction to agree with the solution of the full system. Clearing the parameter denominators before evaluating with Euler derivatives is legitimate, and subsequently dividing out a polynomial in the index preserves an eventual identity.
2. **The right factor might depend on lag conventions.** With coefficients on the left, the rule is $La(N)=a(N-1)L$. Elimination of the highest lag by left multiples of $P$ leaves order below 70. A nonzero remainder would contradict the prior span theorem after clearing denominators. Division on the right by a constant polynomial is ordinary lag-polynomial division, hence preserves polynomial coefficients in the quotient. For $H\mid R$, multiplication by $H(L)$ increases span by $\deg H$ and leaves coefficient degree unchanged. This gives the exact translated frontier, including the strict product inequality with 593.
3. **A further filter could kill a hidden exponential solution.** I factored the leading lag polynomial and checked all nine factors independently. For multiplicity $m$, I formed $q_a(N)(N-a)^v$ directly for $v=0,\ldots,m$ and reduced each of the first $m+1$ coefficient polynomials in the lag variable modulo the factor. The first $m$ vanished. The last was a unit at $v=0$ and a scalar multiple thereof at each tested $v$. Interpolation in $v$ recovered precisely the listed $J(v)/J(0)$, all with positive coefficients. This is exact because the coefficient at depth $j$ has degree at most $j$ in $v$ by the binomial theorem. Thus lower powers cannot cancel the first surviving term.
4. **Pure shifts and repeated roots.** Initial powers of $z$ translate the sequence and leave the gcd unchanged since $R(0)\ne0$. For the rest of $H$, its kernel on tails has dimension $f=\deg H$, with repeated roots supplying polynomial amplitudes. The image of that kernel under $P=QR$ has dimension $f-\deg\gcd(H,R)$ by the preceding injectivity check and Bézout. If $AH=BP$, then $B$ kills this image. An order-$b$ rational recurrence permits at most $b$ independent tails by choosing a common starting point beyond its poles and newest-coefficient zeros. This yields the claimed lower bound. The upper bound uses the lag span of $\gcd(H,R)(L)d$ and ordinary linear dependence over $\mathbb C(N)$.

## Replay and exceptional indices

I used Python 3.12.16 and python-flint 0.9.0 in a separate copy of the published layout. These commands reproduce the submitted tests from the compact directory.

~~~sh
python3 -B expand.py --export /tmp/d0-review.csv | diff -u expand.txt -
python3 -B verify.py /tmp/d0-review.csv | diff -u verify.txt -
python3 -B timing.py /tmp/d0-review.csv
tectonic proof.tex
~~~

Both transcripts reproduced exactly. The six-page proof rebuilt. The 728 interpolation nodes cover the degree bound 727 from the auxiliary columns. The raw degree is 678, the common gcd degree is 75 and the 28 primitive polynomials have degree 603. The expansion has 14,972,888 bytes and SHA-256 **4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688**.

- I counted 7, 3 and 2 zero triangular pivots at 71, 72 and 73. The raw gcd vanishes at 71 and 72 only among those three. The stored vectors agree with the primitive expansion at all three. At 74, 100, 512 and 1024 the old, triangular and cached primitive integer vectors agree entry by entry.
- I divided the expanded newest polynomial by $(N-2)(2N-9)\prod_{i=0}^7(N-i)$. The degree-593 quotient retained its degree modulo $p=1000000009$ and had gcd one with $N^p-N$ there. This independently excludes any further rational root. The triangular pivots and positivity of the shifted raw gcd justify the direct evaluator from 74.
- Direct convolution with the moment series gave nonzero residuals exactly at $8,\ldots,70$ through 1024. All 954 forward updates from 71 agreed for both the filtered and reconstructed sequences. At order 27 primitivity forces every relation to be a polynomial multiple of $Q$. Including all 44 failed indices from 27 to 70 costs exactly 44 additional degrees, yielding 647. Those equations are zero at the failed indices.
- I replaced $R$ by each of $R+1$, $R+z^{22}$, $R-288z^{43}$, its reversal, $zR$, $R/(z-1)$ and $(z-1)R$ while retaining the same operator $Q$. Every damaged pairing failed at all seven test indices. This tests the pairing only. For instance the shifted filter $zR$ still has minimum span 27 with the appropriately shifted recurrence. As positive controls I used actual divisors of degrees 1, 3, 5, 42 and 43 with the corresponding complementary right factor and obtained zero residuals at each test index.

The argument relies on the earlier rational system and minimum-span and degree results. I checked their use and rebuilt the relevant pencil, without re-proving the underlying analytic decomposition or redoing the full earlier degree frontier. Series comparisons and elapsed times are implementation checks. This review provides neither formal verification nor external specialist certification.
