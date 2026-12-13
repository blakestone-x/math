# Rotation information at an arbitrary seam: exact finite inequality

## 1. A uniform inequality

Use the maximum-insertion rule of [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) from a fixed nonempty permutation seed, with or without unrestricted rotations, and arbitrary maximizing ties. In fact the finite inequalities use only comparison to unrotated insertions, as specified below. Along such infinite paths the series of density changes in absolute value converges by [1346, §§2–3](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) (only the unrotated comparison is used), so the positive changes tend to zero. No rate hypothesis is made.

For a word $p=p_m$ of length $m$ let $U=2^m$ and let $D(p)$ count distinct standardized subsequence types including empty. Assume the next chosen score is at least every unrotated insertion score and put $d_i=D(p_i)/2^i$, $\epsilon_m=2\max(d_{m+1}-d_m,0)$, exactly as in [2361, (2)](https://github.com/blakestone-x/math/blob/1dbe354204762d55a39883857bab2a3a644e5240/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md). At a gap $g\in\{0,\ldots,m\}$ let $B_g(X)$ count positions of a mask $X$ among the first $g$ positions and let $R_g(a)$ be the set of selected prefix counts through $g$ among masks of type $a$. All type sums are over the types present in the row, including empty. Let $S_a$ consist of the ranks $r$ such that inserting a new maximum after $r$ entries of $a$ (write $a+r$) produces a type already present in $p$. Let $c_v$ be the gap immediately preceding the unique label $v$ in the linear word. For $1\le K\le m$ the top band consists of exactly $m-K+1,\ldots,m$; no tie choice is involved.

**Claim.** Uniformly in $g,K,m$, with $L=\min_{v>m-K}|g-c_v|$,
$$
 \begin{split}
 \Omega(p,g)&=U^{-1}\sum_a |R_g(a)\cap S_a|
            \le 2^{-K}+4\exp(-L^2/(8m)),\\
 \Psi(p,g)&=U^{-1}\sum_a (|R_g(a)|-1)
            \le\epsilon_m+\Omega(p,g).
 \end{split}
$$
The second bound uses the score comparison at the step OUT OF row $m$, not the one into $m$. Either bound remains true if $L$ is replaced by the circular minimum using $\min(|g-c_v|,m-|g-c_v|)$. The circular quantity only weakens the bound. In particular the two seam descriptions $g=0,m$ do not require a convention changing the linear prefix count. At either actual word end $\Psi=0$.

*Proof.* For every old conflict $(a,r)$ choose a mask $X$ of type $a$ realizing rank $r$ at $g$, and a mask $Y$ realizing the old extension $a+r$. Neither marginal list repeats a mask: $X$ determines $(a,r)$ directly, $Y$ by erasing its largest entry. The $Y$ avoiding the entire top band cost at most $2^{-K}U$. Otherwise if its maximum is $v$, then $B_g(X)=r=B_{c_v}(Y)$, where $B$ is the selected prefix count. At least one of the two prefix walks differs from half its prefix length by at least $L/4$ somewhere. For $L>0$, the bound in [1346, §2](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) gives cost at most $2\exp(-L^2/(8m))U$ per marginal list. Indeed for independent fair bits, $Z_j=B_j-j/2$ gives the exponential martingale $\exp(\theta Z_j)/\cosh(\theta/2)^j$. At the first crossing of $u=L/4$ before or at time $m$, it is at least $\exp(\theta u-m\theta^2/8)$ by $\cosh x\le\exp(x^2/2)$. Stopping there or at $m$, using $\theta=4u/m$ and both signs gives this count. When $L=0$ use the trivial bound. There is no further factor K or m. This gives the first inequality. The exact score of the unrotated insertion at $g$ is $D(p)+\sum_a |R_g(a)\setminus S_a|$. It is at most $2D(p)+\epsilon_m U$, giving the second. $\square$

## 2. Ordinary and marked rotation types

Now let $Q$ be $p$ rotated at $g$. In the bipartite graph with the ordinary types of $p,Q$ as its two vertex sets, join types attained by the same mask of **labels**; multiplicities of the same edge are ignored. All vertices have degree at least one. A left type and its selected prefix rank determine its rotation, so for the edge count $E$,
$$
 E-D(p)\le U\Psi(p,g),\qquad E-D(Q)\le U\Psi(p,g)+D(p)-D(Q).
$$
Thus if $\Psi=o(1)$ and $D(p)-D(Q)=o(U)$, at most $o(U)$ edges fail to be isolated one-to-one pairs: there are at most twice the total degree excess on the two sides. In particular each family of $s$ types on either side has at most $s+o(U)$ neighbors on the other, and one can invert any chosen neighbor map except on $o(U)$ source types. For any $f$ fixed membership marks (a specified subset of labels of size $f$), let a marked count mean the number of pairs of ordinary type and attained membership vector. Isolated one-to-one vertices have exactly the same attained vectors. More precisely, counting edge-vector pairs shows that the marked count on the right exceeds that on the left by at most $2^f(E-D(p))$: for a left type of degree $d$ and a fixed vector, at most $d-1$ extra pairs can be counted. The reverse bound is $2^f(E-D(Q))$. Thus fixed-mark counts differ by $o(U)$. These statements concern counts in the normalized limit. The asymptotic near-bijection alone is not an exact optimizer or tie comparison.

## 3. The inherited cut

For the actual step into row $m$, fix any witnessing address, $P=p_{m-1}$, with insertion at $h$ giving the unrotated word $W$, and final rotation giving $p$. Take $g$ in $p$ to undo that rotation, $Q=W$. Set $\Delta_m=d_m-D(W)/2^m\ge0$. Write $s=2(d_m-d_{m-1})$ with its sign. By the exact score formula in §1,
$$
     2\Delta_m=s+\Omega(P,h)-\Psi(P,h).
$$
In particular
$$
                    \Delta_m\le \tfrac12(\epsilon_{m-1}+\Omega(P,h)).
$$
Indeed the unrotated score is at least $2D(P)-2^{m-1}\Omega(P,h)$ since every old type has a rank at $h$. If $h$ recedes in linear gap distance from every fixed top band of $P$, then in fact $\Delta_m\to0$, without requiring a separation on the square-root scale for $h$. Here is the precise reason. For row $n=m-1$ write $U'=2^n$ and $e_h(a)=|R_h(a)\setminus S_a|$. Then
$$
  \Delta_m\le \tfrac12\left(\epsilon_n+
                   U'^{-1}\#\{a:e_h(a)=0\}\right).
$$
At fixed sufficiently large $B$ take $t=2^{80}B^3$, $b=\lceil B+128\log_2 t\rceil$, $L'=4096t$ and $J=\lceil20\sqrt{bL'}\rceil$. By [2361, §2](https://github.com/blakestone-x/math/blob/1dbe354204762d55a39883857bab2a3a644e5240/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md), for all sufficiently late rows and $h$ at least $10J$ from the gaps preceding the top $b$ labels,
$$
                 U'^{-1}\#\{a:e_h(a)=0\}\le C(\epsilon_n+2^{-B}).
$$
Specifically each such type has a conflict. The proof of (4) there bounds the mass of regular low-count types with conflict by $(7/4)(\epsilon_n+F_{2t}+\delta_t)$, and the rest cost at most $F_{2t}+\delta_t$. Here $F_{2t}$ is the mass with at least $2t$ old extension ranks and $\delta_t$ bounds the irregular mass. Apply (3) and (5) there. These are the local estimates **before** any substitution of a decay rate for $\epsilon_n$: they use the score inequality (2) and the displayed size inequalities at fixed large $B$ and sufficiently large $n$, not the good-row rate in the global result of 2361. First take $n\to\infty$, then $B\to\infty$.

Consequently, if $h$ recedes as just specified **and** the undo seam $g$ has gap distance divided by $\sqrt m$ tending to infinity from every fixed top band of $p$ (linear separation suffices, circular separation also suffices), both $\Delta_m$ and $\Psi(p,g)$ tend to zero. The second conclusion uses §1 at any fixed $K$ and then $K\to\infty$. Section 2 gives the ordinary-type near-bijection and the fixed-mark estimate for these already chosen transitions. No optimizer comparison finer than these errors follows.

## 4. Scope and diagnostic

This is a one-step result, not a claim that actual late recuts have these separations or that [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) is settled. Positions, words, and both scores are linear, not taken modulo cyclic equivalence. No priority claim is made. The [finite check](verify.py) uses exact integers to test the conflict witness injection, two marginal tail inclusion, graph bounds, marks, and actual insertion normalization. Its [expected output](replay.txt) is a diagnostic only. Reproduce with Python 3.9+ and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~
