# Finite populations before the tenth greedy term

**14 December 2026 · Blake Stone math project · Computer-assisted proof proposal**

## 1. The two thresholds

Let $w_i=\gamma_i(h)$ be the positive terms of the greedy $B_h$ sequence starting at zero, formed by adjoining the least larger integer maintaining uniqueness of unordered sums of $h$ members with repetition. Write $w=(w_1,\ldots,w_9)$, $W=w_9$, $Y=w_{10}$. A skip is an integer $W<x<Y$. Its cost is the least positive number of copies of $x$ remaining on one side of such a collision after cancellation. Let $N_2(h)$ count the cost-two skips.

**Theorem.** Continue the repaired region count $L$ as in §2. Then

$$
N_2(h)=L(h)+C(h)\qquad (h\ge1),
$$

where $C$ is the [signed table](corrections.txt), zero at unlisted orders. There are 412 positive entries of sum 51,554,911 and 51 negative entries of sum $-33,856,794$. The largest $h$ with $C(h)<0$ is 799, with $C(799)=-2,077,043$. The largest $h$ with $C(h)>0$ is 5,646, with $C(5646)=1$. Thus the first permanent lower bound starts at **800** and permanent equality at **5,647**. With the [full finite table](N2.txt),

$$
\sum_{h=1}^{23323}N_2(h)=596,029,498,186,192,481,685.
$$

These are claims about cardinalities. An inequality $L\le N_2$ verified by separately counting both sets need not give an injection of points by any prescribed map. The 53,324 onset for the eventual quasipolynomial remains unchanged.

We assume the earlier project proofs of [the weights and minimal tenth term](../../../../finite/README.md), [the quarter cover](../../../../README.md), [maximum costs](../../../README.md), [the infinite count and its transition](../../onset/README.md) and [the preceding finite calculation](../proof.md). We use [O'Bryant's signed criterion, Lemma 3.1](https://arxiv.org/pdf/2312.10910v3#page=5). Indeed, for $P(v)=\sum_i\max(0,v_i)$ and $N(v)=P(-v)$, separating signs and padding with zeros gives the multiplicity-$m$ test

$$
w\cdot v=mx,\qquad v\in\mathbb Z^9,\qquad P(v)\le h,\qquad N(v)\le h-m. \tag{1}
$$

The earlier theorem leaves exactly two skips needing three copies, at $h=5,21$. So one-copy escapes count $N_2$ after subtracting one at each of these two orders. Both are in the earlier direct calculation. Every new direct or geometric order has maximum cost two.

## 2. What the formula counts

Use $S=\{1,5,11,15,21\}\bmod 30$ and put $L=0$ on $S$. Elsewhere use the actual weights and the eight relation columns in [inputs.py](../../../../inputs.py), adding the ninth entry $-\mathbf1_{i=8}$ to column $i$. The successive $-1$ entries and $w_1=1$ give an integral kernel basis by elimination.

Use the model $j$ and permutation from [geometry.py](../../geometry.py). For $\pi_m$ append the coefficient $m-\sum v_i$ at index zero, permute and omit the new index zero. The first three output slots come from $(1,2,3),(3,1,2),(0,2,3),(3,2,0)$ for models $0,2,3,13$ respectively. Slots four through nine stay fixed. The augmented positive sum is $\max(P(v),m+N(v))$, so this preserves the budgets. Apply $\pi_0$ to the columns and the fixed unimodular column change there, obtaining $B$. Thus for $X(y)=w\cdot\pi_1^{-1}(y)$ all one-copy trials at this value are $y+Bz$. The ninth row of $B$ is $(0,\ldots,0,-1)$.

Let $Q,p$ be the first two descending Euclidean digits of $Y-1$ at $W,w_8$. For the thirteen pairs $(z,u)$ in FACETS of [geometry.py](../../geometry.py) write $Jy\ge b$ for

$$
u\cdot y\ \ge\ h+u_9-u\cdot Bz. \tag{2}
$$

Each inequality rules out its shift in (1), since the specified positive or negative support bounds the relevant charge below, even if signs change. Define $L$ by counting the integer points in the disjoint union

$$
\{Jy\ge b,\ y_9\le Q-1\}
\quad\cup\quad
\{Jy\ge b,\ y_9=Q,\ y_8\le p\}. \tag{3}
$$

These are the bulk and the truncated layer. This definition prescribes a formal lattice count even when (3) does not parametrize skips. For instance $L(2)=59$ and $N_2(2)=0$. No use of this formal count as a bound at small orders is implicit.

**Infinite continuation.** For $h\ge23324$ the ordinary columns already satisfy the actual relations and coincide with the ones in the [onset theorem](../../onset/proof.tex). Its top digit bounds agree with $Q,p$. Indeed its accepted digits are nonnegative and bounded by $h$, with seventh between $.290h$ and $.295h$ and eighth at most $h/5$. The earlier ratio bounds give $\sum_{i<7}w_i/w_7<1/5000$, $w_8/w_7\ge .39h-240$, $W/w_8>h/4$. Thus the seventh and lower terms together are strictly between 1 and $w_8$, while the eighth and lower terms sum to less than $W$. Subtracting one preserves the top two digits. That theorem proves $L=N_2$ throughout this infinite range, including the eventual zero classes.

**Exact finite lattice counts.** For $4000\le h<23324$ we use the [preceding table](../region.txt), which already proved the injection and computed both parts. For every ordinary $h<4000$ we compute (3) twice with [chamber20.py](chamber20.py). Only the right sides change. The recession, perturbation and cone arguments on pages 6–7 of the [onset proof](../../onset/proof.tex) apply to arbitrary integral right sides. In brief, full rank and a positive dependence of the rows (omitting the cap in the eight-dimensional dependence) kill all recession directions. Replace row $i$'s right side by $b_i-\epsilon^i$ to break ties without changing the integer points. For each nonsingular submatrix $K$ of the appropriate dimension, compute $d=|\det K|$, $D=dK^{-1}$. Feasibility of its perturbed vertex is obtained by exact signs, breaking ties by the first nonzero infinitesimal coefficient. In the integer tangent cone, slack $s$ satisfies $s\ge0$ and $Ds\equiv-D b_K\pmod d$. The cone series separated into these residue classes gives the contribution via [Brion's formula, Beck–Haase–Sottile §2](https://franksottile.github.io/research/pdf/brion.pdf).

The first pass evaluates the cone polynomials modulo $2^{127}-1$ with base 71. The second reverses the perturbation, uses base 73 and **exact rational** addition. It verifies each reported integer in each dimension, including empty sets. This removes any need to assume an a priori upper bound on the formal count at small orders. [Results](region.txt) and [cone totals](cones.txt) cover 3,332 new ordinary rows and eight older controls in the second pass.

## 3. The finite partition and direct part

The previous lookup settled 19,561 orders, including all zeros and both triples. Its full six-part replay passed with the repaired, initialized row temporary. The 3,762 missing orders split into two disjoint lists in [inputs20.py](inputs20.py). We count 408 directly, comprising those below 1,300 and $1,648,1,798$. The other 3,354 use the geometric argument in §§4–5. At 1,648 and 1,798 the primary contact lower-bound test was insufficient. The direct answers there are 1,460 and 5,441.

For the direct list $h\ge122$ we use the [canonical maximum of the preceding proof, §2](../proof.md). Here $W>4w_8$ and the quarter cover suffices for top digits below $l=\lfloor h/4\rfloor$. Every $r\in[0,W)$ has unique nonnegative descending digits $d$ with $\sum_{i\le j}d_iw_i<w_{j+1}$ for $j\le8$. For an integer kernel shift $k$, a feasible one-copy trial has $k_9W\ge-hw_8$, hence $k_9\ge-l$. Its covered top digits start at $l$ if there are any. With $k'$ the first eight entries set

$$
T(d)=\max\big(\{l-1\}\cup
\{h-k_9-P(d+k'):\ wk=0,\ k_9\ge-l,\ N(d+k')\le h-1\}\big).
$$

Sum $\max(0,\lfloor(Y-1-r)/W\rfloor-T(d))$ over $r$. To generate all useful shifts, at remaining difference $R$, budgets $p',n'$ and current digit interval $[a,b]$, require
$$
-n'-b\le k_i\le p'-a,\qquad R-p'w_{i-1}\le k_iw_i\le R+n'w_{i-1}+w_i-1
$$
with $w_0=0$. These follow from the signed lower-coordinate budgets and the Euclidean remainder bound. Subtract only minimum charges and descend. On an integer box the two corners bound each charge. Carry a guaranteed covered top digit, drop shifts unable to improve it and contract the box only where a shift covers every remaining layer. When both bounds on $T$ agree and the whole box is canonical with constant layer cap, count it by multiplication. Bisect other boxes disjointly and retest all surviving shifts at a singleton.

[direct.cpp](direct.cpp) implements these same operations on eight 16-bit lanes when available. For the new rows $h\le1798$, each digit lies in $[0,h]$ and each shift entry in $[-2h,2h]$. Pair sums and full charges use 32 bits. The cut distance, if applied, is less than 16,000, so adding or subtracting it fits signed 16 bits. Larger cuts cannot change any endpoint since $3h<16000$. Weighted operations and counters use the previous signed 128-bit bounds. The [408 rows](direct.txt) visit 1,844,690,074 boxes. The scalar code reproduced all fields on [46 common rows](scalar.txt). [Another 21 direct computations](controls.txt) match geometric answers, including five positive corrections.

## 4. Extending the geometric argument

All checks in this section are on the 3,354 geometric orders only. Write $G=288000$, $A$ for the common slope in [geometry.py](../../geometry.py), $D=GB-hA$, and $P^+=\{Jy\ge b,\ y_9\le Q\}$. Use nonnegative dual combinations of these fourteen rows for each signed coordinate, exactly as in [the earlier finite proof, §3](../proof.md). Such combinations remain valid whenever the right sides change. For $Gy/h$ the [certified lower and upper corners](geometry.txt) are

$$
\begin{aligned}
a&=(248200,26918,90201,15029,49675,25190,15895,34214,99769),\\
b'&=(252630,33101,96136,19334,58272,32660,24071,43417,101893).
\end{aligned}
$$

For row $i$ put $f_i=\max_h\lceil\sum_j|D_{ij}|/h\rceil$. Here $m=\max_i f_i=5390$. The top square of $A/G$ has inverse norm at most 10 in the maximum norm. Equal represented values would differ by $Bz$ with
$\|z\|_\infty\le10\max_i(b'_i-a_i)/(G-10m)<1$, proving injectivity. A feasible one-copy shift must satisfy $\|z\|_\infty\le\lfloor10(G+\max b')/(G-10m)\rfloor=23$. Inflate both ends of coordinate $i$ by $23 f_i$ and enumerate triangular shifts of $A$ meeting both scaled budgets. At each diagonal, retain every multiple compatible with the remaining interval and charge only minimum parts. The ninth lower endpoint remains positive. Repeating with successive improved norm bounds $4,3,2$ leaves 30 shifts. Thirteen are excluded by (2). For each remaining shift test a signed support $c$ at each corner and use a nonnegative dual combination for $c\cdot y$. Taking the stronger bound at each order proves the appropriate budget exceeded by at least 13 throughout.

For the endpoint set
$$
e=9h\sum_{i=1}^6 w_i,\qquad t=\lceil24100h w_7/G\rceil+e.
$$
Undoing the permutation bounds each coordinate by $9h$ in magnitude. The verified inequalities are
$$
0<\lfloor15800h w_7/G\rfloor-e\le t<w_8,\quad
t\le Y-1-QW-pw_8,\quad
\lceil43500h w_8/G\rceil+t<W.
$$
Thus top digits are $y_9,y_8$, the next remainder is at most $t$, and $y_9>h/3$. Condition $W<X(y)<Y$ on $P^+$ is precisely the cut in (3). The two-copy classification then gives $L$ distinct cost-two skips.

**Reducing an arbitrary escape.** To cover all others, permute its canonical digits and use the first three columns of $hA/G$ to reduce slots $3,2,1$ successively into intervals of lengths $h/2,h,h$ starting at $0,0,-h/16$. Use the same integer coefficients with the actual columns of $B$, preserving $X$ and the top digit. A common bound of 22 on all coefficients would lose some orders. Instead let $H_i=\lfloor(w_{i+1}-1)/w_i\rfloor$. The augmented zero slot lies in $[1-Q-\sum H_i,0]$ and slots one through three lie in $[0,H_i]$. For permuted entries $x_1,x_2,x_3$, take interval bounds on
$$
z_3=-\lfloor2x_3/h\rfloor,\quad
z_2=-\lfloor x_2/h+z_3/2\rfloor,\quad
z_1=-\lfloor x_1/h+1/16+z_3/2\rfloor.
$$
Sum $|D_{ij}|\max|z_j|/h$ for these columns in each row, rounding up. Include the excess of $GH_4/h$ over $A_{44}$ when positive. The first four bounds are $3535,4287,1730,3460$. Later canonical upper excesses are at most 534. This puts the scaled first eight coordinates inside the previous real cover box, with lower corner $(-24000,-7200,-7200,-7200,0,0,0,0)$ and upper corner $\operatorname{diag}(A_{1:8})+(-12600,7200,7200,7200,3000,3000,3000,3000)$.

## 5. Closing the cover and counting the remainder

[transfer.cpp](transfer.cpp) retains the repaired [previous cover](../cover.cpp) with order labels on residual vectors, a lower admissible input order and higher abort limits. The [twenty groups](coverage.txt) are a partition by two relation errors for speed. For each shift $z$ used, verify coverage of a box for top digits $1\le q\le Q$ with the lower eight entries shifted by $Bz$. The available budgets on those entries are
$$
h-Q+z_8,\qquad h-\max(1,z_8).
$$
Indeed the last coefficient is $q-z_8$ and $Q>10\ge |z_8|$. The initial 4,116 shifts are only sufficient tests. Dropping a shift can leave extra work but cannot certify an escape.

We use [the shared-box and transfer lemmas of §4](../proof.md) with the same scaling. Concretely, bound $G(Bz)_i/h$ by $(Az)_i$ plus the outward-rounded extrema of $(Dz)_i/h$ in the group. The positive corner uses the upper endpoints, the negative corner the lower. Where signs are fixed at a corner the sum of those terms and the relevant top charge can be bounded on each order together before taking the worst order. This gives the improved correlated budgets in that lemma. If both budgets hold throughout, close the box. If the positive budget holds and the negative corner excess is $s>0$, moving a sufficiently negative entry up by $s$ alone saves $s$. Retain the part within $s$ of that extreme. Reflect for positive excess. Real cuts and bisections retain boundaries. Intersect unresolved boxes with each actual integer grid by ceilings at lower bounds and floors at upper bounds. Now use exact $Bz$, integer cut distance $s-1$, disjoint bisections and retries of retained shifts at singletons. The checks $\sum|D_{ij}|<250G$ and $|GQ-101752h|\le100G$ preserve the earlier arithmetic bounds. The worst summed error is bounded by $2610G<2^{31}$ and products with $h$ use 64 bits.

A contact closure forces all nine primary or all thirteen secondary inequalities. The test verifies their signs and the inactive budget, or verifies a negative row directly. A surviving one-copy escape must then violate the active budget integrally, giving (2) for each row. The primary translation in [bridge.py](../../onset/bridge.py) and the finite [slack lower bound](../../../../finite/build.py), tested for each order here, give $X\ge Y$ in the primary case. The secondary case gives $P^+$ and hence a point counted in (3). The cover visits 369,838,250 shared and 3,394,759,846 individual boxes. It leaves 21,442,480 eight-coordinate vectors to check, including any repeated boundaries. An initial cap of a million on the residual stream stopped one batch. Its complete rerun processed 21,407,622 vectors in that batch alone.

### Reconstructing the actual integers

The transfer proves **inclusion**. To get the count, [residual.cpp](residual.cpp) streams the rows. For each vector $a$ test $x=X(a,q)$ at $q=Q,Q-1,\ldots,1$. Discard $x\ge Y$ and stop at $4x\le hW$ or the first one-copy hit. In fact $X(a,q)-X(a,q-1)=W-w_j>0$ where $j$ is the omitted old slot, allowing $w_0=0$. Above the quarter bound a one-copy trial must use $w_9$ positively since $W>4w_8$. Decrementing this entry and incrementing the omitted one preserves both budgets and gives the next smaller value. This proves the stopping rule.

For an exact hit test with remaining target $R$ at $w_i$ and budgets $p',n'$, reject if $R\notin[-n'w_i,p'w_i]$. At the unit weight this test is sufficient. Otherwise every possible coefficient $k$ satisfies
$$
-n'\le k\le p',\qquad
R-p'w_{i-1}\le kw_i\le R+n'w_{i-1}.
$$
Rounding the two quotients toward zero and widening both ends by one includes every candidate. Subtract the actual signed charges and recurse. This terminates and tries only genuine signed representations at the leaves.

The affine map is generated from its values at zero and the unit vectors. On certified inputs its constant and coefficients have magnitude at most $W<10^{32}$, $h<6000$, and all vector entries have magnitude at most $2h$. Hence weighted arithmetic and hit-test bounds fit signed 128 bits, even before restriction to the gap. The stored two-word sum modulo $2^{128}$ is only a checksum. Its unsigned wraparound has no role in the count.

For every surviving $x$, verify $W<x$ and $(x\bmod W)\bmod w_8>t$. This separates the extras from (3). Sort and deduplicate actual $x$ within each order. Each is a genuine one-copy escape, so has cost two by the inherited classification. Conversely the reduction and transfer put every escape outside (3) in this stream. This proves exactness, including the possibility of multiple successful top digits per vector. For instance at $h=3546$ the 6,206,539 reported vectors yield 7,277,228 distinct skips. Rows within each batch of [coverage.txt](coverage.txt) give order, raw vector count, distinct extra count, least and greatest extras, and the high and low 64-bit words of their checksum.

### Last positive correction

The 81 new residual orders give 24,436,161 extras. At $4000\le h<6000$ the new extras total 15,394 at 21 orders. Include the previously certified 6,492 at 4,124, obtaining 21,886 at 22 orders. [upper.py](upper.py) uses [a second recursion](../../../signed_cost.py) splitting positive and strictly negative coefficients. It checks the one-copy failures and two-copy witnesses for every new extra in this upper range. [upper.txt](upper.txt) gives order, raw and distinct vector counts, extra count, extrema and SHA-256 of sorted extras as decimal integers each followed by LF.

At 5,646 the sole extra is $x=16549265699476337368911203054213$. A vector in (1) at $m=2$ is
$$
(-252,95,-996,1387,-722,-683,-259,-282,3993).
$$
The one-copy recursion rules out $m=1$. The bulk and truncated layer give $1,256,062,501,330+309,900,040,347$, just one short. Independent single-order runs of the earlier cover, at transfer width 1,200, leave one vector at 5,646 and none at 5,647.

## 6. Joining the certificates

[audit20.py](audit20.py) verifies the common weight/endpoint digest, starts from the previous exact lookup, inserts the 408 direct rows, and adds the actual extras to (3) on the remaining 3,354 orders. It requires the exact row sets and positivity equivalence with the earlier cost classification. The two direct triple-order corrections are already included in the inherited lookup. It reconstructs [N2.txt](N2.txt) and [corrections.txt](corrections.txt) byte for byte and checks the calculator on the full finite interval and across the formula boundary.

| Interval | Positive corrections | Negative corrections | Sum of $N_2$ |
|---|---:|---:|---:|
| 1–1,299 | 330 | 51 | 119,632,520 |
| 1,300–3,999 | 60 | 0 | 8,236,875,771,262 |
| 4,000–5,999 | 22 | 0 | 690,108,933,182,312 |
| 6,000–23,323 | 0 | 0 | 596,028,799,840,263,895,591 |

The [audit](audit.txt) gives the last failures on all 30 progressions. The global final negative row has $L(799)=2,175,787$ against $N_2(799)=98,744$. The final positive row has $L(5646)=1,565,962,541,677$ against $N_2(5646)=1,565,962,541,678$. Together with §2's infinite continuation this proves both sharp cutoffs.

These are computer-assisted arguments conditional on the cited earlier results. The six checks of the [preceding package](../README.md) were rerun together after its source repair. The new tables come from completed computations with the indicated controls. We have not independently repeated every large search or formalized the proofs. The repeated extra counts suggest looking for a direct description by further contact regions. An unresolved vector count by itself cannot supply that description.
