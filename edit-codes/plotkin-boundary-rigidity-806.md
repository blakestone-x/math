# Rigidity at the first quaternary Plotkin boundary

Write $E_4(n,d)$ for maximum cardinality in the unit-cost Levenshtein metric at fixed length. Suppose a size-nine code at $(n,d)=(6k,5k)$, $k>0$, exists. This note gives necessary conditions, not an unrestricted nonexistence theorem.

**Claim.** Its stabilizer among alphabet permutations and word reversal has size at most two, and is trivial for odd $k$. At $k=2$, a nonidentity reversing symmetry fixes at most five of its nine words. In particular, any remaining symmetric solution at $(12,10)$ moves at least four words.

**Heavy coordinates.** Substitution alone shows that each pair agrees in at most $k$ coordinates. Every column has at least six agreeing pairs by balancing its four fiber sizes. Summing yields equality on all sides, so every pair agrees exactly $k$ times, its straight substitution alignment is optimal, and every column has one triple and three doubletons. A row lies in exactly $2k$ triples: its agreement sum with its eight partners is $8k$, one per coordinate plus one for each triple. Any symmetry preserving the order of coordinates, even an independent permutation of symbols in each column, must preserve each unique triple as a set. Its image of any row then agrees with that row in at least $2k>k$ coordinates. It fixes every row, hence every symbol at every coordinate. Thus the projection of the ordinary alphabet/reversal stabilizer into the order-two reversal group is injective.

A remaining symmetry takes the form $g=\sigma R$, where $R$ reverses coordinates and $\sigma$ permutes the four letters. Its square fixes every symbol, so $\sigma^2=1$. If it exchanges words $x,y$, an agreement of $x,y$ at position $j$ is paired with one at $n+1-j$, since $g(x)=y, g(y)=x$; their agreement count is even. If all words are fixed, every two distinct fixed words likewise agree an even number of times. This rules out $g$ for odd $k$.

**Fold when $k=2$.** Up to relabeling, $\sigma$ is identity, one transposition, or two disjoint transpositions. Write $T(u)=\sigma R(u)$ on six-letter strings. A fixed word is $uT(u)$. Two such words agree twice exactly when their first halves agree once. Nine fixed words are impossible: the first halves would give nine distinct length-six words at edit distance five, since any shortcut in one half would save in the doubled word. The known exact value is [$E_4(6,5)=8$](https://cosc.brocku.ca/~shoughten/quaternaryedit.html).

For exactly seven fixed words, form a simple graph on all 4096 strings $u$. Join $u,v$ when they agree in exactly one position and $uT(u),vT(v)$ have edit distance ten. Enumerate increasing 7-cliques, pruning prefix choices if more than three words use one letter in any column or there are too few remaining neighbors. The smallest $u$ in a clique may be restricted to the lexicographically least string in its orbit under symbol permutations commuting with $\sigma$: choose the least alias of the entire clique (some cliques may have several representatives). This loses no solution.

The two remaining words have form $xT(y),yT(x)$, $x<y$, where $x,y$ agree in exactly one half-position. At each of the six positions append letters of $x,y$ that make all nine column frequencies $(3,2,2,2)$ in some order. Each fixed first half $u$ must have agreement counts with $x,y$ summing to two. Finally check edit distance ten between the exchanged words and between $xT(y)$ and every fixed word. The isometry gives the same distances for $yT(x)$.

| Type of $\sigma$ | Seven fixed cliques tested | Hamming-valid extensions tested | Edit-valid |
|---|---:|---:|---:|
| Identity | 430 | 1,536 | 0 |
| One transposition | 22 | 144 | 0 |
| Two transpositions | 0 | 0 | 0 |

Build with `g++ -O3 -std=c++17 folded.cpp -o folded`, then run `./folded 0`, `./folded 1`, and `./folded 2`. The trailing search-depth counts are traversal statistics, not isomorphism-class counts. The code uses the Myers bit-vector recurrence for graph construction and scalar dynamic programming on surviving extensions. The remaining asymmetric case, and reversing symmetries with one, three, or five fixed words, are open in this argument.

[Native checker](folded.cpp) · [Exact replay](plotkin-boundary-rigidity-806.out).
