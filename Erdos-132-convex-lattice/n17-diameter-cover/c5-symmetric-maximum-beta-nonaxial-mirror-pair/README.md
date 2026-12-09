# Symmetric nonregular diameter pentagons: no nonaxial minimum-site mirror pair

Let a planar set of diameter one have at least 17 points and at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular five-cycle trunk in the **maximum fixed-deficit** half. Then its two minimum-deficit sites cannot both support nonaxial diameter leaves.

Use the coordinates and notation of the [shape classification](../c5-nonregular-shape-and-finite-support.md) and [minimum-site mate theorem](../c5-symmetric-maximum-beta-mirror-mates/README.md). The old four squares are \(B<D_c<D_0<1\); the deficits from minimum to maximum are \(\beta<\gamma<2\arcsin T\), with \(\gamma\) occurring at \(X_1,X_4\), \(D_c=2-2\cos\gamma\), and \(B=2-2\cos\beta\).

## 1. Complete palette and mandatory middle-site leaf

The mate theorem makes the leaves at \(X_2,X_3\) a genuine reflected pair
\[
 M=(h+\sin x,-1/2+\cos x),\qquad N=(h+\sin x,1/2-\cos x)
\]
with \(0<x<\beta\), \(x\ne\beta/2\). Its two distinct short squares \(S_x=2-2\cos x,\ S_y=2-2\cos(\beta-x)\), and its two distinct new long squares \(L(x)=|M-X_4|^2\) and \(D_2=|M-N|^2\), make all eight labels
\[
 \{B,D_c,D_0,1,S_x,S_y,L(x),D_2\}.
\]
Here \(D_c<R(x)=|M-X_0|^2<1\), so \(R(x)\) must equal one of \(D_0,L(x),D_2\). If \(x<\beta/2\), the mate theorem's inequality \(R(x)<L(\beta-x)<L(x)<D_2\) leaves only \(R(x)=D_0\).

At least one middle-deficit site has a leaf: otherwise the leaf sites are contained in \(\{X_0,X_2,X_3\}\), and those three vertices cover every diameter edge. This uses the odd-cycle trunk lemma that every exterior diameter edge is a single leaf. Reflect the set if necessary so the middle-deficit leaf \(G\) is attached to \(X_1\); the existing mirror pair is unchanged as a set. The leaf directions run along the open spoke arc from \(X_1X_0\) to \(X_1X_2\); in the chosen coordinates this is the counterclockwise arc, with total angle \(\gamma\). If \(G\)'s direction makes angle \(\eta\) along it, its spoke-gap angles \(\eta,\gamma-\eta\) must belong to \(\{x,\beta-x,\beta\}\), because no other palette angle is strictly below \(\gamma\). A pair summing to \(\beta\) or less is excluded since \(\gamma>\beta\). The remaining possibilities are exactly:
\[
\begin{array}{c|c|c}
j & x & \eta\\\hline
0 & \gamma/2 & \gamma/2\\
1 & \beta-\gamma/2 & \gamma/2\\
2 & \gamma-\beta & \gamma-\beta\textrm{ or }\beta\\
3 & 2\beta-\gamma & \gamma-\beta\textrm{ or }\beta\\
4 & \text{arbitrary in }(0,\beta) & \beta,\quad \gamma=2\beta
\end{array}
\]
In the first four lines \(\gamma<2\beta\). This is a genuinely one-dimensional reduction, including the equality branch.

## 2. Directed enclosure

The function \(\gamma\) increases strictly with \(T\): \(h=C-w\) has derivative \(-T/C+k/w>0\). The angle \(\beta\) decreases strictly. Therefore \(\gamma=2\beta\) has at most one solution, and testing \(D_c-4w^2\) at \(.43040293\pm 2\cdot10^{-8}\) brackets it. Charts \(0\)–\(3\) only require \(T\) between \(T_*=(\sqrt5-1)/4\) and the upper bracket endpoint. Chart 4 holds \(T\) within the whole bracket, and uses \(\sin x\) over the entire over-enclosing interval from zero to the upper bound on \(w\); \(\cos x>0\) is recovered by its square root. No derivative or projection with respect to \(x\) is assumed. All other angle operations use products of unit sine-cosine pairs and the positive half-angle for \(\gamma\). Require every \(G\)-to-anchor or \(G\)-to-\(M,N\) square to be at most one and in the palette, in addition to the \(R\) membership condition.

There are two regular-end guards. In chart 0 on \(T_*<T\le.312\), we may reject the potential equality \(R(x)=L(x)\): both values agree at \(T=T_*,x=\gamma/2\) by direct substitution, and the derivative of \(R-L\) along \(x=\gamma/2\) is bounded strictly positive by the exact automatic-differentiation enclosure in the checker. In chart 1 the inequality from Section 1 applies. These guards remove no genuine roots and use the actual formula for each chart even at the common regular boundary.

In charts 2 and 3 a few boxes close by a cardinality bound, not an inconsistent equation. One small palette label is then below .01 as a square, and all seven others belong to
\[
 [.376966,.386966]\ \cup\ [.995,1.005].
\]
The graph on all set points with edges of the one small distance consists of complete components: a path of two such edges spans squared distance \(<.04\), which between distinct endpoints must be that same distance. Each complete class has at most three planar points. Pick one representative from each class; all their mutual squares belong to the two indicated bands. They cannot contain six planar representatives. To check this, for each of the \(2^6\) assignments of the six squared distances on four vertices to the two bands calculate the interval determinant of their twice-Gram matrix based at the first vertex. Exactly 21 can contain zero. Enumerate admissible ordered band colors with all four-vertex assignments in that list, sorting the initial triangle's three labels via vertex permutation. The numbers of extensions at sizes \(3,4,5,6\) are \(4,6,5,0\). Thus the set size is at most \(5\cdot3=15\) in these boxes.

All operations are outward with denominator \(2^{55}\) (and exact integer endpoints for the small twice-Gram test). Each failed membership is certified by disjoint enclosures, and subdivision covers every retained closed parent. Totals are 253 cells, maximum depth 10, six cardinality-bound exits, no unresolved cell. One isolated-parameter box suffices for chart 4; the \(G-X_4\) square is already disjoint from every label throughout the box.

## Replay and scope

Place this directory beside the digest-pinned arithmetic verifier in `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The calculation imports only directed-arithmetic functions and runs the local chart cover and Gram ledger itself. This theorem excludes nonaxial minimum-site **pairs** only; it does not treat max-half configurations without both minimum sites leafed, other symmetry types, or the unresolved non-symmetric five-cycle trunk.
