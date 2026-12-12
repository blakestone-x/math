# Positive limiting density for greedy insertion of permutation maxima

## Result and scope

Take any nonempty finite permutation seed. At each step insert the
new maximum, allowing cyclic shifts, maximizing the total number of
distinct standardized subsequences. The choice among ties can be
arbitrary. This includes [OEIS A371822](https://oeis.org/A371822)
and its profile [A371823](https://oeis.org/A371823). It also includes
the variant maximizing with **no** rotation; in fact the only
comparison needed is against all unrotated insertions of the
current word. Write $D_m$ for the score including the empty pattern,
$d_m=D_m/2^m$, and $u_m=-\log_2 d_m$.

**Theorem.** Every such continuation has $d_m\to d_\infty>0$.
For a fixed seed size the positive lower bound is uniform over the
seeds and all tie choices. For seed size at most $2^{20}$, including
the canonical path, one explicit (very small) bound is

$$d_\infty \ge 2^{-2^{276}}.$$

The [summable loss theorem](../A371823-summable-greedy-pattern-growth-1346/theorem.md)
gave convergence, not positivity. We use its absolute tail bound
only in the last step. Here two successive **relative** improvements
make that tail affordable. The first uses a canonical encoding in
which long gaps cost entropy twice, on average. The second exploits
a surplus from two distinct occurrences whenever a safe slot fails.
This proves neither $d_\infty=1$ nor the conjectured full count for
two deletions in every canonical row $n>6$. A witness for positive
density and a witness exceeding $7/8$ are different things.

## 1. Counting extensions exactly

Fix a parent of length $m\ge2$, write $D=D_m,u=u_m$, and put
$\ell=\log_2 m$. For each of its distinct patterns $a$ choose the
lexicographically first list $X_a$ of occurrence **positions**.
We identify subsets with increasing lists or binary membership words.
The resulting family $\mathcal F$ has size $D$.

Let $a+r$ denote insertion of a new largest letter after $r$ letters
of the pattern $a$, and let
$S_a=\{r:a+r\text{ occurs in the parent}\}$, $n_a=|S_a|$.
Then $\sum_a n_a=D-1$ by deleting the maximum.
At gap $g\in\{0,\ldots,m\}$ let $B_g(X)$ count positions of $X$
at most $g$. Put

$$R_g(a)=\{B_g(X):X\text{ realizes }a\},\qquad
e_g(a)=|R_g(a)\setminus S_a|.$$

The unrotated child has exactly $D+\sum_a e_g(a)$ patterns:
unmarked patterns are old, and erasing the largest letter is
unambiguous for any new one.
In particular if on some nonempty set $G$ of slots

$$\sum_a\sum_{g\in G}(1-e_g(a))\le xD|G|,$$

where the sum runs over all old $a$ and $g\in G$, then a greedy step
satisfies $u_{m+1}\le u+f(x)$ for $0\le x\le1$, where
$f(x)=-\log_2(1-x/2)$. Here $f(x)\le x$ by convexity.

## 2. A one-sided closure rule halves the long-gap cost

Parse a binary word into maximal successive blocks $1^i0^j$, $j\ge1$,
ending before the next one or at the end. Initial zeros have $i=0$;
ignore trailing ones with no following zeros. Take
$H=\lceil256\ell\rceil$, and let $T$ be the total length of the blocks
of length at least $H$, and $Z$ the number of zeros in these blocks.

Under the uniform distribution on **all** $2^m$ words,

$$\mathbb E 2^{63T/64}\le 2.$$

Indeed, specify the list of $b$ long blocks by endpoints and splits,
at most $(m^3)^b$ choices (two endpoints and $i$ from zero up to
the block length minus one). For each such description of total length
$t$, the specified bits cost probability $2^{-t}$. Summing including
the empty list gives at most
$\sum_{b\ge0}(m^3 2^{-H/64})^b$. The ratio is at most $1/m$. Consequently under the uniform distribution on
$\mathcal F$, Jensen's inequality gives
$\mathbb E_{\mathcal F}T\le64(u+1)/63$.

**Closure rule.** In any word of $\mathcal F$, filling the first
$k$ zeros of a zero-run with ones keeps the result in $\mathcal F$.
Indeed delete the $k$ newly inserted ranks in positions from any
occurrence of the enlarged pattern. The remainder realizes the old
pattern. Thus a lexicographically earlier list cannot first improve
the prefix before those $k$ ranks; if the prefix ties, the inserted
positions are the earliest possible consecutive positions. With both
parts tied, an improvement in the suffix would improve the old list.
This also works for the initial run.

Fix a block interval of length $t$ and the entire exterior, restricting
to words in $\mathcal F$ where that interval is a block. Its possible
$i$ form a final segment of $0,\ldots,t-1$ (or of $1,\ldots,t-1$),
by the closure rule with $k<j$. Hence the mean of $j$ in this group is
at most $(t+1)/2$. Summing over marked blocks of length at least $H$,

$$\mathbb E_{\mathcal F} Z\le
\frac{1+1/H}{2}\frac{64}{63}(u+1)\le 0.51(u+1).$$

For fixed $a$, $B_g(X_a)$ visits any specified rank at one slot plus
the number of consecutive zeros there. Thus over **any** set of slots

$$\sum_{g\in G}(1-e_g(a))
\le \#\{g:B_g(X_a)\in S_a\}
\le Hn_a+Z(X_a). \tag{1}$$

Using all slots we may take $x=(H+0.51(u+1))/(m+1)$.
For $m\ge2^{20}$ this is at most $0.6$ since $u\le m$.
On that interval $f(x)\le0.86x$ by convexity at $0.6$.
Therefore

$$u_{m+1}\le (1+0.45/m)u_m+256\ell/m. \tag{2}$$

In particular $u_m=O(m^{0.45})$. More explicitly,
$A(m-1)^{0.45}-1024\ell$ is a supersolution for $m\ge2^{20}$:
the power increment is at least $0.45(m-1)^{0.45}/m$, the log
increment at most $2/m$, and $(0.45\cdot1024-256)\ell\ge2048$.
Choose $A$ large enough at the starting index, or $A=2^{12}$ for
all seeds of size at most $2^{20}$.

## 3. Two occurrences force a surplus on nearby slots

Put $K=\lceil2u+20\ell\rceil$, $L=\lfloor m/(8K)\rfloor$.
Assume $L\ge128K$, as holds eventually by (2). Form $G$ by retaining
gaps $g$ with $|g-(i-1)|\ge L$ for every position $i$ occupied
by a top-$K$ letter, then dropping components of fewer than $L$
consecutive gaps. At most $2KL+(K+1)L$ gaps are dropped, hence
$|G|\ge m/2$.

Call $a$ exceptional if $T(X_a)>2K$, or for **any** $r\in S_a$
the representative $Y=X_{a+r}$ misses the top $K$ letters, or has
fewer than one quarter of the positions selected in some interval
of length at least $64K$. There are at most $Dm^{-10}$ exceptional
patterns. Indeed the first event costs a fraction at most
$2^{u+1-126K/64}$ by the moment bound. The other two cost together
at most $2^u(2^{-K}+m^2 2^{-8K})$, since each nonempty old pattern
is assigned to only one $a$. For a fixed interval of length $s$,
Markov's inequality applied to $2^{-\#\mathrm{selected}}$ gives
probability at most $2^{s/4}(3/4)^s\le2^{-s/8}$ under uniform bits.

Consider a nonexceptional $a$ with $e_g(a)=0$ at some $g\in G$.
Then $S_a$ is nonempty. For any $r\in S_a$, strip the maximum at
position $i$ from $Y=X_{a+r}$ to get an occurrence $X$ of $a$.
It has $B_{i-1}(X)=r$, so
$|B_g(X)-r|\ge L/4-1$ by the interval condition and the choice of
$G$. Now $r'=B_g(X)$ is itself in $S_a$ since $e_g(a)=0$.
Applying the same reasoning to $r'$ yields a second occurrence
$X'$ with $|B_g(X')-B_g(X)|\ge L/4-1$.
No assumption that these occurrences can be interpolated is needed.

Within the component containing $g$, choose an interval $I$ of
$\lfloor L/8\rfloor$ consecutive slots starting at $g$ and heading
in whichever direction has room. The two ranks remain distinct
throughout $I$, since their difference changes by at most one per
step. For either occurrence any fixed rank occurs at most $64K$
times over all slots: each interval of $64K$ positions still contains
a selected letter after stripping the maximum.
Use $X$ on all $G$ and additionally $X'$ on $I$; their new extensions
there count separately. We obtain

$$\sum_{h\in G}(1-e_h(a))\le128K n_a-\lfloor L/8\rfloor.$$

Thus positive total loss can come only from exceptional $a$ or from
$n_a>L/(2048K)$, since $\lfloor L/8\rfloor\ge L/16$.
There are at most $2048KD/L$ of the latter. For nonexceptional ones
apply (1) with $Z\le T\le2K$; exceptional ones cost at most $|G|$
each. Using $L\ge m/(16K)$ we may take

$$x=m^{-10}+\frac{2H}{m}+\frac{8192K^2}{mL}
\le 2^{10}\ell/m+2^{18}K^3/m^2. \tag{3}$$

## 4. Bootstrap and positivity

Since $K=O(m^{0.45})$, the right side of (3) tends to zero.
Use $f(x)\le x$. Whenever $u_m=O(m^\beta)$ with $1/3<\beta<1/2$,
summing (3) gives $u_m=O(m^{3\beta-1}+\ell^2)$.
In particular $0.45\to0.35\to0.05$. This is below the exponent
$1/3$ in the absolute tail from the previous theorem: with
$h=\lfloor N^{1/3}/3\rfloor$,

$$d_\infty\ge d_N-135(3h^2+9h+13)2^{-h}.$$

As $d_N=2^{-u_N}$, the subtracted term is $o(d_N)$. This proves
strict positivity. The estimates depend only on the seed size.

Here are explicit numbers for small seeds to make the comparison
entirely quantitative. From (2), $K\le2^{14}m^{0.45}$.
For $m\ge M=2^{480}$ this guarantees $L\ge128K$, and (3)
costs at most $2^{10}\ell/m+2^{60}m^{-0.65}<1$.
Summing from $M$, using
$\sum_{j=M}^{m-1}(\log_2 j)/j\le 2\ell^2$ and
$\sum_{j=M}^{m-1} j^{b-1}\le m^b/b$ for $0<b<1$,
gives

$$u_m\le 2^{228}+2^{11}\ell^2+2^{62}m^{0.35}
\le 2^{64}m^{0.35}.$$

Thus $K\le 2^{66}m^{0.35}$. A second summation from **the same**
$M$ with the improved right side of (3) gives

$$u_m\le 2^{228}+2^{11}\ell^2+20\cdot2^{216}m^{0.05}
\le 2^{230}m^{0.05}.$$

The last comparisons follow already at $M$, since
$\ell^2/m^{0.05}$ decreases thereafter.
At $N=2^{900}$ we have $u_N\le2^{275}$ and
$2^{298}<h<2^{300}$. The polynomial multiplying $2^{-h}$ is
below $2^{620}$, so the tail is less than half the lower bound
$2^{-2^{275}}$ for $d_N$, proving the stated numerical guarantee.

Run `python3 verify.py` for finite consistency checks and exact
comparisons. The enormous cutoff is not reached by enumeration.
