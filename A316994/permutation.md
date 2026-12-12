# A316994: the greedy binary-substring sequence is a permutation

**Theorem.** Start with any finite list of at least two pairwise distinct positive integers. Thereafter, at sum $S$, append the least unused positive integer $x$ whose binary expansion is a contiguous substring of the binary expansion of $S+x$. Every positive integer occurs exactly once.

In particular, starting at 2 forces the second term 1, so this proves the permutation conjecture in [Rémy Sigrist's A316994](https://oeis.org/A316994) (2018). Binary words have no leading zeros. The arbitrary initial list need not itself obey the substring rule.

**Method.** The earlier [growth manuscript](growth.tex) gives the legal-prefix formula and the earlier-occurrence descent used below. The new steps are a simultaneous arithmetic-progression argument, bounding the odd denominators of rational relations between limiting sums, and a comparison of the same binary tail with and without its initial digits. This is a classical argument, not a computation or a formalization.

## 1. Omission forces large steps and a forbidden interval

Write $S_m$ for the partial sum and $a_{m+1}$ for the next choice. Beyond the initial list $x=S_m$ is unused and legal, being a prefix of $2S_m$. Thus the process continues forever and $a_{m+1}\le S_m$ there. Assume for a contradiction that $k$ never occurs. It can be legal at only finitely many stages: every time it is legal the chosen term is a distinct integer less than $k$.

Call $\alpha>0$ a **state** if for integer scales $H\to\infty$ along a sequence of stages $m$ we have
$$
 S_m/2^H\longrightarrow\alpha,\qquad
 \liminf a_{m+1}/2^H>0.
$$
Scales need not equal binary lengths. Multiplication by any fixed integer power of 2 preserves states.

At least one state exists. For all large $H$, take the step first crossing from $S_m+k<k2^H$ to $S_{m+1}+k\ge k2^H$. Since $k$ is eventually never legal, $S_{m+1}+k$ cannot have prefix $k$, so it is at least $(k+1)2^H$. Thus $a_{m+1}>2^H$ and $2^H<S_m<k2^H$. Take a convergent subsequence. (If $k=1$ it would always be legal.)

Let $b$ be the bit length of $k$ and let
$$
 I=\left(\frac{2k}{2^{b+1}},\frac{2k+1}{2^{b+1}}\right)
 \subset\mathbb R/\mathbb Z,\qquad D_e=2^e-1 .
$$
Its fractional digits begin with the word of $k$ followed by a zero.

**Avoidance.** For every state $\alpha$, all sufficiently large fixed integers $e$, and all integers $j\ge0$,
$$
 2^j\alpha/D_e\pmod 1\notin I. \tag{1}
$$
Indeed $x=\lfloor S_m/D_e\rfloor$ is legal when positive: $S_m+x=2^e x+v$, $0\le v<D_e$. For large fixed $e$ we have $x<a_{m+1}$ eventually, so $x$ was already used. If (1) failed for fixed $e,j$, the fractional bits of $2^j x/2^H$ would eventually begin with the indicated word and zero. These are actual bits of $x$ (the first is 1), with $H-j-b-1$ bits below the zero. Since $x\to\infty$, its earlier selection was beyond the initial list and its word occurred in the resulting sum $S_i$. Adding $k$ cannot carry past the displayed zero once its position exceeds $b$. Thus $k$ is legal at $S_i$ for unbounded $i$, a contradiction.

## 2. Simultaneous denominator bound

Set $Q=\operatorname{lcm}(1,\ldots,2^{b+1})$. **If an integer linear combination of finitely many states is rational, the odd part of its reduced denominator divides $Q$.**

For states $\alpha_1,\ldots,\alpha_s$ and an integer $L\ge2$, color the nonnegative integers $n$ by the boxes of side $1/L$ containing the simultaneous fractional parts of $2^n\alpha_i$. By van der Waerden’s theorem on monochromatic arithmetic progressions, there is a monochromatic arithmetic progression
$$
 h,\ h+e,\ \ldots,\ h+Le,\qquad e\ge L .
$$
For the last inequality just color multiples of $L$. Along a subsequence as $L\to\infty$, take simultaneous circle limits
$$
 2^h\alpha_i\to y_i,\qquad 2^h\alpha_i/D_e\to z_i \pmod1 .
$$
For every fixed $t\ge0$, monochromaticity gives $2^{h+te}\alpha_i\to y_i$ modulo 1. Since
$$
 \frac{2^{h+(t+1)e}\alpha_i}{D_e}-\frac{2^{h+te}\alpha_i}{D_e}
 =2^{h+te}\alpha_i,
$$
we get $2^{h+te}\alpha_i/D_e\to z_i+t y_i$ modulo 1. By (1) and openness of $I$, this entire forward orbit misses $I$. An irrational rotation has dense forward orbit; a rational one of order $q$ visits a translate of a grid of mesh $1/q$. Thus each $y_i$ has order at most $1/|I|=2^{b+1}$.

If $R=\sum_i c_i\alpha_i$ is rational, $c_i\in\mathbb Z$, we now have $Q2^h R\to0$ modulo 1. These residues belong to a finite set, hence are eventually zero. This gives the asserted bound. In particular adding a dyadic rational to such a combination does not affect the odd-denominator bound.

## 3. Recovering the earlier step

We record the details for use with both prefixes and internal words. Let $S=S_m$ tend to infinity with $S/2^H\to\gamma>0$. Suppose a legal candidate $x<a_{m+1}$ satisfies $x/2^H\to c>0$. It was selected earlier, at a step $i\le m$ with $i\to\infty$. Write the occurrence in $S_i$ as
$$
 S_i=W2^{\ell+r}+2^r x+v,\qquad
 \ell=\text{bit length of }x,\quad 0\le v<2^r,
$$
where $W,r$ are nonnegative integers. Since $S_i\le S=O(x)$, both $W,r$ are bounded, as is $\ell-H$. Pass to a subsequence making all three constant.

We have $r\ne0$: otherwise $2^\ell\mid S_{i-1}$, making all $1\le u<x$ legal as suffixes. They would all have been used, contrary to $S_i\le S=O(x)$ since $S_i\ge x(x+1)/2$. Consequently
$$
 \frac{S_{i-1}}{2^H}\longrightarrow A+D_r c,
 \qquad A=W2^{\ell+r-H}\text{ dyadic}. \tag{2}
$$
This limit is positive and a state since the chosen term there is $x$.

In particular, for any state $\gamma$ and all sufficiently large fixed $d$, the legal prefix $x=\lfloor S/D_d\rfloor$ yields a state
$$
 P=A+D_r\gamma/D_d,\qquad 1\le r<d. \tag{3}
$$
Indeed $2^r x\le S$ implies $2^r\le D_d$ in the limit. For prime $d$ we have $\gcd(D_r,D_d)=1$ since $\gcd(2^a-1,2^b-1)=2^{\gcd(a,b)}-1$.

## 4. Incompatible states and the internal tail

**No rational state exists.** If $\gamma=p/q>0$ in lowest terms, (3) for large prime $d$ gives a rational state whose odd denominator is at least $D_d/\gcd(D_d,p)\ge D_d/p$. This contradicts Section 2 as $d$ grows.

**No two states differ by a nonzero integer.** Suppose states $\gamma,\gamma'$ differ by an integer $u\ne0$. Use (3) for both with the same large prime $d$, giving $P=A+D_r\gamma/D_d$ and $P'=A'+D_s\gamma'/D_d$. The rational combination
$$
 D_sP-D_rP' = \text{dyadic}+D_rD_s u/D_d
$$
has odd denominator at least $D_d/|u|$, again impossible.

Now take any state. It is irrational, so by shifting the binary point sufficiently far to a fractional bit starting with 1, obtain a state
$$
 \gamma=U+y,\qquad U\in\mathbb Z_{\ge1},\qquad 1/2<y<1.
$$
Take stages $S=S_m$ realizing it. For any sufficiently large fixed prime $d$, in addition to (3), use the candidate
$$
 x=\left\lfloor\frac{S-U2^H}{D_d}\right\rfloor .
$$
Indeed $x/2^{H-d}\to y/(1-2^{-d})\in(1/2,1)$ for large $d$, so its bit length is exactly $H-d$ eventually. Writing $S+x=U2^H+2^d x+v$, $0\le v<D_d$, shows it is legal: the last two terms together are less than $2^H$. Also $x<a_{m+1}$ eventually by the state condition. By (2) this gives a state
$$
 T=B+D_s y/D_d,\qquad 1\le s<2d,
$$
since $2^s\le\gamma D_d/y<2^{2d}$ for large $d$.

If $s=d$, then $B=W$ is integral since $\ell=H-d$. The earlier resulting sum $S_i\le S$ implies
$$
 W+2^d y/D_d\le U+y,
$$
so $W<U$. But $T=W+y$ and $\gamma$ are then states differing by a nonzero integer. Hence $s\ne d$, giving $\gcd(D_s,D_d)=1$ for our prime $d$. Finally
$$
 D_sP-D_rT=\text{dyadic}+D_rD_s U/D_d .
$$
Its odd denominator is at least $D_d/U$, contradicting Section 2 for arbitrarily large prime $d$. This rules out omission and proves the theorem. $\square$

## Verification and scope

The proof is independent of any finite run. The companion Python script checks the elementary word identities, descent bounds, and denominator arithmetic in finite ranges. It is not a verification of the limiting argument. The result does not give a practical bound for the first occurrence of a prescribed integer.
