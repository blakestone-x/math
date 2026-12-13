# Two rare distances for sets with few diameter endpoints

Let $S$ consist of $n\ge5$ distinct planar points. Let $A$ be
the set of endpoints of **all** diameter pairs and put $a=|A|$.
There is a second-largest distinct distance (at most three
planar points can be pairwise equidistant); normalize it to one.
Of the sites in $F=S\setminus A$, let $B$ consist of those with
a unit neighbor in $S$, and write $b=|B|$, $i=|F\setminus B|$.

**Corollary.** Two different positive distances each occur on at
most $n$ unordered pairs if **either** of the following holds:
\[
                n\ge57(a+i)+301,\qquad n\ge114a+187 .
\]
Thus a counterexample must have $a>(n-187)/114$. There is no
support, hull, symmetry, regularity or other configuration
hypothesis. These sufficient inequalities do not decide the
general conjecture.

**Proof.** Both thresholds imply $|F|=n-a\ge2$ and $7a-3\le n$.
The diameter occurs at most $n$ times by the planar diameter
bound (e.g. [the open-cut proof, §3](../general-open-cut-concyclicity-1953/theorem.md)).
Thus we need only consider $N>n$, where $N$ counts all unit
pairs. For $a=2$ use the [unique-diameter theorem](../unique-diameter-two-rare-distances-1930/theorem.md);
its size condition is $n\ge5$. Henceforth $a\ge3$.

If there is **no** unit pair entirely in $F$, the
[no-unit-cut bound](../no-unit-cut-third-rank-1937/theorem.md)
applies: $|F|\ge2$, $a\ge3$, and $N>n$. The third-largest
length exists and occurs at most $7a-3\le n$ times, as required.

Otherwise call such a unit pair a cut. The
[open-cut theorem](../general-open-cut-concyclicity-1953/theorem.md)
applies immediately under the first threshold with $W=n-b=a+i$.
For the second threshold, apply [the top-gap count, §1, displays (1)–(3)](../second-distance-excess-top-gap-1878/theorem.md)
to $H=A\cup B$. Deleting the $i$ remaining sites leaves every
diameter pair and every unit pair, so both top ranks, the entire
diameter graph and $N$ are unchanged. In that count let $q$
be the number of pairs of active gaps occupied by cuts, $r$ the
number of cut endpoints and $L$ the nonnegative repeated-leaf
defect. There is a cut, hence $q\ge1$. With $b$ nonactive sites
in $H$, the three contributions give
\[
   a+b+i < N
   \le(a-L-2q)+(r+3q)+(b-r+a-2q)
   =2a+b-L-q\le2a+b-1 .
\]
Consequently $i\le a-2$ by integrality, with no assumption that
all original sites meet a top-two pair. Therefore
\[
                57(a+i)+301\le57(2a-2)+301=114a+187 .
\]
Now the first threshold applies also in this case. $\square$
