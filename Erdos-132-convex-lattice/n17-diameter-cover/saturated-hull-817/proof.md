# In the saturated multi-component cases the strict hull has exactly fourteen vertices

Consider a putative 17-point counterexample to Erdős #132 with one nontrivial diameter tree. The saturated isolated-second-distance cases \((m,c)=(9,2)\) and \((7,3)\) of [batch 803](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md) have **exactly fourteen strict hull vertices**. Here \(m\) is the number of diameter pairs and \(c\) the number of nonempty components in the graph of second-distance pairs whose endpoints are both diameter-isolated. This excludes a fifteenth strict hull vertex in both families, not the fourteen-vertex realizations.

Write \(k=7-c\). By 803 the two active banks have sizes \(k,k\), all \(c\) isolated-chord components are single edges, and their \(2c\) endpoints are extreme. Keeping the \(2k+2c=14\) sites gives this cyclic order:
\[
 A_1,\ldots,A_k,\quad X_1,\ldots,X_c,\quad
 B_1,\ldots,B_k,\quad Y_1,\ldots,Y_c .
\]
Here \(X_iY_i\) is an isolated chord at the second distance \(d\). These edges are diameters of each of their two caps: their isolated endpoints have no global diameter partners, and every diameter edge crosses the chord. There are at most seven lengths through \(d\). Thus if a cap of such a chord has nine vertices, both of its near-full diagonals must also have length \(d\): otherwise Altman's longest-side descent from a strictly shorter span-seven diagonal gives seven distinct lengths below \(d\), hence at least eight through \(d\). This uses 803's elementary rank argument and is valid regardless of whether any other point lies inside a hull side.

The bound \(h\le15\) leaves only one other possibility: insert a fifteenth strict vertex \(Z\) into one of the fourteen open gaps of this cyclic list. This vertex is diameter-isolated since the two banks already include every endpoint of the only nontrivial diameter component. The listed chords become step \(7\) in a 15-cycle; each has a longer nine-vertex cap. The attached index checker forces the two near-full \(d\)-pairs per longer cap and finds a join between different old isolated components in every insertion. For \(c=2\), 12 gaps give a direct join and two give joins through \(Z\); for \(c=3\), all 14 give direct joins.

Here is the same argument without enumeration. Each eight-vertex core cap has the opposite representatives' endpoints in consecutive order at one or both ends, and has a near-full diagonal joining endpoints of different representative chords. For \(c=2\), a new longer cap at the first representative has such a near-full diagonal unchanged unless \(Z\) is strictly between \(X_1,X_2\) or between \(Y_1,Y_2\). In either exceptional gap the near-full rules at the two representative chords force \(Z\) to be joined by \(d\)-edges to both endpoints in the opposite gap, merging the two components. For \(c=3\), use the middle representative \(X_2Y_2\): in each of its two core caps **both** near-full diagonals join endpoints of different components. A single insertion can interrupt at most one, so an unchanged one is forced to be \(d\), another contradiction.

Therefore all other three points are nonextreme. The argument does not assume that those three lie strictly in the interior of the entire hull: a nonextreme site may lie on a hull side.

[Exact cyclic-gap checker](verify.py) · [Replay](replay.txt).
