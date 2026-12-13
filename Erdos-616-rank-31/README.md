# Erdős #616 at rank 31

12 December 2026 · Blake Stone math project · Computer-assisted partial result for review

[Exchange lemma](argument.md) · [Verifier](check.cpp) · [Certificate](proof.events.gz) · [Replay output](verification.txt) · [The uniform $(4,4)$ case](projections.md)

**[201-vertex barrier](vertex-201/README.md).** A projected-star computation now proves that six points suffice on every admissible family whose union has at most 200 vertices. Two synchronized implementations eliminate all 2,784 companion classes; an independent audit reproduces the result and damage tests. The unrestricted value remains six or seven.

**Stronger results from the additional tests.** [At least 199 vertices are necessary](exteriors.md), or 200 if a $(4,4)$ quartet occurs. [Type $(3,4)$ must occur](forced-34.md) in every nonempty component of the minimum-intersection graph defined there. Ruling out this single type would suffice. The [projection census](catalog.md) narrows the next search to 2,784 one-sided classes. [Extra verifier](pivots.cpp) · [Full replay](final-results.txt)

**First reduction.** Let $\mathcal F$ consist of 31-element sets. Suppose every nonempty subfamily of at most seven members spanning at most 90 vertices has a common vertex. If $\mathcal F$ needs at least seven vertices to meet all its members, then its union has at least **191 vertices**. For each pair of minimum intersection, only two of the twelve initial companion types remain possible, $(3,4)$ and $(4,4)$ up to order.

Together the reductions show that six vertices suffice on at most 198 vertices. For [Erdős problem 616](https://erdosproblems.ai/problems/616) the general question remains $6\le t(31)\le7$. The [earlier bounds](../Erdos-616/README.md) follow the approach of [Erdős, Hajnal and Tuza](https://doi.org/10.1016/0097-3165(91)90074-Q). No example requiring seven points is known here.

## The reduction

Assume the hypotheses of the theorem. Every six-set can be avoided by an edge. The [minimum-pair proof](../Erdos-616-rank-26/geometry.md) at $x=6,\delta=0$ gives a minimum pair $A,B$ meeting in seven points. For each $v\in A\cap B$, choose a companion $C_v$ meeting $A\cap B$ just at $v$. Every such choice meets each of $A,B$ in seven points. Its exterior $C_v\setminus(A\cup B)$ has size 18. The seven exteriors are pairwise disjoint, giving $55+7\cdot18=181$ vertices.

For distinct companions $C,D$ write

$$
i=|A\cap C\cap D|,\qquad j=|B\cap C\cap D|.
$$

The quartet has empty intersection and union of size 91. All its cell sizes are fixed by $i,j$ as in the [cell table](../Erdos-616-rank-26/geometry.md). Up to exchanging $A,B$ the possibilities satisfy $1\le i\le j\le6$, $i+j\ge7$.

The verifier eliminates ten of the twelve types, using the [exchange lemma](argument.md) for $(6,6)$. It also establishes the following overlap bounds. Keep the orientation of $A,B$, allowing $(4,3)$ too. For $w\in(A\cap C)\setminus B$ take any companion $F_w$ of $A,C$ at $w$. Put $T=A\cup B\cup C$. Then

$$
|(D\cap F_w)\setminus T|\le3,\qquad
|(D\cap F_w)\setminus T|\le2\quad\text{if }j=4\text{ and }w\notin D.
$$

Indeed, with bits $1,2,4,8$ for $A,B,C,D$, the test requires exactly one point of $F_w$ in $A\cap C$ and none in cell 7. Its count in cell 13 says whether $w\in D$, and cell 8 counts the exterior overlap. The last three tests in [check.cpp](check.cpp) inspect every remaining such trace.

## Why 191 vertices are necessary

Fix the same seven companions of $A,B$ throughout. Choose any one as $C$, leaving six choices of $D$. The three edges $A,B,C$ meet pairwise in seven points and have one common point, so $|T|=73$. The six $D$ have disjoint 18-point exteriors outside $T$, since their exteriors outside $A\cup B$ already avoid that of $C$. The six $F_w$ also have disjoint 18-point exteriors outside $T$, using $B$ as the seventh companion of $A,C$.

Let $R$ and $S$ denote the unions of these two groups of exteriors. Each has size 108. If the whole family spans $N$ vertices, then

$$
|R\setminus S|\le N-73-108=N-181.
$$

For each $D$, the contribution to this difference is $18-\sum_w |(D\cap F_w)\setminus T|$. When $j=4$ it is at least $6-i$, since exactly $i$ of the six choices of $w$ lie in $D$.

Let $a,b,c$ count the six companions $D$ of oriented types $(3,4),(4,3),(4,4)$ respectively. The preceding bound and its counterpart with $A,B$ interchanged give

$$
3a+2c\le N-181,\qquad 3b+2c\le N-181.
$$

If $N\le190$, adding gives $18+c\le18$, hence $c=0$ and $a=b=3$. This holds for every choice of $C$ from the fixed seven. Join two of them when their intersection inside $A$ has size three. The resulting undirected graph has seven vertices all of degree three, contradicting the even degree sum. This proves the vertex bound.

## What the checker proves

The [rank 26 verifier](../Erdos-616-rank-26/README.md) explains the underlying avoidance method. Here the proof starts with 5,057 labeled quartets with empty intersection. Their repetition count is at most $4\cdot31-91=33$. If three of the edges have common size $t$, their three pair sizes sum to at least $3t$ plus the sizes of the other three triple cells. The fourth edge contributes at least $3\cdot7$ repetitions minus those same three cells. Thus $2t+21\le33$ and $1\le t\le6$.

For any triple of common size $t\le6$, the [small-triple inequality](../Erdos-616-rank-26/geometry.md) bounds the sum of any two pair sizes by $13+t$. Summing these inequalities and rounding down bounds all three together by $22+t$. Such a triple must occur in a surviving empty quartet, by avoiding its common points. The checker uses these facts to generate and update its lists.

- Each certificate event starts with fourteen cell counts for masks 1 through 14. A Q event gives six point masks to avoid. An E event first specifies the trace of a fifth edge by fourteen further counts, then six point masks with bit 16 marking membership in that edge. In both cases the avoided set contains an entire original triple cell, so an answering edge has zero intersection with at least one original triple. The verifier enumerates all relevant traces. For E it also checks all feasible overlaps with the fifth edge inside each cell and outside the quartet. An exclusion is recorded only after every answer fails a necessary test. Relabelings are included.
- The recursive steps choose an avoidance request, try each possible answering edge and split the old cells by its membership bit. Every feasible allocation of a retained six-set across the split must still have an answer. The checker enumerates possible splits of answering traces, including the overlap outside the old union, and tests new intersections against prior exclusions. It can discard whole expensive requests or leave branches unresolved. Only a fully refuted request proves impossibility. The recursion reaches at most eight labels and imposes no additional local hypothesis on eight edges.
- For $(6,6)$ exactly one trace survives the prescribed next exchange and it is full. The [four paths in the exchange proof](argument.md) then give four edges with empty intersection spanning at most 90 vertices. This mathematical step explains the explicit removal of $(6,6)$ in the verifier.

The stream consists of three blocks, each terminated by an exclamation mark. The event counts in the table are per block. The replay prints cumulative counts.

| Block | E events | Q events | Total | Further steps before continuing |
|---:|---:|---:|---:|---|
| 1 | 6,675 | 3 | 6,678 | Exclude $(4,6),(3,6)$ recursively |
| 2 | 9,401 | 0 | 9,401 | Apply the exchange lemma |
| 3 | 14,504 | 5 | 14,509 | Exclude $(5,5),(2,5),(3,5),(4,5)$ recursively and check exterior overlaps |

## Reproduction and scope

Run in this folder using C++17, gzip and Python 3.10 or later with assertions enabled.

```sh
c++ -O3 -std=c++17 check.cpp -o check
gzip -dc proof.events.gz > proof.events
sha256sum proof.events
./check < proof.events > observed.txt
cmp observed.txt verification.txt
python3 -B check_exchanges.py
python3 -B check_projections.py | diff -u projections.txt -
```

The uncompressed SHA-256 digest is `d67a2eaeceae609ada9c2200aa5291331d36594d7bcf32c4e7d1ea7070b219e3`. The event replay tests 395,660,318 overlap assignments. The two Python checks cover finite instances of the exchange identities and the projection enumeration respectively. They are independent of the certificate replay.

The [projection analysis](projections.md) assumes that **all** companion quartets have type $(4,4)$. Its extra conclusions do not transfer automatically to mixed types. A next step is to eliminate $(3,4)$ or construct compatible choices around several minimum pairs. The survival of a trace gives no existence result. The argument awaits independent review and has no formal proof-assistant verification.
