# A diamond with a pendant path

## Statement

Take a diamond (the graph on $b,c,u,v$ with all edges except $bc$)
and attach the path $b=a_0,a_1,\ldots,a_m$ with $m\ge 4$ edges.
Write $L=2^m$. Put $A_s,A_c$ for the **least** positive test sizes
$\ge 2$ at which every almost stacked configuration is stackable,
respectively clearable, as in Csernák and Soukup,
[Hypothesis 3.2](https://arxiv.org/abs/2610.09650v1).
Almost stacked means at most one pile larger than one. Stacking requires
a positive pile at just one vertex. Clearing requires just one pebble.

**Theorem.** On this nonbipartite family of unbounded diameter,

$$
 A_s=A_c=8L-7,\qquad \operatorname{stack}=\operatorname{clear}=8L-1.
$$

More precisely, for $8L-7\le M\le8L-1$, a configuration of size
$M$ cannot be stacked if and only if it cannot be cleared, and
this happens exactly when the following conditions hold.

* There is one pebble at $c$ and none at $u,v$.
* The counts $x_i$ at $a_i$ satisfy

$$
 W=\sum_{i=0}^m 2^{m-i}x_i \in \{8L-3,8L-6\}.
$$

For example, for $k=0,1,2$ there is exactly one exception at size
$8L-2-k$, namely $(8L-3-2k)e_{a_m}+k e_{a_{m-1}}+e_c$.

The last size with an almost stacked failure therefore agrees with the
last size with *any* failure. Testing at a single size loses information.

For the earlier counterexamples see
[Fairfax-Ball, S003](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S003_AS_GAP_AND_ATTACKS.md).
See also Levinstein
([Zenodo](https://doi.org/10.5281/zenodo.24519728)) on $P_4$ and the triangle
with a two-edge tail, and Eriksson
([Zenodo](https://doi.org/10.5281/zenodo.24731571)) on paths.
The last three test levels here parallel the path phenomenon.
Our claim concerns the two exact thresholds and the full exceptional sets
for a graph where the cycle allows clearing. The proof uses the tree
transfer of [Fairfax-Ball, §3](https://arxiv.org/abs/2609.31811v2)
and an elementary concavity bound.

## Path transfers

We recall the part needed here. An occupied branch attached at its
parent has message $d$. With $q$ initial pebbles at the parent,
$q+d>0$ suffices to empty the branch and leave exactly $q+d$ at the
parent. Moreover, in *any* sequence emptying the branch its flux
(moves out of the branch minus twice the moves into it) is at most $d$
and congruent to $d$ modulo three. For a path, read from its last
occupied vertex to the parent, starting at zero, and for each vertex
with $x$ pebbles update the running message $d$ to $F(x+d)$, where

$$
 F(s)=\begin{cases}2s-3&s\le1,\\
 s/2&s\ge 2\text{ even},\\
 (s-3)/2&s\ge3\text{ odd}.\end{cases}
$$

Indeed the final move emptying an occupied branch must exit it. At a
vertex with effective input $s$ counting the actual child flux, if
$p\ge1$ moves go out to the parent then $2p-s\ge0$ come in, hence its
outgoing flux $2s-3p\le F(s)$. This also gives the residue, and
$F(s-3)\le F(s)$ by the three cases. This upper bound propagates
even when the parent has other neighbors. An initially empty
suffix cannot contribute positive flux, by summing the balances
there. Its flux is divisible by three, by summing with alternating
signs instead. Thus temporarily using an empty suffix does not
invalidate the upper bound. To attain the formula, for
$s\ge2$ first realize the child transfer, send pairs out and repair
one leftover by borrowing one pebble from the parent and sending the
pair back. For $s\le1$ first send $2-s$ pebbles from the parent,
realize the child transfer and send the resulting pair back. The
inequality $q+F(s)>0$ supplies all these moves.

For $x_i$ pebbles at $a_i$, put $y=x_0+d$ with $d$ the tail message at
$b$ (zero if empty). Let $z$ be the total on $c,u,v$.

## A concave lower bound

Suppose $8L-7\le M=\sum x_i+z\le8L-1$ and the tail is occupied.
Let $r$ be the largest occupied path index, $1\le r\le m$.
Replacing $F$ by the increasing concave function

$$
 f(s)=\min(2s-3,(s-3)/2)
$$

gives a lower bound $Y\le y$ concave in $(x_0,\ldots,x_r)$, by
composition. Keep one pebble at $a_r$. At fixed $z$, the remaining
path mass $B=M-z-1$ lies in a simplex. The minimum of $Y$ is bounded
below by the least of the values with all $B$ at one $a_j$.
When $0\le z\le8$, $B\ge8L-16$. These values are

* $j=r$ gives $(M-z+3)/2^r-3$.
* $j<r$ gives $(B+6-2^{r-j+1})/2^j-3$.

In fact, passing the isolated last pebble back $r-j$ steps gives
$3-2^{r-j+1}$ at $a_j$. After adding $B$ all further applications
use the halving branch of $f$, since even the final displayed value
is positive (the halving branch applies at inputs at least one).
For $j<m$, all displayed values exceed $8$.
For the second formula with $j\le m-2$, one can bound it below by
$(6L-10)/(L/4)-3$. For $j=m-1<r$, use
$(8L-14)/(L/2)-3$, and for the first formula with $r<m$ use
$(8L-12)/(L/2)-3$.
Consequently for $0\le z\le8$,

$$
 y\ge Y\ge (M-z+3)/L-3
$$

in the range of $M$ under consideration.

For $8\le z\le M-2$ concavity also gives

$$
 y+z/4\ \ge\ Y+z/4\ \ge\ 7/4.
$$

Indeed, at $z=8$ the preceding bound suffices. At $z=M-2$ there is
one additional path pebble beyond the required one at $a_r$.
The isolated last pebble alone would give $Y=3-2^{r+1}$.
A pebble added at $a_j$ with $j<r$ increases this by $2^j$,
since all subsequent inputs are nonpositive. An extra pebble
at $a_r$ increases it by $2^{r-2}$, from $f(2)-f(1)=1/2$.
Thus if $r\ge2$, $Y+z/4\ge4-2L+(8L-9)/4=7/4$, and
for $r=1$ the bound is immediate. Every intermediate vector
is a convex combination of these cases.

## Clearing via the core

On the diamond itself all configurations
of size at least seven clear, by the complete multipartite result of
[Csernák and Soukup, Theorem 8.3](https://arxiv.org/abs/2604.22341v1)
with parts of sizes $2,1,1$. This covers an empty tail.

For $z\ge8$ we first transfer all $z$ to $b$ with gain at least
$(z-5)/4$. Here are the details. Write $C,U,V$ for the piles on
$c,u,v$. For $C\ge5$, discard three at $c$ if $C$ is odd (send two
pairs to $u$ and one pair back). Send all remaining pairs at $c$
to $u,v$, freely distributing at least one output. The resulting total
$H$ at $u,v$ is at least $(z-3)/2$ and at least three. If $H$ is
even we can make both counts even by choosing the last output.
If $H$ is odd we can make one count positive even and the other odd.
Indeed before the last output both counts have the same parity.
If odd, add to either. If even, add opposite a positive count.
One lateral move from the positive even pile then makes both even.
Send all pairs to $b$, gaining at least $(H-1)/2$.

For $C\le4$, send the pairs at $c$ to $u$ if $C$ is even. If it is odd,
first send one from a pile of size at least two in $u,v$ to $c$, then
all pairs back. Now $H\ge z-3$. At most three lateral moves make both
counts even. For two odd counts start with one at least three, send
one to the other and one back. For an even and an odd count, send
one from the even pile if positive, or first create a singleton at the
empty site by sending one from the odd pile. In this last case the
counts are both odd, so three lateral moves in total suffice.
This gives at least $(z-6)/2\ge(z-5)/4$.

It follows that the gain at $b$ plus $y$ is positive when $z\le M-2$.
If $z=M-1$ then there is just one pebble at $a_r$, giving
$y=3-2^{r+1}$. The same gain suffices if $r<m$, or if $C\le4$
using the better bound $(z-6)/2$.

It remains to consider $z=M-1$, $r=m$, $C\ge5$.
If the intermediate total $H$ is at least $4L-4$, the gain
$\lfloor H/2\rfloor\ge2L-2$ still suffices. Otherwise
$H\ge(8L-8-3)/2$ forces $H=4L-5$. Once the two counts on $u,v$
have been made even, their sum is $4L-6$. Pooling would give $2L-3$
at $b$. Instead give $2L-4$ there. Replace two pair moves
from the larger count to $b$ by two pair moves to the other
neighbor followed by one pair move from that neighbor to $b$.

With $2L-4$ at $b$ and one at $a_m$, the path transfer toward $a_m$
gives a pile of one or two there. Indeed, the first step gives $2^m-2$.
After $j\ge1$ steps the deficits from $2^{m-j+1}$ alternate
between two and one, since an even deficit of two halves to one and an odd
deficit of one becomes two under $F$. This remains valid at the
last step. Thus the final message is zero or one as claimed.
This clears the exceptional pooling case.

Whenever the gain plus $y$ is positive, realize the
path transfer. Any positive pile at $b$ clears except size three
(as checked below). If the resulting pile would be three, postpone
one final move from $u$ or $v$ to $b$ before the path transfer.
The gain is at least one, and the transfer now leaves two at $b$
and two on that neighbor. Send one from that neighbor to the
third triangle vertex, then use the pair at $b$ on its singleton.

## Seven levels of exact obstructions

For $0\le z\le7$ realize the path transfer first. The bound gives
$y\ge4$ for $z\le7$ and $y\ge5$ for $z\le2$. Thus $y+z\ge7$
unless $z=0$ or $z=1$. Any pile of size at least four on a triangle
can be cleared, since one may discard triples down to size four,
five or six, or down to one or two. Six can be cleared by sending
one to each neighbor, leaving counts $(2,1,1)$, then walking the
pair through the two singles. When $z=1$ and $y=5$ the singleton
on $u$ or $v$ is cleared with the pile at $b$ by discarding three
at $b$ and using the adjacent pair and singleton. Thus the only
possible exception has $z=1$, the single at $c$, and $y=5$.

For this exception $x_m$ must be large. Indeed, if $r<m$ all
extreme values exceed eight. If $r=m$, the coefficient of
the $j=m$ extreme in the simplex is $(x_m-1)/B$.
The other values exceed eight, whereas the $j=m$ value is
at least $5-5/L$. Thus $y=5$ requires the coefficient of the
other extremes together to be at most $5/(3L)$.
It follows that $x_m>6L$. Along the occupied path all inputs to
$F$ are therefore at least two, by the halving lower bound
$(x_m+3)/2^i-3$ after $i$ steps. Set

$$
 W=\sum_{i=0}^m 2^{m-i}x_i.
$$

The transfer equations give $Ly\le W<L(y+3)$ by summing the
successive rounding losses, each zero or three before division
by two. They give $W\equiv Ly\pmod 3$ as well.
Thus $8L-8\le M-1\le W<8L$ and $W\equiv 8L\pmod 3$.
The only possibilities are $8L-3$ and $8L-6$.
Thus every configuration outside the displayed set clears.

## Lower bounds by balance across the attachment

All listed exceptions are descendants of $(8L-3)e_{a_m}+e_c$.
First discard three at $a_m$ if needed, then produce the exact
counts $x_i$ by sending $2^{m-i}$ source pebbles per desired
pebble at $a_i$, using only forward moves toward $b$. Thus it
suffices to rule out stacking from the initial configuration.
Start with $8L-3$ at $a_m$ and one at $c$. The message toward
$a_j$ from the farther tail is $8\cdot2^j-3$ by successive odd
halvings, including $5$ at $b$.

Let $s,e$ be the numbers of moves from $b$ to the pair $\{u,v\}$
and back respectively, and let $t,w$ count moves from $c$ to that
pair and back. If $c,u,v$ are ultimately empty then $t\ge1$,
$w=2t-1$, $e\ge1$ by last exit, and
$s+t\ge2e+2w$ by balance on the pair.
Thus $2s-e\ge3e+6t-4\ge5$.
Stacking at $b$ is impossible. For a target $a_j$, $j\ge1$,
the core flux to $b$ is at most $-5$ and successive transfers
toward the target bound the input there from the core side by
$3-8\cdot 2^j$. Indeed each cleared vertex with effective input
$h$ passes at most $2h-3$ since it must send at least one move to
its parent. This exactly cancels the farther tail contribution,
or the initial pile for $j=m$.

For a target in $\{c,u,v\}$ the tail flux equals $2s-e$ by
balance at $b$ and belongs to $5-3\mathbb N_0$. If the target
is $c$, we need $w\ge2t$, and also $w\ge1$ by last arrival.
Then $s\ge2e+2w-t\ge2e+2$. For a target in $\{u,v\}$
we have $t\ge1$, $w=2t-1$, $s+t\ge2e+2w+1$,
so again $s\ge2e+2$. Thus $2s-e\ge3e+4$, impossible
since $e=0$ forces even parity.

## The least sizes

At $M=8L-1$ the exception is impossible since $W\ge M-1$.
The failure at $8L-2$ excludes every smaller universal threshold
above the number of vertices, by monotonicity for *all* configurations.
Indeed a configuration larger than the number of vertices always
has a legal move. All smaller test sizes down to two have terminal
examples on distinct vertices. This proves the ordinary thresholds.

At $M=8L-7$, the exception would require
$$
 \sum_{i<m}(2^{m-i}-1)x_i\in\{2,5\}.
$$
The coefficients are $1,3,7,\ldots$, so an almost stacked exception
is impossible. Indeed $x_m>6L$ and no subset sums to two or five.
The same coefficient test gives the three singleton exceptional sets
stated at the start.

To exclude all smaller almost stacked test sizes, take the
following three nonstackable examples.

* At $8L-8$ and $8L-9$, begin with the exceptions at $8L-2$ and
  $8L-3$, respectively, and discard six at the source $a_m$.
* At $8L-10$, start at $8L-2$ and use the source to place one
  pebble at each of $a_{m-1}$ and $a_{m-3}$ at a cost of eight
  moves, preserving the singleton at $c$.

These examples are almost stacked, and successive discards of
three at the source keep them almost stacked and nonstackable
while their size exceeds the graph order $m+4$. This supplies every
remaining size above $m+4$ by residues modulo three. At lower
sizes use terminal configurations as before. This proves both
least test sizes.

## A fully specified example

For $m=4$ there are eight vertices. At size 121 place one pebble at
$c$, two at $a_3$ and 118 at $a_4$. The weight is $122=8L-6$,
so this cannot even be stacked. Every almost stacked configuration at this size clears. At size 122 the configuration
with one each at $c,a_2,a_3$ and 119 at $a_4$ is itself almost
stacked, with weight $125=8L-3$, and fails. The full counts from
the weight criterion are as follows.

| Size | Failures of either goal | Almost stacked failures |
|---:|---:|---:|
| 121 | 3 | 0 |
| 122 | 3 | 2 |
| 123 | 3 | 2 |
| 124 | 1 | 0 |
| 125 | 1 | 1 |
| 126 | 1 | 1 |
| 127 | 0 | 0 |

## Verification scope

Run `python3 verify_diamond.py` from this directory. The script checks
legal moves directly on the bare diamond, then compresses all tail
and attachment counts up to mass 127 for $m=4$ into states indexed by
mass, transfer and capped weight. The state multiplicities sum to
$\binom{132}{5}=309319296$. The predicted counts agree with the table. The path part checks the
transfer calculation. Correctness of that reduction for this
application, the lower bounds and the unbounded theorem rely on
the proof above.
