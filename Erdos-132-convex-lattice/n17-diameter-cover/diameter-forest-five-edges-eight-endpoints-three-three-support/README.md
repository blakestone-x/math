# The remaining two three-label supports are impossible in \(P_4+2K_2\)

**Theorem.** Let eight distinct planar points have diameter one and diameter graph \(P_4+2K_2\). Partition the endpoints into the four edges of the diameter perfect matching. For each pair of matching edges its *support* is the set of nonunit squared labels of the four cross pairs. Suppose the special pair, formed by the two outer edges of \(P_4\), has a three-label support \(S\), and that its sole alternative support \(T\) also has three labels. This is impossible. In particular it excludes the disjoint \(S_3,T_3\) branch of seven endpoint distances with no three successively introducing supports. No hypothesis about frequencies or other points is needed.

Together with the [\(S_3,T_4\) theorem](../diameter-forest-five-edges-eight-endpoints-two-support/README.md) and the [\(S_2,T_4\) theorem](../diameter-forest-five-edges-eight-endpoints-two-four-support/README.md), this removes every no-three-introducing branch of the [five-edge dimension reduction](../diameter-forest-five-edges-eight-endpoints-rank/README.md) for seven or eight endpoint distances. It does not exclude support patterns with a three-term introducing list, or the full five-edge, eight-endpoint branch.

## 1. Three-label ordinary pairs cannot mix repetition types

Write the two-by-two array of squared cross radii of any pair of matching edges \(AB,PQ\) in the order \((a,b,c,d)=(|A-P|^2,|B-P|^2,|A-Q|^2,|B-Q|^2)\). Its twice-Gram determinant, multiplied by \(-1/2\), is denoted \(F\), and its cosine numerator is \(J=a+d-b-c\); the shorter projective angle has cosine \(|J|/2\).

An ordinary pair with the three distinct labels \(x,y,z\) repeats one, say \(x\). The repeat is *adjacent* if its positions share a row or column of the cross array, *opposite* otherwise. The respective physical factors are
\[
R_x=x^2+x(y-z)^2-x(y+z+2)+yz-y-z+2,\qquad
O_x=(1-x)^2-yz.
\]
For an adjacent repeat \(F=R_x\) and \(|J|=|y-z|<1\); for an opposite repeat \(F=(2x-y-z+2)O_x\) and \(|J|=|2x-y-z|\). The discarded affine factor is strictly positive on the open unit box. The verifier checks the exact formulas on all 36 ordered three-label arrays.

Suppose two ordinary pairs use that same three-label support.

1. If both repeat \(x\), their repetition placements cannot be of opposite kinds. In fact the determinant for \((x,x,y,z)\) minus that for \((x,y,z,x)\) is
\[
-(x-y)(x-z)(2x+y+z-3).
\]
It is nonzero: the labels differ, and the [strict cross-square bound](../diameter-forest-five-edges-eight-endpoints-rank/README.md#1-a-strict-cross-square-bound) gives \(2x+y+z<3\) for four distinct endpoints of two unit diameters.
2. If two opposite repeats use different repeated labels, say \(x\) and \(y\), their equations give \(O_x-O_y=(x-y)(x+y+z-2)=0\). This forces \(x+y+z=2\). But then \(0<1-x=y+z-1<\min(y,z)\), incompatible with \(O_x=0\).
3. An adjacent repeat of \(x\) and an opposite repeat of a different label \(y\) also cannot occur. By \(O_y=0\) write \(p=\sqrt{x},q=\sqrt z\), so \(y=1-pq\). The following exact substitution factors the entire adjacent determinant:
\[
R_x\big|_{x=p^2,\,y=1-pq,\,z=q^2}
=(p^2+pq-1)\,\big[(p^2-1)+pq(pq+q^2-2)\big].
\]
Both summands of the second factor are strictly negative for \(0<p,q<1\). Hence \(p^2+pq=1\), which gives \(x=y\), a contradiction.

Thus **either all \(T\)-pairs are adjacent repeats or all are opposite repeats of the same fixed label**. In the whole-adjacent case every ordinary pair on \(T\) has shorter angle greater than \(\pi/3\). Every ordinary pair on \(S\) also has angle greater than \(\pi/3\), by the [special-support reuse lemma](../diameter-forest-five-edges-eight-endpoints-two-support/README.md). That lemma concerns only the three labels of the special pair and imposes no restriction on \(T\). There are five ordinary pairs, so their graph on four axes contains a triangle. Three positions on a projective circle of circumference \(\pi\) cannot have all three shorter angles greater than \(\pi/3\), since the three intervening arcs sum to \(\pi\) and each arc is at least its shorter angle. This eliminates the whole-adjacent case.

## 2. Exact scope transfer for the repeated-\(T\) case

In the remaining case, all \(T\)-pairs have the same opposite repeated label. Their shorter axes angles are equal by the formula for \(J\), and their four cross squares have the same **multiset** (one fixed label twice, the other two once).

The geometry in the earlier \(S_3,T_4\) proof applies to these two properties without assuming the multiset has four distinct values. Here is the transfer at each step:

- Its initial all-distinct \(T\)-determinant uniqueness step is not imported. Equal angle and equal multiset are supplied instead by Section 1. No claim about the union of \(S\) and \(T\), or about new ambient distances, is used after classifying a pair as special, ordinary \(S\) or ordinary \(T\).
- The special arc is still the arc between the two outer diameter directions in the staircase order of the \(P_4\). Its adjacency among the four projected directions, and the normalization at the ends of that path, are independent of cross labels on \(T\).
- The wide-angle bound, the half-angle sign test showing \(h>\pi/3\) when \(S\) is reused, and the six ordinary Gram/angle types use only \(S\), which still consists of three distinct labels. The one-\(T\), excessive-\(T\), and triangular-\(T\) cases then use only these \(S\)-bounds and the equality of \(T\)-angles.
- In the three-edge \(T\) path, the direction increment \(\theta\) is common to its three edges. The phase equation, the six bidirectional projections, and the two possible orientation signs use the special arc and an ordinary \(S\)-pair only. The verifier's one surviving interval box reconstructs both middle dimers entirely from the two \(S\)-pairs. It then compares every \(T\)-cross array with the first under all permutations of four entries. This is a multiset test; there is no test requiring the entries to be distinct. Its interval rejection therefore excludes the repeated case too.
- In the two-\(T\) case, distinct ordinary \(S\)-types are tested by their ten pairwise phase systems on \(S\) alone. The one-type ordinary \(S\) alternative uses only equality of the two \(T\)-angles in its final six phase systems. Neither stage needs distinct entries in the \(T\)-arrays.

For replay, the [base verifier at the reviewed batch-674 pin](https://github.com/blakestone-x/math/blob/eb0a92e51203829515b20f29bb8dfe9777ea07d8/Erdos-132-convex-lattice/n17-diameter-cover/diameter-forest-five-edges-eight-endpoints-two-support/verify.py) preserves repeated entries in its geometry test: `crosses` returns a list of four squared intervals and `same_support` checks every permutation of the other four intervals. The geometric comparison also uses only positivity and the fact each \(T\)-square is less than one, both still valid here. Thus the unchanged [base replay](https://github.com/blakestone-x/math/blob/eb0a92e51203829515b20f29bb8dfe9777ea07d8/Erdos-132-convex-lattice/n17-diameter-cover/diameter-forest-five-edges-eight-endpoints-two-support/replay.txt) supplies the same exact elimination, including the four middle-dimer reconstructions. This is a reuse of its necessary-condition checks, not an extension of a numerical tolerance or a search over more host sets.

## Replay

From this directory run both commands with SymPy 1.14:

    python3 verify.py | diff -u replay.txt -
    python3 ../diameter-forest-five-edges-eight-endpoints-two-support/verify.py | diff -u ../diameter-forest-five-edges-eight-endpoints-two-support/replay.txt -

The first checks the new polynomial identities over the rationals, including the explicit mixed-product factorization. The second is the unchanged 28-line base computation. There are no separately named algebraic-number fields and no new geometric root approximations.
