# Replacing a bounded block with a junction tree

Let a bounded nontrivial component have $t\ge2$ bridge stubs. Remove the component and leave the exterior sides whole. Let $m_1,\ldots,m_t$ be the limiting nonnegative exterior masses with sum one. A junction of degree $k$ costs $A(k)=(k-2)(k-3)/(6k)$. A newly introduced bridge with mass $x$ to one side costs $2x(1-x)$. The pre-existing boundary bridges are charged separately on both sides of the comparison.

Suppose the component budget is at least
$$
(t-3)/6-13t/1000
$$
for $t\ge5$ and at least $1/6$ otherwise. Then a strict improvement by a junction tree is always possible. For $t=2,3,4$, the single vertex costs $0,0,1/12$ respectively. For $5\le t\le21$, the single vertex leaves a surplus of at least
$$
1/3-1/t-13t/1000,
$$
positive by concavity and checking both endpoints.

For $t\ge22$ write $t=3b+r$ with $r\in\{0,1,2\}$. Use a center of degree $k=b+r$, with $r$ stubs directly attached and each of the $b$ other neighbors a degree-four vertex receiving three stubs. Assign all stubs uniformly at random. The mean mass below each triple edge is $3/t$. Concavity of $2x(1-x)$ bounds the expected cost by
$$
A(k)+b\left(1/12+6(t-3)/t^2\right).
$$
Some assignment has at most this cost. Even using the weaker budget $(t-3)/6-14t/1000$, the difference is
$$
b/4+1/3-1/k-6b(t-3)/t^2-14t/1000.
$$
For $t=22,23$ this exceeds $1/1000$ by substitution. For $b\ge8$, the function $(t-3)/t^2$ decreases on $t\ge3b$, and $3b\le t\le3b+2$, $k\ge b$. Hence the last display is bounded below by
$$
b/4-5/3+1/b-14(3b+2)/1000.
$$
This increases on $b\ge8$ and at $b=8$ exceeds $9/100$. Thus the replacement gap survives any $o(1)$ errors with $t$ fixed. In particular the comparison is independent of the distribution of external masses. The degree counts are bounded for fixed $t$, so the new vertices have vanishing total mass in the original limit. The same argument works with $13/1000$ replaced everywhere by $27/2000$, since $1/3-1/21-21(27/2000)>0$.
