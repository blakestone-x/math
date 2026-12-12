# Distinct multiples in a fixed number of blocks

*12 December 2026 · Blake Stone math project · AI-assisted proof proposal*

Fix $k\ge2$ integral and $k\le c<k+1$. Given a set $D$ of $m$ distinct positive integers with maximum $M$, let $I$ be a block of $\lfloor cM\rfloor$ consecutive positive integers. Write $U(D,I)$ for the number of integers in $I$ divisible by at least one member of $D$. Write $T(D,I)$ for the largest size of a matching between distinct members of $D$ and distinct multiples in $I$.

The exact two-block matching minimum $\min(m,\lceil2\sqrt m\rceil)$ is due to [van Doorn, Li and Tang](https://arxiv.org/abs/2603.28636) for [Erdős problem 650](https://www.erdosproblems.com/650). Here we give an exact reduction to finite sets of arithmetic progressions when the moduli are sufficiently close to their maximum. For general moduli we compare the matching minimum with the same projection problem up to a factor $k$, and identify its growth exponent. This concerns **partial** matchings for fixed $c$. The [companion paper](../README.md) treats full matchings with a growing multiplier.

## Two projection parameters

Take $s$ integer pairs $(x_i,y_i)$ with the $y_i$ distinct. At position $j$ let

$$
A_j=\{x_i+j y_i:1\le i\le s\},\qquad 0\le j<k.
$$

Write $R_k(s)$ for the minimum of $\max_j |A_j|$ and $S_k(s)$ for the minimum of $\sum_j |A_j|$, over such lists. Put both values equal to zero for $s=0$. Translating all $x_i$ or all $y_i$ by the same integer leaves every size unchanged, so we can require both coordinates to be positive. Put

$$
F_k(m)=\min_{0\le s\le m}\big(m-s+S_k(s)\big).
$$

Both $R_k$ and $S_k$ are nondecreasing, and $R_k(s+1)\le R_k(s)+1$ by adding one pair with a fresh second coordinate. In particular

$$
R_k(m)\le F_k(m)\le S_k(m)\le kR_k(m).
$$

**Theorem 1.** Write $t=\lfloor cM\rfloor-kM$. Suppose $k<c<k+1$. Among all $D,I$ as above satisfying

$$
k\sum_{d\in D}(M-d)\le t, \tag{1}
$$

the minimum of $U$ is exactly $S_k(m)$, and the minimum of $T$ is exactly $F_k(m)$. Both formulas hold also if all the moduli must be primes. The minima are taken over $M$ as well. The result makes no assertion of attainment for a prescribed $M$.

For every individual $D,I$, even without (1) and including $c=k$, put

$$
q=\min\left(m,\left\lfloor\frac{k\sum_{d\in D}(M-d)}{t+1}\right\rfloor\right).
$$

Then $U\ge S_k(m-q)$ and $T\ge F_k(m-q)$. Independently of $q$, the unrestricted minima, either with or without the prime requirement, satisfy

$$
R_k(m)\le \min T\le F_k(m),\qquad
R_k(m)\le \min U\le S_k(m). \tag{2}
$$

The exact reduction under (1) uses the **sum** of the projection sizes. It keeps the different positions disjoint. This is the step that improves the factor-$k$ comparison in this range. For $k=2$, $S_2(s)=\lceil2\sqrt{s}\rceil$ for $s>0$. Indeed $s\le|A_0||A_1|$ by distinct differences. For the reverse inequality use $s$ cells in an $a$ by $b$ rectangle, with $a+b=\lceil2\sqrt{s}\rceil$ and $|a-b|\le1$. Assign endpoints $-bi,j$ to cell $(i,j)$ for $0\le i<a,\ 0\le j<b$. The differences $bi+j$ are distinct.

### Proof of the lower bounds

For any subfamily $E\subseteq D$ with $|E|=s$ choose the first $k$ multiples of each of its members in $I$. They exist because $|I|\ge kM$. The resulting progressions have distinct steps. Every position set is contained in the neighborhood of $E$, which consequently has size at least $R_k(s)$. By the deficiency form of Hall's theorem,

$$
T(D,I)=\min_{E\subseteq D}\left(m-|E|+U(E,I)\right).
$$

Here we keep the **original** interval $I$ when passing to a subfamily. Since $R_k$ increases by at most one per step this gives $T(D,I)\ge R_k(m)$.

For the stronger bound, take $k$ consecutive blocks of $M$ integers inside $I$, starting $a$ positions after the leftmost integer. The allowed shifts are $0\le a\le t$. For $d=M-\delta$, let $r$ be the displacement from the beginning of the first block to the first multiple of $d$ there, so $0\le r<d$. Its $j$th successor has displacement $r-j\delta$ relative to the beginning of block $j$, with blocks numbered from zero. Thus $r\ge(k-1)\delta$ ensures that every chosen multiple lands in its own block.

Among the $t+1\le M=d+\delta$ possible shifts, at most $k\delta$ fail this test. In the first $d$ consecutive shifts the displacement runs once through all residues modulo $d$, with at most $(k-1)\delta$ failures, and there are at most $\delta$ further shifts. A shorter range only decreases the count. Averaging over shifts yields a single shift with at most $q$ failed moduli. For any $s$ of the successful moduli, all $k$ position sets now lie in disjoint blocks. Their union has at least $S_k(s)$ elements. Applying Hall's formula to $m-q$ successful moduli proves the two asserted bounds. Under (1), $q=0$.

### Proof of attainment

Start with any list of $m$ integer pairs with distinct $y_i$, all coordinates positive. We realize the list by moduli whose total deficit from the largest can be arbitrarily small relative to that largest modulus. More precisely take

$$
d_i=P+Q y_i,\qquad M=\max_i d_i,
$$

with $Q>0$ and $P/Q$ as large as needed for this fixed list. For pairwise coprime moduli take $Q=(\max_i y_i)!$ and $P\equiv1\bmod Q$. A prime common to two $d_i$ would divide $Q(y_i-y_h)$ and therefore $Q$, which is impossible. For primes instead use the [Green–Tao theorem](https://arxiv.org/abs/math/0404188). In an arbitrarily long prime progression of step $Q$, take $P$ sufficiently far along while leaving $\max_i y_i$ steps after it. This makes $P/Q$ arbitrarily large.

By the Chinese remainder theorem choose an arbitrarily large positive $w$ with $w+Qx_i\equiv0\bmod d_i$ for each $i$. All the multiples in question have the form

$$
w+jP+Q(x_i+j y_i),\qquad j\in\mathbb Z.
$$

Set $\lambda=(1+c-k)/2$ and start $I$ at $w-\lfloor\lambda P\rfloor$. After subtracting $w$ and dividing by $P$, the endpoints of $I$ tend to $-\lambda$ and $c-\lambda$ as $P/Q\to\infty$. We have $-1<-\lambda<0$ and $k-1<c-\lambda<k$. For each fixed $j$ the scaled multiples above tend to $j$, uniformly over the finite list. Checking $j=-1,0,\ldots,k$ proves that exactly the positions $0,\ldots,k-1$ occur for large enough $P/Q$, since the multiples are increasing in $j$. The positions are in disjoint ranges, and within each position the coincidences are exactly those in $A_j$. Also $\sum_i(M-d_i)=O(Q)$ for the fixed list. Thus (1) holds when $c>k$ and $P/Q$ is sufficiently large.

A list minimizing $S_k(m)$ gives the union upper bound. For the matching upper bound, choose $s$ attaining $F_k(m)$, take a list minimizing $S_k(s)$, and append $m-s$ pairs with new steps before the realization. The first $s$ moduli can use at most $S_k(s)$ positions in total, and the appended moduli can add at most $m-s$ matched pairs. This proves Theorem 1.

## The exponent for each fixed multiplier

**Theorem 2.** For $k\ge2$ let

$$
\alpha_k=\inf_{s\ge2}\frac{\log R_k(s)}{\log s}.
$$

For every fixed $k\le c<k+1$, the unrestricted matching and union minima in (2) both lie between $m^{\alpha_k}$ and $m^{\alpha_k+o(1)}$. The assertion also holds for prime moduli, and for the restricted minima of Theorem 1 when $c>k$. In particular, passing from counting locations to requiring a matching preserves the exponent.

Indeed, $R_k(ab)\le R_k(a)R_k(b)$. Encode two optimal lists as $(x+B x',y+B y')$ for a sufficiently large integer $B$, using all pairs of rows. The steps are distinct, and each position has at most the product of its original sizes. For fixed $s\ge2$, take the least $h$ with $s^h\ge m$. Then $R_k(m)\le R_k(s)^h$. This proves the exponent formula by (2) and the definition of the infimum.

For an **open real interval** of length $cM$, the same exponent holds. If $c>k$, it contains at least $kM$ consecutive integers. If $c=k$, it contains at least $kM-1$, so deleting the single modulus $M$ leaves enough room for $k$ multiples of each remaining modulus. This gives the lower bound $R_k(m-1)$ for $m\ge2$. The preceding construction still works for open intervals since the limiting endpoint inequalities are strict.

### Three blocks and the sum–difference problem

For a finite set of integer pairs $(a,b)$ write $N$ for the largest of the three image sizes of $a,b,a+b$. Let $\beta$ be the least exponent for which the number of distinct $a-b$ is at most $N^\beta$ for every such set. Then

$$
\alpha_3=1/\beta.
$$

Indeed, retain one pair for each difference and put $x=2b$, $y=a-b$. The three projections are $2b,a+b,2a$. Conversely from a progression use $(a,b)=(x+2y,x)$ to obtain differences $2y$. Thus $R_3(s)$ is exactly the least possible $N$ for $s$ distinct differences. This also gives the connection with the difference-count question in [Erdős problem 1097](https://www.erdosproblems.com/1097).

The [Katz–Tao bound](https://arxiv.org/abs/math/9906097), Theorem 1.1, gives $\alpha_3\ge6/11$. The following explicit upper certificate gives

$$
\frac{6}{11}\le\alpha_3<0.56211708.
$$

The lower bound here uses the classical published theorem. A [2026 preprint of Farnamfar](https://arxiv.org/abs/2611.19594) reports a smaller upper bound on $\beta$, implying a stronger lower bound on $\alpha_3$ if used. We do not rely on that preprint.

For the certificate use the seven pairs from [Lemm, Theorem 2.1](https://arxiv.org/abs/1404.3745), in order

$$
(0,1),(1,1),(1,0),(2,0),(2,-1),(3,-1),(3,-2).
$$

Give them symmetric integer weights $(a,b,d,e,d,b,a)$ with

$$
a=2496162,\qquad b=281531402,\qquad d=2242406979,\qquad
e=10^{10}-2(a+b+d).
$$

Normalize by $10^{10}$. If $H$ is the entropy of this law and $h$ the largest entropy of the three image laws, then $h<0.56211708 H$. The [exact check](check.py) encloses logarithms by the series for $2\operatorname{arctanh}(z)$, bounding its tail geometrically after reducing the logarithm argument to $[1,2]$.

To justify the passage from entropy to a bound for $\alpha_3$, take all words in these seven symbols of length $r$ with the exact specified frequencies, for multiples $r$ of $10^{10}$. The seven differences are distinct. Encode the coordinate words by powers of a fixed base exceeding the diameter of the difference digits. Reducing modulo that base one position at a time proves that the encoded differences are distinct. By the multinomial formula and Stirling's estimate the number of words is $\exp(rH+O(\log r))$, and each of the three image sets has size at most $\exp(rh+O(\log r))$. Thus $\alpha_3\le h/H$ by its infimum definition. This argument uses a strict numerical margin and makes no claim that a limiting exponent is attained by one finite set.

## Context, checks and limits

The progression method comes from [Green and Ruzsa, §4](https://arxiv.org/abs/1712.02108), who compare prime-multiple unions with arithmetic Kakeya sets. A [2026 note on problem 1143](https://www.ulam.ai/research/erdos1143-partial.pdf) gives the comparison for nonintegral multipliers as well. The [three-position analysis for prime unions](https://erdosproblems.ai/wiki/research/prime_multiple_long_intervals) uses the same exponent and Lemm configuration. The weights above were optimized separately for an exact numerical certificate. There is no claim of a new sum–difference record.

The finite contribution here is the simultaneous shift giving the exact sum of projection sizes under (1), with a bound on the number of exceptions outside that range, together with the matching formula. The proof does not determine the unrestricted minimum for $k\ge3$, evaluate the projection minima in general, or determine the minimum for a prescribed prime tuple in [problem 1143](https://www.erdosproblems.com/1143). In particular the two-block theorem does not follow for unrestricted divisors just by applying (1).

Run `python3 check.py` with assertions enabled. The [recorded diagnostics](verification.txt) also compare the shift count with direct enumeration, verify examples of the coprime realization and check the matching formula on individual incidence graphs. Finite tests do not establish the unbounded assertions.
