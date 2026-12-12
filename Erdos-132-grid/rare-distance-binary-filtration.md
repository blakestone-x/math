# Two rare distances from a binary norm filtration

**Theorem.** Let \(P\) be any finite set of \(n\ge3\) points similar to a subset of
\[
 \{(x,\sqrt D\,y):x,y\in\mathbf Q\},
\]
where \(D\) is a positive squarefree integer congruent to 1 or 2 modulo 4. Then \(P\) determines two distinct positive distances each occurring on at most \(n\) unordered pairs. One of the two occurs on at most \(\lfloor n/2\rfloor\) pairs. In particular, this proves the first part of Erdős–Pach #132 for every rational-coordinate planar set, without any convexity or collinearity hypothesis. It does not prove the unrestricted problem or growth of the number of rare distances.

A second consequence is metric: if a noncollinear counterexample has all squared distances rational after one similarity, its rational Gram determinant square class must be represented by a positive squarefree integer \(D\equiv3\pmod4\).

The Gaussian parity observation is related to the one-level partition in [Wu and Peng, *Average pinned distances in the rational plane*, Lemma 2](https://hexagonmath.org/2612.00264v1). Here the argument uses the two deepest occupied levels of the whole filtration, counts unordered pairs of each metric color, and does not assume no three collinear.

## Binary congruence levels

Clear a common denominator in the two rational coordinates. Write the resulting points as pairs in \(\mathbf Z^2\), with squared norm \(Q_D(x,y)=x^2+D y^2\). For a nonzero vector \(v\), let \(\nu(v)=v_2(Q_D(v))\); take \(\nu(0)=+\infty\). We describe sublattices \(L_j=\{v:\nu(v)\ge j\}\) for \(j\ge0\).

If \(D\equiv1\pmod4\), then
\[
 L_{2k}=2^k\mathbf Z^2,\qquad
 L_{2k+1}=\{2^k(x,y):x+y\equiv0\pmod2\}.
\]
Indeed, after extracting \(2^k\) where \(k=\min(v_2(x),v_2(y))\), the two reduced coordinates are not both even. One odd coordinate gives odd norm, and two odd coordinates give norm \(2\bmod4\). If \(D\equiv2\pmod4\), then
\[
 L_{2k}=2^k\mathbf Z^2,\qquad
 L_{2k+1}=\{2^k(x,y):x\equiv0\pmod2\}.
\]
In this case the valuations of \(x^2\) and \(Dy^2\) have opposite parity when both are nonzero, so the valuation of their sum is the smaller one. In both cases every coset of \(L_j\) splits into exactly two cosets of \(L_{j+1}\). A pair has level \(j\) precisely when its endpoints are together at level \(j\) and split into different children at level \(j+1\).

## The two deepest occupied levels

Consider the distinct finite levels actually attained by pairs from \(P\). There are at least two: if there were only one level, every pair would lie in the same parent coset and split across its two children, forcing at most two points.

At the deepest occupied level \(v\), each child of any occupied parent has at most one point, because two in that child would produce a deeper occupied level. Thus the graph of all pairs at level \(v\) is a matching, with at most \(\lfloor n/2\rfloor\) edges.

At the next-deepest occupied level \(u<v\), each child of an occupied parent has at most two points. Indeed, all pairs within that child have level greater than \(u\), hence exactly \(v\). A group with every pair at level \(v\) has at most two points by the preceding argument. Thus all level-\(u\) edges are a disjoint union of complete bipartite graphs with sides of size at most two, plus isolated vertices. Each such graph has at most as many edges as vertices, so there are at most \(n\) level-\(u\) pairs. For odd \(n\), the bound is \(n-1\): the only nonempty component reaching equality with its vertex count is \(K_{2,2}\).

A metric distance color has just one squared norm and hence one level. Pick any occupied color at each of the two levels. They are distinct and satisfy the claimed multiplicity bounds.

There is also a useful coupling: if \(m_v\) is the number of deepest-level pairs, the total at the next level is at most \(\lfloor n/2\rfloor+m_v\). Each complete bipartite piece with \(a,b\in\{1,2\}\) has at most \(\lfloor(a+b)/2\rfloor+\mathbf1_{a=2}+\mathbf1_{b=2}\) edges, and each size-two child accounts for a distinct deepest-level pair.

## The intrinsic square class for a rational distance spectrum

Suppose all squared distances are rational after a common scale. Choose an origin \(O\) and a second point \(A\), then scale and rotate so \(A=(1,0)\). This preserves rationality of squared distances, since the additional squared scale factor is rational. For \(P_i=(x_i,y_i)\), subtracting the squared distances to \(O,A\) shows
\[
 x_i=\tfrac12\big(1+|P_i|^2-|P_i-A|^2\big)\in\mathbf Q.
\]
The dot products \(P_i\cdot P_j\) are also rational by polarization. Choose \(B\) with \(y_B\ne0\). Then \(y_B^2\in\mathbf Q_{>0}\) and \(y_i y_B\in\mathbf Q\) for each \(i\), so \(y_i/y_B\in\mathbf Q\). Write \(y_B^2=Dq^2\), with \(D\) positive squarefree and \(q\in\mathbf Q_{>0}\). This places the whole set in the stated metric model.

Equivalently, \(D\) is the square class of the determinant of the two-by-two Gram matrix of any two nonparallel difference vectors. All coordinates in one such difference basis are rational after polarization, so changing the basis changes that determinant by a rational square. Between two rational-squared-distance normalizations a similarity has a rational squared scale factor, so its fourth power also changes the determinant only by a rational square. Thus the class is intrinsic, and the theorem excludes counterexamples with \(D\equiv1,2\pmod4\).

### Optional refinement when \(D>1\)

There is no nondegenerate square in this metric model when \(D>1\). A right-angle rotation of \((x,\sqrt D y)\) is \((-\sqrt D y,x)\), which is in the same model only for the zero vector, since \(\sqrt D\) is irrational. If the deepest level already contains two distance colors, they and any color at the next level supply at least three rare distances. Otherwise its matching edges all have the same length. A \(K_{2,2}\) piece at the next level could not have all four cross edges of one length: the equal-length pair in each child and the four equal cross edges would form a square, by the two-circle intersection or perpendicular-bisector equations. Consequently every one color at the next level has at most three edges per four vertices (and at most two per three vertices), hence at most \(3n/4\) occurrences. This refinement, like the theorem, concerns only the stated arithmetic class.
