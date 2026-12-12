# Linear combinations of normalized Gray–Fibonacci terms

**12 December 2026 · Extension of [Finite interpolation](interpolation.md) · [Ratio paper](README.md)**

Couple the two recurrences by the Gray transform, as in the ratio paper. Write $U_i,V_i$ for the first and second sequences divided by $2^{\ell_i}$, where $\ell_i$ is their common bit length. Either recurrence can start from any two positive integers, with the other seed pair determined by the coupling.

## Results

**Theorem.** Let $W$ denote either normalized sequence. For any nonzero integer coefficient list $c_0,\ldots,c_k$, omit zero entries when taking minima. Suppose each of

$$
 \min_j(\nu_2(c_j)-j),\qquad \min_j(\nu_2(c_j)-2j) \tag{1}
$$

has a unique minimizing index. Then $\sum_{j=0}^k c_j W_{i+j}$ has continuum many accumulation points on **every arithmetic progression** of indices of positive step. The coefficients may also be rational by clearing denominators.

In particular this applies to the following expressions.

- Every successive difference $W_{i+t}-W_i$ with $t\ge1$, and every higher finite difference with arbitrary positive steps. In the expansion of any such difference the final coefficient is one and all others are integers.
- Any integer combination with odd final coefficient, including all consecutive sums. For example, the normalized deviation from doubling $(x_{i+1}-2x_i)/2^{\ell_i+1}$ equals $W_{i+1}-W_i$ for $i\ge7$.
- $W_{i+t}-cW_i$ for any nonzero rational $c$ with $\nu_2(c)\notin\{-t,-2t\}$.

The more general statement allows both coordinates in the same linear combination,

$$
 Z_i=\sum_{j=0}^k(a_j V_{i+j}+b_j U_{i+j}). \tag{2}
$$

Use integer coefficients, at least one nonzero. For each $\sigma=1,2$, require a unique minimum across the **combined list**

$$
 \{\nu_2(a_j)-\sigma j:a_j\ne0\}
 \quad\text{and}\quad
 \{\nu_2(b_j)-1-\sigma j:b_j\ne0\}, \tag{3}
$$

counting tied entries separately. Thus, for instance, $U_i-V_i$ works. This condition is sufficient. Some restriction is necessary for a general statement since $4V_{i+2}-U_i-2U_{i+1}$ is eventually zero.

For each qualifying combination, visits to sufficiently small intervals have arbitrarily small upper frequency, uniformly over centers, seeds and starting positions sufficiently far out. The constants below also give the following result for unnormalized terms $x_i$.

**Ratio restriction.** Fix $t\ge1$ and a positive rational $r$ with $\nu_2(r)\notin\{-t,0\}$. On every arithmetic progression, visits of $x_{i+t}/x_i$ to a sufficiently small neighborhood of this particular $r$ have arbitrarily small upper frequency. This does not decide the cardinality of the ratio limit sets.

## 1. The valuation pattern

We recall the finite argument behind [interpolation](interpolation.md). For input prefix integers $F_i$ of a fixed depth $S$, put $E_i=G(F_i)$ and

$$
 C_i=4F_{i+2}-E_i-2E_{i+1}.
$$

Take two arrays of prefixes with the same carries and the same final input digit in each corresponding row. For their differences, $4\Delta F_{i+2}=\Delta E_i+2\Delta E_{i+1}$. A row where the input prefixes agree is called zero. On any other row put $d_i=\nu_2(\Delta F_i)$. The last differing input bit is followed one place later by the last differing Gray bit. This place is still inside the prefix because the final bits agree. Hence $\nu_2(\Delta E_i)=d_i-1$.

Suppose the two arrays differ somewhere. Two adjacent zero rows would force all rows to be zero, in both time directions. In fact there is at most one zero row. Immediately after one, the next two rows, if present, have $d_{i+2}-d_{i+1}=-2$. The same slope then persists forward. Immediately before a zero row, the preceding two rows must have slope $-1$ by cancellation, and this slope persists backward. To see the propagation, for adjacent nonzero rows write $s_i=d_{i+1}-d_i$. When $s_i\ne-1$ the two summands have unequal valuations. The next row is nonzero with

$$
 s_{i+1}=\begin{cases}
 -2,&s_i\le-2,\\
 -3-s_i,&s_i\ge0.
 \end{cases} \tag{4}
$$

Thus any earlier zero would have forced subsequent slopes $-2$, incompatible with the later zero. Any earlier slope different from $-1$ would likewise preclude that later zero.

If no row is zero, the slopes are initially $-1$ until the first different slope, if any. From that point (4) forces the slope to be $-2$ after at most two exceptional consecutive edges. Consequently, for $p\ge k+2$, at least one of the two windows $[0,k]$, $[p,p+k]$ contains no zero row and has

$$
 d_{i+j}=d_i-\sigma j\quad(0\le j\le k)
$$

for some $\sigma\in\{1,2\}$. Indeed, the windows cannot both meet the same zero row or the same two consecutive exceptional edges. For $k=0$ only a nonzero row is needed.

## 2. Two visits bound the number of prefix arrays

Put $B=\sum_j(|a_j|+|b_j|)$. Suppose two visits of $Z$ to an interval of radius $2^{-S-2}$ about a fixed real $y$ occur $p\ge k+2$ steps apart. At late enough indices, the actual depth-$S$ prefixes of $V,U$ are $F_i,E_i$ as above. For each visit, the integer

$$
 P_i=\sum_{j=0}^k(a_j F_{i+j}+b_j E_{i+j})
$$

lies within $B+1$ of $2^S y$. This gives at most $2B+3$ possibilities. Record these two integers, the last input digit in all $p+k+1$ rows and every internal carry $C_i$. These carries lie in $[-4,3]$ by the normalized recurrence.

Equal records give identical arrays. Otherwise apply Section 1 to the difference. In the window of slope $-\sigma$, the valuations of the nonzero summands of $\Delta P_i$ are exactly the entries of (3) plus $d_i$. A unique smallest valuation precludes a zero sum, contrary to the equal record. Thus the number of prefix arrays for these two visits is at most

$$
 D_p=2^{p+k+1}8^{p+k-1}(2B+3)^2. \tag{5}
$$

## 3. Frequency and cardinality

For clarity, here are explicit choices of constants. Fix the progression step $h\ge1$ and $0<\varepsilon\le1$. Take an integer $g>4(k+2)/\varepsilon$ and choose $M\ge g$ so large that

$$
 (k+2)\lceil M/g\rceil+
 \sum_{1\le j<g,\ jh\ge k+2}D_{jh}<\varepsilon M/2.
$$

Put $S=2+16^{Mh}$, $N=S+6$ and $L=1+\lceil 2M/\varepsilon\rceil$. In a block of $M$ samples with first index at least $N$, the depth-$S$ prefixes of two consecutive rows cannot repeat together at different starting positions by the [finite prefix obstruction](effective.md). Every array counted by (5) therefore occurs at most once. The bound $\ell_n\ge n-4$ gives enough digits uniformly over the seeds, including the extra rows needed by (2).

Group the samples into consecutive groups of size $g$, allowing a shorter last group. After the first visit in each group, count all visits whose index is at least $k+2$ time steps later by pairing them with that first visit. There are at most $k+2$ unpaired visits in the group, including its first one. This proves the displayed upper bound on visits in the block, uniformly in $y$. Splitting any block of at least $L$ samples into blocks of $M$ and a remainder proves that fewer than an $\varepsilon$ fraction lie within radius $2^{-S-2}$ of $y$.

Since (2) is bounded, this gives continuum many accumulation points by the compact covering argument of [Section 4 of the interpolation note](interpolation.md). If the accumulation set were countable, choose a small interval at its $j$th point with frequency less than $2^{-j-1}$, starting at $j=1$. A finite subcover would have to contain every sufficiently late value, contradicting the sum of the frequency bounds. An uncountable compact subset of the line contains a Cantor set.

For the ratio statement write $r/2^t=A/D$ in positive integers. The combination $DW_{i+t}-AW_i$ qualifies by (1). At $i\ge7$,

$$
 |DW_{i+t}-AW_i|=2^{-t}DW_i\,|x_{i+t}/x_i-r|.
$$

Use its frequency estimate at zero and $W_i\le1$. In particular a radius $2^{-S-2}/D$ about the given ratio suffices.

## 4. Why finite ratio windows cannot determine the scale

There is a genuine obstruction to applying the same interpolation argument with arbitrary ratio data. Even fixing **all** ratios in an arbitrarily long finite window, simultaneously for both recurrences, can permit continuum many proportional normalized segments satisfying every internal equation.

Start with the terminating binary words $V_0=V_1=5/8$. Use the full fractional Gray rule, including the bit just after the last one, to obtain $U_i$, and set $V_{i+2}=(U_i+2U_{i+1})/4$. This produces dyadic rows at every finite stage. Indeed $1/2\le V_i<3/4$ implies the initial bits $10$, hence $3/4\le U_i<1$, which preserves the stated range of $V$. For any prescribed finite horizon choose $m$ long enough that all its $V,U$ words terminate by digit $m$. Fix $b>m+1$ and set

$$
 \lambda=1+\sum_{a\ge1}\epsilon_a2^{-ab},
 \qquad \epsilon_a\in\{0,1\}.
$$

The words of $\lambda V_i$ are copies of the original words in disjoint digit blocks separated by zeros. The Gray transformation compares only adjacent bits, so it produces exactly the same copies of $U_i$. Therefore the scaled rows satisfy all internal equations, and all ratios are unchanged. Distinct binary choices give distinct scales.

For any finite number of desired examples use only finitely many nonzero $\epsilon_a$. These examples are realized by actual integer seeds as well. Pick $q$ so large that every scaled input and Gray word in the segment terminates by digit $q$. Choose the first two seeds in the second recurrence as $2^q\lambda V_0$ and $2^{q+1}\lambda V_1$. Their lengths are $q,q+1$, and the next terms are $2^{q+i}\lambda V_i$ by induction. No Gray digit is lost to truncation. Taking a longer initial segment places a common ratio window arbitrarily late, with the seeds allowed to vary.

This construction varies the permitted digit spacing with the finite horizon. It does not show that the proportional copies extend to two-sided trajectories, or that they occur in the limit set of any one seed pair. It rules out a finite-to-one reconstruction of the normalized scale from finite internal ratio data alone.

[Exact diagnostics](filters.py) · [Expected output](filters.txt). The finite checks are illustrative and do not establish the unbounded assertions.
