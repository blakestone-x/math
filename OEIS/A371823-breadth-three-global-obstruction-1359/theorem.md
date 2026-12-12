# A global maximizing insertion can create distance three at positive density

## What this rules out

For every integer $t\ge17$ there is an explicit oriented parent circle
of size $16t^2+8$ with these properties:

* Its circular breadth (shorter circular position distance plus
  ordinary value difference, minimized over pairs) is exactly **three**.
* The maximum normalized score over its cuts tends to $138/256$,
  counting all distinct standardized subsequences including the empty
  one and dividing by $2^{16t^2+8}$.
* Over **all** insertions of the new maximum and **all** cuts, the
  unique maximizing address creates a pair at linear Manhattan
  distance three involving the new maximum. The winning normalized
  score tends to $278/512$.

Thus positivity, even a limiting parent density above $1/2$,
does not by itself exclude this outcome under the global
[A371822](https://oeis.org/A371822) comparison. Unlike the earlier
[two-neighbor obstruction](../../Golden-permutation-patterns/skew-padding.md),
we compare with every rotated insertion, but start at **lower
breadth**. The circles are not claimed to arise along the canonical
greedy history and are **not** counterexamples to
[A371823](https://oeis.org/A371823). A breadth-four parent hypothesis
or the information carried by earlier greedy steps could matter.

## 1. A marked finite calculation

For a word $W$ on distinct letters and $0\le c\le |W|$ let $F(W,c)$
count pairs consisting of a subsequence pattern and the number of
chosen positions among the first $c$ letters. Include the empty
subsequence. The mark will record which side of a long interval the
chosen letters belong to after cutting.

Take

    P = 1 5 8 4 6 2 7 3

and let $Q_g$ insert 9 after $g$ letters, $0\le g\le8$.
Enumerating the 256 or 512 subsets gives, in increasing order of $c$,

    P    97 102 127 128 138 135 138 119  97
    Q0  180 194 203 249 242 255 251 256 220 180
    Q1  171 176 203 249 234 240 239 244 209 171
    Q2  155 162 185 244 197 219 214 219 189 155
    Q3  153 160 187 245 187 213 213 220 187 153
    Q4  179 186 233 263 259 237 243 256 217 179
    Q5  191 200 243 258 272 252 242 257 229 191
    Q6  196 206 249 256 278 250 243 260 220 196
    Q7  183 192 232 234 260 254 250 235 205 183
    Q8  180 188 232 234 256 252 262 235 194 180

The strict margin that matters is $278>\max(272,2\cdot138)=276$.

## 2. An explicit low-valued interval

Use the even-square construction of
[Albert, Coleman, Flynn and Leader, §2, Propositions 1–2](https://arxiv.org/pdf/math/0609771).
Put $n=4t^2$, $N=4n$ and form $U$ by reading columns
$c=0,\ldots,2t-1$ in order, with entries $2tr-c$ for
$r=1,\ldots,2t$ in order. Call a selection ample if in each of the
four $t$-by-$t$ corner squares no row or column is empty.
The union bound gives at least $2^n(1-8t/2^t)$ ample selections,
and their patterns are distinct. Indeed column boundaries are the
descents of the pattern, since each column meets both row halves.
Reading selected positions in increasing value order, row boundaries
are the ascents, since within each row columns run backwards and
each row meets both column halves. This recovers both indices of
each selected letter.

Take the inflation $A=2413[U,U,U,U]$: concatenate four copies
of $U$ shifted respectively by $n,3n,0,2n$. Call a selection good
if it is ample in all four copies. There are at least

$$2^N \rho_t,\qquad \rho_t=(1-8t/2^t)^4$$

good selections and they have distinct patterns. To see the latter,
the four selected blocks are exactly the maximal proper intervals
of the pattern (contiguous both in positions and in value ranks).
An interval meeting two or three consecutive blocks cannot exist:
some skipped block lies between them in value and is nonempty,
as checked directly in 2413. An interval meeting all four must
contain the two complete middle blocks, which include the extreme
values, so it is the whole pattern. The four subpatterns are now
recoverable, giving injectivity.

The first and last selected letters in $A$ are not among the nine
highest selected values: the entire selected second block lies
higher and has at least $2t$ letters.

## 3. All cuts and all slots

Concatenate $A$ and $P$ on a circle in this order, shifting all
letters of $P$ up by $N$. If a cut is in the high word $W$ after
$c$ letters, the linear order is its suffix, then $A$, then its
prefix. Allow both boundaries $c=0,|W|$. For $W=P$ or any $Q_g$,
the score of this cut is between

$$2^N\rho_t F(W,c)\quad\text{and}\quad 2^N F(W,c).\tag{1}$$

For the upper bound specify the subset of $A$ and the marked pattern
of $W$. These determine the resulting pattern, since every selected
letter of $W$ is higher than every letter in $A$. For the lower
bound use only good selections. In the resulting pattern, the
initial and terminal runs of entries among the top nine values
are precisely the two selected high pieces, possibly empty, by
the endpoint property of $A$. Thus the middle pattern, the mark
and the original high pattern are recovered. This works also if
fewer than nine high letters were selected. A cut strictly inside
$A$ instead has upper bound $2^N F(W,0)$: the high word is unsplit
and specifying the low subset still determines its two pieces.

These bounds already imply the parent density limit. For a child,
every slot inside $P$ or at either of its boundaries gives the
high word $Q_g$, including $g=0,8$. All cuts for these slots have
score at most $272\cdot2^N$ except $(g,c)=(6,4)$.
The only other slots lie strictly inside $A$; there one need only
specify the low subset, the bit for the new maximum and a marked
pattern of $P$ (unmarked if $P$ is unsplit). The cut and slot
are fixed for that score calculation. Even if the cut is immediately
beside the new maximum, the bit determines its placement among
the chosen low letters. The score is at most $276\cdot2^N$.

But $(6,4)$ gives at least $278\rho_t 2^N>276\cdot2^N$, since
$8t/2^t$ decreases for $t\ge17$ and the strict comparison already
holds at 17. This proves uniqueness and the child limit by (1).
The winning linear order, suppressing the common high shift, is

    6 2 9 7 3 | A | 1 5 8 4.

The 9 and 7 are adjacent with difference two, a new distance-three
pair. Excluding the intermediate value 8 and taking either 9 or 7
with all remaining letters gives a repeated two-deletion pattern.

## 4. Parent breadth check

Inside $U$, positions at distance one or two either stay in the
same column (value difference at least $2t$) or cross the boundary
from one of its final two entries to one of the next column's first
two (again far in value). Adjacent blocks of $A$ have block ranks
differing by at least two, so their value intervals are separated
by at least $n+1$. Both outer blocks also lie at least $n+1$ below
the high letters of $P$. No position span of length one or two
can traverse a whole block or all of $P$. Thus the only potential
close pairs are internal to $P$, whose linear breadth is exactly
three. The additional arc around $A$ between high letters is long.
This proves the stated circular breadth.

Run `python3 verify.py` for the finite table, threshold and construction checks.
