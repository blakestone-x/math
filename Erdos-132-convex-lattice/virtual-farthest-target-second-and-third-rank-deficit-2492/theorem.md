# Two ranks below the diameter: a deficit for all virtual farthest targets

Let $\mathcal P$ be a finite planar set, with $K\ge9$ actual positive
distance ranks $\lambda_1<\cdots<\lambda_K$. Assume a nonstar
nontrivial diameter component and that $\lambda_1$ occurs on more
than $|\mathcal P|$ unordered pairs. Write $F$ for all sites
farthest from some source in the closed convex hull, including
ties and sources not themselves sites. A reciprocal pair consists
of two sites each farthest from the other.

**Theorem.** For every reciprocal pair of rank $j=K-1$ or $K-2$,
each open arc in the cyclic list $F$ between its ends has at most
$j-2$ sites. Hence:
* If there is a reciprocal pair of second-largest length, then
  $|F|\le 2K-4$.
* If there is **any** reciprocal pair below that length, then
  $|F|\le 2K-6$.

These are target counts, not hull bounds or unconditional rarity
assertions. The second statement concerns the two ranks nearest
the diameter **and** the possibility of even shorter reciprocal
pairs, which need only a simpler bound. The argument extends
[2486][f] using the seven-step lemma from [2454][s].

## 1. Local rank hypotheses

Fix any reciprocal pair $U,V$ of rank $j<K$. Put $L=UV$ and
write $P_1,\ldots,P_a$ for one of its open arcs from $U$ to $V$.
The proof of [2486 §§1–2][f] does not require $K\le9$:
it uses only that the disks at $U,V$ of radius $L$ contain
the whole hull, the nonstar giving two actives on each side and
consecutive diameter mates on the chosen arc of some opposite $Q$,
and $\lambda_2/\lambda_1\le2\cos(\pi/12)$ from minimum richness.
Specifically, ranks on open-arc intervals increase strictly
under inclusion and are below $j$. Endpoint distances are increasing
below $L$, with any contacts at $L$ terminal, and the distances of
the two actives to each endpoint are different. With at most one
contact the endpoint extends the strict inclusion rule. The turns
of the closed arc sum to less than $\pi$. This uses actual
opposite boundary sources, not any reciprocity assumption on other
targets. Thus $a\le j$, with $a=j$ excluded when $j\ge6$ by
the saturated-chain argument of 2486 §2. In particular for
$j\le K-3$ we already have $a\le K-4$.

It suffices to exclude $a=j-1$ at the two stated ranks. For
$K=9$ use 2486 directly. Henceforth $K\ge10$, $a\ge7$.

## 2. The two ways to complete the chain

When one endpoint, say $U$, has at most one contact at $L$,
the chain $U,P_1,\ldots,P_a$ has $a\ge7$ steps with strict rank
inclusion and top rank at most $j=a+1$. All its span-$i$ ranks
are thus at most $i+1$, and the turn sum is below $\pi$.
By [2454 §2][s] it is regular, with every span of at least two
having rank equal to span plus one. If $V$ has at least two
contacts then its circle of radius $L$ through $U,P_1,P_2$
contains the whole chain, contradicting the active distances.
Hence the same construction applies in reverse and extends
the regular chain to both endpoints. We handle this below.

If both endpoints have at least two contacts and $a=7$,
use [2486 §4][f], the $j=8$ chart, **not** the $K\le9$
statement. The chart uses only the distances of
$U,P_1,\ldots,P_7,V$, all at most $L$, their two radius lists,
the minimum ratio bound and the endpoint and open-arc comparisons
above, including at least two actives. In particular the word
count at rank 8 and the initial bounds
$1/625\le(\lambda_1/L)^2\le1/9$ are unchanged; no labels greater
than $\lambda_8$ were used.

For $a\ge8$ and two or more contacts at each end apply
[2454 §4][s] with its chain length parameter $a$ and $L$ here as
the unit. To specify why it applies, the open chain now has at
least seven steps and full rank at most $a$; its strict inclusion,
turn bound and minimum ratio give regularity by 2454 §2. Its
radius and step are $R,2\alpha$, and steps $2\le i\le a-1$ have
length $2R\sin(i\alpha)=\lambda_{i+1}$. Neither endpoint has three
contacts by the two different active distances. With exactly two,
the sites $U,V$ are on the perpendicular bisectors of the terminal
and initial sides respectively, opposite the short-arc midpoints
at a common radius $\rho>R$ since
$L=2\rho\sin((a-2)\alpha)>2R\sin((a-2)\alpha)$.
For $3\le i\le a-2$ the ranks of $UP_i$ are $i+1$ or $i+2$:
compare with $P_1P_i$ below and the increasing prefix ending
below rank $j=a+1$ above. Thus 2454 (1) holds with nondecreasing
offsets zero or one. Unequal radii give at most two occurrences
of either offset by that sinusoid equation. This forces $a=8$
and offsets $0,0,1,1$, whose two sine equations in 2454 §4 give
$15\alpha>\pi$ and $17\alpha<\pi$ simultaneously. These comparisons
do not require any assumption on the number of ranks above $L$.

## 3. A uniform radial mismatch

It remains to treat the regular chain with both endpoints.
Its consecutive angular step is $2\gamma$, where
$\gamma=\pi/(2a+1)$ by $UP_a=UV=L$. In units of the chain's
radius write
$$
   A_i=4\sin^2(i\gamma),\quad 2\le i\le a,
$$
so $A_i$ is the normalized squared length of rank $i+1$.
The two consecutive diameter mates of $Q$ have indices $b,b+1$
with $1\le b<a$. As in [2486 §3][f], in the radial direction
of their short-arc midpoint the regular vertex at index
$b+a+1$ has coordinate $-1$. Its distances to the mates
are $L$ in physical units. Since $Q$ lies on the inward side
and sees them at the diameter, its coordinate is $-c$ with $c>1$.
One flank realizes every step from $\min(b,a-b)$ through $a-1$,
in particular $a-3,a-2,a-1$. Squared lengths on those three
steps change to
$$
                      Y_i=(c-1)^2+cA_i .
$$
They increase both relative to their old lengths and successively,
and remain strictly below the diameter. The rank shifts thus form
a positive nondecreasing triple whose last entry is at most
$K-j\le2$. On this range the old successive increments
$\Delta_i=A_{i+1}-A_i=4\sin\gamma\sin((2i+1)\gamma)$ are strictly
decreasing. The first two shifts cannot be equal: equal shifts
one or two would produce decreasing increases rather than the
strictly increasing $Y_i-A_i$. Only $1,2,2$ remains.

That case requires $Y_{a-3}=A_{a-2}$ and $Y_{a-2}=A_a$.
Subtracting gives, with $z=\cos\gamma$,
$$
 c=\frac{\sin2\gamma+\sin4\gamma}{\sin6\gamma}
   =\frac{z}{\cos3\gamma}=\frac1{4z^2-3}.
$$
But
$$
 \Delta_{a-3}-(c-1)^2-(c-1)A_{a-3}
 =\frac{8(1-z^2)(2z^2-1)(2\cos3\gamma-1)}{(4z^2-3)^2}>0 .
$$
Indeed substitute $\Delta_{a-3}=4\sin\gamma\sin6\gamma$,
$A_{a-3}=2+2\cos7\gamma$ and the displayed value of $c$,
then expand using angle addition. Every factor is strictly
positive since $0<\gamma\le\pi/15$ gives $3\gamma<\pi/3$.
This contradicts the first required equality and proves the theorem.
$\square$

Run **python3 -B verify.py** and compare with [replay.txt](replay.txt)
for an exact polynomial expansion and the offset bookkeeping.

[f]: https://github.com/blakestone-x/math/blob/66dc35da522c6859bd6af1b739dd938d5007f858/Erdos-132-convex-lattice/virtual-farthest-target-rank-seven-eight-arcs-2486/theorem.md
[s]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/rich-minimum-nonstar-cut-arc-rank-bound-2454/theorem.md
