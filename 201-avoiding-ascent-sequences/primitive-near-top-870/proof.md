# The penultimate primitive coefficient of the strict-ascent refinement

Fix $k\ge1$. Let $P_k(x)$ count primitive 201-avoiding ascent
sequences with exactly $k$ strict ascents, with $x$ marking length.
Here primitive means that no two consecutive entries agree. As
usual an ascent sequence starts with zero and, after a prefix
with $K$ ascents, may append only values from $0$ to $K+1$.
The avoidance condition is that no indexed triple has values
$u>z>v$ when read in the order $u,v,z$.

The [pinned strict-ascent refinement](https://github.com/blakestone-x/math/blob/7687b8745a273f2f1dae1041ed5da29da9408def/201-avoiding-ascent-sequences/ascent-refined-a202062-nonalgebraic.md)
gives degree $3k$ and leading coefficient $a_{k-1}$, where
$C_n=\binom{2n}{n}/(n+1)$ and $a_n=C_n C_{n+2}-C_{n+1}^2$.
This note determines the **next coefficient for every $k$**:
\[
 [x^{3k-1}]P_k(x) =
 \begin{cases}
 1,&k=1,\\
 (k+1)a_{k-1}+A_{k-1},&k\ge2.
 \end{cases}
\]
The explicit marked-path number $A_n$ below has a finite
polynomial-time integer recurrence. No simple closed form for
$A_n$, D-finiteness claim, or result for arbitrary numerical
specializations of the ascent variable is asserted.

## An exact four-term defect budget

Use the [pinned valid-word counting tree](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/201-avoiding-ascent-sequences/CountingTree.lean).
For a nonempty avoiding prefix let $M$ be the maximum, let $a$
be the number of legal values below $M$, and put $s=K+1-M$.
A state is high if the last letter is $M$ and low otherwise.
In a low state, the last letter is the greatest legal value
below $M$. Thus the primitive transitions are:

* ascent from low back to $M$, giving $(a,s+1,\mathrm{high})$;
* ascent by a positive record jump $j\in[1,s]$ from either
  state, giving $(a+j,s+1-j,\mathrm{high})$;
* descent from high to low, choosing the $i$-th legal value
  below $M$, $1\le i\le a$, giving $(i,s,\mathrm{low})$;
* descent from low to low, with the same rule but $1\le i<a$.

In the last two rules, the decrement in $a$ is $a-i$. To see
why, appending a value $v<M$ adds exactly the forbidden open
interval $(v,M)$ to the old forbidden set. The initial state
at the word $0$ is $(0,1,\mathrm{high})$. The first ascent
must be the jump 1, and thereafter $a\ge1$.

Let $H$ count high-to-low descents, $L$ low-to-low descents,
and let $E$ be the sum of the allowed-count decrements
on the high-to-low descents plus the sums of each
low-to-low decrement minus 1. All contributions to $E$
are nonnegative. The sum of increases in $a$ is exactly
the final maximum $M$, so
\[
 \ell=1+k+H+L,\qquad a+L+E=M.
\]
Every high-to-low descent follows a distinct ascent since the
initial zero cannot descend, hence $H\le k$. Also $M\le k$
by the ascent-sequence bound. Therefore for $k\ge1$,
\[
 3k-\ell=(k-H)+(k-M)+(a-1)+E.
\]
The four terms are nonnegative. This identity holds for the
actual words, not just for a formal generating function.

## Top paths and the mark

At deficit zero, each ascent is followed by exactly one
high-to-low descent preserving $a$, and then some number $d$
of unit low-to-low descents. Each such block has a maximum
jump $j$: it can be zero (return from low to $M$) except
on the initial ascent. The initial block is forced to be
$(j,d)=(1,0)$, leaving $a=s=1$.

Put $n=k-1$. In the $n$ remaining blocks set $A=a-1$ and
$S=s-1$. From state $(A,S)$ the choices are
\[
 0\le j\le S+1,\qquad 0\le d\le A+j,
 \qquad (A,S)\longmapsto(A+j-d,\ S+1-j).
\]
Start at $(0,0)$ and for deficit zero end at $(0,0)$.
Equivalently, the cumulative decrements and jumps satisfy
$0\le D_i\le J_i\le i$ and $D_n=J_n=n$. This is the
ordered pair of Dyck paths counted by $a_n$ in the pinned
top-coefficient proof. One block's choices specify actual
letters uniquely: the ascent is the chosen maximum jump,
the high-to-low descent chooses the greatest legal lower
value, and each unit descent chooses the next lower legal
value.

For such a walk, write $j_i,d_i$ for its block parameters
with indices $1,\ldots,n$ *after* the forced initial block,
and set $d_0=0$. Define $A_n$ to count these top walks
with one marked index $i\in\{1,\ldots,n\}$ satisfying
\[
                         d_{i-1}=0,\qquad j_i>0.
\]
The empty walk has no marks. For a direct recurrence, at
each state $(A,S,b)$ keep a pair $(u,v)$ giving the number
of unmarked paths and their total number of available marks;
$b$ records whether the preceding $d$ was zero. Start with
$(u,v)=(1,0)$ at $(0,0,\mathrm{true})$. For each allowable
$(j,d)$ add
\[
                   (u,\ v+\mathbf1_{b\land j>0}\,u)
\]
to $(A+j-d,S+1-j,d=0)$. At time $n$, sum the second components
over the two flags at $(0,0)$. This is $A_n$ by induction on
the number of blocks; the sum of first components is $a_n$.
There are $O(n^2)$ states per step and at most $O(n^2)$
transitions out of a state, so this is polynomial in $n$
in arithmetic operations.

## Count exactly the four defect-one cases

Suppose first $k\ge2$ and $\ell=3k-1$. Exactly one term of
the defect budget is 1.

**1. Maximum short by one.** All $k$ high-to-low moves take
place, all decrements after them are unit steps, and the final
$a$ is 1. The same blocks give $D_n=J_n=n-1$.
The count is $a_n$: fix the earlier cumulatives and change
these two final endpoints to $n$. The change is bijective
because the earlier cumulatives are at most $n-1$ and the
final endpoints are fixed by the case.

**2. Final allowance larger by one.** The final $a$ is 2,
the maximum is $k$, every high-to-low move takes place,
and there is no wasted decrement. Now $D_n=n-1$ and $J_n=n$.
The same final-endpoint change $D_n\mapsto n$ is a bijection
with the top walks, again giving $a_n$.

**3. One wasted decrement.** There are still $k$ full blocks,
final $a=1$, and maximum $k$. Within each block, use $d$
to record the *total* decrement, not the number of low-to-low
steps. The state recurrence and the final endpoints are just
those of a top walk. For any block with $d\ge1$, one unit
of waste can enter in exactly $d$ ways: either let its initial
high-to-low move decrement $a$ by 1, leaving $d-1$ unit
low moves, or leave that high-to-low move preserving $a$
and make exactly one of the $d-1$ subsequent low moves decrement
by 2. The latter option is absent for $d=1$. Every choice
is legal since the overall decrement keeps $a\ge1$ and
the decrements are monotone within the block. The first block
has $d=0$, and the sum of all remaining $d$ is $n$.
Thus the count in this case is $n a_n$.

**4. One missing high-to-low move.** Here the final maximum
is $k$, the final $a=1$, with no wasted decrements. If the
missing move is after the final ascent, the word ends high.
For $k\ge2$ the last ascent in that case starts low, because
every preceding ascent had its high-to-low move. Its jump
must be zero since $a=1$ already holds after the first ascent
and the final $a$ is still 1. But returning from low with a
zero jump increases $s$ to at least 2, contradicting the
final $s=k+1-M=1$. Therefore the missing move is between
two successive ascents; the second must be a positive record
jump since it departs from high.

Insert a high-to-low move, taking the greatest legal lower
letter, between those ascents. This move preserves $a$ and
$s$. It also preserves the actual forbidden set: its only
possible new forbidden interval consists of values between
that greatest legal lower letter and the maximum, which
were forbidden already. So the next positive record jump
and all later choices are the same as before; the extra
step creates no new ascent. This yields a unique top word
with a mark after the first of those successions. That marked
block has no low-to-low move before the next ascent, so it
corresponds exactly to $d_{i-1}=0,\ j_i>0$, including the
gap just after the forced initial block. Conversely, in a
marked top word erase the marked preserving high-to-low
move. The following positive record jump is legal from high
as well as low, and its state and subsequent choices are
unchanged. Hence the operation is bijective and the count
is $A_n$.

The four classes are disjoint and exhaustive; their sum is
$(n+2)a_n+A_n$. When $k=1$, the only primitive word of
length $3k-1$ is $01$, giving the exception stated above.

## Consequence for ordinary, uncompressed lengths

Compressing equal consecutive runs preserves the ascent
condition, strict ascent count, and avoidance, and expansion
by arbitrary positive runs reverses this compression.
For fixed $k\ge1$, let $g_{N,k}$ count ordinary words of
length $N$ with $k$ strict ascents. Then, with $b_k$ the
coefficient just proved,
\[
 g_{N,k}
 =a_{k-1}\binom{N-1}{3k-1}
   +b_k\binom{N-1}{3k-2}+O(N^{3k-3})
 \quad (N\to\infty).
\]
In particular the coefficient of $N^{3k-2}$ in the eventual
length polynomial is
$(b_k-\tfrac{3k}{2}a_{k-1})/(3k-2)!$.
This counts ordered compositions of the ordinary length
into the positive run lengths of a primitive word.

The first values of $b_k$ for $k=1,\ldots,8$ are
$1,4,16,93,667,5483,49623,482457$. The supplied Python
checker independently enumerates literal valid primitive
words through five ascents, checking all four defect classes,
and compares an independent length-by-length state enumeration
with the marked-walk recurrence through sixteen ascents.
These finite checks do not replace the all-index bijections.
