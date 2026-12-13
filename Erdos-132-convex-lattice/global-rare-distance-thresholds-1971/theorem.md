# Two global rare-distance thresholds from the diameter graph

Let $S$ be $n\ge5$ distinct planar points. Let $a$ count the endpoints
of all diameter pairs and let $\nu$ be the largest number of
vertex-disjoint diameter pairs. A rare distance is a realized
positive length occurring on at most $n$ unordered pairs.

**Corollary.** Any one of the following size conditions, with the
indicated parity where applicable, guarantees two different rare
distances:
\[
  n\ge34a-37,\qquad
  n\ge
     \begin{cases}
       85\nu-53 & \nu\text{ odd},\\
       85\nu-37 & \nu\text{ even}.
     \end{cases}                                                \tag{1}
\]
There are no regularity, hull, support or gap assumptions. These
are sufficient conditions and do not settle the general conjecture.

**Proof.** Normalize the second-largest distinct distance to one;
it exists since at most three planar sites can be pairwise
equidistant. The diameter is rare by the planar diameter bound
(see e.g. [the open-cut proof, §3](../general-open-cut-concyclicity-1953/theorem.md)).
We may assume the unit-pair count $N$ exceeds $n$. When $a=2$
the [unique-diameter theorem](../unique-diameter-two-rare-distances-1930/theorem.md)
applies for every $n\ge5$. Assume henceforth $a\ge3$.

Write $A$ for the set of diameter endpoints, $F=S\setminus A$,
$B$ for the sites of $F$ with a unit neighbor, and
$W=n-|B|=a+|F\setminus B|$. Since $N>n$, the
[diameter-matching support budget](../diameter-matching-support-budget-1964/theorem.md)
gives $a\le W\le5\nu-1$.

**No cut.** Suppose every unit pair touches $A$. Under the first
condition in (1), $n-a\ge33a-37\ge2$ and $7a-3\le n$.
Under the matching condition, $n-a\ge80\nu-52\ge2$ and
$7a-3\le35\nu-10\le n$. Thus $|F|\ge2$ in either case.
The [no-cut third-rank bound](../no-unit-cut-third-rank-1937/theorem.md)
provides a third-largest distance with at most $7a-3$ pairs.

**Cut.** Otherwise a unit pair lies wholly in $B$. By [the top-gap calculation, §1, (3)](../second-distance-excess-top-gap-1878/theorem.md)
on $A\cup B$, we have $W\le2a-2$. Indeed deleting $F\setminus B$
preserves all diameter pairs and all unit pairs; at least one
gap pair contains a cut. The cited inequality gives
$N-(a+|B|)\le a-1$, so $a+|B|+|F\setminus B|<N$
implies $|F\setminus B|\le a-2$.

The matching budget likewise improves by one in this branch.
Apply [the jump deficit](../second-distance-occupancy-defect-1867/theorem.md)
to $A\cup B$ as in §2 of the matching proof. Its two size
requirements hold: $a\ge3$, and $|B|\ge2$ by the cut. Let $u$
be the repeated-single count there, $h=a-u$, $\beta$ the number
of single steps immediately following a simultaneous step, and
$q$ the number of simultaneous steps occupied by cuts. A cut
supplies such a step: its two inactive ends are strict hull
vertices by their respective enclosing unit disks, and the
mark argument of the jump deficit applies. Thus $q\ge1$.
Retaining the $-q$ term in the matching proof gives
\[
 \begin{split}
 N-|B|&\le a+j+p+q-t-u-\beta-\rho\\
      &\le 2h-\beta-q ,
 \end{split}
\]
since $j+p+2q\le a-u$ and $t,\rho\ge0$ in that deficit.
There is a simultaneous step, so §3 of the matching proof is
in its forest case and gives $2h-\beta\le5\nu$ by summing the
pruned path matchings. Therefore $W<N-|B|\le5\nu-1$, that is,
$W\le5\nu-2$.

By [the sharpened angular theorem, Theorem B](../sharp-chain-angular-rigidity-1957/theorem.md)
it now suffices that
\[
                        n\ge f(W),\qquad
               f(x)=x+32\lfloor x/2\rfloor-3.
\]
This function is increasing on the integers. We have
$f(2a-2)=34a-37$. Also $f(5\nu-2)$ is exactly the piecewise
threshold in (1), since $5\nu-2$ is odd for odd $\nu$
and even for even $\nu$. This proves the assertion. $\square$
