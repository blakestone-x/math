# Three explicit arbitrary-order classes for the zero-excess matching bound

Use the settings and notation of the [cotree reservation packet](../cotree-reservation/README.md). In particular \(K\) is simple, connected, bridgeless and cubic with girth at least six, its decorated graph has even represented rank \(r=1+O/2+R\), and a maximum matching exposes only \(t\) ordinary vertices in the independent set \(S\). Put \(J=K-S\). These are constructive matching statements, not the unrestricted signature conjecture.

Say that \(K\) is cyclically \(k\)-edge-connected if no cut of size less than \(k\) separates two shores that both contain a cycle (a shore need not be connected).

**Theorem.** The decorated graph has an acyclic matching of at least \(r/2-1\) edges if any of the following holds:

1. \(K\) is cyclically four-edge-connected and \(t\le5\);
2. \(K\) is cyclically five-edge-connected and \(J\) has at most eight connected components, regardless of \(t\); or
3. \(K\) is cyclically six-edge-connected, with no further bound on \(t\) or on the number of components of \(J\).

Thus in particular cyclically five-edge-connected seeds with connected \(J\) are covered at all even represented ranks and all zero-excess exposure counts. No deep-dimer hypotheses are required for these classes.

**Proof.** For a maximizing cotree partition of \(J\), let \(k_0,p\) count its parts and odd-rank parts, \(X\) be its erased ordinary edges, and \(F=k_0+p-|X|\). The score identity from the reservation packet is \(2F=3t+\sum_i B_i\), with \(B_i=2+2p_i-b_i-2\ell_i\). Here \(b_i\) is the ordinary \(K\)-cut, \(\ell_i\) the number of erased edges internal to part \(i\), and \(p_i\in\{0,1\}\). The ordinary cotree bound suffices if \(F\le t+1\), and \(F\equiv t+1\pmod2\). We may therefore assume \(F>t+1\), so no part consists of all of \(K\). Each proper nonempty \(K\)-cut has size at least two.

For a nonempty forest shore of \(u\) vertices in a cubic graph and \(c\) components its cut equals \(u+2c\). Thus a nonempty acyclic shore of cut at most three is a singleton, and one of cut at most four has at most two vertices.

For the first class, each even part has \(B_i\le0\) and an odd part can be positive only if it has \(b_i\le3\). An odd-rank part contains a cycle, so by cyclic four-edge-connectivity its complement in \(K\) is a singleton when \(b_i\le3\); then \(b_i=3\) and \(B_i\le1\). If \(t\ge2\), that complement contains \(S\), so this is impossible. Hence \(F\le\lfloor3t/2\rfloor\); with parity, at \(t=2,3,4,5\) this is at most \(t+1\). If \(t=0\) or \(1\), at most one part can have a singleton complement (the host has more than two vertices); thus \(2F\le3t+1\), again giving \(F\le t+1\).

For the second class the first part handles \(t\le5\). For \(t\ge6\), any odd-rank part has a cyclic shore with at least six vertices outside it (it omits \(S\)). If \(b_i\le4\), cyclic five-edge-connectivity forces that outside shore to be a forest, impossible by the preceding bound. Thus each odd part has \(B_i\le-1\), while even parts have \(B_i\le0\), and \(2F\le3t-p\). Since cutting \(|X|\) edges can add at most \(|X|\) components to \(J\), we have \(F\le\operatorname{comp}(J)+p\). Combining gives
\[
3F\le3t+\operatorname{comp}(J)\le3t+8.
\]
Thus \(F<t+3\), and parity gives \(F\le t+1\) as required.

For the third class the first class handles \(t\le3\), so assume \(t\ge4\). If any cyclic shore contained in \(J\) has \(K\)-cut at most five, cyclic six-edge-connectivity makes its complement a forest of at most three vertices. That complement contains all of \(S\), a contradiction. Hence every odd cotree part has \(b_i\ge6\) and \(B_i\le-2\); the other parts have \(B_i\le0\).

Now work one component \(J_j\) at a time, writing \(d_j\) for its \(K\)-cut and \(F_j,p_j\) for its score and odd-part count. The same identity within this component gives \(2F_j\le d_j-2p_j\), while connectedness gives \(F_j\le p_j+1\). If \(J_j\) is cyclic, \(d_j\ge6\) by the argument above. Consequently
\[
 F_j\le (d_j+2)/4\le d_j/3 .
\]
If \(J_j\) is a tree, \(F_j=1\le d_j/3\). The cut sizes of the components sum to \(3t\), since \(S\) is independent. Summing yields \(F\le t\), stronger than the sufficient \(F\le t+1\). This completes the all-exposure cyclically six-edge-connected case.
