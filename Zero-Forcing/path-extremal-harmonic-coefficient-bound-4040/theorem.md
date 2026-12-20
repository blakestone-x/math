# A harmonic threshold for path-extremal zero forcing

Let \(H_k=\sum_{i=1}^k1/i\). For every positive integer \(k\) and every simple \(n\)-vertex graph,
\[
 n\ge\left\lceil(4H_k)^k\right\rceil
 \qquad\Longrightarrow\qquad z(G;k)\le z(P_n;k).
\]
Here \(z\) counts the starting sets that turn the whole graph blue under the zero-forcing rule. Thus for every fixed \(\varepsilon>0\), every \(k\le(1-\varepsilon)\log n/\log\log\log n\) works for sufficiently large \(n\). This improves the earlier [all-graph cutoff \((8k)^k\)](../path-extremal-growing-coefficients-4038/theorem.md). It is not the full conjecture of [Boyer et al.](https://arxiv.org/abs/1801.08910).

## The leaf-peeling stop

Use the 2-core and the leaf recurrence in the preceding proof. If a graph with a nonempty \(m\)-vertex core has no isolates, no twin leaves and no leaf whose neighbor is outside the core, the exterior consists of \(s=n-m\) single leaves attached to distinct core vertices. In fact an outside component is a tree with at most one attachment, and any nonsingleton such tree has a leaf with parent outside the core. The same is true of a detached nonsingleton tree.

If a \(j\)-set forces the whole graph in this terminal situation, let \(s_0\) be its number of seeded leaves. The initially blue core vertices and those first colored by a leaf together number at most \((j-s_0)+s_0=j\): an unseeded leaf can be colored only by its parent, which is already blue. Each of the \(s-s_0\) parents of unseeded leaves must spend its unique force on its leaf. Thus there are at most \(m-s+s_0\) core-to-core forces, and all \(m\) core vertices being reached implies \(s\le j+s_0\le2j\). In particular if \(n>m+2k\), the stopping graph has no forcing set of any size \(j\le k\). In the notation \(D_j=z'(G;j)-z'(P_n;j)\) from the earlier proof, this gives \(D_j=z(P_n;j)\ge\binom{n-1}{j-1}\), since every set containing a fixed endpoint forces the path.

## Improved threshold arithmetic

Induct on \(k\), using the known universal cases \(1,2\) and [4037](../path-extremal-triples-4037/theorem.md) at \(3\). For \(k\ge4\), put
\[
 X=4H_{k-1},\quad Y=X^{k-1},\quad
 A=\max(k^3,\lceil Y\rceil+2),\qquad B=A+2k+2.
\]
The large-core case \(m\ge A\) is unchanged from 4038: peel and use previous coefficient nonnegativity, then the minimum-degree-two estimate at order at least \(k^3\). For a small nonempty core \(m<A\), work above order \(B\). Either there is a leaf whose parent is outside the core, or there is an isolate, twins, or the just-proved no-force stop. The usual isolate/twin fort lower bounds still hold, and the no-force bound is stronger. Deleting the outside leaf and its outside parent preserves the core. Consequently the very same Pascal induction in 4038 gives
\[
 D_k(G)\ge-\binom{B-k-1}{k}+\binom{n-B-k+2}{k-1}
\]
(and for \(2\le j<k\) gives \(D_j\ge\binom{n-B-j+2}{j-1}\)). The floor steps \(n=B-1,B\) are valid by the previous-rank cutoff and the trivial upper-rank bound. The \(j=2\) increment uses \(D_1=2\) on graphs with cycles. Forests and isolates are covered as in 4038.

Since \(X\ge22/3>7\), \(Y\ge k^3\) at every \(k\ge4\); hence \(B\le Y+\delta\) with \(\delta=2k+5\le Y\). The mean-value theorem gives
\[
 B^{k/(k-1)}-X^k\le2X\delta\le Y.
\]
The first inequality uses \(k/(k-1)\le4/3\) and \(2^{1/(k-1)}\le2^{1/3}\). The second follows from \(X^{k-2}\ge7^{k-2}\ge4k+10\) for \(k\ge4\). Also \(\delta+2k-4\le Y\), so \(B^{k/(k-1)}+B+2k-4\le X^k+3Y\). The binomial theorem gives \((4H_k)^k=(X+4/k)^k\ge X^k+4Y\). At \(n\ge\lceil(4H_k)^k\rceil\), the smallest numerator factor of the growing binomial is \(n-B-2k+4\ge B^{k/(k-1)}\); hence the growing term is at least \(B^k/(k-1)!\), sufficient to erase the negative term. This proves the theorem.

Finally \(H_k=\log k+O(1)\). In the stated growing range, \(k\log(4H_k)\le(1-\varepsilon+o(1))\log n\), giving the asymptotic corollary.

The argument uses the previously audited small-rank and core recurrence, with a new count of pendant leaves that a small forcing set can afford. A fresh independent reconstruction checked the stopping case, the unchanged Pascal floor and the explicit harmonic threshold. No priority or external review claim.

## A leading-constant-one alternative

One can also use \(n\ge\lceil(7+H_k)^k\rceil\), independently of the displayed \(4H_k\) bound. For \(k\le3\) use the universal base, and at \(k=4\) use \(4H_4<7+H_4\). At \(k\ge5\) repeat the same induction with \(X=7+H_{k-1}>9\), \(Y=X^{k-1}\), previous cutoff \(\lceil Y\rceil\), and \(\delta=2k+5\). The bounds on \(A,B\) and mean-value bound \(B^{k/(k-1)}\le X^k+2X\delta\) are unchanged. It suffices that
\[
 (X+1/k)^k\ge X^k+Y+2X\delta+\delta+2k-4.
\]
After the constant and linear terms, the quadratic term divided by \(X\) is at least \((2/5)9^{k-3}\). This dominates \(2\delta+(\delta+2k-4)/X\le4k+10+(4k+1)/9\): at \(k=5\) compare \(162/5>97/3\), and the left grows by a factor nine while the right increases additively. This proves the alternative. It implies the literal uniform range \(k\le\lfloor\log n/\log\log\log n\rfloor\) for sufficiently large \(n\): writing \(L=\log n\) and \(m=\log\log L\), one has \(7+H_k\le8+\log L-\log m\le\log L\) once \(\log m\ge8\), and hence \(k\log(7+H_k)\le km\le L\). Both harmonic threshold calculations passed independent audit.
