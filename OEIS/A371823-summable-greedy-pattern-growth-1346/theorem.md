# Summable loss and exponential growth for greedy pattern insertion

## 1. Scope and results

[OEIS A371822](https://oeis.org/A371822) extends a permutation by inserting
a new maximum and allowing cyclic shifts, maximizing the total number
of different standardized subsequences. Its profile by length is
[A371823](https://oeis.org/A371823). The [canonical data](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq)
ask whether the length $n-2$ count is $\binom n2$ for $n>6$.
This is a different question from [A373778](https://oeis.org/A373778),
which optimizes a single length over all permutations. The unrestricted
total maximum is asymptotic to $2^n$ by
[Albert, Coleman, Flynn and Leader](https://arxiv.org/abs/math/0609771);
we cannot select unrestricted hosts here.

For any length-$m$ word $p$ with distinct letters, let $P_k(p)$ count
its distinct length-$k$ patterns, including $P_0=1$. Put
$D(p)=\sum_k P_k(p)$ and $d(p)=D(p)/2^m$. The extra empty pattern
does not change maximization. Let $p_m$ be a sequence from any
finite seed, choosing at each step a maximum-score insertion with
optional cyclic shifts; ties may be resolved arbitrarily. Use
$D_m,d_m$ for its scores, and $v_m(k)=2^{-m}P_k(p_m)$, extended
by zero outside the row.

**Theorem.**

1. Every parent, with **no change of cut**, admits a deterministic
   insertion of its next maximum with absolute normalized loss
   at most $\epsilon_m=(5/2)2^{-h}$, where
   $h=\lfloor m^{1/3}/3\rfloor$, $m\ge27$. The same estimate
   controls the total shortfall over all lengths against one step
   of fair binomial averaging.
2. Along every greedy continuation $\sum_m|d_{m+1}-d_m|<\infty$.
   The same is true along the deterministic path in part 1; on that
   latter path we also prove an $\ell^1$ binomial profile estimate.
3. Independently, on every greedy continuation $m-\log_2 D_m=O(m^{1/(2\ln 2)})$. In particular
   $D_m^{1/m}\to2$.

Write $d_\infty$ for the density limit along the path considered.
The first proof bounds **absolute** density loss. Part 3 uses a
different **relative** estimate. These results do not prove
$d_\infty>0$, let alone $d_\infty=1$. The moving-profile estimate
does not control individual rare layers such as length $m-2$.
Section 5 gives sufficient quantitative conditions for the
two-deletion property, not a verification that the greedy path meets
them.

## 2. One deterministic unrotated insertion

Number the positions $1,\ldots,m$ and gaps $0,\ldots,m$ by the
number of old positions preceding them. Put $L=\lfloor m/(2h)\rfloor$.
For each of the $h$ largest old letters, at position $i$, forbid
all gaps $g$ with $|g-(i-1)|<L$. At most $h(2L-1)\le m$ are
forbidden. Choose the **smallest** remaining gap $g$. This works
even if the largest letters occur at the ends or in clusters.

Choose one representative subset $X$ for each old pattern (e.g.,
the lexicographically first index list). Extend it by the new maximum
at $g$. These patterns are mutually distinct since erasing the
maximum recovers the old pattern. The child retains all old patterns
as well. We estimate the number of extended patterns also old.

For a subset $Y$ write $B_j(Y)=|Y\cap[1,j]|$. Call $Y$ exceptional
if $\max_{0\le j\le m}|B_j(Y)-j/2|\ge L/4$. At most

    2^m · 2 exp(−L²/(8m))

subsets are exceptional. Indeed for independent fair inclusion bits
the centered prefix walk $S_j=B_j-j/2$ has exponential martingale
$\exp(\theta S_j)/\cosh(\theta/2)^j$. Stop at the first crossing of
$u>0$ or at $m$. Since $\cosh z\le e^{z^2/2}$ by the series, the
crossing probability is at most $\exp(-\theta u+m\theta^2/8)$.
Take $\theta=4u/m$, use both signs, and put $u=L/4$.

If the extension of $X$ is old, choose an old occurrence $Y$ of this
extended pattern. Distinct overlaps have distinct $X$ and distinct
$Y$. If $Y$ avoids all $h$ top letters there are at most $2^{m-h}$
such choices. Otherwise its maximum is at one of the forbidden
centers' positions $i$. Equality of the rank in **positions** of
the maximum gives

    B_g(X) = B_{i−1}(Y).

This is impossible if neither subset is exceptional since the two
centers differ by at least $L/2$ after division by two.
Thus the number of overlaps is at most

    2^m [2^(−h) + 4 exp(−L²/(8m))] ≤ 2^(m+1) ε_m.

Indeed $m\ge27h^3$ and
$L^2/(8m)\ge m/(32h^2)-1/(8h)\ge23h/32>h\ln2$.
If $q$ denotes this child and $B$ convolution with the two masses
$1/2,1/2$ at $0,1$, the overlap bound means

    Σ_k [(B v_m)(k) − 2^(−m−1) P_k(q)]₊ ≤ ε_m,                (1)

where $[x]_+=\max(x,0)$. Here $v_m$ is the given parent's vector.
At each length the old patterns and the selected extensions alone
give the required lower count up to the overlaps at that length.

## 3. What transfers to a greedy maximizer

A maximizer need not have a coordinatewise advantage over $q$.
To transfer (1), one must **not** infer a profile bound on the
maximizer from its total score alone. We first address total scores.

Always $d_{m+1}\ge d_m-\epsilon_m$ since $q$ is eligible. For
$N\ge27$, $H=\lfloor N^{1/3}/3\rfloor$, a uniform tail bound is

    Σ_{m≥N} ε_m ≤ 135 (3H²+9H+13) 2^(−H) =: R_H.                (2)

Indeed the block for $h$ has length $27(3h^2+3h+1)$, and summing
the geometric tail gives the stated expression. Thus the negative
increments are summable. The positive ones are summable as well since
$d_m\le1$. In particular $d_m\ge d_N-R_H$ for every $m\ge N$.

**Separate profile corollary, deterministic path only.**
If each step takes the slot of §2 without rotation, put
$r_m=v_{m+1}-Bv_m$. By (1),
$\|r_m\|_1\le |d_{m+1}-d_m|+2\epsilon_m$. Thus
$\sum\|r_m\|_1<\infty$, and

    ‖v_m − d_∞ Bin(m,1/2)‖₁ → 0.

To prove it, compare $v_m$ with $B^{m-N}v_N$; the norm of the
difference is at most $\sum_{j\ge N}\|r_j\|_1$ by contraction.
For fixed $N$ the latter convolution is a mixture with total weight
$d_N$ of shifts by $0,\ldots,N$ of $\mathrm{Bin}(m-N,1/2)$.
The same holds for $d_N\mathrm{Bin}(m,1/2)$. A unit shift of a
unimodal probability vector changes it in $\ell^1$ by twice its
largest mass, tending to zero here by the central binomial estimate.
Use at most $N$ shifts, first take $m\to\infty$, then $N\to\infty$.
This argument makes no assertion that arbitrary greedy maximizers
share the moving profile.

## 4. Relative bound for every greedy continuation

We refine the representative method of the
[earlier insertion-density note](https://github.com/blakestone-x/math/blob/main/Golden-permutation-patterns/insertion-density/README.md).
Let $p$ be any parent, $D=D(p)$, $u=m-\log_2D$. Write $q_g$ for
its unrotated children.

**Initial geometric growth.** The mean length of a uniformly chosen
distinct pattern of $p$, including empty, is at least $m/2$.
Here is a self-contained Boolean-lattice argument. In the real
Euclidean space with orthonormal basis indexed by subsets, let $U$
send a basis element to the sum over all ways of adjoining one
element, and put $V=U^*$. The commutator $VU-UV$ acts by $m-2k$
on the size-$k$ layer: all two-step exchanges cancel. Let $A$ be
the space of vectors constant on subsets having the same pattern.
Then $UA\subseteq A$ since each coefficient of $Uf$ on a subset
is the sum of $f$ over its one-point deletions, determined by the
pattern if $f\in A$. In the decomposition $A\oplus A^\perp$ write

    U = [U₀  L]
        [ 0  R].

The trace of the upper-left block of $VU-UV$ is
$-\mathrm{tr}(LL^*)\le0$. On the other hand it equals
$\sum_k (m-2k)P_k(p)$, proving the mean bound.

For every old pattern of length $k$, all $k+1$ placements of a new
maximum can be made across the $m+1$ gaps using any one occurrence.
Across all old patterns these placements are distinct by erasing the
maximum. At most $D-1$ of them are old. Since every new pattern
counts for at least one gap,

    Σ_g (D(q_g)−D) ≥ Σ_k k P_k(p) + 1 ≥ mD/2 + 1.

A greedy continuation therefore has
$D_{m+1}\ge D_m(1+m/(2m+2))$. For $u_m=m-\log_2D_m$ this implies
$\limsup u_m/m\le1-\log_2(3/2)<1/2$ by taking logs and averaging.

**Entropy-sensitive loss.** For a subset $X$ define $G(X)$ as
the largest gap between successive elements of $X$ with sentinels
$0,m+1$. For each old pattern $a$ select a representative minimizing
$G$, with minimum $M_a$. At a fixed gap, selected extensions by the
new maximum are distinct. For any old nonempty pattern $b$, let $a$
be its deletion of the maximum. The selected representative of $a$
extends to $b$ at at most $M_a$ gaps, since the desired rank in
positions is fixed. Now choose an arbitrary occurrence $Y_b$ of $b$
and let $Y'_b$ delete its maximum. We get

    Σ_g [2D−D(q_g)] ≤ Σ_{b nonempty} M_{b−max}
                      ≤ Σ_{b nonempty} G(Y′_b).

If $G(Y'_b)>j$, some block of $j$ consecutive positions contains at
most one element of $Y_b$. For $1\le j\le m$ at most
$2^m m(j+1)2^{-j}$ subsets have this property; all $Y_b$ are distinct.
Using the trivial bound $D$ as well, and summing the tails starting
at $j=0$, gives

    Σ_{b nonempty} G(Y′_b) ≤ D [u + 2 log₂(m+1) + 3].

Indeed put $H=\lceil u+2\log_2(m+1)\rceil$; the terms $j<H$
cost at most $HD$, and for $j\ge H$ at most
$D\sum_{j\ge H}2^{H-j}=2D$, since $G\le m+1$.

**Iteration.** With $b_m=2\log_2(m+1)+3$, averaging and comparing
with a maximizer yields for all sufficiently large $m$

    u_{m+1} ≤ u_m + f((u_m+b_m)/(m+1)),
    f(x)=−log₂(1−x/2).

The argument eventually lies in $[0,1/2]$ by geometric growth.
By convexity $f(x)\le2f(1/2)x$ there, with
$2f(1/2)=2\log_2(4/3)<1$. Hence $u_m=o(m)$: divide the recurrence
by the product of factors $1+2f(1/2)/(j+1)$ from a fixed large index
through step $m-1$. Such a product with any fixed positive coefficient
$\beta$ is $\Theta(m^\beta)$ by taking logs, and the resulting
inhomogeneous series $\sum O(\log m/m^{1+\beta})$ converges.

Put $\rho=f'(0)=1/(2\ln2)$. Since the argument now tends to zero,
choose $\rho<\beta<(1+\rho)/2$ and use $f(x)\le\beta x$ near zero.
The same product argument gives $u_m=O(m^\beta)$. Finally
$f(x)=\rho x+O(x^2)$ gives

    u_{m+1} ≤ (1+ρ/(m+1))u_m + O(log m/m + m^(2β−2)).

After division by the product for $\rho$ both error series converge
since $2\beta-2-\rho<-1$. Thus $u_m=O(m^\rho)$, as claimed.

## 5. Finite sufficient tests for the two-deletion layer

By [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931),
full two-deletion count is equivalent to minimum Manhattan distance
at least four in the linear position-value plot.
For a pair at distance at most three, omitting every other point
strictly between them in either coordinate costs at most one point.
Adding either member of the pair to any subset of the remaining
points gives identical patterns. These disjoint pairs of subsets
force $d_m\le7/8$. Therefore if at some $N\ge27$

    d_N > 7/8 + R_H,    H=floor(N^(1/3)/3),

all future greedy rows, including $N$, have full two-deletion count,
by (2). The argument also works along the deterministic path.

There is a second test just for **new** close pairs. A greedy parent
has maximal score among its rotations if produced by the greedy
rule with optional cyclic shifts. A child with a close pair involving
the new maximum loses at least $2^{m-2}$ of the $2^m$ subsets
containing that maximum to patterns already present without it, by
the same replacement. The unmarked part is a parent rotation.
So $d_{m+1}\le d_m/2+3/8$ in this case. If a greedy row $N$ has

    d_N > 3/4 + R_H + 5·2^(−H),

then at all later steps $d_m>3/4+2\epsilon_m$, so this upper bound
contradicts §2. No new maximum can form such a **linear** close pair.
This test alone does not exclude an older pair across a cut becoming
visible after a rotation. Neither test is asserted to have fired
in the actual OEIS sequence. The literal all-row conjecture remains
open here.

Run `python3 verify.py` to replay the finite checks.
