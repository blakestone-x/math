# Three exchanges exclude persistent full overlaps

*12 December 2026 · Blake Stone math project · Proposed argument for review*

This obstruction for [Erdős problem 616](https://www.erdosproblems.com/616) is independent of a search. At rank 31 a finite trace calculation can supply its hypothesis.

## Triangles and exchanges

Take an integer $x\ge4$, $r=5x+1$ and $m=x+1$. Suppose an $r$-uniform family has transversal number at least $m$ and every nonempty subfamily of at most seven edges spanning at most $3r-3$ vertices has nonempty intersection. Use the [minimum-pair argument](../Erdos-616-rank-26/geometry.md). In particular all pairs meet in at least $m$ vertices. If a triple has common size $t\le x$, each pair has intersection at most $x+t$. Indeed the stronger bound there says any two pair excesses above $m$ sum to at most $t-1$.

A triangle here consists of three edges meeting pairwise in $m$ points with one common point $o$. Its core $K$ consists of the points lying on at least two of the edges. It has $3x+1$ points. Label the edges by their omitted blocks $X,Y,Z$ on $K$. These disjoint blocks have size $x$ and
$$
K=\{o\}\sqcup X\sqcup Y\sqcup Z.
$$
Each edge contains $2x+1$ core points and $3x$ further points. The three further parts are disjoint.

To exchange $z\in Z$ with the center, keep the edges omitting $X,Y$ and choose a new edge meeting their intersection $\{o\}\cup Z$ just at $z$. Such an edge exists by avoidance of the other $x$ points and triple intersection. Its pair intersections with the retained edges have size $m$ by the small-triple bound. This makes a new triangle.

Call this exchange **full** if the new edge contains all of $X\cup Y$. Its core trace is then $K\setminus((Z\setminus\{z\})\cup\{o\})$ and it leaves $K$ unchanged. Indeed the two retained pair intersections with the new edge are exactly $\{z\}\cup X$ and $\{z\}\cup Y$. Equivalently the old and new triangles form the companion quartet of type $(x,x)$ from the minimum-pair argument. The same descriptions apply to the other two blocks.

## Local obstruction

**Lemma.** Suppose a full exchange has occurred. It is impossible that, after every full exchange, a full exchange is available at every prescribed point of either of the other two blocks. The obstruction uses at most three further exchanges on each path.

Label the block just changed $Y$. In the current triangle fix distinct $p,u,v,w\in X$, together with $y\in Y$ and $z\in Z$. Start each row below from this same triangle. At each step exchange the listed point with the current center. The first point lies outside $Y$ and consecutive steps use different blocks, so the stipulated choices suffice.

| Points exchanged in order | Last block changed | Omitted set of the last new edge |
|---|---|---|
| $u,y,v$ | $X$ | $U=(X\setminus\{u,v\})\cup\{o,y\}$ |
| $z,w$ | $X$ | $V=(X\setminus\{w\})\cup\{z\}$ |
| $p,y$ | $Y$ | $W=(Y\setminus\{y\})\cup\{p\}$ |
| $p,z$ | $Z$ | $H=(Z\setminus\{z\})\cup\{p\}$ |

These four omitted sets cover $K$ and all contain $p$. Write $E_U,E_V,E_W,E_H$ for the resulting edges. There is no common core point. To rule out a common point elsewhere, use the original edge $E_Z$ omitting $Z$. This same edge stayed fixed on both the $U$ and the $W$ paths, and each final triangle has core $K$. Thus $E_Z\cap E_U$ is contained in $K$. The triple $E_Z,E_U,E_W$ has exactly two common points since $Z$ is disjoint from $U\cup W$ and $U\cap W=\{p\}$. The small-triple bound gives
$$
|E_U\cap E_W|\le x+2=|K\setminus(U\cup W)|.
$$
Consequently $E_U,E_W$ have no common point outside $K$ either. The four edges have empty intersection and span at most
$$
(|K|-1)+4\cdot 3x=15x=3r-3
$$
vertices. This contradicts the hypothesis.

## A test on one labeled quartet

In the notation of the minimum-pair argument, let $A,B,C,D$ be a quartet of type $(x,x)$ with bits $1,2,4,8$. Pass from triangle $A,B,D$ to $A,B,C$ by a full exchange. To replace $B$ next, prescribe a point $q$ in cell $13=A\cap C\cap D$. An edge $F$ avoiding the other $x$ points of $A\cap C$ must satisfy
$$
|A\cap C\cap F|=1,\qquad |A\cap B\cap C\cap F|=0.
$$
Let $f_s$ count its points in original cell $s$. The next exchange is full precisely when $f_{14}=x$ and $f_3+f_{11}=x$. Relabeling $A,B$ tests the other permitted block. Thus if every possible trace satisfying the displayed conditions is full, the lemma excludes type $(x,x)$ entirely.

For $x=6$ the sole full trace in cells $1$ through $14$ is
$$
(0,0,5,0,0,0,0,0,0,0,1,0,1,6).
$$
To check the tuple, the fully specified cells contribute seven points each to $A\cap F$ and $C\cap F$, twelve to $B\cap F$ and eight to $D\cap F$. The first two counts are exact by the singleton condition. The triple $A,B,F$ has common size six, so $|B\cap F|\le12$. The triple $A,D,F$ has common size two (cells 11 and 13), so $|D\cap F|\le8$. This leaves no other points of $F$ in the quartet union.

The trace test needs to reject only possibilities with $f_7=0$, $f_{13}=1$ and either $f_{14}<6$ or $f_3+f_{11}<6$. It can therefore succeed while many other traces still survive. No consistency assumption across different avoidance requests is needed.

**Alternative sufficient condition.** If no companion quartet has either parameter $x-1$ or has one parameter $x$ and the other smaller, then no full quartet exists. In fact $|C\cap D|=2x$, so $|C\cap D\cap F|\ge x$ by the small-triple bound. Only one of these vertices is in cell 13, so at least $x-1$ are in cell 14. The new companion quartet with anchors $A,C$ and companions $B,F$ has parameters $f_{14}$ and $f_3+f_{11}$. The stated exclusions force both equal to $x$. At rank 31 this indirect argument uses the types $(i,5)$ and $(i,6)$ with $i<6$, after ordering each pair, and the direct trace test can avoid some of those dependencies.

For $x=3$ the first block cannot supply four distinct points, as expected for the known core construction. For larger $x$ this argument alone leaves open the possibility that some point permits only nonfull exchanges.
