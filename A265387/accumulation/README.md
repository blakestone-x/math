# Infinitely many ratio limits in both Gray–Fibonacci recurrences

**Stronger result for bit-length normalization, 12 December 2026.** The [four-page proof](gray-limits.pdf) gives continuum many limits on every arithmetic progression for normalized terms and all finite differences. The cardinality question for consecutive ratios remains open. [TeX](gray-limits.tex) · [Interpolation](interpolation.md) · [Linear combinations and an obstruction](filters.md)

**Research checkpoint · 12 December 2026 · Blake Stone with OpenAI Codex**

For the integer Gray transform $G(m)=m\mathbin{\mathrm{XOR}}\lfloor m/2\rfloor$, consider

$$
a_{n+2}=G(a_n+a_{n+1}),\qquad
b_{n+2}=G(b_n)+G(b_{n+1}).
$$

With seeds $(1,1)$ these are Stanislav Sykora's [OEIS A265385](https://oeis.org/A265385) and [A265387](https://oeis.org/A265387). His comments ask about mean growth and persistent ratio fluctuations. The [earlier work here](../universal.md) proves mean growth $2$ for every positive seed pair. The [140-residue argument](../phase_paths.tex) gives at least 280 ratio accumulation points for each original sequence. The question of infinitude comes from the [research plan](../../RESEARCH_PLAN.md).

**Theorem (proposed proof).** For either recurrence, from any two positive integer seeds, the consecutive ratios $x_{n+1}/x_n$ have infinitely many distinct accumulation points. More strongly, for every integer $K\ge2$ there are $N,L$ and $\varepsilon>0$, uniform in the seeds and the choice of recurrence, such that every block of $L$ ratios starting at $n\ge N$ contains $K$ pairwise $\varepsilon$-separated values.

The proof uses no computation. We rule out periodic trajectories of normalized binary words by a parity argument. A separate argument is essential because a finite set of limiting ratios need not, by itself, produce a periodic trajectory. The obstacle is the discontinuity of the real Gray transform at dyadic numbers. The recurrence amplifies a discrepancy by a factor of two at each backward step. Comparing this with the sizes of Gray jumps rules out the troublesome binary expansions in a minimal system.

## 1. Passing to binary words

The inverse of $G$ is cumulative XOR from the high bit down. Both maps preserve bit length. Choosing $a_i=G(b_i)$ for $i=1,2$ couples either given seed pair to the other recurrence, with $a_n=G(b_n)$ for all $n$.

We recall the short growth argument from the [all-seed proof](../universal.tex). Write $\ell_n$ for the common bit length of $a_n,b_n$. The length $\ell_3$ is at least two and at least both initial lengths. From then on lengths increase by zero or one per step. For $n\ge3$ let $d=2^{\ell_{n+1}-2}$ and take $u=\lfloor a_n/d\rfloor$, $v=\lfloor a_{n+1}/d\rfloor$. Thus $u\in\{1,2,3\}$ and $v\in\{2,3\}$. The sum prefix is $w=u+v+c$ for $c\in\{0,1\}$. Put $e=1$ for $w\ge4$ and $e=0$ otherwise. Discarding low bits commutes with $G$, so the next pair is $(\lfloor v/2^e\rfloor,\lfloor G(w)/2^e\rfloor)$ and the length increases by $e$.

| Pair | Next with $c=0$ | Next with $c=1$ |
|---|---|---|
| $(1,2)$ | $(2,2)$ | $(1,3)$ |
| $(1,3)$ | $(1,3)$ | $(1,3)$ |
| $(2,2)$ | $(1,3)$ | $(1,3)$ |
| $(2,3)$ | $(1,3)$ | $(1,2)$ |
| $(3,2)$ | $(1,3)$ | $(1,2)$ |
| $(3,3)$ | $(1,2)$ | $(1,2)$ |

Within three steps the pair is $(1,3)$ forever. Consequently $\ell_{n+1}=\ell_n+1$ for $n\ge6$, and for $n\ge7$ the leading bits of $a_n,b_n$ are respectively $11,10$.

View $b_n/2^{\ell_n}$ as a binary word after the point, padded with zeros. Given any indices going to infinity, even with seeds varying, extract a subsequence along which every fixed digit at every fixed integer offset stabilizes. This diagonal extraction works since there are only countably many such digits. Write $f_{i,j}$ for the limit digit at time offset $i\in\mathbb Z$ and position $j\ge1$. Set $f_{i,j}=0$ for $j\le0$, and define

$$
e_{i,j}=f_{i,j}\mathbin{\mathrm{XOR}}f_{i,j-1},\qquad
V_i=\sum_{j\ge1}f_{i,j}2^{-j},\qquad
U_i=\sum_{j\ge1}e_{i,j}2^{-j}.
$$

The first two $f$ bits are $10$, so $1/2\le V_i\le3/4$ and $3/4\le U_i\le1$. The $U_i$ are the limits of $a_n/2^{\ell_n}$ at the corresponding offsets. Indeed each fixed digit eventually lies inside the integer word. Extending the Gray rule one bit beyond a finite integer can change that extra digit, but $\ell_n$ tends uniformly to infinity. The recurrence gives

$$
4V_{i+2}=U_i+2U_{i+1}. \tag{1}
$$

Call any two-sided word array starting with $10$ in every row and satisfying (1) a trajectory. All such arrays form a compact shift-invariant space in the topology of coordinatewise convergence. Both numerical evaluations are continuous in this topology. We keep both expansions of a dyadic value distinct throughout. The limiting consecutive ratios are $2U_{i+1}/U_i$ and $2V_{i+1}/V_i$.

## 2. There is no periodic trajectory

Suppose there is one of period $p$ in time. We first replace it by a trajectory of period $p$ whose rows are eventually periodic in the digit position. For $m\ge0$ let $F_i(m)$ and $E_i(m)$ be the integers given by the first $m$ bits of the $f$ and $e$ rows, respectively. The quantities

$$
C_i(m)=4F_{i+2}(m)-E_i(m)-2E_{i+1}(m)
$$

are integers in $[-4,3]$ by (1), since all tails after scaling are in $[0,1]$. Keep the state consisting of the $p$ carries $C_i(m)$ and the $p$ current bits $f_{i,m}$, with indices modulo $p$. The next column and this state determine the next state, since

$$
C_i(m+1)=2C_i(m)+4f_{i+2,m+1}-e_{i,m+1}-2e_{i+1,m+1}.
$$

Two states coincide at depths $2\le m<m'$. Repeat the columns $m+1,\ldots,m'$ forever after depth $m$. The boundary bits agree at each repeat, so the Gray rule still holds and the carries remain bounded. Dividing by $2^m$ at increasing depths gives (1) again. The new rows are eventually periodic, hence rational in value.

For a positive rational $z$ let $\nu_2(z)$ be the exponent of 2 in its numerator minus that in its denominator. For **either** expansion of a nonzero eventually periodic binary word $f$ with value $V$ and Gray value $U$ we have

$$
\nu_2(U)=\nu_2(V)-1. \tag{2}
$$

To see this, extend the digits of $f$ by zeros to the left as before and extend its periodic tail to a periodic word $\pi$ on all of $\mathbb Z$. There is a largest index $h$ with $f_h\ne\pi_h$. Otherwise $f$ would be periodic and zero throughout the left half-line, hence identically zero. The index $h$ may be negative. In $2^h V$ the part through position $h$ is an integer of parity $f_h$. The remaining part is the integer represented by one period $\pi_{h+1}\ldots\pi_{h+t}$ divided by $2^t-1$. Its numerator has parity $\pi_{h+t}=\pi_h$. The parities differ, so $2^h V$ has odd numerator and odd denominator. Thus $\nu_2(V)=-h$. The Gray word differs from the Gray transform of $\pi$ for the last time at $h+1$, proving (2).

Choose $i$ minimizing $q=\nu_2(U_i)$ over one time period. The right side of (1) has valuation $q$ since $\nu_2(2U_{i+1})\ge q+1$. The left side has valuation at least $q+3$ by (2). This contradiction proves the claim.

## 3. Two estimates on the Gray transform

For a fractional word of value $z$ write $\gamma(z)$ for the numerical value of its Gray word, with its chosen expansion understood. The digit inequality $\mathrm{XOR}(a,b)\le a+b$ gives $0\le\gamma(z)\le3z/2$, with strict upper inequality if there are adjacent ones. Shifting by a power of two commutes with the digit rule whenever only leading zeros are inserted or removed.

**Jump estimate.** For words of values $x>y$ first differing at digit $j$,

$$
\left|\ |\gamma(x)-\gamma(y)|-2^{-j}\right|\le\tfrac32(x-y). \tag{3}
$$

Let $z$ be the common prefix value through digit $j-1$ plus $2^{-j}$. The two Gray digits at $j$ are opposite.

For the remaining bits let $a=x-z$ use the upper word's tail after $j$ and let $b=z-y$ use the bitwise complement of the lower word's tail after $j$, each padded with $j$ leading zeros. Complementing the lower word from $j$ onward preserves every Gray digit strictly after $j$. Both tails are now computed with **preceding bit one**. Relative to $\gamma(a)$ and $\gamma(b)$ this toggles the first tail bit in each. Each resulting tail therefore differs from $2^{-j-1}$ by at most $\gamma(a)$ or $\gamma(b)$, respectively. Their difference in absolute value is at most $3(a+b)/2$, as required.

**Gap estimate.** Fix $1<r<3/2$. For any expansion with $0\le D\le1$,

$$
|\gamma(D)+rD-1|\ \ge\
\min\left\{\tfrac{r-1}{2},\ \tfrac{3/2-r}{4},\ \tfrac14\right\}>0. \tag{4}
$$

A first bit one gives $\gamma(D)+rD\ge(1+r)/2$. Initial bits $00$ give $\gamma(D)+rD\le3/4$. For initial bits $01$ complement the digits from the second onward, preserving every subsequent Gray bit. This gives

$$
\gamma(D)=\tfrac14+\gamma(\tfrac12-D)
\le 1-\tfrac32D.
$$

Since $D\ge1/4$, this proves (4), including the endpoint expansions.

## 4. A finite ratio set would isolate every word ending in ones

Suppose some trajectory has only finitely many different $V_{i+1}/V_i$. Take the closure of all its time translates and choose a nonempty minimal compact shift-invariant subset $X$. One can obtain $X$ by listing the countably many basic open cylinders and, whenever possible, passing to a nonempty compact invariant subset avoiding the next cylinder. The intersection is nonempty by compactness and is minimal because any proper closed invariant subset misses a cylinder meeting the intersection. All ratios on $X$ still lie in the same finite set by continuity.

Suppose a word $w$ ending in all ones occurs in row zero of some member of $X$. We claim it is isolated in the projection of $X$ to that row. If it were not, there would be distinct nearby row words tending to $w$. By compactness take a subsequence of the corresponding arrays converging to an array in $X$ with row zero $w$. Use primes for the approaching arrays and unprimed letters for their limit. For sufficiently close words $V'_0<V_0$ since their first difference occurs in the final run of ones. Write $V'_0=(1-d)V_0$ with $d>0$ tending to zero.

For each fixed integer $k\ge1$, take the approximating array sufficiently close that all its $V$ ratios at indices $-k,\ldots,0$ agree with the limit ratios. This uses their finiteness. Thus $V'_i=(1-d)V_i$ for $-k\le i\le1$. Define $\delta_i=U'_i-(1-d)U_i$. Subtracting the scaled version of (1) gives

$$
\delta_{-k}=(-2)^k\delta_0.
$$

Take the common prefix of the two row-zero words far enough into the final run of ones. The limit word has only zero Gray bits after this prefix. Complementing the approaching word's tail, with the last common one also complemented, gives the digits of $dV_0=V_0-V'_0$ after leading zeros. Its Gray tail agrees exactly with that of the approaching word. Consequently

$$
\delta_0=\gamma(dV_0)+dU_0\ge\tfrac34d. \tag{5}
$$

At time $-k$ let $j$ be the first differing digit. By (3) and $|\delta_{-k}-(U'_{-k}-U_{-k})|=dU_{-k}$,

$$
\left|2^k\delta_0-2^{-j}\right|
\le d(U_{-k}+\tfrac32 V_{-k})\le\tfrac52 d. \tag{6}
$$

Choose one sufficiently close array for each $k$ and let $k$ increase. Dividing (6) by $2^k\delta_0$ and using (5) shows that $2^{k+j}\delta_0\to1$.

Now put $r=U_0/V_0$. Since $w$ starts with $10$, $r\ge1$. Equality would require $V_0=3/4$ and $U_0=3/4$, but the $10$ expansion of $3/4$ is $10111\ldots$ after the binary point and its Gray word starts $111$. Also $r<3/2$ since the tail contains adjacent ones. Set $D=2^{k+j}dV_0$. Since $rD\le2^{k+j}\delta_0\to1$ and $r>1$, we have $D<1$ for all sufficiently large $k$. The shift removes only zeros from the expansion in (5). Hence

$$
\gamma(D)+rD=2^{k+j}\delta_0\longrightarrow1,
$$

contradicting (4) for this fixed $r$. This proves isolation.

## 5. Finite ratios force a forbidden period

If such an isolated word occurs, the condition that row zero equals it defines a nonempty open subset of $X$. Its shifts cover $X$ by minimality and finitely many suffice by compactness. Every member therefore has the specified word at one of finitely many offsets. Since the ratios lie in a fixed finite set, $V_0$ also lies in a finite set, obtained by multiplying or dividing by boundedly many ratios. There are at most two binary words per real value, hence only finitely many row words. Along any trajectory in $X$, some ordered pair of successive words repeats. Repeating the intervening block periodically respects (1) across the join, because it is a condition on three consecutive words. This contradicts Section 2.

It remains that no row in $X$ ends in all ones. The evaluation of a binary word is now injective on the compact row projection. It has continuous inverse there, so $U_i$ is a continuous function $g(V_i)$ there. On the compact set of numerical pairs $(x,y)=(V_i,V_{i+1})$, the next ratio

$$
R(x,y)=\frac{g(x)+2g(y)}{4y}
$$

is continuous and takes only finitely many values. Thus there is an $\eta>0$ such that two pairs within $\eta$ in the maximum norm have identical next ratios.

Along one trajectory choose indices $i<j$ with equal current ratios and $|c-1|<\eta$ for $c=V_j/V_i$. Such indices exist by finiteness of the ratios, compactness and $V_i\ge1/2$. The pairs are proportional by $c$, hence within $\eta$ since all coordinates are at most one. Their next ratios agree, so the next pairs are again proportional by $c$. Induction gives $V_{j+t}=cV_{i+t}$ for every $t\ge0$. Iterating at multiples of $j-i$ forces $c=1$ by the uniform positive lower and upper bounds. Injectivity gives a periodic tail of words. Its periodic extension contradicts Section 2.

Thus every trajectory has infinitely many different $V$ ratios. It also has infinitely many different $U$ ratios. Indeed if $q_i=U_{i+1}/U_i$ took only finitely many values, (1) would give

$$
\frac{V_{i+3}}{V_{i+2}}=q_i\frac{1+2q_{i+1}}{1+2q_i}
$$

in a finite set.

## 6. Returning to integer sequences

Every trajectory extracted from a fixed seed pair as in Section 1 supplies subsequential limits of the integer ratios at each fixed offset. Section 5 gives infinitely many such limits for each recurrence.

For the uniform block statement suppose it fails for some $K$. For arbitrarily large integers $m$, choose a seed pair and a block of $2m+1$ ratios starting at an index at least $m$ with no $K$ values pairwise separated by $1/m$. Pass to a subsequence with the same choice of recurrence and apply Section 1 at the block centers. Any $K$ distinct ratios in the resulting trajectory would occur at fixed offsets and have positive minimum separation. The same offsets would then give $K$ values separated by $1/m$ in all sufficiently late blocks, a contradiction.

In particular, for every fixed lag $p\ge1$, absolute differences between ratios $p$ steps apart exceed some positive constant at bounded gaps. Take $K=p+1$ in the block statement. Two separated values in the block have indices congruent modulo $p$. Telescoping between them gives at least one lag-$p$ difference of size at least $\varepsilon/L$.

## Checks, scope and sources

Run `python3 check.py` in this directory with ordinary Python assertions enabled. The [checker](check.py) and [recorded output](verification.txt) test the six prefix transitions, the Gray jump and gap estimates, the valuation identity for rational words including both dyadic expansions, and the backward discrepancy calculation on finite examples. These checks are diagnostic. No finite search is used to infer an assertion about arbitrary periods or arbitrarily late times.

The [companion note](effective.md) gives an explicit lag bound for every positive lag and a terminating search for the general block parameters. The bounds are too large for practical computation. It leaves open whether the limit sets are uncountable and whether every individual residue class modulo a given integer has infinitely many limits. The earlier explicit [all-residue bounds](../phase_paths.tex) remain useful. An earlier approach tried to propagate gaps between numerical states under a piecewise translation. Inverse branches near dyadic cuts made that step unjustified. The backward discrepancy argument avoids any assumption of local invertibility at a cut.

- S. Sykora, OEIS [A265385 source record](https://github.com/oeis/oeisdata/blob/main/seq/A265/A265385.seq) and [A265387 source record](https://github.com/oeis/oeisdata/blob/main/seq/A265/A265387.seq), 2015.
- B. Stone with OpenAI Codex, [Five-phase oscillation for Gray–Fibonacci recurrences with arbitrary seeds](../universal.tex) and [Every 140th-term ratio subsequence oscillates in two Gray–Fibonacci recurrences](../phase_paths.tex), earlier project results.
