# Exact quaternary edit-code sizes near full distance

Let \(E_4(n,d)\) denote the largest number of length-\(n\) words on four symbols with minimum unit-cost Levenshtein distance at least \(d\). Write \(k=n-d\).

**Theorem.** For every integer \(k\ge1\), the complete range \(n>6k\) is
\[
E_4(n,n-k)=
\begin{cases}
8 & 6k<n\le7k,\\
6 & 7k<n\le\lfloor15k/2\rfloor,\\
5 & \lfloor15k/2\rfloor<n\le10k,\\
4 & n>10k.
\end{cases}
\]
In particular, at deficit two the values are \(8\) at lengths 13 and 14, \(6\) at 15, \(5\) at 16 through 20, and \(4\) thereafter. The first band is Blake Stone's [existing repetition theorem](README.md). The new ingredient here is a certified nonuniform repetition of the published six-word witness, which also covers **odd** deficits. No claim of literature priority is made for the individual table bounds.

Abraham Yeung's [live improvements list](https://abrahamyeung.com/edit-codes/#improvements) credits Blake Stone and OpenAI Codex for the exact entries \(E_4(13,11)=E_4(14,12)=8\); the [length-13](https://abrahamyeung.com/edit-codes/codes/edit4_n13_d11_size8.txt) and [length-14](https://abrahamyeung.com/edit-codes/codes/edit4_n14_d12_size8.txt) public code files record that attribution. The historical comparison in the existing proof is unchanged. Yeung's [length-15 witness](https://abrahamyeung.com/edit-codes/codes/edit4_n15_d13_size6.txt) supplies the six-word seed used here and is credited to the published table's search.

## Upper bounds by counting agreements

If \(M=4a+b\), with \(0\le b<4\), then one coordinate among \(M\) words contributes at least
\[
 C(M)=4\binom a2+ab
\]
agreeing unordered pairs. Moving one occurrence from a symbol count at least two bigger than another strictly decreases the agreement count, so this minimum is achieved when \(b\) symbol counts equal \(a+1\) and the rest equal \(a\). A pair at edit distance at least \(n-k\) agrees at no more than \(k\) coordinates, since coordinate substitutions give an edit script whose cost is its Hamming distance. Summing by pairs and by columns gives
\[
                 nC(M)\le k\binom M2 .
\]
For \(M=9,7,6,5\) the ratio \(\binom M2/C(M)\) is respectively \(6,7,15/2,10\). Above each threshold that size is impossible, as is any larger size by taking a subset. This is the integer agreement form of the Plotkin argument, not a new general bound.

## The three uniform constructions

We use the [uniform integer repetition identity in the existing proof](README.md#repeating-each-symbol): repeating every symbol \(r\) times multiplies all Levenshtein distances by \(r\). Deleting a common number \(s\) of initial coordinates from every word can decrease any pair distance by at most \(s\), since the original prefixes can be matched at a cost of at most \(s\) substitutions. Thus once \((n_0,n_0-k)\) is attained with a given size, truncation attains \((n,n-k)\) for all smaller lengths needed in that band.

* Repeat the existing eight length-seven words at distance six \(k\) times per symbol. This gives size eight at length \(7k\).
* The published six-word length-15 seed has all 15 pair distances equal to 13. For even \(k=2r\), repeat it uniformly \(r\) times per symbol to get length \(15r\) and minimum distance \(13r\).
* The following five length-10 words have all pair distances nine, agreeing with the known exact starting size in [Houghten's table](https://cosc.brocku.ca/~shoughten/quaternaryedit.html). Repeat them \(k\) times per symbol for size five at length \(10k\).
~~~text
2130000010
1222221111
3111111203
0002102322
3323333330
~~~
Four constant words supply the final lower bound.

## Six words at every odd deficit

Number coordinates of the six-word length-15 seed from zero. For odd \(k=2r+1\) with \(r\ge1\), give the coordinates
\[
 S=\{1,4,6,9,10,11,12\}
\]
weight \(r+1\) and the other coordinates weight \(r\), repeating the symbol in each word at each position by its weight. The target is length \(N(r)=15r+7\) and distance \(D(r)=13r+6=N(r)-(2r+1)\). No construction is needed for \(k=1\) since the six-word band then contains no integer length.

We prove that checking \(r=1,\ldots,8\) suffices for all \(r\). Fix a pair of seed words \(x,y\). An expanded-word alignment pairs copies at noncrossing positions; an equal matched pair saves two edits relative to deleting and inserting both copies, and a substitution saves one. Thus distance is \(2N(r)\) minus the maximum savings.

Collapse an alignment to nonnegative integer counts \(f_{ij}\) of paired copies of seed positions \(i,j\). The support must be monotone: two positive cells with \(i<i'\) cannot have \(j>j'\). Its row and column sums are bounded by the repetition weights. Conversely, for any fixed monotone support and any nonnegative integer counts with those row/column bounds, allocate copies in their natural order to form these pairs. This produces an alignment of exactly the indicated savings. Distinct input positions carrying the same symbol are still distinct positions in this argument.

For a fixed monotone support, relax counts to be real and add slack variables for all row and column constraints. After negating the column equations, the coefficient matrix is the reduced signed incidence matrix of a bipartite graph with one extra root: a matched-cell variable is a left-to-right edge, and a slack variable is an edge from its vertex to or from the root. Since the slack columns give full rank, a basis is exactly a spanning tree of this rooted graph. The associated value of each tree variable is, up to sign, the sum of the signed right-hand sides over the component away from the root after deleting that tree edge. This follows by summing its vertex equations; all internal edges cancel. Every tree variable is therefore
\[
                         A r+B,\quad A,B\in\mathbb Z,\quad |B|\le7.
\]
The constant bound holds because each shore has seven extra copies in total, and the contributions from the two shores have opposite signs. In particular every optimum for integer \(r\) has an integral basic solution: the bounded, nonempty feasible polytope has a basic optimum, and the displayed cut formula gives integrality. The maximized linear savings over all monotone supports is consequently exactly the alignment savings.

A given basis is feasible for all real \(r\ge8\), or for none, since each \(Ar+B\) has a constant sign there. For a basis feasible throughout that range, divide its counts by \(r\) and send \(r\) to infinity. The limiting counts are feasible for the same monotone support with **unit** row and column capacities. The same tree-cut argument gives integer optima for the unit-capacity relaxation as well. The savings slope is therefore at most \(30-13=17\), the maximum savings for aligning the unexpanded seed words at edit distance 13. At \(r=8\), the finite checker verifies that every pair of expanded words has distance at least \(D(8)\), so every such basis has savings at most \(17\cdot8+8\). An affine function with slope at most 17 and that value bound stays at most \(17r+8\) for \(r\ge8\). The maximum of these bounds over all supports and feasible bases gives distance at least
\[
                   2(15r+7)-(17r+8)=13r+6 .
\]
The same checker verifies the remaining positive \(r=1,\ldots,7\). This proves the odd-deficit construction and completes the theorem for every integer deficit, not merely the tested widths.

## Live-table reconciliations and replay

At the time of review [Yeung's published table](https://abrahamyeung.com/edit-codes/) displayed \(6\)–\(7\) at \((15,13)\). Seven words force at least \(15\cdot3=45\) agreeing pairs counted across coordinates but allow at most \(2\cdot21=42\). The credited witness gives equality at six. The same agreement inequality gives four exact corrections on the deficit-one line, and three improvements to displayed upper bounds:

| \((n,d)\) | Displayed range | Bound here | Agreement floor vs cap for excluded size |
|---|---:|---:|---:|
| \((11,10),(12,11),(13,12),(14,13)\) | 4–5 | 4 | \(n>10\), size 5 |
| \((15,13)\) | 6–7 | 6 | \(45>42\), size 7 |
| \((12,10)\) | 8–10 | 8–9 | \(96>90\), size 10 |
| \((14,11)\) | 11–22 | 11–21 | \(700>693\), size 22 |
| \((16,13)\) | 9–13 | 9–12 | \(240>234\), size 13 |

The final three rows are not exact results. The bounds at \((11,10),(12,11),(12,10)\) already follow from the [known quaternary Hamming bounds](https://aeb.win.tue.nl/codes/quaternary-1.html). The lower bounds for the three nonexact rows come from Yeung's table, not new constructions.

Download the [six-word seed file](https://abrahamyeung.com/edit-codes/codes/edit4_n15_d13_size6.txt). Run the [verifier](verify-high-distance-band-804.cjs) with that file as its sole argument. It checks the canonical input SHA-256, standard edit-distance DP against a separate maximum-savings alignment recurrence, all 120 pair distances in the eight finite weighted instances, the three unweighted seeds, and the exact agreement counts. See [replay output](high-distance-band-804.out).
