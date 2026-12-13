# Optional discrete corollary: free-order equality

Now allow any permutation of a finite list of positive prescribed turns of total $S<2\pi$. For $n\ge2$, the infimum of normalized inradius over **all** cyclic orders is at least $1-\sin(S/4)$. It equals that value if and only if some subset of turns sums to $S/2$.

Indeed every ordered pair score is at most $\sin(S/4)$, with equality precisely at a half-sum split. Every eligible triple is strictly below that number by [the strict chord comparison](scan.md). There are only finitely many orders and partitions. A half-sum subset can be made consecutive by freely reordering. The [geometric theorem](theorem.md) proves the claim, with the same interpretation for exact and capped turns. This is an assertion about an **infimum**, not about achieving it by one domain. At this particular value attainment would require both half-sum blocks to be singletons.

For example let the turns be $\pi(1,2,3,4)/10$. That cyclic order admits a half-sum block $2,3$. The order $\pi(1,2,4,3)/10$ does not, so its sharp inradius is strictly greater despite the identical multiset of turns.

## Exact finite encoding

Input: a binary list of at least two positive integers $w_i$, with $W=\sum_i w_i$. Take the prescribed turns to be $\pi w_i/W$; the data are rational multiples of $\pi$, not rounded radians. Ask whether the free-order infimum equals the fixed algebraic number $1-1/\sqrt2$. This decision problem is NP-complete: its yes answers are precisely the equal-sum PARTITION instances. The bits of $W$ and all rational coefficients have polynomial total size in the input. A subset certificate is checked by integer addition and comparison, without certifying a smooth curve or evaluating a sine.

For the standard reduction source see [Karp, *Reducibility Among Combinatorial Problems*, problem 20](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf#page=17). Allowing signed integers in PARTITION does not affect this use: the equation is $\sum_i\sigma_i w_i=0$ with $\sigma_i=\pm1$, so signs of the input integers are absorbed by the choices, and zeros may be dropped. Trivial remaining lists of length zero or one can be sent to the fixed yes instance $(1,1)$ or no instance $(1,2)$ as appropriate.

The same decision problem could instead use positive rational multiples of $\pi$ summing to $\pi$, testing validity by integer arithmetic before accepting. This is not a hardness claim for the fixed-order scan, for approximating the score, or a claim of algorithmic priority.
